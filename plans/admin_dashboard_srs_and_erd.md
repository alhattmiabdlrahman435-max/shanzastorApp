# وثيقة تحليل المتطلبات (SRS) وتصميم قاعدة البيانات (ERD) — لوحة تحكم متجر SHANZA (TStore)

> **الغرض من الوثيقة:** مرجع هندسي متكامل ومفصل موجّه لوكيل التطوير (AI Coding Agent) أو فريق الهندسة لبناء **لوحة التحكم الإدارية (Admin Dashboard)** وتحديث **قاعدة بيانات Supabase** بما يتكامل مع تطبيق الموبايل الحالي (**SHANZA / TStore**) دون كسر وظائفه القائمة.

---

## 1. الملخص التنفيذي وتحليل المشروع الحالي

### 1.1 هوية المشروع والبنية التقنية الحالية
| البند | التفاصيل المستخلصة من الكود المصدري |
| :--- | :--- |
| **اسم التطبيق** | **SHANZA** (اسم الحزمة البرمجية في `pubspec.yaml`: `t_store`، الوصف: `SHOP EVERYTHING, ANYWHERE`، الإصدار: `1.0.0+1`) |
| **السوق المستهدف واللغة** | السوق اليمني — اللغة الافتراضية العربية (`ar` / RTL) مع دعم الإنجليزية (`en`)، العملة الافتراضية: الريال اليمني (`ر.ي` / `YER`) عبر `TFormatter` |
| **إطار تطبيق العملاء** | Flutter (Dart SDK `^3.10.0`)، معمارية Clean Architecture (`data` / `domain` / `presentation`) + `flutter_bloc` (Cubits) + `get_it` (`sl`) + `dartz` (`Either<String, T>`) |
| **الواجهة الخلفية (Backend)** | **Supabase** (`supabase_flutter: ^2.8.3`) — PostgreSQL + Supabase Auth + Supabase Storage + Supabase Realtime |
| **الميزات المنجزة في التطبيق** | المصادقة (جوال/بريد/كلمة مرور/OAuth + وضع الضيف)، الرئيسية + العروض + العلامات التجارية + التصنيفات، البحث والفلترة المتقدمة، تفاصيل المنتج والمواصفات (`attributes`)، الطلب السريع عبر واتساب (`WhatsAppExpressCard`)، السلة (متزامنة مع ضيف محلي عبر `GuestCartLocalDataSource`)، المفضلة، العناوين اليمنية (21 محافظة ومديرياتها + GPS)، إتمام الطلب مع وسائل الدفع اليمنية، تتبع الطلبات وإلغاؤها وإعادة طلبها، التقييمات والمراجعات، الدردشة الفورية (`chat_messages`)، الإشعارات الفورية (`notifications`)، الروابط العميقة (`DeepLinkService`). |

### 1.2 التدقيق الفني: الفجوات الحرجة بين الكود الحالي ومتطلبات لوحة التحكم
أظهر الفحص المباشر لملفات التطبيق وملف `supabase_schema.sql` الفجوات التالية التي **يجب معالجتها** في قاعدة البيانات ولوحة التحكم:

1. **غياب نظام الأدوار والصلاحيات (RBAC) وسياسات RLS الإدارية:**
   - جدول `profiles` لا يحتوي على عمود `role` أو `is_blocked`، ولا توجد سياسات RLS تمنح المدير أو موظفي الدعم/المستودعات صلاحية قراءة أو تعديل `products`, `categories`, `brands`, `banners`, `coupons`, `orders`, `order_items`, `profiles`, `reviews`, `notifications`, `chat_messages`.
2. **خلل في بنية المحادثة الفورية (`ChatRepositoryImpl` & `ChatView`):**
   - التطبيق يعتمد على `defaultSupportUserId = '00000000-0000-0000-0000-000000000001'` أو يبحث في `profiles` عن أول صف لا يساوي المستخدم الحالي (`neq('id', _userId).limit(1)`). وبسبب RLS على `profiles` (`auth.uid() = id`)، لا يعثر التطبيق على أي حساب دعم، وإذا فُتحت القراءة فسيختار مستخدماً عشوائياً!
   - **الحل المطلوب:** إنشاء كيان للمحادثات/تذاكر الدعم (`support_conversations`) وتخصيص حسابات طاقم الدعم (`role IN ('super_admin', 'support_agent', ...)`) أو ربط الرسائل بـ `conversation_id` مع الإبقاء على `sender_id` و`receiver_id` للتوافق العكسي.
3. **ربط المفاتيح الأجنبية بـ `auth.users` بدلاً من `public.profiles`:**
   - الجداول (`orders`, `addresses`, `reviews`, `chat_messages`, `notifications`, `wishlist`, `cart_items`) تربط `user_id` (أو `sender_id`/`receiver_id`) بـ `auth.users(id)`. هذا يمنع **PostgREST** من تنفيذ استعلامات الربط المباشر مثل `.select('*, profiles(full_name, avatar_url)')` أو `.select('*, sender:profiles!sender_id(...)')` المستخدمة فعلياً في `ReviewRepositoryImpl` و`ChatRepositoryImpl` والمطلوبة بكثافة في لوحة التحكم!
   - **الحل المطلوب:** ربط المفاتيح الأجنبية بـ `public.profiles(id)` (بما أن `profiles.id` مرتبط 1:1 بـ `auth.users(id)` عبر Trigger تلقائي).
4. **ثغرات إتمام الطلب (`CheckoutView` & `OrderRepositoryImpl`):**
   - حقل `couponCode` يُرسل كنص حر دون تحقق فعلي من جدول `coupons`، وقيمة `discount` و`shippingCost` مُثبتة حالياً على `0` في `CheckoutView`.
   - `coupons.used_count` لا يزداد عند الطلب، ولا يوجد جدول لتتبع استخدام الكوبون لكل عميل (`coupon_usages`).
   - إشعارات الحوالات المالية (رقم المرجع وصورة الإيصال `_receiptImage`) تُجمع كنص اسم الملف داخل `orders.notes` فقط ولا تُرفع إلى Storage ولا تُحفظ في حقول مخصصة (`payment_reference`, `payment_receipt_url`).
   - `OrderRepositoryImpl.createOrder` لا يخصم الكمية من `products.stock`، ولا يوجد سجل تتبع لتغيرات حالة الطلب (`order_status_history`) أو حركات المخزون (`inventory_movements`).
   - الحقل `order_number` مُعرّف في `SupabaseTables` (`lib/core/supabase/supabase_tables.dart`) غير موجود في جدول `orders` حالياً (التطبيق يقتطع أول 8 أحرف من UUID).
5. **ميزات معلنة في الكود وغير مكتملة في قاعدة البيانات:**
   - `SupabaseTables.productVariations = 'product_variations'` معرف في الثوابت ولكن الجدول غير موجود في `supabase_schema.sql` (حالياً توجد `attributes` كـ `JSONB` فقط دون مخزون/سعر/SKU مستقل لكل متغير).
   - `storeReply` ("رد المتجر") موجود في ملف الترجمة `app_ar.arb`، لكن جدول `reviews` يفتقر لأعمدة رد المتجر والموافقة/الإخفاء (`admin_reply`, `replied_at`, `replied_by`, `is_approved`).
   - `FlashSaleSection` يستخدم عداداً تنازلياً ثابتاً محلياً (`14h 32m 45s`)، ويحتاج جدولاً لإدارة الحملات الزمنية (`flash_sales` + `flash_sale_items`).
   - بيانات حسابات الدفع اليمنية (`kuraimiAccountInfo`, `oneCashAccountInfo`, `mfloosAccountInfo`, `exchangeTransferInfo`) ورقم واتساب (`967733271647`) والمحافظات الـ 21 (`YemenLocations`) مُثبتة في الكود (`Hardcoded`) وتحتاج جداول إعدادات ومناطق شحن ديناميكية (`payment_accounts`, `shipping_zones`, `store_settings`).
   - `StoreView._localizeCategoryName` يترجم أسماء التصنيفات الإنجليزية يدوياً في الكود؛ يجب دعم `name_ar` و`name_en` (أو حقول متعددة اللغات) في `categories`, `brands`, `products`, `banners`.
   - `cart_items` يفرض قيد `UNIQUE(user_id, product_id)`، ما يمنع إضافة نفس المنتج بمقاسين أو لونين مختلفين في السلة؛ يجب تعديله لاحقاً ليأخذ بالاعتبار `variation_id` أو `attributes_hash`.
   - **تضارب أسماء Storage Buckets:** `SupabaseConfig` يعرّف (`product-images`, `category-images`, `brand-logos`, `banner-images`, `avatars`, `review-images`) بينما `supabase_migration_plan.md` يذكر (`avatars`, `products`, `reviews`, `chat`). يجب توحيدها واعتماد أسماء واضحة في الوثيقة.

