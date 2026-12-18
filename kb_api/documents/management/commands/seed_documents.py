from django.contrib.auth import get_user_model
from django.core.management.base import BaseCommand, CommandError
from django.db import transaction
from django.utils.text import slugify

from documents.models import Category, Document, Tag


class Command(BaseCommand):
    help = "Create sample categories, tags, authors, and documents."

    def add_arguments(self, parser):
        parser.add_argument("--count", type=int, default=1000)

    @transaction.atomic
    def handle(self, *args, **options):
        count = options["count"]
        if count < 0:
            raise CommandError("--count must be zero or greater.")

        category_names = [
            "Getting Started",
            "Account Management",
            "Troubleshooting",
            "Billing",
            "API Guides",
        ]
        tag_names = [
            "Django", "Python", "Accounts", "Security", "Payments",
            "API", "Getting Started", "Troubleshooting", "How-to", "FAQ",
        ]
        categories = [
            Category.objects.get_or_create(name=name)[0] for name in category_names
        ]
        tags = [Tag.objects.get_or_create(name=name)[0] for name in tag_names]

        user_model = get_user_model()
        authors = list(user_model.objects.order_by("pk")[:5])
        next_author = 1
        while len(authors) < 5:
            username = "kb_demo_author_{}".format(next_author)
            next_author += 1
            author, _ = user_model.objects.get_or_create(
                username=username,
                defaults={"email": "{}@example.test".format(username)},
            )
            if not author.has_usable_password():
                author.set_unusable_password()
                author.save(update_fields=["password"])
            authors.append(author)

        existing_slugs = set(
            Document.objects.filter(slug__startswith="sample-document-")
            .values_list("slug", flat=True)
        )
        new_documents = []
        for index in range(1, count + 1):
            slug = "sample-document-{:04d}".format(index)
            if slug in existing_slugs:
                continue
            new_documents.append(
                Document(
                    title="Knowledge Base Guide {}".format(index),
                    slug=slug,
                    body=(
                        "This sample guide explains Django knowledge base "
                        "features and troubleshooting steps."
                    ),
                    author=authors[(index - 1) % len(authors)],
                    category=categories[(index - 1) % len(categories)],
                    is_published=index % 3 != 0,
                    views=(index * 17) % 501,
                )
            )
        created_documents = Document.objects.bulk_create(new_documents)

        through_model = Document.tags.through
        through_model.objects.bulk_create(
            [
                through_model(document_id=document.pk, tag_id=tags[index % len(tags)].pk)
                for index, document in enumerate(created_documents)
            ],
            ignore_conflicts=True,
        )

        self.stdout.write(
            self.style.SUCCESS(
                "Created {} sample documents ({} categories, {} tags, {} authors).".format(
                    len(created_documents), len(categories), len(tags), len(authors)
                )
            )
        )
