from django.db import connection
from django.test.utils import CaptureQueriesContext
from django.shortcuts import render

from .models import Document


def _document_response(request, optimized):
    documents = Document.objects.order_by("-created_at", "-pk")[:50]
    if optimized:
        documents = documents.select_related("author", "category").prefetch_related("tags")

    with CaptureQueriesContext(connection) as captured_queries:
        results = [
            {
                "id": document.pk,
                "title": document.title,
                "author": document.author.get_username(),
                "category": document.category.name if document.category else None,
                "tags": [tag.name for tag in document.tags.all()],
            }
            for document in documents
        ]

    return render(
        request,
        "documents/query_demo.html",
        {
            "implementation": "optimized" if optimized else "unoptimized",
            "query_count": len(captured_queries),
            "documents": results,
        },
    )


def unoptimized_documents(request):
    return _document_response(request, optimized=False)


def optimized_documents(request):
    return _document_response(request, optimized=True)