---

## 2. نطاق النظام والأدوار (System Scope & RBAC Matrix)

### 2.1 المستخدمون المستهدفون للوحة التحكم (Admin Actors)
| الدور (Role Key) | المسمى العربي | نطاق المسؤوليات |
| :--- | :--- | :--- |
| `super_admin` | مدير النظام العام | صلاحية كاملة: إدارة الطاقم والأدوار، الإعدادات العامة، الحسابات المالية، سجل التدقيق، وجميع العمليات التشغيلية |
| `store_manager` | مدير المتجر | إدارة الكتالوج (المنتجات، التصنيفات، الماركات)، التسويق (البانرات، الكوبونات، العروض)، الطلبات، التقارير، العملاء |
| `order_operator` | منسق الطلبات والمدفوعات | مراجعة الطلبات، التحقق من إيصالات الحوالات اليمنية، تحديث حالات الشحن والتوصيل، تعيين المناديب، تعديل رسوم الشحن |
| `warehouse_staff` | أمين المستودع والمخزون | تحديث المخزون، تسجيل حركات الجرد (`inventory_movements`)، تجهيز الشحنات (`confirmed` → `processing` → `shipped`) |
| `support_agent` | موظف خدمة العملاء | الرد على المحادثات الفورية، الرد على التقييمات، متابعة استفسارات الطلبات، إرسال إشعارات فردية للعملاء |
| `customer` | عميل المتجر (تطبيق الموبايل) | التصفح، الشراء، إدارة حسابه وعناوينه وطلباته — **ممنوع من دخول لوحة التحكم** |

### 2.2 مصفوفة الصلاحيات التفصيلية (RBAC Permissions Matrix)
> الرموز: **C**=إنشاء، **R**=قراءة، **U**=تعديل، **D**=حذف/أرشفة، **V**=تحقق واعتماد

| الوحدة / الجدول | `super_admin` | `store_manager` | `order_operator` | `warehouse_staff` | `support_agent` |
| :--- | :---: | :---: | :---: | :---: | :---: |
| التحليلات والمؤشرات (KPIs) | R (شامل + أرباح) | R (مبيعات + كتالوج) | R (طلبات فقط) | R (مخزون فقط) | R (دعم فقط) |
| الطاقم والأدوار (`profiles.role`) | C / R / U / D | R | — | — | — |
| التصنيفات والماركات | C / R / U / D | C / R / U / D | R | R | R |
| المنتجات والمتغيرات | C / R / U / D | C / R / U / D | R | R / U (المخزون فقط) | R |
| حركات المخزون (`inventory_movements`) | C / R | C / R | R | C / R | — |
| الطلبات وتاريخ الحالات | C / R / U / D | C / R / U | R / U (حالة/شحن) | R / U (تجهيز/شحن) | R / U (ملاحظات) |
| التحقق من الحوالات (`payment_status`) | R / V | R / V | R / V | — | R |
| البانرات والكوبونات والعروض | C / R / U / D | C / R / U / D | R | — | R |
| العملاء (`profiles` where customer) | R / U (حظر) | R / U (حظر) | R | — | R |
| التقييمات (`reviews`) | R / U (رد/إخفاء) / D | R / U (رد/إخفاء) / D | R | — | R / U (رد فقط) |
| الدردشة (`chat_messages` / تذاكر) | C / R / U | C / R / U | R | — | C / R / U |
| الإشعارات والحملات | C / R / D | C / R | C (مرتبط بطلب) | — | C (فردي) / R |
| مناطق الشحن وحسابات الدفع والإعدادات | C / R / U / D | R / U | R | — | R |
| سجل التدقيق (`admin_audit_logs`) | R | R (نطاقه) | — | — | — |

---

## 3. المتطلبات الوظيفية التفصيلية (Functional Requirements)

### 3.1 المصادقة والأمان وإدارة الطاقم (`FR-AUTH`)
- **FR-AUTH-01 (تسجيل دخول لوحة التحكم):** يدخل الموظف عبر البريد الإلكتروني وكلمة المرور (Supabase Auth). بعد التحقق من الجلسة، يتحقق النظام من أن `profiles.role != 'customer'` وأن `profiles.is_blocked = false`. إذا كان المستخدم عميلاً أو محظوراً، يتم رفض الدخول وتسجيل خروجه فوراً مع رسالة واضحة.
- **FR-AUTH-02 (دعم الجلسة والصلاحيات في الواجهة والخلفية):** تُطبق الصلاحيات على مستوى **PostgreSQL RLS** و**Edge Functions** أولاً، وعلى مستوى **واجهة لوحة التحكم** (إخفاء القوائم والأزرار غير المصرح بها) ثانياً.
- **FR-AUTH-03 (إدارة حسابات الطاقم):** يمتلك `super_admin` شاشة لإضافة موظف جديد (عبر Edge Function تستخدم `service_role` لإنشاء حساب في `auth.users` وتعيين دوره في `profiles`)، تعديل دوره الوظيفي، أو تعطيله/تفعيله (`is_blocked`) مع تسجيل الحدث في `admin_audit_logs`.
- **FR-AUTH-04 (الملف الشخصي للموظف):** يمكن للموظف تعديل اسمه وصورته وكلمة مروره الشخصية.

### 3.2 لوحة المؤشرات والتحليلات (`FR-DASH`)
- **FR-DASH-01 (بطاقات KPIs الفورية):**
  - إجمالي المبيعات (الإيرادات للطلبات المدفوعة أو المكتملة `delivered` / `confirmed` باستثناء `cancelled` و`refunded`) خلال الفترة المختارة (اليوم / 7 أيام / 30 يوماً / نطاق مخصص).
  - صافي الربح التقديري (بناءً على `order_items.price - products.cost_price`).
  - عدد الطلبات الجديدة (`pending`) والطلبات بانتظار تأكيد الحوالة (`payment_status = 'awaiting_verification'`).
  - عدد العملاء الجدد المسجلين، ومتوسط قيمة الطلب (`AOV`).
- **FR-DASH-02 (رسوم بيانية وتقارير):**
  - مخطط المبيعات والطلبات اليومي/الشهري.
  - توزيع الطلبات حسب الحالة (دائري/أعمدة) وتوزيعها حسب المحافظات اليمنية (`shipping_address->>'city'`) ووسائل الدفع.
  - قائمة المنتجات الأكثر مبيعاً، وتنبيهات **نفاذ أو انخفاض المخزون** (`stock <= low_stock_threshold`).
  - تنبيهات حية (Realtime Badge) للرسائل غير المقروءة والطلبات الجديدة.

### 3.3 إدارة الكتالوج والمخزون (`FR-CAT`)
- **FR-CAT-01 (إدارة التصنيفات - `categories`):**
  - عرض شجري (تصنيفات رئيسية `parent_id IS NULL` وتصنيفات فرعية `parent_id IS NOT NULL`).
  - إضافة/تعديل/حذف ناعم أو تعطيل (`is_active`)، رفع الصورة إلى Bucket `category-images`، تحديد ترتيب العرض (`sort_order`)، إدخال `name_ar` و`name_en` (مع إبقاء `name` متزامناً مع العربي/الافتراضي لتوافق الموبايل).
- **FR-CAT-02 (إدارة العلامات التجارية - `brands`):**
  - CRUD كامل، رفع الشعار إلى `brand-logos`، تحديد `is_featured` و`is_active`، عرض عدد المنتجات المرتبطة بكل علامة.
