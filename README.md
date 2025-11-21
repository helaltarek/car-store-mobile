# Car Store App - Mobile Application

تطبيق محمول شامل لمتجر السيارات والخدمات، مبني باستخدام Flutter مع Clean Architecture.

## 🚗 نظرة عامة

هذا التطبيق المحمول يوفر واجهة مستخدم متقدمة لإدارة متجر السيارات والخدمات، مع دعم كامل للمصادقة، إدارة المنتجات، سلة المشتريات، والمدفوعات.

## ✨ المميزات الرئيسية

### 🔐 المصادقة والأمان
- تسجيل الدخول والتسجيل
- إدارة الجلسات
- حماية المسارات
- دعم البصمة والـ Face ID

### 🏠 الصفحة الرئيسية
- عرض البانرات الإعلانية
- عرض الفئات الرئيسية
- المنتجات المميزة
- العروض الخاصة

### 📦 إدارة المنتجات
- عرض قائمة المنتجات
- تفاصيل المنتج الشاملة
- البحث المتقدم
- التصفية والترتيب
- المنتجات ذات الصلة

### 🛒 سلة المشتريات
- إضافة/حذف المنتجات
- تعديل الكميات
- حساب الإجمالي
- تطبيق العروض

### 🚙 إدارة المركبات
- إضافة مركبات جديدة
- عرض قائمة المركبات
- ربط المركبة بالحجوزات

### 📅 حجز الخدمات
- عرض الخدمات المتاحة
- اختيار الموعد المناسب
- تأكيد الحجز

### ❤️ المفضلة
- إضافة/إزالة المفضلة
- عرض قائمة المفضلة
- الوصول السريع

### 📊 الطلبات
- عرض تاريخ الطلبات
- تتبع حالة الطلب
- تفاصيل الطلب

### 🔔 الإشعارات
- إشعارات محلية
- إشعارات Firebase
- تخصيص الإعدادات

### ⚙️ الإعدادات
- تخصيص الثيم (فاتح/داكن)
- إعدادات الإشعارات
- إدارة الحساب

## 🛠️ التقنيات المستخدمة

- **Flutter 3.16+** - Framework للواجهة المحمولة
- **Dart 3.0+** - لغة البرمجة
- **Provider** - لإدارة الحالة
- **Clean Architecture** - هيكل المشروع
- **HTTP** - للتواصل مع API
- **Firebase** - للإشعارات
- **Stripe** - للمدفوعات
- **SharedPreferences** - لحفظ البيانات المحلية
- **SQLite** - قاعدة البيانات المحلية
- **Image Picker** - لاختيار الصور
- **Cached Network Image** - للتخزين المؤقت للصور

## 📋 متطلبات النظام

- Flutter 3.16.0+
- Dart 3.0.0+
- Android Studio / VS Code
- Android SDK 21+ (للأندرويد)
- Xcode 14.0+ (لـ iOS)
- Git

## 🚀 التثبيت والإعداد

### 1. استنساخ المستودع
```bash
git clone <repository-url>
cd filming
```

### 2. تثبيت التبعيات
```bash
flutter pub get
```

### 3. إعداد متغيرات البيئة
أنشئ ملف `lib/core/constants/app_config.dart` وأضف:
```dart
class AppConfig {
  static const String baseUrl = 'YOUR_API_BASE_URL';
  static const String stripePublishableKey = 'YOUR_STRIPE_PUBLISHABLE_KEY';
  static const String firebaseProjectId = 'YOUR_FIREBASE_PROJECT_ID';
  // باقي الإعدادات
}
```

### 4. إعداد Firebase (اختياري)
```bash
# للأندرويد
firebase init android

# للـ iOS
firebase init ios
```

### 5. تشغيل التطبيق
```bash
# للتأكد من صحة التبعيات
flutter doctor

# تشغيل التطبيق
flutter run

# أو لبناء APK
flutter build apk --release

# أو لبناء iOS
flutter build ios --release
```

## 📱 هيكل المشروع

