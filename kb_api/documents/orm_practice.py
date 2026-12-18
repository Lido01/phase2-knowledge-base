"""Django ORM examples. Run from kb_api with: python manage.py shell < documents/orm_practice.py"""

from django.db.models import Avg, Count, F, Q

from documents.models import Category, Document


queries = {
    "all_documents": Document.objects.all(),
    "published": Document.objects.filter(is_published=True),
    "unpublished": Document.objects.filter(is_published=False),
    "django_in_title": Document.objects.filter(title__icontains="Django"),
    "latest_ten": Document.objects.order_by("-created_at", "-pk")[:10],
    "over_100_views": Document.objects.filter(views__gt=100),
    "specific_category": Document.objects.filter(category__name="Getting Started"),
    "zero_views": Document.objects.filter(views=0),
    "published_count": Document.objects.filter(is_published=True).count(),
    "categories_with_more_than_five_documents": (
        Category.objects.annotate(document_count=Count("documents"))
        .filter(document_count__gt=5)
    ),
    "title_or_body_contains_django": Document.objects.filter(
        Q(title__icontains="Django") | Q(body__icontains="Django")
    ),
    "document_statistics": Document.objects.aggregate(
        total_documents=Count("id"),
        average_views=Avg("views"),
    ),
    "document_count_per_category": Category.objects.annotate(
        document_count=Count("documents")
    ),
}


def increment_document_views(document_id):
    """Increment a document's view count atomically in the database."""
    return Document.objects.filter(pk=document_id).update(views=F("views") + 1)