- **FR-CAT-03 (إدارة المنتجات - `products`):**
  - بحث بالاسم/SKU، فلترة بالتصنيف، العلامة، الحالة (`is_active`, `is_featured`, نفد المخزون، منخفض المخزون، مخفّض `sale_price IS NOT NULL`).
  - نموذج إنشاء/تعديل منتج يدعم: `name` / `name_ar` / `name_en`، `description` / `description_ar` / `description_en`، `sku`، `price`، `sale_price` (مع التحقق `sale_price < price`)، `cost_price`، `stock`، `low_stock_threshold`، التصنيف، العلامة، `is_featured`، `is_active`.
  - رفع وإعادة ترتيب وحذف متعدد لصور المنتج عبر Supabase Storage (`product-images`) وتعيين الصورة المصغرة (`thumbnail`) ومصفوفة (`images TEXT[]`).
  - محرر ديناميكي للسمات (`attributes JSONB`) متوافق مع التطبيق (مثل `Color`: قائمة ألوان، `Size`: قائمة مقاسات أو أي سمة مخصصة).
- **FR-CAT-04 (إدارة متغيرات المنتج - `product_variations`):**
  - إمكانية تفعيل `has_variations = true` لتعريف توليفات محددة (مثلاً: أسود + XL) بسعر مستقل ومخزون مستقل وSKU مستقل وصورة خاصة، مع مزامنة إجمالي المخزون وأقل سعر تلقائياً على مستوى المنتج الأب لضمان عمل واجهات التطبيق بسلاسة.
- **FR-CAT-05 (دفتر حركة المخزون - `inventory_movements`):**
  - تعديل يدوي للمخزون من لوحة التحكم يتطلب تحديد السبب (`restock`, `manual_adjustment`, `damaged`) وملاحظة، ويسجل الحركة في `inventory_movements` مع `balance_after`.
  - عرض سجل الحركات التاريخي لأي منتج (توريد، خصم طلب، استرجاع عند إلغاء).

### 3.4 إدارة الطلبات وسير العمل (`FR-ORD`)
- **FR-ORD-01 (جدول الطلبات والفلاتر):**
  - عرض الطلبات برقم الطلب المقروء (`order_number` مثل `SHZ-20261125-0042` مع دعم البحث بـ UUID المختصر `#XXXXXXXX` المستخدم في التطبيق).
  - فلترة حسب: `status`, `payment_status`, `payment_method`, المحافظة (`city`), مصدر الطلب (`source`: `app`/`whatsapp`/`admin_manual`), نطاق التاريخ، أو البحث باسم/هاتف العميل.
  - الاستماع الفوري (`Supabase Realtime`) لوصول طلبات جديدة مع تنبيه صوتي/بصري في لوحة التحكم.
- **FR-ORD-02 (تفاصيل الطلب الكاملة):**
  - بيانات العميل، لقطة عنوان التوصيل (`shipping_address`: الاسم، الجوال، المحافظة، المديرية، الشارع، أقرب معلم)، عناصر الطلب (`order_items`) ومواصفاتها المختارة (`selected_attributes`)، المجموع الفرعي، الشحن، الخصم، الكوبون، الإجمالي، طريقة الدفع، مرجع الحوالة وصورة الإيصال، الملاحظات، والخط الزمني للحالات (`order_status_history`).
- **FR-ORD-03 (آلة حالات الطلب - Order Status State Machine):**
  يجب أن يلتزم انتقال الحالات بالقواعد التالية (عبر Database RPC ذرية `update_order_status`):
  - `pending` → `confirmed` أو `cancelled`
  - `confirmed` → `processing` أو `cancelled`
  - `processing` → `shipped` أو `cancelled`
  - `shipped` → `delivered` أو `refunded`
  - `delivered` → `refunded` (ضمن فترة الاسترجاع)
  - `cancelled` و`refunded`: حالات نهائية.
  - **أتمتة مرتبطة بالحالة:**
    - عند تأكيد الطلب أو إنشائه (بحسب سياسة الخصم المعتمدة في RPC): خصم `stock` في `products`/`product_variations` وتوثيقه في `inventory_movements`.
    - عند التحول إلى `cancelled` أو `refunded`: إرجاع المخزون تلقائياً وتوثيقه في `inventory_movements`.
    - عند أي تغيير حالة: إدراج سجل في `order_status_history` + إرسال إشعار تلقائي للعميل في جدول `notifications` بنوع `'order'`.
- **FR-ORD-04 (تعيين التوصيل والطباعة):**
  - إدخال اسم وهاتف المندوب أو شركة الشحن ورقم التتبع (`assigned_driver_name`, `assigned_driver_phone`, `tracking_number`).
  - طباعة/تصدير فاتورة الطلب (PDF/Print View) متوافقة مع RTL بالريال اليمني وتتضمن كود الطلب وبيانات العميل.
- **FR-ORD-05 (إنشاء طلب يدوي / تحويل طلبات واتساب):**
  - لأن التطبيق يوفّر زر **طلب سريع عبر واتساب** (`WhatsAppExpressCard`)، يحتاج فريق المبيعات لإنشاء طلب يدوياً من لوحة التحكم (`source = 'whatsapp'` أو `'admin_manual'`) باختيار عميل (أو إدخال عميل ضيف/جديد)، عنوان، منتجات، طريقة دفع، ورسوم شحن.

### 3.5 إدارة المدفوعات والحوالات اليمنية (`FR-PAY`)
- **FR-PAY-01 (مراجعة واعتماد الحوالات):**
  - عرض قائمة الطلبات غير النقدية (`payment_method != 'cash'`) التي حالتها `pending` أو `awaiting_verification`.
  - معاينة `payment_reference` وصورة إشعار التحويل (`payment_receipt_url` من Bucket `payment-receipts`) مع أزرار: **تأكيد الدفع** (`paid`)، **رفض/طلب إعادة إرسال** (`failed` مع سبب الرفض وإشعار تلقائي للعميل)، أو **استرداد** (`refunded`) عند الإلغاء.
- **FR-PAY-02 (إدارة حسابات ووسائل الدفع - `payment_accounts`):**
  - عرض وتعديل وسائل الدفع المعتمدة في التطبيق: `cash` (عند الاستلام)، `kuraimi` (بنك الكريمي)، `one_cash`، `mfloos`، `floosak`، `jaib`، `jawali`، `exchange_transfer` (النجم/الامتياز/الحزمي)، والبطاقات لاحقاً.
  - تعديل اسم الحساب، رقم الحساب/المحفظة، تعليمات التحويل، وتفعيل/تعطيل أي وسيلة دفع.

### 3.6 إدارة الشحن والمناطق اليمنية (`FR-SHIP`)
- **FR-SHIP-01 (إدارة المحافظات والمديريات ورسوم التوصيل - `shipping_zones`):**
  - استيراد وتنظيم المحافظات اليمنية الـ 21 ومديرياتها (المتطابقة مع `YemenLocations`).
  - تحديد `shipping_fee` بالريال اليمني لكل محافظة أو مديرية، والحد الأدنى للشحن المجاني (`free_shipping_threshold`)، ومدة التوصيل المتوقعة (`estimated_days_min` – `estimated_days_max`)، وحالة التغطية (`is_active`).

### 3.7 التسويق والبانرات والكوبونات والعروض (`FR-MKT`)
- **FR-MKT-01 (إدارة البانرات الترويجية - `banners`):**
  - CRUD للبانرات، رفع الصورة إلى `banner-images`، تحديد `title` و`subtitle`، نوع الإجراء (`action_type`: `product`, `category`, `brand`, `url`, `none`) والهدف (`action_url` مثل `/product/{uuid}` أو `/category/{uuid}` المتوافق مع `DeepLinkService`)، الترتيب `sort_order`، وجدولة الظهور (`start_date`, `end_date`) و`is_active`.
- **FR-MKT-02 (إدارة كوبونات الخصم - `coupons` & `coupon_usages`):**
  - CRUD للكوبونات: الكود (`UPPERCASE UNIQUE`)، الوصف، النوع (`percentage` أو `fixed`)، قيمة الخصم، الحد الأدنى للطلب (`min_order_amount`)، سقف الخصم للنسبة (`max_discount`)، الحد الأقصى للاستخدام الكلي (`usage_limit`)، الحد لكل عميل (`per_user_limit`)، تاريخ البدء والانتهاء (`starts_at`, `expires_at`)، والحالة `is_active`.
  - عرض سجل استخدامات كل كوبون (`coupon_usages`) وإجمالي المبيعات المحققة عبره.
