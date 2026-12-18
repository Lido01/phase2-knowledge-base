from django.contrib.auth import get_user_model
from django.test import TestCase

from .models import Category, Document, Tag
from .orm_practice import increment_document_views


class DocumentModelTests(TestCase):
    def setUp(self):
        self.author = get_user_model().objects.create_user(
            username="writer",
            password="test-password",
        )
        self.category = Category.objects.create(name="Guides")

    def test_document_defaults_and_related_names(self):
        document = Document.objects.create(
            title="Getting started",
            slug="getting-started",
            body="A useful guide.",
            author=self.author,
            category=self.category,
        )

        self.assertFalse(document.is_published)
        self.assertEqual(document.views, 0)
        self.assertEqual(self.author.documents.get(), document)
        self.assertEqual(self.category.documents.get(), document)

    def test_view_count_increment_is_applied_in_the_database(self):
        document = Document.objects.create(
            title="Getting started",
            slug="getting-started",
            body="A useful guide.",
            author=self.author,
        )

        updated_count = increment_document_views(document.pk)

        self.assertEqual(updated_count, 1)
        document.refresh_from_db()
        self.assertEqual(document.views, 1)

    def test_optimization_endpoints_return_same_documents_with_fewer_queries(self):
        tag = Tag.objects.create(name="Django")
        for index in range(5):
            document = Document.objects.create(
                title="Guide {}".format(index),
                slug="guide-{}".format(index),
                body="A useful guide.",
                author=self.author,
                category=self.category,
            )
            document.tags.add(tag)

        unoptimized = self.client.get("/documents/optimization/unoptimized/")
        optimized = self.client.get("/documents/optimization/optimized/")

        self.assertEqual(unoptimized.status_code, 200)
        self.assertEqual(optimized.status_code, 200)
        unoptimized_data = unoptimized.context
        optimized_data = optimized.context
        self.assertEqual(unoptimized_data["documents"], optimized_data["documents"])
        self.assertEqual(unoptimized_data["query_count"], 16)
        self.assertEqual(optimized_data["query_count"], 2)
