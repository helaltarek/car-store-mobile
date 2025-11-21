import '../features/product/data/models/product.dart';
import '../models/service.dart';
import '../models/trader.dart';
import '../features/category/data/models/category.dart';
import '../features/auth/data/models/user.dart';
import '../models/order.dart';

class MockData {
  static List<Product> get products => [
        Product(
          id: '1',
          name: 'High-Performance Brake Pads',
          description:
              'Ceramic brake pads designed for superior stopping power and reduced dust. Compatible with most sedan and SUV models.',
          price: 89.99,
          imageUrl:
              'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=400',
          images: [
            'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=400',
            'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=400',
          ],
          category: 'Brakes',
          brand: 'Bosch',
          model: 'BP123',
          compatibleModels: [
            'Toyota Camry 2018-2022',
            'Honda Civic 2019-2023',
            'Ford Focus 2019-2022'
          ],
          rating: 4.5,
          reviewCount: 128,
          stockQuantity: 50,
          isAvailable: true,
          traderId: 'trader1',
          traderName: 'AutoParts Pro',
          createdAt: DateTime.now().subtract(const Duration(days: 30)),
          updatedAt: DateTime.now(),
          specifications: {
            'material': 'Ceramic',
            'warranty': '2 years',
            'weight': '2.5 lbs',
            'noise_level': 'Low'
          },
        ),
        Product(
          id: '2',
          name: 'Synthetic Engine Oil - 5W-30',
          description:
              'Premium synthetic motor oil for optimal engine performance and protection. Meets API SN specifications.',
          price: 34.99,
          imageUrl:
              'https://images.unsplash.com/photo-1581092921461-eab62e97a780?w=400',
          images: [
            'https://images.unsplash.com/photo-1581092921461-eab62e97a780?w=400',
          ],
          category: 'Engine',
          brand: 'Mobil 1',
          model: '5W-30',
          compatibleModels: ['Most 4-cylinder engines'],
          rating: 4.7,
          reviewCount: 256,
          stockQuantity: 100,
          isAvailable: true,
          traderId: 'trader2',
          traderName: 'Engine Masters',
          createdAt: DateTime.now().subtract(const Duration(days: 15)),
          updatedAt: DateTime.now(),
          specifications: {
            'viscosity': '5W-30',
            'api_rating': 'SN',
            'volume': '5 quarts',
            'type': 'Synthetic'
          },
        ),
        Product(
          id: '3',
          name: 'LED Headlight Bulbs - H7',
          description:
              'Ultra-bright LED headlight bulbs with 6000K cool white color temperature. Easy plug-and-play installation.',
          price: 79.99,
          imageUrl:
              'https://images.unsplash.com/photo-1558618047-3c8c76ca7d13?w=400',
          images: [
            'https://images.unsplash.com/photo-1558618047-3c8c76ca7d13?w=400',
            'https://images.unsplash.com/photo-1558618047-3c8c76ca7d13?w=400',
          ],
          category: 'Lighting',
          brand: 'Philips',
          model: 'H7 LED',
          compatibleModels: ['Most European vehicles with H7 sockets'],
          rating: 4.3,
          reviewCount: 89,
          stockQuantity: 75,
          isAvailable: true,
          traderId: 'trader3',
          traderName: 'Lighting Solutions',
          createdAt: DateTime.now().subtract(const Duration(days: 7)),
          updatedAt: DateTime.now(),
          specifications: {
            'type': 'LED',
            'color_temp': '6000K',
            'lumen': '2000lm',
            'warranty': '2 years'
          },
        ),
        Product(
          id: '4',
          name: 'Performance Air Filter',
          description:
              'High-flow air filter for improved engine breathing and horsepower. Washable and reusable design.',
          price: 49.99,
          imageUrl:
              'https://images.unsplash.com/photo-1581092160607-ee22621dd758?w=400',
          images: [
            'https://images.unsplash.com/photo-1581092160607-ee22621dd758?w=400',
          ],
          category: 'Filters',
          brand: 'K&N',
          model: '33-2060',
          compatibleModels: [
            'Honda Civic 2016-2020',
            'Toyota Corolla 2017-2021'
          ],
          rating: 4.6,
          reviewCount: 167,
          stockQuantity: 40,
          isAvailable: true,
          traderId: 'trader1',
          traderName: 'AutoParts Pro',
          createdAt: DateTime.now().subtract(const Duration(days: 20)),
          updatedAt: DateTime.now(),
          specifications: {
            'type': 'Washable',
            'material': 'Cotton',
            'efficiency': '99.5%',
            'warranty': '10 years'
          },
        ),
      ];