- **FR-MKT-03 (إدارة العروض الحصرية / Flash Sales - `flash_sales` & `flash_sale_items`):**
  - إنشاء حملة عرض خاطف بعنوان وفترة زمنية محددة (`starts_at`, `ends_at`) وربط منتجات بها بسعر العرض الخاص (`flash_price`) وكمية مخصصة للعرض (`stock_limit`)، ليقرأ التطبيق العداد الزمني الحقيقي والمنتجات من القاعدة.

### 3.8 إدارة العملاء (`FR-CUST`)
- **FR-CUST-01 (دليل العملاء وملف العميل الشامل):**
  - البحث بالاسم، رقم الجوال (`phone`)، البريد الإلكتروني (`email`)، أو UUID.
  - عرض إجمالي طلبات العميل، إجمالي إنفاقه (LTV)، عناوينه المحفوظة (`addresses`)، تقييماته، ومحادثاته.
- **FR-CUST-02 (تقييد/حظر الحساب):**
  - إمكانية حظر حساب عميل مسيء (`is_blocked = true` مع `blocked_reason`) لمنعه من إتمام طلبات أو إرسال رسائل/تقييمات، أو فك الحظر عنه.

### 3.9 إدارة التقييمات والمراجعات (`FR-REV`)
- **FR-REV-01 (مراقبة التقييمات والرد الرسمي):**
  - عرض جميع التقييمات مع فلترة بالمنتج، التقييم (1–5 نجوم)، شارة الشراء الموثق (`is_verified_purchase`)، أو التقييمات بدون رد.
  - كتابة/تعديل **رد المتجر الرسمي** (`admin_reply`) الذي يظهر في بطاقة التقييم بالتطبيق (تحت مفتاح `storeReply`).
  - إخفاء/إظهار تقييم مخالف (`is_hidden`) أو حذفه (مع إعادة احتساب `products.rating` و`reviews_count` تلقائياً عبر الـ Trigger الموجود).

### 3.10 الدعم الفني والمحادثة الفورية (`FR-CHAT`)
- **FR-CHAT-01 (صندوق الوارد المباشر - Realtime Support Inbox):**
  - عرض قائمة المحادثات (`support_conversations`) مرتبة بآخر رسالة، مع عداد الرسائل غير المقروءة (`unread_admin_count`)، وحالة المحادثة (`open`, `pending`, `resolved`, `closed`)، والموظف المعين (`assigned_admin_id`).
  - نافذة محادثة فورية عبر Supabase Realtime لإرسال رسائل نصية أو صور أو ربطها برقم طلب (`order_id`)، وتحديث `is_read = true` عند الفتح، وإرسال إشعار للعميل (`type = 'chat'`) عند الرد إذا لم يكن متصلاً.
  - ردود سريعة جاهزة (Canned Responses) لتسريع خدمة العملاء (مثل سياسة الشحن للمحافظات، حسابات التحويل، سياسة الاسترجاع خلال 3 أيام).

### 3.11 إدارة الإشعارات والحملات (`FR-NOTIF`)
- **FR-NOTIF-01 (حملات الإشعارات والإشعارات الفردية - `notification_campaigns` & `notifications`):**
  - إرسال إشعار لعميل محدد، أو لمجموعة عملاء (مثلاً عملاء محافظة معينة)، أو لجميع العملاء النشطين عبر Edge Function / RPC تُدرج صفوفاً في `notifications` وتوثق الحملة في `notification_campaigns`.
  - دعم نوع الإشعار (`order`, `promotion`, `system`, `chat`) وبيانات التوجيه العميق `data` (`{"action_type": "product|order|category", "action_id": "..."}`).

### 3.12 إعدادات المتجر وسجل التدقيق (`FR-SET`)
- **FR-SET-01 (إعدادات المتجر - `store_settings`):**
  - إدارة اسم المتجر، أرقام التواصل وواتساب خدمة العملاء (`defaultSupportPhone`)، العملة الافتراضية، سياسة الخصوصية والشروط والأحكام، وضع الصيانة (`maintenance_mode`)، وروابط المتجر.
- **FR-SET-02 (سجل التدقيق - `admin_audit_logs`):**
  - عرض قابل للبحث والفلترة لكل العمليات الإدارية الحساسة (من قام بالتغيير، ماذا تغيّر، القيمة قبل وبعد بصيغة JSON، والتوقيت).

---

## 4. المتطلبات غير الوظيفية (Non-Functional Requirements)

1. **الأمان وعزل الصلاحيات (Security):**
   - تفعيل **RLS** على **جميع** الجداول بدون استثناء.
   - **منع استخدام `SUPABASE_SERVICE_ROLE_KEY` في كود الواجهة الأمامية (Frontend/Browser)** تماماً؛ أي عملية إدارية تتطلب امتيازات أعلى من RLS (مثل إنشاء موظف في `auth.users` أو بث إشعارات جماعية ضخمة) تتم حصراً عبر **Supabase Edge Functions** أو **Server-side API** تتحقق من `JWT` ودور الموظف.
   - حماية Storage Buckets الخاصة مثل `payment-receipts` بحيث يراها العميل صاحب الطلب وطاقم الإدارة فقط (`Signed URLs`).
2. **الاتساق وسلامة البيانات (Data Integrity):**
   - تنفيذ إنشاء الطلب وخصم المخزون وحساب الكوبون داخل دالة PostgreSQL ذرية (**Transaction / RPC**) لمنع البيع على المكشوف (Race Condition / Overselling).
   - الحفاظ على لقطات تاريخية غير متأثرة بالتعديل المستقبلي: `orders.shipping_address` و`order_items.product_name` / `price`.
3. **الأداء وقابلية التوسع (Performance):**
   - الترقيم (Pagination) في جميع الجداول (20–50 صفاً في الصفحة) باستخدام فهارس PostgreSQL على أعمدة البحث والفرز والربط.
   - استخدام `Supabase Realtime` انتقائياً على جدول `orders`, `chat_messages`, و`support_conversations` لتحديث لوحة العمل لحظياً دون إرهاق الشبكة.
4. **تجربة المستخدم واللغة (UX & Localization):**
   - واجهة RTL عربية أساسية احترافية مع دعم التبديل للإنجليزية، وتنسيق موحد للأرقام والتواريخ والعملة (`ر.ي`).
   - توافق كامل مع أحجام الشاشات (Desktop & Tablet Responsive Sidebar).

---

## 5. تصميم قاعدة البيانات ومخطط العلاقات (ERD & Data Dictionary)

### 5.1 المخطط الكياني العلائقي الشامل (Target ERD)

> المخطط التالي يجمع الجداول الـ 14 الحالية (بعد إصلاح العلاقات وإضافة الأعمدة اللازمة) + الجداول الـ 9 الجديدة المطلوبة للوحة التحكم والتشغيل الكامل.

