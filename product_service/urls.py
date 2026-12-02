from django.contrib import admin
from django.urls import path, include
from rest_framework.routers import DefaultRouter
from api.views import ProductViewSet
from api.health import health_check  # <-- ESTA LÍNEA ES CLAVE

router = DefaultRouter()
router.register(r'products', ProductViewSet)

urlpatterns = [
    path('admin/', admin.site.urls),
    path('api/', include(router.urls)),
    path('health/', health_check, name='health'),  # <-- Y ESTA TAMBIÉN
]