  static List<Service> get services => [
        Service(
          id: '1',
          name: 'Full Service Oil Change',
          description:
              'Complete oil change service including synthetic oil, new filter, and multi-point vehicle inspection.',
          price: 49.99,
          imageUrl:
              'https://images.unsplash.com/photo-1625047509248-ec889cbff17f?w=400',
          images: [
            'https://images.unsplash.com/photo-1625047509248-ec889cbff17f?w=400',
            'https://images.unsplash.com/photo-1625047509248-ec889cbff17f?w=400',
          ],
          category: 'Maintenance',
          traderId: 'trader1',
          traderName: 'Quick Lube Auto Service',
          rating: 4.7,
          reviewCount: 256,
          isAvailable: true,
          estimatedDuration: const Duration(hours: 1),
          features: [
            'Synthetic Oil Change',
            'New Oil Filter',
            'Multi-Point Inspection',
            'Fluid Level Check',
            'Tire Pressure Check'
          ],
          pricing: {
            'base_price': 49.99,
            'synthetic_upgrade': 15.00,
            'high_mileage_oil': 10.00,
          },
          createdAt: DateTime.now().subtract(const Duration(days: 30)),
          updatedAt: DateTime.now(),
        ),
        Service(
          id: '2',
          name: 'Brake Inspection & Service',
          description:
              'Comprehensive brake system inspection, pad replacement, and rotor resurfacing service.',
          price: 129.99,
          imageUrl:
              'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=400',
          images: [
            'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=400',
          ],
          category: 'Brakes',
          traderId: 'trader2',
          traderName: 'Brake Masters',
          rating: 4.8,
          reviewCount: 189,
          isAvailable: true,
          estimatedDuration: const Duration(hours: 2, minutes: 30),
          features: [
            'Brake Inspection',
            'Pad Replacement',
            'Rotor Resurfacing',
            'Brake Fluid Check',
            'Brake Line Inspection'
          ],
          pricing: {
            'inspection_only': 29.99,
            'pad_replacement': 99.99,
            'rotor_replacement': 199.99,
          },
          createdAt: DateTime.now().subtract(const Duration(days: 20)),
          updatedAt: DateTime.now(),
        ),
        Service(
          id: '3',
          name: 'Engine Diagnostic Scan',
          description:
              'Advanced engine diagnostic scan with error code analysis and performance report.',
          price: 89.99,
          imageUrl:
              'https://images.unsplash.com/photo-1581092921461-eab62e97a780?w=400',
          images: [
            'https://images.unsplash.com/photo-1581092921461-eab62e97a780?w=400',
          ],
          category: 'Diagnostics',
          traderId: 'trader3',
          traderName: 'Engine Diagnostics Pro',
          rating: 4.6,
          reviewCount: 145,
          isAvailable: true,
          estimatedDuration: const Duration(hours: 1, minutes: 30),
          features: [
            'OBD-II Diagnostic Scan',
            'Error Code Analysis',
            'Live Data Monitoring',
            'Performance Report',
            'Repair Recommendations'
          ],
          pricing: {
            'basic_scan': 49.99,
            'advanced_diagnostic': 89.99,
            'live_data_analysis': 129.99,
          },
          createdAt: DateTime.now().subtract(const Duration(days: 10)),
          updatedAt: DateTime.now(),
        ),
      ];

  static List<Category> get categories => [
        Category(
          id: '1',
          name: 'Engine',
          description: 'Engine parts and components',
          iconUrl: 'https://example.com/engine-icon.png',
          imageUrl:
              'https://images.unsplash.com/photo-1581092921461-eab62e97a780?w=400',
          subcategories: ['Pistons', 'Valves', 'Timing Belts', 'Oil Filters'],
          isActive: true,
          sortOrder: 1,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        ),
        Category(
          id: '2',
          name: 'Brakes',
          description: 'Brake system components',
          iconUrl: 'https://example.com/brakes-icon.png',
          imageUrl:
              'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=400',
          subcategories: ['Brake Pads', 'Rotors', 'Calipers', 'Brake Lines'],
          isActive: true,
          sortOrder: 2,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        ),
        Category(
          id: '3',
          name: 'Filters',
          description: 'Air, oil, and fuel filters',
          iconUrl: 'https://example.com/filters-icon.png',
          imageUrl:
              'https://images.unsplash.com/photo-1581092160607-ee22621dd758?w=400',
          subcategories: [
            'Oil Filters',
            'Air Filters',
            'Fuel Filters',
            'Cabin Filters'
          ],
          isActive: true,
          sortOrder: 3,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        ),
        Category(
          id: '4',
          name: 'Lighting',
          description: 'Headlights, taillights, and bulbs',
          iconUrl: 'https://example.com/lighting-icon.png',
          imageUrl:
              'https://images.unsplash.com/photo-1558618047-3c8c76ca7d13?w=400',
          subcategories: [
            'Headlights',
            'Taillights',
            'Fog Lights',
            'Interior Lights'
          ],
          isActive: true,
          sortOrder: 4,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        ),
      ];