```mermaid
erDiagram
    PROFILES {
        uuid id PK "FK -> auth.users.id"
        text email UK
        text phone UK
        text full_name
        text avatar_url
        text role "customer|super_admin|store_manager|order_operator|warehouse_staff|support_agent"
        boolean is_blocked
        text blocked_reason
        timestamptz last_seen_at
        timestamptz created_at
        timestamptz updated_at
    }

    ADDRESSES {
        uuid id PK
        uuid user_id FK "-> profiles.id"
        text full_name
        text phone
        text address_line1 "Street/Neighborhood"
        text address_line2 "Nearest landmark"
        text city "Yemen Governorate"
        text state "District"
        text postal_code
        text country
        boolean is_default
        timestamptz created_at
        timestamptz updated_at
    }

    CATEGORIES {
        uuid id PK
        text name
        text name_ar
        text name_en
        text slug UK
        text description
        text image_url
        uuid parent_id FK "-> categories.id"
        int sort_order
        boolean is_active
        timestamptz created_at
        timestamptz updated_at
    }

    BRANDS {
        uuid id PK
        text name
        text name_ar
        text name_en
        text slug UK
        text description
        text logo_url
        boolean is_featured
        boolean is_active
        timestamptz created_at
        timestamptz updated_at
    }

    PRODUCTS {
        uuid id PK
        text sku UK
        text name
        text name_ar
        text name_en
        text description
        decimal price
        decimal sale_price
        decimal cost_price
        uuid category_id FK "-> categories.id"
        uuid brand_id FK "-> brands.id"
        int stock
        int low_stock_threshold
        boolean has_variations
        text thumbnail
        text_array images
        decimal rating
        int reviews_count
        boolean is_featured
        boolean is_active
        jsonb attributes
        timestamptz created_at
        timestamptz updated_at
    }

    PRODUCT_VARIATIONS {
        uuid id PK
        uuid product_id FK "-> products.id"
        text sku UK
        jsonb attributes "e.g. Color + Size"
        decimal price
        decimal sale_price
        int stock
        text image_url
        boolean is_active
        timestamptz created_at
        timestamptz updated_at
    }

    INVENTORY_MOVEMENTS {
        uuid id PK
        uuid product_id FK "-> products.id"
        uuid variation_id FK "-> product_variations.id"
        uuid order_id FK "-> orders.id"
        int change_qty
        int balance_after
        text reason "order_placed|order_cancelled|restock|manual_adjustment|return"
        text notes
        uuid created_by FK "-> profiles.id"
        timestamptz created_at
    }

    WISHLIST {
        uuid id PK
        uuid user_id FK "-> profiles.id"
        uuid product_id FK "-> products.id"
        timestamptz created_at
    }

    CART_ITEMS {
        uuid id PK
        uuid user_id FK "-> profiles.id"
        uuid product_id FK "-> products.id"
        uuid variation_id FK "-> product_variations.id"
        int quantity
        jsonb selected_attributes
        timestamptz created_at
        timestamptz updated_at
    }

    SHIPPING_ZONES {
        uuid id PK
        text governorate
        text district
        decimal shipping_fee
        decimal free_shipping_threshold
        int estimated_days_min
        int estimated_days_max
        boolean is_active
        timestamptz created_at
        timestamptz updated_at
    }

    PAYMENT_ACCOUNTS {
        uuid id PK
        text method_code UK "cash|kuraimi|one_cash|mfloos|floosak|jaib|jawali|exchange_transfer"
        text name_ar
        text name_en
        text account_name
        text account_number
        text instructions_ar
        text instructions_en
        boolean requires_receipt
        int sort_order
        boolean is_active
        timestamptz updated_at
    }

    COUPONS {
        uuid id PK
        text code UK
        text description
        text discount_type "percentage|fixed"
        decimal discount_value
        decimal min_order_amount
        decimal max_discount
        int usage_limit
        int per_user_limit
        int used_count
        boolean is_active
        timestamptz starts_at
        timestamptz expires_at
        timestamptz created_at
        timestamptz updated_at
    }

    COUPON_USAGES {
        uuid id PK
        uuid coupon_id FK "-> coupons.id"
        uuid user_id FK "-> profiles.id"
        uuid order_id FK "-> orders.id"
        decimal discount_applied
        timestamptz used_at
    }

    ORDERS {
        uuid id PK
        text order_number UK
        uuid user_id FK "-> profiles.id"
        uuid address_id FK "-> addresses.id"
        uuid coupon_id FK "-> coupons.id"
        uuid shipping_zone_id FK "-> shipping_zones.id"
        text status "pending|confirmed|processing|shipped|delivered|cancelled|refunded"
        decimal subtotal
        decimal shipping_cost
        decimal discount
        decimal total
        text coupon_code
        text payment_method
        text payment_status "pending|awaiting_verification|paid|failed|refunded"
        text payment_reference
        text payment_receipt_url
        timestamptz payment_verified_at
        uuid payment_verified_by FK "-> profiles.id"
        text source "app|whatsapp|admin_manual"
        text assigned_driver_name
        text assigned_driver_phone
        text tracking_number
        text notes
        text admin_notes
        jsonb shipping_address
        timestamptz created_at
        timestamptz updated_at
    }

    ORDER_ITEMS {
        uuid id PK
        uuid order_id FK "-> orders.id"
        uuid product_id FK "-> products.id"
        uuid variation_id FK "-> product_variations.id"
        text product_name
        text product_image
        decimal price
        int quantity
        jsonb selected_attributes
        timestamptz created_at
    }

    ORDER_STATUS_HISTORY {
        uuid id PK
        uuid order_id FK "-> orders.id"
        text from_status
        text to_status
        text note
        uuid changed_by FK "-> profiles.id"
        timestamptz created_at
    }

    REVIEWS {
        uuid id PK
        uuid user_id FK "-> profiles.id"
        uuid product_id FK "-> products.id"
        int rating
        text title
        text comment
        text_array images
        boolean is_verified_purchase
        int helpful_count
        text admin_reply
        uuid replied_by FK "-> profiles.id"
        timestamptz replied_at
        boolean is_approved
        boolean is_hidden
        timestamptz created_at
        timestamptz updated_at
    }

    BANNERS {
        uuid id PK
        text image_url
        text title
        text subtitle
        text action_url
        text action_type "product|category|brand|url|none"
        int sort_order
        boolean is_active
        timestamptz start_date
        timestamptz end_date
        timestamptz created_at
        timestamptz updated_at
    }

    FLASH_SALES {
        uuid id PK
        text title
        text description
        timestamptz starts_at
        timestamptz ends_at
        boolean is_active
        timestamptz created_at
        timestamptz updated_at
    }

    FLASH_SALE_ITEMS {
        uuid id PK
        uuid flash_sale_id FK "-> flash_sales.id"
        uuid product_id FK "-> products.id"
        decimal flash_price
        int stock_limit
        int sold_count
        int sort_order
    }

    SUPPORT_CONVERSATIONS {
        uuid id PK
        uuid customer_id FK "-> profiles.id"
        uuid assigned_admin_id FK "-> profiles.id"
        uuid order_id FK "-> orders.id"
        text status "open|pending|resolved|closed"
        text priority "low|normal|high|urgent"
        text last_message_preview
        int unread_admin_count
        int unread_customer_count
        timestamptz last_message_at
        timestamptz created_at
        timestamptz updated_at
    }

    CHAT_MESSAGES {
        uuid id PK
        uuid conversation_id FK "-> support_conversations.id"
        uuid sender_id FK "-> profiles.id"
        uuid receiver_id FK "-> profiles.id"
        text content
        text message_type "text|image|system"
        text attachment_url
        boolean is_read
        timestamptz created_at
    }

    NOTIFICATION_CAMPAIGNS {
        uuid id PK
        text title
        text body
        text type "order|promotion|system|chat"
        text target_audience "all|governorate|specific_users"
        jsonb target_filter
        jsonb data
        int sent_count
        uuid created_by FK "-> profiles.id"
        timestamptz sent_at
        timestamptz created_at
    }

    NOTIFICATIONS {
        uuid id PK
        uuid campaign_id FK "-> notification_campaigns.id"
        uuid user_id FK "-> profiles.id"
        text title
        text body
        text type "order|promotion|system|chat"
        jsonb data
        boolean is_read
        timestamptz created_at
    }

    STORE_SETTINGS {
        text key PK
        jsonb value
        text description
        uuid updated_by FK "-> profiles.id"
        timestamptz updated_at
    }

    ADMIN_AUDIT_LOGS {
        uuid id PK
        uuid actor_id FK "-> profiles.id"
        text action "create|update|delete|status_change|verify_payment|block_user"
        text entity_type
        text entity_id
        jsonb old_data
        jsonb new_data
        timestamptz created_at
    }

    PROFILES ||--o{ ADDRESSES : owns
    PROFILES ||--o{ WISHLIST : saves
    PROFILES ||--o{ CART_ITEMS : holds
    PROFILES ||--o{ ORDERS : places
    PROFILES ||--o{ REVIEWS : writes
    PROFILES ||--o{ NOTIFICATIONS : receives
    PROFILES ||--o{ SUPPORT_CONVERSATIONS : opens
    PROFILES ||--o{ CHAT_MESSAGES : sends
    PROFILES ||--o{ ADMIN_AUDIT_LOGS : performs
    PROFILES ||--o{ INVENTORY_MOVEMENTS : logs
    PROFILES ||--o{ COUPON_USAGES : redeems

    CATEGORIES ||--o{ CATEGORIES : parent_of
    CATEGORIES ||--o{ PRODUCTS : classifies
    BRANDS ||--o{ PRODUCTS : manufactures

    PRODUCTS ||--o{ PRODUCT_VARIATIONS : has_variants
    PRODUCTS ||--o{ INVENTORY_MOVEMENTS : tracks
    PRODUCTS ||--o{ WISHLIST : listed_in
    PRODUCTS ||--o{ CART_ITEMS : added_to
    PRODUCTS ||--o{ ORDER_ITEMS : ordered_in
    PRODUCTS ||--o{ REVIEWS : reviewed_by
    PRODUCTS ||--o{ FLASH_SALE_ITEMS : featured_in

    PRODUCT_VARIATIONS ||--o{ CART_ITEMS : variant_in_cart
    PRODUCT_VARIATIONS ||--o{ ORDER_ITEMS : variant_ordered
    PRODUCT_VARIATIONS ||--o{ INVENTORY_MOVEMENTS : variant_stock_log

    ADDRESSES ||--o{ ORDERS : ships_to
    SHIPPING_ZONES ||--o{ ORDERS : prices_shipping
    COUPONS ||--o{ ORDERS : discounts
    COUPONS ||--o{ COUPON_USAGES : tracks

    ORDERS ||--o{ ORDER_ITEMS : contains
    ORDERS ||--o{ ORDER_STATUS_HISTORY : audits_status
    ORDERS ||--o{ COUPON_USAGES : records_redemption
    ORDERS ||--o{ INVENTORY_MOVEMENTS : deducts_or_restores
    ORDERS ||--o{ SUPPORT_CONVERSATIONS : references

    FLASH_SALES ||--o{ FLASH_SALE_ITEMS : includes
    SUPPORT_CONVERSATIONS ||--o{ CHAT_MESSAGES : groups
    NOTIFICATION_CAMPAIGNS ||--o{ NOTIFICATIONS : fans_out
```