```
filming/
├── lib/
│   ├── core/                    # الإعدادات والخدمات الأساسية
│   │   ├── constants/           # الثوابت والإعدادات
│   │   ├── errors/              # معالجة الأخطاء
│   │   ├── network/             # خدمات الشبكة
│   │   ├── services/            # الخدمات (API, Auth, etc.)
│   │   ├── theme/               # الثيمات والألوان
│   │   ├── utils/               # وظائف مساعدة
│   │   └── widgets/             # المكونات المشتركة
│   ├── features/                # مميزات التطبيق
│   │   ├── auth/                # المصادقة
│   │   ├── home/                # الصفحة الرئيسية
│   │   ├── product/             # إدارة المنتجات
│   │   ├── cart/                # سلة المشتريات
│   │   ├── order/               # إدارة الطلبات
│   │   ├── favorite/            # المفضلة
│   │   ├── vehicle/             # إدارة المركبات
│   │   ├── booking/             # حجز الخدمات
│   │   ├── banner/              # البانرات الإعلانية
│   │   ├── category/            # الفئات
│   │   ├── company/             # الشركات
│   │   ├── store/               # المتاجر
│   │   ├── service/             # الخدمات
│   │   ├── review/              # المراجعات
│   │   ├── payment/             # المدفوعات
│   │   ├── search/              # البحث
│   │   └── settings/            # الإعدادات
│   ├── injection/               # Dependency Injection
│   └── main.dart                # نقطة الدخول
├── android/                     # إعدادات Android
├── ios/                         # إعدادات iOS
├── web/                         # إعدادات Web
└── pubspec.yaml                 # تبعيات المشروع
```

## 🎨 الثيمات والألوان

### الثيم الفاتح
- **اللون الأساسي**: `#007AFF`
- **اللون الثانوي**: `#34C759`
- **لون الخط**: `#1C1C1E`
- **خلفية**: `#F2F2F7`

### الثيم الداكن
- **اللون الأساسي**: `#0A84FF`
- **اللون الثانوي**: `#30D158`
- **لون الخط**: `#FFFFFF`
- **خلفية**: `#000000`

## 🔌 API Integration

التطبيق متصل بـ Car Store API ويستخدم:

### Endpoints الرئيسية
```dart
// المصادقة
POST /api/register
POST /api/login
POST /api/logout

// المنتجات
GET /api/products
GET /api/products/{id}
GET /api/categories

// سلة المشتريات
GET /api/cart
POST /api/cart/add
PUT /api/cart/update/{id}
DELETE /api/cart/remove/{id}

 // الطلبات
GET /api/orders
POST /api/orders
```

### معالجة الأخطاء
التطبيق يحتوي على نظام شامل لمعالجة الأخطاء مع رسائل واضحة للمستخدم.

## 🧪 الاختبار

```bash
# تشغيل جميع الاختبارات
flutter test

# تشغيل الاختبارات مع coverage
flutter test --coverage

# تشغيل اختبار معين
flutter test test/features/auth/
```

## 📦 البناء والنشر

### Android
```bash
# بناء APK
flutter build apk --release

# بناء App Bundle
flutter build appbundle --release
```

### iOS
```bash
# بناء iOS
flutter build ios --release
```

## 🔧 التخصيص

### تغيير الثيم
عدّل ملف `lib/core/theme/light_theme.dart` و `dark_theme.dart`

### إضافة مميزات جديدة
1. أنشئ مجلد جديد في `lib/features/`
2. طبق Clean Architecture
3. أضف Provider في `lib/providers/`
4. أضف Routes في `lib/routes/`

## 📱 دعم المنصات

- **Android**: API Level 21+ (Android 5.0)
- **iOS**: iOS 11.0+
- **Web**: Chrome, Firefox, Safari (تجريبي)

## 🐛 المشاكل الشائعة

### مشكلة Build
```bash
# تنظيف المشروع
flutter clean
flutter pub get
flutter pub upgrade
```

### مشكلة Dependencies
```bash
# تحديث التبعيات
flutter pub upgrade
flutter pub outdated
```

## 📄 المساهمة

1. Fork المستودع
2. أنشئ branch جديد (`git checkout -b feature/amazing-feature`)
3. Commit التغييرات (`git commit -m 'Add some amazing feature'`)
4. Push للـ branch (`git push origin feature/amazing-feature`)
5. افتح Pull Request

## 📞 الدعم

للحصول على الدعم أو الإبلاغ عن المشاكل:
- افتح issue في GitHub
- راجع التوثيق في الملفات

## 📄 الترخيص

هذا المشروع مرخص تحت رخصة MIT.

## 👥 الفريق

- **المطور الرئيسي** - [اسمك هنا]

## 🔗 روابط ذات صلة

- [Car Store Backend API](<repository-url-carstore>)
- [Flutter Documentation](https://docs.flutter.dev/)
- [Clean Architecture in Flutter](https://resocoder.com/2019/08/27/flutter-clean-architecture-part-1-explanatory/)

---

**ملاحظة**: هذا التطبيق مطور كجزء من نظام متكامل للسيارات والخدمات. للحصول على API المرتبط، راجع مستودع `car-store-backend`.