  static List<Trader> get traders => [
        Trader(
          id: 'trader1',
          businessName: 'Quick Lube Auto Service',
          description:
              'Fast and reliable auto maintenance services with certified technicians.',
          email: 'info@quicklube.com',
          phoneNumber: '+1-555-0123',
          logoUrl:
              'https://images.unsplash.com/photo-1625047509248-ec889cbff17f?w=100',
          businessImages: [
            'https://images.unsplash.com/photo-1625047509248-ec889cbff17f?w=400',
            'https://images.unsplash.com/photo-1625047509248-ec889cbff17f?w=400',
          ],
          address: '123 Main Street, Downtown, CA 90210',
          latitude: 34.0522,
          longitude: -118.2437,
          categories: ['Maintenance', 'Oil Change', 'Filters'],
          rating: 4.7,
          reviewCount: 256,
          isVerified: true,
          isActive: true,
          businessHours: {
            'monday': {'open': '08:00', 'close': '18:00'},
            'tuesday': {'open': '08:00', 'close': '18:00'},
            'wednesday': {'open': '08:00', 'close': '18:00'},
            'thursday': {'open': '08:00', 'close': '18:00'},
            'friday': {'open': '08:00', 'close': '18:00'},
            'saturday': {'open': '09:00', 'close': '16:00'},
            'sunday': 'closed',
          },
          services: [
            'Oil Change',
            'Tire Rotation',
            'Brake Service',
            'Filter Replacement'
          ],
          createdAt: DateTime.now().subtract(const Duration(days: 365)),
          updatedAt: DateTime.now(),
        ),
        Trader(
          id: 'trader2',
          businessName: 'Brake Masters',
          description:
              'Expert brake repair and replacement services with 20+ years experience.',
          email: 'service@brakemasters.com',
          phoneNumber: '+1-555-0456',
          logoUrl:
              'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=100',
          businessImages: [
            'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=400',
          ],
          address: '456 Service Avenue, Industrial District, CA 90210',
          latitude: 34.0522,
          longitude: -118.2437,
          categories: ['Brakes', 'Repair'],
          rating: 4.8,
          reviewCount: 189,
          isVerified: true,
          isActive: true,
          businessHours: {
            'monday': {'open': '07:00', 'close': '19:00'},
            'tuesday': {'open': '07:00', 'close': '19:00'},
            'wednesday': {'open': '07:00', 'close': '19:00'},
            'thursday': {'open': '07:00', 'close': '19:00'},
            'friday': {'open': '07:00', 'close': '19:00'},
            'saturday': {'open': '08:00', 'close': '17:00'},
            'sunday': 'closed',
          },
          services: [
            'Brake Inspection',
            'Pad Replacement',
            'Rotor Service',
            'Brake Fluid Flush'
          ],
          createdAt: DateTime.now().subtract(const Duration(days: 200)),
          updatedAt: DateTime.now(),
        ),
      ];

  static User get sampleUser => User(
        id: 'user1',
        email: 'john.doe@example.com',
        firstName: 'John',
        lastName: 'Doe',
        phoneNumber: '+1234567890',
        profileImageUrl:
            'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=100',
        role: UserRole.customer,
        isVerified: true,
        isActive: true,
        createdAt: DateTime.now().subtract(const Duration(days: 365)),
        updatedAt: DateTime.now(),
      );

  static List<Order> get sampleOrders => [
        Order(
          id: 'order1',
          userId: 'user1',
          items: [
            OrderItem(
              productId: '1',
              productName: 'High-Performance Brake Pads',
              productImageUrl:
                  'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=100',
              price: 89.99,
              quantity: 1,
            ),
            OrderItem(
              productId: '2',
              productName: 'Synthetic Engine Oil - 5W-30',
              productImageUrl:
                  'https://images.unsplash.com/photo-1581092921461-eab62e97a780?w=100',
              price: 34.99,
              quantity: 2,
            ),
          ],
          subtotal: 159.97,
          tax: 12.80,
          shipping: 0, // Free shipping over $100
          total: 172.77,
          status: OrderStatus.delivered,
          shippingAddress: '123 Main Street, Downtown, CA 90210',
          billingAddress: '123 Main Street, Downtown, CA 90210',
          paymentMethod: 'Credit Card **** 1234',
          createdAt: DateTime.now().subtract(const Duration(days: 7)),
          updatedAt: DateTime.now(),
          estimatedDeliveryDate:
              DateTime.now().subtract(const Duration(days: 2)),
        ),
      ];
}
