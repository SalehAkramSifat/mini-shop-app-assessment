import 'package:flutter_test/flutter_test.dart';
import 'package:mini_shop_app/feature/home/model/category_model.dart';
import 'package:mini_shop_app/feature/home/model/product_model.dart';

void main() {
  group('ProductModel & CategoryModel parsing', () {
    test('parses full DummyJSON product details payload accurately', () {
      final json = {
        'id': 2,
        'title': 'Eyeshadow Palette with Mirror',
        'description': 'Versatile eyeshadow shades with a built-in mirror.',
        'category': 'beauty',
        'price': 20,
        'discountPercentage': 15.0,
        'rating': 4.5,
        'stock': 34,
        'brand': 'Glamour Beauty',
        'warrantyInformation': '1 year warranty',
        'shippingInformation': 'Ships in 2 weeks',
        'returnPolicy': '7 days return policy',
        'images': ['https://example.com/1.webp', 'https://example.com/2.webp'],
        'thumbnail': 'https://example.com/thumb.webp',
      };

      final product = ProductModel.fromJson(json);

      expect(product.id, 2);
      expect(product.title, 'Eyeshadow Palette with Mirror');
      expect(product.brand, 'Glamour Beauty');
      expect(product.category, 'beauty');
      expect(product.price, 20.0);
      expect(product.discountPercentage, 15.0);
      expect(product.discountedPrice, closeTo(17.0, 0.001));
      expect(product.stock, 34);
      expect(product.warrantyInformation, '1 year warranty');
      expect(product.shippingInformation, 'Ships in 2 weeks');
      expect(product.returnPolicy, '7 days return policy');
      expect(product.galleryImages.length, 2);
    });

    test('handles missing brand, 0% discount, and empty images fallback', () {
      final product = ProductModel.fromJson({
        'id': 5,
        'title': 'Fresh Apples',
        'description': 'Organic apples',
        'category': 'groceries',
        'price': 4.5,
        'discountPercentage': 0,
        'rating': 4.8,
        'stock': 12,
        'images': <String>[],
        'thumbnail': 'https://example.com/apple.png',
      });

      expect(product.brand, isNull);
      expect(product.discountedPrice, 4.5);
      expect(product.galleryImages, ['https://example.com/apple.png']);
    });

    test('parses ProductsResponseModel and CategoryModel cleanly', () {
      final response = ProductsResponseModel.fromJson({
        'products': [
          {
            'id': 1,
            'title': 'Mascara',
            'description': 'Lash mascara',
            'category': 'beauty',
            'price': 10.0,
            'discountPercentage': 10.0,
            'rating': 4.9,
            'stock': 5,
            'images': ['https://example.com/m.png'],
            'thumbnail': 'https://example.com/m_thumb.png',
          },
        ],
        'total': 194,
        'skip': 0,
        'limit': 10,
      });

      final category = CategoryModel.fromJson({
        'slug': 'beauty',
        'name': 'Beauty',
        'url': 'https://dummyjson.com/products/category/beauty',
      });

      expect(response.products.length, 1);
      expect(response.total, 194);
      expect(response.limit, 10);
      expect(category.slug, 'beauty');
      expect(category.name, 'Beauty');
      expect(CategoryModel.all.isAll, isTrue);
    });
  });
}