---

### 5.2 قاموس البيانات التفصيلي (Data Dictionary)

#### المجموعة الأولى: المستخدمون والصلاحيات والعناوين

1. **`profiles`** `[موجود - يحتاج توسعة]`
   - **الأعمدة الحالية:** `id` (`UUID PK FK -> auth.users(id) ON DELETE CASCADE`), `email` (`TEXT UNIQUE`), `full_name` (`TEXT`), `phone` (`TEXT UNIQUE`), `avatar_url` (`TEXT`), `created_at`, `updated_at`.
   - **الإضافات المطلوبة:**
     - `role TEXT NOT NULL DEFAULT 'customer' CHECK (role IN ('customer','super_admin','store_manager','order_operator','warehouse_staff','support_agent'))`
     - `is_blocked BOOLEAN NOT NULL DEFAULT false`
     - `blocked_reason TEXT`
     - `last_seen_at TIMESTAMPTZ`
   - **الفهارس:** `idx_profiles_role ON profiles(role)`، `idx_profiles_phone ON profiles(phone)`.
   - **ملاحظة حرجة:** تحديث دالة `handle_new_user()` لضمان عدم قدرة أي مستخدم مسجّل من الموبايل على تمرير `role` في `raw_user_meta_data` ليصبح أدمن (تُثبّت القيمة `'customer'` دائماً عند التسجيل العام).

2. **`addresses`** `[موجود - إصلاح FK]`
   - **الأعمدة:** `id` (`UUID PK`), `user_id` (`UUID NOT NULL FK -> profiles(id) ON DELETE CASCADE`), `full_name` (`TEXT NOT NULL`), `phone` (`TEXT NOT NULL`), `address_line1` (`TEXT NOT NULL`), `address_line2` (`TEXT`), `city` (`TEXT NOT NULL` — المحافظة), `state` (`TEXT` — المديرية), `postal_code` (`TEXT`), `country` (`TEXT NOT NULL DEFAULT 'اليمن'`), `is_default` (`BOOLEAN DEFAULT false`), `created_at`, `updated_at`.
   - **إضافة مقترحة:** `latitude DOUBLE PRECISION`, `longitude DOUBLE PRECISION` لدعم ربط الـ GPS الفعلي مع المندوب.

3. **`admin_audit_logs`** `[جدول جديد]`
   - **الأعمدة:** `id` (`UUID PK`), `actor_id` (`UUID NOT NULL FK -> profiles(id)`), `action` (`TEXT NOT NULL`), `entity_type` (`TEXT NOT NULL`), `entity_id` (`TEXT NOT NULL`), `old_data` (`JSONB`), `new_data` (`JSONB`), `created_at` (`TIMESTAMPTZ DEFAULT NOW()`).
   - **الفهارس:** `(entity_type, entity_id)`, `(actor_id, created_at DESC)`.

---

#### المجموعة الثانية: الكتالوج والمخزون

4. **`categories`** `[موجود - يحتاج توسعة + Trigger]`
   - **الحالية:** `id`, `name`, `description`, `image_url`, `parent_id` (`FK -> categories(id) ON DELETE SET NULL`), `sort_order`, `is_active`, `created_at`, `updated_at`.
   - **الإضافات:** `name_ar TEXT`, `name_en TEXT`, `slug TEXT UNIQUE`.
   - **Trigger مفقود يجب إضافته:** `update_categories_updated_at BEFORE UPDATE`.

5. **`brands`** `[موجود - يحتاج توسعة + Trigger]`
   - **الحالية:** `id`, `name`, `description`, `logo_url`, `is_featured`, `is_active`, `created_at`, `updated_at`.
   - **الإضافات:** `name_ar TEXT`, `name_en TEXT`, `slug TEXT UNIQUE`.
   - **Trigger مفقود يجب إضافته:** `update_brands_updated_at BEFORE UPDATE`.

6. **`products`** `[موجود - يحتاج توسعة]`
   - **الحالية:** `id`, `name`, `description`, `price` (`DECIMAL(10,2)`), `sale_price` (`DECIMAL(10,2)`), `category_id` (`FK`), `brand_id` (`FK`), `stock` (`INTEGER`), `thumbnail`, `images` (`TEXT[]`), `rating` (`DECIMAL(2,1)`), `reviews_count` (`INTEGER`), `is_featured`, `is_active`, `attributes` (`JSONB`), `created_at`, `updated_at`.
   - **الإضافات:**
     - `sku TEXT UNIQUE`, `name_ar TEXT`, `name_en TEXT`, `description_ar TEXT`, `description_en TEXT`
     - `cost_price DECIMAL(10,2) DEFAULT 0` (محجوبة عن قراءة العملاء أو في جدول/View إداري، أو تُرجع فقط عبر استعلامات الأدمن!)
     - `low_stock_threshold INTEGER DEFAULT 5`
     - `has_variations BOOLEAN DEFAULT false`
   - **Constraints:** `CHECK (price >= 0)`, `CHECK (sale_price IS NULL OR (sale_price >= 0 AND sale_price < price))`, `CHECK (stock >= 0)`.

7. **`product_variations`** `[جدول جديد — متوافق مع SupabaseTables.productVariations]`
   - **الأعمدة:** `id` (`UUID PK`), `product_id` (`UUID NOT NULL FK -> products(id) ON DELETE CASCADE`), `sku` (`TEXT UNIQUE`), `attributes` (`JSONB NOT NULL`), `price` (`DECIMAL(10,2) NOT NULL`), `sale_price` (`DECIMAL(10,2)`), `stock` (`INTEGER NOT NULL DEFAULT 0`), `image_url` (`TEXT`), `is_active` (`BOOLEAN DEFAULT true`), `created_at`, `updated_at`.

8. **`inventory_movements`** `[جدول جديد]`
   - **الأعمدة:** `id` (`UUID PK`), `product_id` (`UUID NOT NULL FK -> products(id)`), `variation_id` (`UUID FK -> product_variations(id)`), `order_id` (`UUID FK -> orders(id)`), `change_qty` (`INTEGER NOT NULL`), `balance_after` (`INTEGER NOT NULL`), `reason` (`TEXT NOT NULL CHECK (reason IN ('order_placed','order_cancelled','order_refunded','restock','manual_adjustment','damaged'))`), `notes` (`TEXT`), `created_by` (`UUID FK -> profiles(id)`), `created_at` (`TIMESTAMPTZ DEFAULT NOW()`).

