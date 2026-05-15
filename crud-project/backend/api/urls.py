from rest_framework.routers import DefaultRouter

from .views import (
    CategoryViewSet,
    CustomerViewSet,
    OrderDetailViewSet,
    OrderViewSet,
    ProductViewSet,
)

router = DefaultRouter()
router.register(r"categories", CategoryViewSet)
router.register(r"products", ProductViewSet)
router.register(r"customers", CustomerViewSet)
router.register(r"orders", OrderViewSet)
router.register(r"order-details", OrderDetailViewSet)

urlpatterns = router.urls
