from django.urls import path

from . import views

app_name = "documents"

urlpatterns = [
    path("optimization/unoptimized/", views.unoptimized_documents, name="unoptimized"),
    path("optimization/optimized/", views.optimized_documents, name="optimized"),
]