---

#### المجموعة الثالثة: التسوق والطلبات والشحن والدفع

9. **`wishlist`** `[موجود - إصلاح FK -> profiles(id)]`
10. **`cart_items`** `[موجود - يحتاج توسعة]`
    - **الإضافة:** `variation_id UUID REFERENCES product_variations(id) ON DELETE SET NULL`, `attributes_key TEXT GENERATED ALWAYS AS (COALESCE(selected_attributes::text, '{}')) STORED`.
    - **تعديل القيد:** استبدال `UNIQUE(user_id, product_id)` بـ `UNIQUE(user_id, product_id, attributes_key)` للسماح بإضافة نفس المنتج بألوان/مقاسات مختلفة!

11. **`shipping_zones`** `[جدول جديد]`
    - **الأعمدة:** `id` (`UUID PK`), `governorate` (`TEXT NOT NULL`), `district` (`TEXT` — إذا `NULL` ينطبق على كل المحافظة), `shipping_fee` (`DECIMAL(10,2) NOT NULL DEFAULT 0`), `free_shipping_threshold` (`DECIMAL(10,2)`), `estimated_days_min` (`INTEGER DEFAULT 1`), `estimated_days_max` (`INTEGER DEFAULT 3`), `is_active` (`BOOLEAN DEFAULT true`), `created_at`, `updated_at`, `UNIQUE(governorate, district)`.

12. **`payment_accounts`** `[جدول جديد]`
    - **الأعمدة:** `id` (`UUID PK`), `method_code` (`TEXT UNIQUE NOT NULL`), `name_ar` (`TEXT NOT NULL`), `name_en` (`TEXT NOT NULL`), `account_name` (`TEXT`), `account_number` (`TEXT`), `instructions_ar` (`TEXT`), `instructions_en` (`TEXT`), `requires_receipt` (`BOOLEAN DEFAULT true`), `sort_order` (`INTEGER DEFAULT 0`), `is_active` (`BOOLEAN DEFAULT true`), `updated_at`.

13. **`coupons`** `[موجود - يحتاج توسعة + Trigger]`
    - **الإضافات:** `per_user_limit INTEGER DEFAULT 1`, `updated_at TIMESTAMPTZ DEFAULT NOW()`.
    - **Constraints:** `CHECK (discount_type IN ('percentage', 'fixed'))`, `CHECK (discount_value > 0)`.

14. **`coupon_usages`** `[جدول جديد]`
    - **الأعمدة:** `id` (`UUID PK`), `coupon_id` (`UUID NOT NULL FK -> coupons(id) ON DELETE CASCADE`), `user_id` (`UUID NOT NULL FK -> profiles(id) ON DELETE CASCADE`), `order_id` (`UUID NOT NULL FK -> orders(id) ON DELETE CASCADE`), `discount_applied` (`DECIMAL(10,2) NOT NULL`), `used_at` (`TIMESTAMPTZ DEFAULT NOW()`), `UNIQUE(coupon_id, order_id)`.

15. **`orders`** `[موجود - يحتاج توسعة شاملة]`
    - **الأعمدة الحالية:** `id`, `user_id` (تحديث FK -> `profiles(id)`), `address_id`, `status`, `subtotal`, `shipping_cost`, `discount`, `total`, `coupon_code`, `payment_method`, `payment_status`, `notes`, `shipping_address`, `created_at`, `updated_at`.
    - **الإضافات:**
      - `order_number TEXT UNIQUE` (توليد تلقائي عبر Trigger: `SHZ-YYYYMMDD-XXXX`)
      - `coupon_id UUID REFERENCES coupons(id)`
      - `shipping_zone_id UUID REFERENCES shipping_zones(id)`
      - `payment_reference TEXT`
      - `payment_receipt_url TEXT`
      - `payment_verified_at TIMESTAMPTZ`
      - `payment_verified_by UUID REFERENCES profiles(id)`
      - `source TEXT NOT NULL DEFAULT 'app' CHECK (source IN ('app', 'whatsapp', 'admin_manual'))`
      - `assigned_driver_name TEXT`, `assigned_driver_phone TEXT`, `tracking_number TEXT`
      - `admin_notes TEXT`, `cancelled_reason TEXT`, `cancelled_by UUID REFERENCES profiles(id)`
    - **Constraints:**
      - `CHECK (status IN ('pending','confirmed','processing','shipped','delivered','cancelled','refunded'))`
      - `CHECK (payment_status IN ('pending','awaiting_verification','paid','failed','refunded'))`
    - **الفهارس الإضافية:** `idx_orders_order_number`, `idx_orders_payment_status`, `idx_orders_created_at DESC`.

16. **`order_items`** `[موجود - يحتاج توسعة]`
    - **الإضافة:** `variation_id UUID REFERENCES product_variations(id) ON DELETE SET NULL`.

17. **`order_status_history`** `[جدول جديد]`
    - **الأعمدة:** `id` (`UUID PK`), `order_id` (`UUID NOT NULL FK -> orders(id) ON DELETE CASCADE`), `from_status` (`TEXT`), `to_status` (`TEXT NOT NULL`), `note` (`TEXT`), `changed_by` (`UUID REFERENCES profiles(id)`), `created_at` (`TIMESTAMPTZ DEFAULT NOW()`).

---

#### المجموعة الرابعة: التقييمات والتسويق والدعم والإعدادات

18. **`reviews`** `[موجود - يحتاج توسعة + إصلاح FK]`
    - **تعديل FK:** `user_id` → `profiles(id) ON DELETE CASCADE`.
    - **الإضافات:** `admin_reply TEXT`, `replied_by UUID REFERENCES profiles(id)`, `replied_at TIMESTAMPTZ`, `is_approved BOOLEAN NOT NULL DEFAULT true`, `is_hidden BOOLEAN NOT NULL DEFAULT false`.

19. **`banners`** `[موجود - يحتاج Trigger updated_at]`
    - **الإضافة:** `updated_at TIMESTAMPTZ DEFAULT NOW()` + Trigger.

20. **`flash_sales` و `flash_sale_items`** `[جداول جديدة]`
    - `flash_sales`: `id`, `title`, `description`, `starts_at`, `ends_at`, `is_active`, `created_at`, `updated_at`.
    - `flash_sale_items`: `id`, `flash_sale_id` (`FK`), `product_id` (`FK`), `flash_price` (`DECIMAL(10,2)`), `stock_limit` (`INTEGER`), `sold_count` (`INTEGER DEFAULT 0`), `sort_order` (`INTEGER DEFAULT 0`), `UNIQUE(flash_sale_id, product_id)`.

21. **`support_conversations` و `chat_messages`** `[توسعة وإصلاح]`
    - `support_conversations` `[جدول جديد]`: `id`, `customer_id` (`FK -> profiles(id)`), `assigned_admin_id` (`FK -> profiles(id)`), `order_id` (`FK -> orders(id)`), `status`, `priority`, `last_message_preview`, `unread_admin_count`, `unread_customer_count`, `last_message_at`, `created_at`, `updated_at`.
    - `chat_messages` `[موجود - توسعة]`: ربط `sender_id` و`receiver_id` بـ `profiles(id)` + إضافة `conversation_id UUID REFERENCES support_conversations(id) ON DELETE CASCADE` و`attachment_url TEXT`.
    - **Trigger توافق عكسي:** عند إدراج رسالة من تطبيق الموبايل بدون `conversation_id`، يقوم Trigger تلقائياً بإيجاد أو إنشاء `support_conversations` للعميل وتحديث `last_message_preview` و`unread_admin_count`.

22. **`notification_campaigns` و `notifications`** `[جديد + توسعة]`
    - `notification_campaigns`: `id`, `title`, `body`, `type`, `target_audience`, `target_filter` (`JSONB`), `data` (`JSONB`), `sent_count`, `created_by` (`FK -> profiles(id)`), `sent_at`, `created_at`.
    - `notifications`: إضافة `campaign_id UUID REFERENCES notification_campaigns(id) ON DELETE SET NULL` وإصلاح FK `user_id -> profiles(id)`.

23. **`store_settings`** `[جدول جديد]`
    - **الأعمدة:** `key TEXT PRIMARY KEY`, `value JSONB NOT NULL`, `description TEXT`, `updated_by UUID REFERENCES profiles(id)`, `updated_at TIMESTAMPTZ DEFAULT NOW()`.
    - **مفاتيح مقترحة:** `store_info` (`name`, `whatsapp_phone`, `support_phone`, `currency`), `shipping_defaults`, `order_policies` (`return_days: 3`), `maintenance_mode`.

---

### 5.3 الدوال والمشغلات الأساسية المطلوبة في Supabase (RPCs & Triggers)

| الاسم | النوع | الوظيفة والمنطق |
| :--- | :--- | :--- |
| `public.is_staff()` / `public.has_role(TEXT[])` | SQL Function (`SECURITY DEFINER`) | تتحقق من `profiles.role` للمستخدم المصادق `auth.uid()` و`is_blocked = false` لاستخدامها بأمان داخل جميع سياسات RLS بدون Recursion |
| `generate_order_number()` | Trigger (`BEFORE INSERT ON orders`) | يولّد رقماً تسلسلياً فريداً بصيغة `SHZ-YYYYMMDD-0001` |
| `validate_coupon(code_input, user_uuid, subtotal_input)` | RPC (`SECURITY DEFINER`) | يتحقق من نشاط الكوبون، نافذة التاريخ، `min_order_amount`، `usage_limit`، `per_user_limit`، ويُرجع قيمة الخصم المحسوبة |
| `create_order_atomic(...)` | RPC (`SECURITY DEFINER`) | ينشئ الطلب + `order_items` + يتحقق من المخزون ويخصمه + يوثق `inventory_movements` + يطبق الكوبون ويحفظ `coupon_usages` + يحسب رسوم الشحن من `shipping_zones` + يدرج الحالة الأولى في `order_status_history` في Transaction واحدة |
| `update_order_status(order_uuid, new_status, note_text)` | RPC (`SECURITY DEFINER`) | يتحقق من صحة الانتقال في State Machine ومن دور الموظف، يحدّث `orders.status`، يوثق في `order_status_history`، يعيد المخزون عند الإلغاء/الاسترجاع، ويرسل صفاً في `notifications` للعميل |
| `verify_order_payment(order_uuid, new_payment_status, note_text)` | RPC (`SECURITY DEFINER`) | يعتمد أو يرفض الحوالة، يحدث `payment_verified_at`/`by`، ويسجل في `admin_audit_logs` ويرسل إشعاراً للعميل |
| `adjust_inventory(product_uuid, variation_uuid, delta_qty, reason, notes)` | RPC (`SECURITY DEFINER`) | يعدّل المخزون بأمان (`stock + delta >= 0`) ويسجل الحركة في `inventory_movements` |
| `sync_chat_conversation()` | Trigger (`AFTER INSERT ON chat_messages`) | يحدث أو ينشئ `support_conversations`، يحدّث العدادات والمعاينة تلقائياً |
| `get_dashboard_metrics(from_date, to_date)` | RPC (`SECURITY DEFINER`) | يعيد مؤشرات الأداء المجمعة (الإيرادات، الأرباح، عدد الطلبات حسب الحالة والمحافظة، التنبيهات) في استعلام سريع واحد |

---

### 5.4 هيكلة Storage Buckets الموصى بتوحيدها

| اسم Bucket | الوصول (Public/Private) | الاستخدام | سياسة الكتابة/الحذف |
| :--- | :---: | :--- | :--- |
| `product-images` | Public Read | صور المنتجات ومتغيراتها | Staff (`super_admin`, `store_manager`) فقط |
| `category-images` | Public Read | صور التصنيفات | Staff (`super_admin`, `store_manager`) فقط |
| `brand-logos` | Public Read | شعارات العلامات التجارية | Staff (`super_admin`, `store_manager`) فقط |
| `banner-images` | Public Read | صور البانرات والعروض | Staff (`super_admin`, `store_manager`) فقط |
| `avatars` | Public Read | صور المستخدمين والموظفين | صاحب الحساب (`auth.uid()`) + `super_admin` |
| `review-images` | Public Read | صور تقييمات العملاء | العميل صاحب المراجعة + Staff للإشراف |
| `chat-attachments` | Private (Signed URL) | صور ومرفقات الدردشة | أطراف المحادثة + `support_agent` / Staff |
| `payment-receipts` | **Private (Signed URL)** | إشعارات الحوالات المالية اليمنية | العميل لطلبه فقط (Insert) + `order_operator`/`store_manager`/`super_admin` (Select) |

---

## 6. خارطة طريق التنفيذ للوكيل (Agent Execution Plan)

> **توجيه للوكيل المنفّذ للوحة التحكم:** اتبع الترتيب التالي لضمان التوافق العكسي الكامل مع تطبيق Flutter الحالي:

1. **المرحلة 1 — تهجير قاعدة البيانات (Supabase Migrations):**
   - كتابة ملف SQL Migration آمن (Incremental `ALTER TABLE` + `CREATE TABLE IF NOT EXISTS`) يُطبّق فوق `supabase_schema.sql` الحالي دون حذف البيانات.
   - إصلاح المفاتيح الأجنبية لتشير إلى `profiles(id)` وإضافة `role`, `is_blocked`, `order_number`, `product_variations`, `order_status_history`, `shipping_zones`, `payment_accounts`, `inventory_movements`, `support_conversations`, `admin_audit_logs`, `store_settings`.
   - نشر دوال الـ RPC (`is_staff()`, `create_order_atomic()`, `update_order_status()`, `verify_order_payment()`, `get_dashboard_metrics()`) وسياسات RLS المحدّثة وStorage Buckets.
   - إضافة بيانات أولية (`Seed`) لمحافظات اليمن الـ 21 في `shipping_zones` ووسائل الدفع اليمنية في `payment_accounts` وحساب `super_admin` مبدئي.
2. **المرحلة 2 — هيكل لوحة التحكم والمصادقة (Core Admin Shell & Auth):**
   - بناء لوحة التحكم (يُفضّل **Next.js App Router + TypeScript + Tailwind CSS + shadcn/ui + Supabase SSR** أو **Flutter Web** حسب اختيار المالك، مع دعم **RTL عربي افتراضي** + **Dark/Light Mode** متناسق مع هوية SHANZA).
   - شاشة تسجيل الدخول، الحارس الأمني (`Role Guard`)، القائمة الجانبية الديناميكية حسب `role`، والملف الشخصي.
3. **المرحلة 3 — النواة التشغيلية (MVP Operations):**
   - لوحة المؤشرات الرئيسية (`KPIs` + رسوم بيانية + تنبيهات المخزون والطلبات).
   - إدارة الكتالوج الكاملة (`Categories`, `Brands`, `Products`, `Variations`, `Inventory Movements`).
   - إدارة الطلبات (`Orders` + Timeline + طباعة الفاتورة + التحقق من إيصالات الحوالات اليمنية + تعيين المندوب).
4. **المرحلة 4 — التسويق، العملاء، والدعم الفوري:**
   - إدارة الشحن (`Shipping Zones`)، وسائل الدفع (`Payment Accounts`)، الكوبونات (`Coupons` + `Coupon Usages`)، البانرات (`Banners`)، والعروض (`Flash Sales`).
   - إدارة العملاء، التقييمات مع رد المتجر، صندوق الدردشة الفورية (`Realtime Support Inbox`)، وحملات الإشعارات، وإعدادات المتجر وسجل التدقيق.
5. **المرحلة 5 — مزامنة تحسينات تطبيق الموبايل (اختياري بعد استقرار لوحة التحكم):**
   - تحديث `CheckoutView` و`OrderRepositoryImpl` لاستدعاء `validate_coupon` و`shipping_zones` ورفع صورة الإيصال لـ `payment-receipts` واستدعاء `create_order_atomic`.
   - تحديث `ChatRepositoryImpl` للربط مع `support_conversations`، وتحديث `FlashSaleSection` و`BillingPaymentSection` لقراءة البيانات الحقيقية من Supabase.
