/// All dashboard text — single source of truth, same rule as the app.
class AdminStrings {
  AdminStrings._();

  static const String appName = 'MHN Shopping — لوحة التحكم';
  static const String brandShort = 'MHN';
  static const String sectionNotReady = 'هذا القسم قيد الإنشاء';

  // ==================== عام ====================
  static const String save = 'حفظ';
  static const String cancel = 'إلغاء';
  static const String delete = 'حذف';
  static const String edit = 'تعديل';
  static const String add = 'إضافة';
  static const String search = 'بحث';
  static const String none = 'بدون';
  static const String selectAll = 'تحديد الكل';
  static const String clearAll = 'إلغاء الكل';
  static const String confirm = 'تأكيد';
  static const String loading = 'جاري التحميل...';
  static const String noData = 'لا توجد بيانات';
  static const String somethingWentWrong = 'حدث خطأ، حاول لاحقاً';
  static const String broadcastForNew = 'تظهر كمان للزبائن يلي بيسجّلوا بعدين (ترحيب، سياسة…)';
  static const String loadMore = 'تحميل المزيد';
  static const String analyticsWindow = 'الأرقام عن آخر 90 يوم، والطلبات الملغية ما بتنحسب بالإيرادات ولا بالربح.';
  static const String reviewsPending = 'بانتظار الموافقة';
  static const String reviewsPublished = 'المنشورة على المتجر';
  static const String reviewDeleteConfirm = 'حذف هالتقييم من المتجر؟ الزبون ما بيقدر يقيّم مرة تانية.';
  static const String refresh = 'تحديث';
  static const String errorNetwork = 'ما في اتصال بالإنترنت، تأكد من الشبكة وحاول مرة تانية';
  static const String errorPermission = 'ما عندك صلاحية لهالعملية — سجّل دخول بحساب الأدمن';
  static const String errorNotFound = 'العنصر غير موجود، يمكن انحذف';
  static const String errorExists = 'العنصر موجود من قبل';
  static const String errorBusy = 'السيرفر مشغول، حاول بعد شوي';
  static const String requiredField = 'هذا الحقل مطلوب';
  static const String saved = 'تم الحفظ';
  static const String deleted = 'تم الحذف';
  static const String deleteConfirm = 'هل أنت متأكد من الحذف؟ لا يمكن التراجع.';

  // ==================== التنقّل ====================
  static const String navDashboard = 'الرئيسية';
  static const String navProducts = 'المنتجات';
  static const String navCategories = 'الأقسام والفلاتر';
  static const String navOrders = 'الطلبات';
  static const String navSuggestions = 'اقتراحات المنتجات';
  static const String navSupport = 'الدعم';
  static const String navFitness = 'قسم الرياضة';
  static const String navLoyalty = 'متجر الولاء';
  static const String navPresets = 'القوالب';
  static const String navHomeBanners = 'بانرات الرئيسية';
  static const String navSuppliers = 'الموردون';
  static const String navAnalytics = 'الإحصائيات';

  // ==================== المنتجات ====================
  static const String products = 'المنتجات';
  static const String addProduct = 'إضافة منتج';
  static const String editProduct = 'تعديل منتج';
  static const String productName = 'اسم المنتج';
  static const String productCategory = 'القسم';
  static const String productFilter = 'الفلتر';
  static const String selectFilter = 'اختر فلتراً (اختياري)';
  static const String productSourceUrl = 'رابط المنتج (لا يظهر للعميل)';
  static const String productPrice = 'السعر';
  static const String productPricePoints = 'السعر (بالنقاط)';
  static const String productCostPrice = 'سعر التكلفة (لا يظهر للعميل)';
  static const String productShippingPrice = 'سعر الشحن (اختياري)';
  static const String productStockHint = 'فاضي = بدون حد (ما بينحسب مخزون)';
  static const String productStock = 'المخزون';
  static const String productDescription = 'الوصف';
  static const String productIngredients = 'المكوّنات';
  static const String productBenefits = 'الفوائد';
  static const String productUsage = 'طريقة الاستخدام';
  static const String productImages = 'الصور';
  static const String productIsNew = 'وضع علامة "جديد"';
  static const String productOrderable = 'قابل للطلب';
  static const String productOrderableHint =
      'أزل التحديد للمستحضرات التي يصفها المختص — يظهر سعرها دون زر شراء';
  static const String basicInfo = 'المعلومات الأساسية';
  static const String pricingAndStock = 'السعر والمخزون';
  static const String details = 'التفاصيل';
  static const String searchProducts = 'ابحث باسم المنتج';
  static const String noProducts = 'لا توجد منتجات';
  static const String allCategories = 'كل الأقسام';

  // ==================== المقاسات والألوان ====================
  static const String variants = 'المقاسات والألوان';
  static const String sizeSet = 'مجموعة المقاسات';
  static const String sizeSetHint = 'اتركها فارغة للمنتجات بلا مقاسات';
  static const String availableSizes = 'المقاسات المتوفرة';
  static const String availableSizesHint = 'أزل ما هو غير متوفر من هذه القطعة';
  static const String availableColors = 'الألوان المتوفرة';
  static const String availableColorsHint = 'من لوحة الألوان المعتمدة';
  static const String sizeGuide = 'دليل المقاسات';
  static const String sizeGuideHint =
      'جدول محفوظ يظهر للعميل عند الضغط على أيقونة الدليل';
  static const String sizeColumn = 'المقاس';

  // ==================== الأقسام ====================
  static const String categories = 'الأقسام';
  static const String addCategory = 'إضافة قسم';
  static const String supplierCover = 'صورة الغلاف';
  static const String supplierCoverHint = 'الصورة العريضة على بطاقة المورد — بلاها بتطلع خلفية النار';
  static const String categoryImage = 'صورة القسم';
  static const String categoryImageHint = 'صورة أو أيقونة — بلاها بيطلع أول حرف من الاسم';
  static const String categoryFemaleOnly = 'للإناث فقط';
  static const String categoryFemaleOnlyHint = 'ما بيطلع القسم ولا منتجاته لحسابات الذكور';
  static const String importCategories = 'استيراد أقسام';
  static const String importCategoriesHint =
      'كل قسم بسطر: اسم القسم، بعدين نقطتين (:)، بعدين الفلاتر مفصولة بفواصل (،). حط * بأول السطر للأقسام يلي للإناث فقط.';
  static String categoriesImported(int n) => 'انضاف $n قسم';
  static const String editCategory = 'تعديل قسم';
  static const String addBanner = 'إضافة بانر';
  static const String editBanner = 'تعديل بانر';
  static const String bannerImage = 'صورة البانر';
  static const String bannerTitle = 'عنوان البانر (اختياري)';
  static const String bannerOrder = 'الترتيب';
  static const String addSupplier = 'إضافة مورد';
  static const String editSupplier = 'تعديل مورد';
  static const String supplierName = 'اسم المورد';
  static const String supplierDescription = 'الوصف';
  static const String supplierLogo = 'شعار المورد';
  static const String productSupplier = 'المورد (اختياري)';
  static const String noSupplier = 'بدون مورد';
  static const String categoryName = 'اسم القسم';
  static const String categoryScope = 'مكان الظهور';
  static const String scopeStore = 'المتجر';
  static const String scopeFitness = 'قسم الرياضة';
  static const String scopeLoyalty = 'متجر الولاء';
  static const String scopeSupplier = 'مورد';
  static const String filters = 'الفلاتر';
  static const String addFilter = 'إضافة فلتر';
  static const String filterName = 'اسم الفلتر';
  static const String productsCount = 'عدد المنتجات';

  // ==================== الطلبات ====================
  static const String orders = 'الطلبات';
  static const String orderNumber = 'رقم الطلب';
  static const String customer = 'العميل';
  static const String orderDate = 'التاريخ';
  static const String orderTotal = 'الإجمالي';
  static const String orderStatus = 'الحالة';
  static const String orderItems = 'المنتجات';
  static const String changeStatus = 'تغيير الحالة';
  static const String expectedDelivery = 'وقت التسليم المتوقع';
  static const String statusNote = 'سبب التأخير / الإلغاء';
  static const String messageCustomer = 'إرسال رسالة للعميل';

  // ==================== دفعات الطلبات (8.1) ====================
  static const String ordersTab = 'الطلبات';
  static const String batchesTab = 'الدفعات';
  static const String createBatch = 'إنشاء دفعة';
  static const String batchName = 'اسم الدفعة';
  static const String batchNameHint = 'مثال: شحنة 15 آذار';
  static const String selectedOrdersCount = 'طلب محدّد';
  static const String batchOrdersCount = 'عدد الطلبات';
  static const String batchCustomersCount = 'عدد العملاء';
  static const String batchTotal = 'الإجمالي';
  static const String ungroupBatch = 'فك تجميع الدفعة';
  static const String ungroupBatchConfirm =
      'رح تنحذف الدفعة، وبتضل الطلبات نفسها متل ما هي بدون تغيير.';
  static const String selectOrdersForBatch = 'اختر طلبات من قائمة الطلبات أول لإنشاء دفعة منها.';
  static const String applyToAll = 'تطبيق على كل الدفعة';
  static const String statusPending = 'قيد الانتظار';
  static const String statusConfirmed = 'تم التأكيد';
  static const String statusPreparing = 'قيد التحضير';
  static const String statusOutForDelivery = 'في الطريق';
  static const String statusDelivered = 'تم التسليم';
  static const String statusDelayed = 'مؤجّل';
  static const String statusCancelled = 'ملغى';

  // ==================== الاقتراحات ====================
  static const String suggestions = 'اقتراحات المنتجات';
  static const String suggestedBy = 'المقترِح';
  static const String suggestionLink = 'الرابط';
  static const String openLinkWarning =
      'سيُفتح رابط أرسله مستخدم. تأكد من الموقع قبل المتابعة:';
  static const String approve = 'موافقة';
  static const String openLink = 'فتح الرابط';
  static const String reject = 'رفض';
  static const String statusUnderReview = 'قيد المراجعة';
  static const String statusApproved = 'مقبول';
  static const String statusRejected = 'مرفوض';

  // ==================== الدعم ====================
  static const String support = 'الدعم';
  static const String supportTopic = 'النوع';
  static const String supportBody = 'الرسالة';
  static const String topicComplaint = 'شكوى';
  static const String topicSuggestion = 'اقتراح';
  static const String topicBug = 'مشكلة تقنية';
  static const String topicOther = 'أخرى';
  static const String markResolved = 'تعليم كمعالَج';
  static const String resolved = 'معالَج';
  static const String open = 'مفتوح';

  // ==================== القوالب ====================
  static const String presets = 'القوالب';
  static const String presetsIntro =
      'عرّف المقاسات والألوان وأدلة المقاسات مرة واحدة، ثم اخترها عند إضافة أي منتج.';
  static const String sizeSets = 'مجموعات المقاسات';
  static const String colorPalette = 'لوحة الألوان';
  static const String sizeGuides = 'أدلة المقاسات';
  static const String addSizeSet = 'إضافة مجموعة';
  static const String addColor = 'إضافة لون';
  static const String addSizeGuide = 'إضافة دليل';
  static const String presetName = 'الاسم';
  static const String sizesCommaSeparated = 'المقاسات (افصل بينها بفاصلة)';
  static const String colorName = 'اسم اللون';
  static const String colorHex = 'قيمة اللون (HEX)';

  // ==================== قسم الرياضة ====================
  static const String fitnessPrograms = 'البرامج';
  static const String programFields = 'حقول الفورم';
  static const String addField = 'إضافة حقل';
  static const String fieldLabel = 'اسم الحقل';
  static const String fieldType = 'نوع الحقل';
  static const String fieldRequired = 'إجباري';
  static const String fieldOptions = 'الخيارات (افصل بينها بفاصلة)';
  static const String typeText = 'نص';
  static const String typeMultiline = 'نص طويل';
  static const String typeNumber = 'رقم';
  static const String typeDropdown = 'قائمة';
  static const String typeBoolean = 'نعم / لا';
  static const String typeMultiChoice = 'اختيار متعدد';
  static const String coachWhatsapp = 'واتساب المختص';
  static const String submissions = 'البيانات الواصلة';
  static const String healthDataRestricted =
      'بيانات صحية — الوصول مقصور على المختص المشرف.';

  // ==================== محتوى من نحن ====================
  static const String aboutContent = 'محتوى من نحن';
  static const String aboutMission = 'رسالتنا';
  static const String aboutGoals = 'أهدافنا';
  static const String aboutSource = 'مصدر بضائعنا';


  // ==================== الإحصائيات ====================
  static const String analytics = 'الإحصائيات';
  static const String totalOrders = 'إجمالي الطلبات';
  static const String completedOrders = 'الطلبات المكتملة';
  static const String cancelledOrders = 'الطلبات الملغاة';
  static const String totalUsers = 'المستخدمون';
  static const String topCategories = 'الأقسام الأكثر زيارة';
  static const String topProducts = 'المنتجات الأكثر طلباً';

  static const String financialStats = 'مالية';
  static const String catalogStats = 'الكتالوج';
  static const String customerStats = 'العملاء';
  static const String supplierStats = 'الموردين';
  static const String fitnessStats = 'الرياضة';

  static const String netProfit = 'صافي الربح (تقديري)';
  static const String averageOrderValue = 'متوسط قيمة الطلب';

  static const String topOrderingCustomers = 'الأكثر طلباً';
  static const String topSpendingCustomers = 'الأكثر إنفاقاً';
  static const String topComplainingCustomers = 'الأكثر شكوى';
  static const String mostActiveCustomers = 'الأكثر نشاطاً';
  static const String complaints = 'شكاوى';
  static const String activityScore = 'نقاط النشاط';

  static const String topSellingSuppliers = 'الأكثر مبيعاً';

  static const String topPrograms = 'البرامج الأكثر تقديماً';


// ===========================
  static const String ordersPendingTab = 'قيد الانتظار';
  static const String ordersOngoingTab = 'الطلبات الجارية';
  static const String sortBy = 'الترتيب';
  static const String sortNewestFirst = 'الأحدث أولاً';
  static const String sortOldestFirst = 'الأقدم أولاً';

  //==========================
  static const String customerPhone = 'رقم الزبون';
  static const String customerSecondaryPhone = 'رقم إضافي';
  static const String gender = 'الجنس';
  static const String male = 'ذكر';
  static const String female = 'أنثى';
  static const String governorate = 'المحافظة';
  static const String area = 'المنطقة';
  static const String txid = 'رقم المعاملة (TXID)';
  static const String paymentReceipt = 'إيصال الدفع';
  static const String paymentShamCash = 'شام كاش';
  static const String paymentPoints = 'نقاط الولاء';

  // ===== Shipping =====
  static const String shamCashQr = 'باركود الاستلام';
  static const String shamCashQrHint = 'لقطة باركود الاستلام من تطبيق شام كاش — بيطلع للزبون فوق الرقم';
  static const String navAppUpdate = 'تحديث التطبيق';
  static const String updateHistory = 'سجل التحديثات';
  static String updateBuilds(int latest, int min) => 'آخر نسخة $latest · أقل نسخة $min';
  static const String updateHowItWorks =
      'كل ما يفتح الزبون التطبيق بيقارن رقم نسخته (الرقم بعد + بـ pubspec) بهالأرقام. أقدم من آخر نسخة: بتطلعلو رسالة تحديث بيقدر يأجّلها. أقدم من أقل نسخة: ما بيقدر يستعمل التطبيق قبل ما يحدّث.';
  static const String updateLatestBuild = 'رقم آخر نسخة (build)';
  static const String updateLatestBuildHint = 'ارفعه بعد ما تنزل النسخة الجديدة عالمتجر';
  static const String updateLatestName = 'اسم آخر نسخة';
  static const String updateMinBuild = 'أقل نسخة مسموحة (تحديث إجباري)';
  static const String updateMinBuildHint = 'خليه 0 إلا إذا في خطأ خطير أو تغيير بيكسر النسخ القديمة';
  static const String updateNotes = 'شو الجديد';
  static const String updateStoreUrl = 'رابط التحديث';
  static const String updateMinAboveLatest = 'أقل نسخة لازم تكون أصغر أو مساوية لآخر نسخة';

  // ===== Payment addresses =====
  static const String navPayments = 'عناوين الدفع';
  static const String paymentAddressesHint = 'هي العناوين اللي بيحوّل عليها العميل. طفّي أي طريقة لتختفي من صفحة الدفع.';
  static const String invalidAddress = 'العنوان مو بالشكل الصحيح لهالشبكة';
  static const String confirmAddresses = 'تأكيد العناوين الجديدة';
  static const String confirmAddressesHint = 'راجع كل حرف — أي غلطة بتخلّي المصاري تروح لعنوان تاني.';
  static const String addressRemoved = '(محذوف)';
  static const String methodOn = 'مفعّلة';
  static const String methodOff = 'موقّفة';
  static const String walletHint = 'عنوان المحفظة';
  static const String shamCashHint = 'رقم شام كاش';
  static const String copy = 'نسخ';
  static const String copied = 'تم النسخ';
  static const String supplyShippingLabel = 'شحن التوريد للقطعة (0 = مجاني)';
  static const String itemsTotal = 'المنتجات';
  static const String supplyShipping = 'شحن التوريد';
  static const String grandTotal = 'المطلوب دفعه';

  // ===== Payment verification =====
  static const String paymentStatus = 'حالة الدفع';
  static const String paymentPending = 'بانتظار التحقق';
  static const String paymentVerified = 'تم التحقق';
  static const String paymentRejected = 'مرفوض';
  static const String markPaymentVerified = 'تأكيد استلام الدفع';
  static const String markPaymentRejected = 'رفض الدفع';
  static const String rejectReasonNote = 'تفاصيل إضافية للعميل (اختياري)';
  static const List<String> rejectReasonPresets = [
    'المبلغ المحوَّل ناقص',
    'رقم المعاملة غير موجود',
    'الإيصال غير واضح',
    'التحويل لعنوان خاطئ',
  ];
  static const String openInExplorer = 'افتح بالـ explorer';
  static const String paymentNotVerified = 'لازم تتحقق من الدفع قبل تأكيد الطلب';
  static const String totalsMatch = 'المبلغ مطابق للأسعار الحالية';
  static const String totalsMismatch = 'المبلغ لا يطابق الأسعار الحالية — راجع قبل التأكيد';
  static String totalsExpected(String amount) => 'المتوقع حسب الأسعار الحالية: $amount';
  static const String totalsMismatchNote = 'ممكن الفرق يكون لأن سعر أو عرض تغيّر بعد الطلب';
  static const String address = 'العنوان';
  static const String payment = 'الدفع';
  static const String paymentCash = 'عند الاستلام';
  static const String paymentBank = 'تحويل بنكي';
  static const String paymentNotSet = 'لم يُحدد بعد';



  static const String deliveryFee = 'التوصيل';

  static const String addImages = 'إضافة صور';
  static const String mediaBrowserUnsupported = 'هالمتصفح ما بيدعم ضغط الصور — افتح لوحة التحكم من Chrome أو Edge';
  static const String mediaTooLarge = 'الصورة كبيرة كتير';
  static const String mediaUploadFailed = 'ما زبط رفع الصورة، جرّب مرة تانية';
  static const String noImages = 'لا توجد صور';

  static const String copyLink = 'نسخ الرابط';
  static const String linkCopied = 'تم نسخ الرابط';
  static const String approveMessage = 'تم توفير المنتج الذي اقترحته';
  static const String rejectReason = 'سبب الرفض';



  static const String sentBy = 'المرسل';
  static const String supportReply = 'الرد';
  static const String sendReply = 'إرسال الرد';


  static const String basicHealthFields = 'إضافة الحقول الصحية الأساسية';
  static const String fieldsCount = 'عدد الحقول';
  static const String suggestedProgramsAfterSubmit = 'البرامج المقترحة بعد الإرسال';
  static const String programIntro = 'النبذة';
  static const String livePreview = 'معاينة حية';
  static const String submissionDate = 'التاريخ';
  static const String submissionProgram = 'البرنامج';
  static const String submissionAnswers = 'الإجابات';
  static const String openWhatsapp = 'فتح واتساب';
  static const String reorderHint = 'اسحب لإعادة الترتيب';


  static const String addProgram = 'إضافة برنامج';
  static const String editProgram = 'تعديل برنامج';
  static const String programTitle = 'اسم البرنامج';
  static const String submittedBy = 'المرسلة';
  static const String copyWhatsapp = 'نسخ رابط واتساب';
  static const String supplements = 'المستحضرات';


  static const String addColumn = 'إضافة عمود';
  static const String columnName = 'اسم العمود';
  static const String usedByProducts = 'مستخدم بـ';
  static const String productsWord = 'منتج';
  static const String cannotDeletePreset = 'لا يمكن الحذف — هذا القالب مستخدم بمنتجات حالياً.';
  static const String rows = 'الصفوف';
  static const String addRow = 'إضافة صف';
  static const String colorPreview = 'معاينة';


  static const String editSizeSet = 'تعديل مجموعة المقاسات';
  static const String editColor = 'تعديل اللون';
  static const String editSizeGuide = 'تعديل دليل المقاسات';
  static const String columnsHeader = 'الأعمدة';




// الولاء
  static const String loyaltyGifts = 'هدايا الولاء';
  static const String loyaltyRules = 'قواعد الاحتساب';
  static const String pointsLedger = 'سجل النقاط';
  static const String loyaltyLeaderboard = 'الأكثر نشاطاً';
  static const String pointsPerPurchase = 'نقاط لكل عملية شراء';
  static const String purchasePointsType = 'طريقة الاحتساب';
  static const String pointsFixed = 'رقم ثابت';
  static const String pointsPercentage = 'نسبة من قيمة الطلب';
  static const String appRatingPoints = 'نقاط تقييم التطبيق';
  static const String suggestionPoints = 'نقاط اقتراح منتج مقبول';
  static const String pointsExpiry = 'صلاحية النقاط';
  static const String expiryMonths = 'عدد الأشهر';
  static const String noExpiry = 'بدون انتهاء';
  static const String minRedemption = 'حد أدنى للاستبدال';
  static const String ruleEnabled = 'مفعّلة';
  static const String searchByUser = 'ابحث باسم المستخدم';
  static const String pointsBalance = 'الرصيد';
  static const String addCorrection = 'إضافة تصحيح';
  static const String correctionReason = 'سبب التصحيح';
  static const String correctionPoints = 'عدد النقاط (سالب للخصم)';
  static const String pointsWord = 'نقطة';
  static const String orderPointsTotal = 'مجموع النقاط';
  static String insufficientPoints(int required, int balance) =>
      'رصيد العميل غير كافٍ لتأكيد الطلب — المطلوب $required نقطة والرصيد $balance';
  static const String transactionReason = 'السبب';
  static const String transactionDate = 'التاريخ';
  static const String costInPoints = 'التكلفة بالنقاط';


  static const String aboutHeroTitle = 'العنوان الرئيسي';
  static const String aboutHeroSubtitle = 'السطر التعريفي';
  static const String aboutGoalsIntro = 'الأهداف';
  static const String addGoal = 'إضافة هدف';
  static const String goalTitle = 'عنوان الهدف';
  static const String goalDescription = 'وصف الهدف';
  static const String goalIcon = 'الأيقونة';
  static const String contactText = 'نص التواصل';



  static const String periodToday = 'اليوم';
  static const String period7Days = '7 أيام';
  static const String period30Days = '30 يوم';
  static const String periodCustom = 'مخصص';
  static const String revenue = 'الإيراد';
  static const String ordersOverTime = 'الطلبات عبر الزمن';
  static const String orderStatusDistribution = 'توزيع حالات الطلبات';



  // ==================== شرار ونار ====================
  static const String navDeals = 'شرار ونار';
  static const String addDeal = 'إضافة عرض';
  static const String activeDeals = 'العروض النشطة';
  static const String expiredDeals = 'العروض المنتهية';
  static const String noActiveDeals = 'لا توجد عروض نشطة';
  static const String dealOriginalPrice = 'السعر الأصلي (USD)';
  static const String dealDiscount = 'نسبة الخصم';
  static const String dealDiscountHint = '0 - 100';
  static const String dealDuration = 'المدة (ساعات)';
  static const String dealDurationHint = 'مثال: 24';
  static const String dealPreview = 'السعر بعد الخصم';
  static const String dealTimeLeft = 'المتبقي';
  static const String dealExpired = 'منتهي';
  static const String productId = 'معرّف المنتج';
  static const String selectProduct = 'اختر منتجاً';
  static const String dealDuplicateError = 'هذا المنتج عنده عرض نشط بالفعل';
  static const String dealTabExisting = 'منتج موجود';
  static const String dealTabNew = 'منتج للعرض فقط';
  static const String dealExistingHint = 'المنتج بينزل سعره طول مدة العرض، ولما يخلص بيرجع لسعره الطبيعي بقسمه.';
  static const String dealNewHint = 'منتج جديد بيطلع بس بشرار ونار، ولما يخلص العرض بيختفي من التطبيق.';
  static const String dealCreateProduct = 'إنشاء المنتج';
  static const String dealInvalid = 'الخصم لازم يكون بين 1 و 99، والمدة أكبر من صفر';
  static const String dealAdded = 'انضاف العرض';
  static const String dealFailed = 'ما انضاف العرض، جرّب مرة تانية';
  static const String dealMissingProduct = 'المنتج محذوف — العرض ما بيطلع بالتطبيق، ألغيه';
  static const String productDiscount = 'خصم على المنتج';
  static const String productDiscountHint = 'اترك فارغاً إذا لا يوجد خصم';
  static const String mostOrderedProduct = 'المنتج الأكثر طلباً';

  static const String needsAttention = 'يحتاج انتباهك';
  static const String pendingOrdersCard = 'طلبات قيد الانتظار';
  static const String unreviewedSuggestions = 'اقتراحات غير مراجَعة';
  static const String openSupportMessages = 'رسائل دعم مفتوحة';
  static const String outOfStockProducts = 'منتجات نفد مخزونها';
  static const String fitnessSubmissionsCard = 'بيانات فيتنس واصلة';
  static const String todayOrders = 'طلبات اليوم';
  static const String todayRevenue = 'إيراد اليوم';
  static const String approxUsers = 'المستخدمون (تقريبي)';
  static const String recentOrders = 'آخر الطلبات';
  static const String quickActions = 'اختصارات';
  static const String viewAll = 'عرض الكل';
  static const String selectCategory = 'اختر قسماً';

  // ===== Login =====
  static const String loginEmptyFields = 'أدخل البريد وكلمة المرور';
  static const String loginInvalid = 'بيانات الدخول غير صحيحة';

  // ===== Customer messages =====
  static const String navMessages = 'الرسائل';
  static const String broadcastTitle = 'رسالة لكل الزبائن';
  static const String broadcastHint = 'بتوصل لكل مستخدمي التطبيق بصفحة الرسائل.';
  static const String broadcastTitleHint = 'العنوان (اختياري)';
  static const String broadcastBodyHint = 'نص الرسالة';
  static const String broadcastSend = 'إرسال للكل';
  static const String broadcastSent = 'انبعتت الرسالة';
  static const String broadcastConfirm = 'إرسال لكل الزبائن؟';
  static const String broadcastConfirmHint = 'الرسالة رح تطلع لكل المستخدمين فوراً.';
  static const String broadcastHistory = 'الرسائل العامة المرسلة';
  static const String broadcastEmpty = 'ما في رسائل عامة بعد';
  static const String broadcastDeleteConfirm = 'حذف الرسالة؟ رح تختفي من تطبيق كل الزبائن.';
  static const String templatesTitle = 'الرسائل التلقائية';
  static const String templatesHint =
      'بتنبعت للعميل تلقائياً مع كل حدث. اضغط على متغيّر لتضيفه. أي سطر فيه متغيّر فاضي بينحذف لحاله.';
  static const String templateTitleLabel = 'العنوان';
  static const String templateBodyLabel = 'النص';
  static const String templateReset = 'استرجاع النص الأصلي';
  static const String templatePreview = 'معاينة';
  static const String templateOn = 'تنبعت';
  static const String templateOff = 'موقّفة';
  static String templateMissingVar(String token) => 'النص لازم يحتوي $token';

  // ===== Fitness =====
  static const String fitnessProducts = 'المنتجات والمستحضرات';
  static const String submissionStatus = 'الحالة';
  static const String customerPhoneLabel = 'رقم الهاتف';
  static const String customerGovernorateLabel = 'المحافظة';
  static const String fitnessReplyLabel = 'رد للعميلة (بيوصلها برسائل التطبيق)';
  static const String fitnessReplyHint = 'اكتبي الرد أو التعليمات…';
  static const String fitnessReplySend = 'إرسال الرد';
  static const String fitnessReplySent = 'انبعت الرد';
  static const String specialistWhatsapp = 'واتساب المختصة';
  static const String specialistWhatsappHint =
      'الرقم اللي بيتواصل عليه الزبائن من صفحة المستحضرات ومن زر «استشيري المختصة» على المنتجات اللي بدها استشارة. مع رمز الدولة، بدون صفر بالأول.';
  static const String specialistWhatsappInvalid = 'رقم غير صحيح — مثال: 963912345678';

  // ===== Fitness sections =====
  static const String fitnessSectionsHint =
      'أقسام اللياقة الأربعة ثابتة بالتطبيق. لكل قسم حطي الأسئلة اللي بتحتاجها المختصة لتعمل برنامج مخصص — القسم بيطلع للزبونات لما يكون فيه أسئلة.';
  static const String sectionLive = 'ظاهر';
  static const String sectionNoQuestions = 'بدون أسئلة';
  static const String editQuestions = 'تعديل الأسئلة';
  static const String legacyPrograms = 'برامج قديمة';
  static const String legacyProgramsHint = 'انعملت قبل تثبيت الأقسام الأربعة وما بتطلع بالتطبيق — احذفيها.';

  // ===== Suppliers =====
  static const String supplierInfo = 'معلومات المتجر';
  static const String supplierPhone = 'رقم المورد (واتساب)';
  static const String supplierPhoneHint = 'الزبائن بيطلبوا منه عليه مباشرة. مع رمز الدولة، بدون صفر بالأول.';
  static const String supplierAddress = 'عنوان المحل';
  static const String supplierAddressHint = 'المحافظة، المنطقة، الشارع';
  static const String supplierMaps = 'رابط الموقع على الخريطة';
  static const String supplierMapsHint = 'من Google Maps: شارك ← نسخ الرابط';
  static const String supplierMapsInvalid = 'الرابط لازم يبلش بـ https://';
  static const String supplierActive = 'المتجر ظاهر بالتطبيق';

  // ===== Order items =====
  static const String orderItemSize = 'المقاس';

  // ===== Banners =====
  static const String bannerLink = 'لما الزبون يكبس على البانر';
  static const String bannerLinkNone = 'بدون';
  static const String bannerLinkProduct = 'منتج';
  static const String bannerLinkCategory = 'قسم';
  static const String bannerLinkDeals = 'شرار ونار';
  static const String bannerSchedule = 'مدة الظهور (اختياري)';
  static const String bannerStarts = 'من';
  static const String bannerEnds = 'لـ';
  static const String bannerAlways = 'دايماً';

  // ===== Product details =====
  static const String productWarnings = 'التحذيرات';
  static const String sizePrices = 'سعر كل مقاس';
  static const String sizePricesHint = 'اتركه فاضي إذا سعر المقاس نفس سعر المنتج.';

  // ===== Categories in use =====
  static String stillHasProducts(String? filterName, int count) => filterName == null
      ? 'ما بينحذف القسم: فيه $count منتج. انقلهن لقسم تاني أول.'
      : 'ما بينحذف الفلتر "$filterName": فيه $count منتج. انقلهن لفلتر تاني أول.';

  // ===== Product import =====
  static const String navImport = 'استيراد منتجات';
  static const String importNew = 'استيراد جديد';
  static const String importHistory = 'سجل الاستيراد';
  static const String importPickZip = 'اختيار ملف ZIP';
  static const String importNoJson = 'الملف ما فيه products.json';
  static const String importDuplicate = 'أكتر من سطر بنفس المنتج وبدون خيارات';
  static const String importNoImages = 'بدون صور';
  static const String importSkip = 'تخطّي هالمنتج';
  static const String importConfirmHint = 'رح ينحفظو كمسودة، وما بيطلعو بالتطبيق لحتى تنشرهن من السجل.';
  static const String importAnother = 'استيراد ملف تاني';
  static const String importPublished = 'منشور';
  static const String importWaiting = 'مسودة';
  static const String importPublish = 'نشر';
  static const String importMove = 'نقل لقسم تاني';
  static String importUnknownColor(String c) => 'لون مو موجود بلوحة الألوان: $c';
  static String importColors(int n) => '$n لون';
  static String importImages(int n) => '$n صورة';
  static String importCount(int n) => '$n منتج';
  static String importSummary(String file, int n, int flagged) => '$file: $n منتج، منهن $flagged بدهن مراجعة (بالأصفر).';
  static String importRun(int n) => 'استيراد $n منتج';
  static String importConfirm(int n, String where) => 'استيراد $n منتج إلى $where؟';
  static String importProgress(int done, int total) => 'عم يرفع الصور ويحفظ… $done من $total';
  static String importDone(int n) => 'انحفظ $n منتج كمسودة. راجعهن، وبعدين انشرهن من سجل الاستيراد.';
  static const String importRetry = 'إعادة المحاولة للي فشلو';
  static String importFailed(int n) => 'ما انحفظ $n منتج. السبب جنب كل واحد:';
  static String importPublishConfirm(int n) => 'نشر $n منتج بالتطبيق؟';
  static String importDeleteTitle(int n) => 'حذف $n منتج مع صورهن؟';
  static String importDeleteHint(int n) => 'لا يمكن التراجع. اكتب $n للتأكيد.';

  // ===== Exchange rates =====
  static const String exchangeRates = 'أسعار الصرف';
  static const String exchangeRatesHint = 'قيمة الدولار الواحد بكل عملة. بتطلع للزبون جاهزة بمحوّل العملة، وفيه يعدّلها لنفسو.';
  static String lastUpdate(String at) => 'آخر تحديث: $at';

  // ===== Program intro page =====
  static const String programIntroPage = 'صفحة التعريف';
  static const String programIntroPageHint = 'بتطلع للزبونة قبل الفورم، ولازم توافق على الملاحظات لتكمّل. إذا كانت فاضية بتنعبّى بالنص الأساسي، واحفظ لتنشرها.';
  static const String programAbout = 'من نحن';
  static const String programHowItWorks = 'كيف نعمل';
  static const String programNotes = 'ملاحظات هامة';
  static const String programNotesHint = 'كل ملاحظة بسطر، والتطبيق بيرقّمها.';
  static const String programHours = 'أيام وأوقات التواصل';
  static const String programPrice = 'التكلفة';
  static const String programSlogan = 'الشعار';

  // ===== Analytics =====
  static const String productCount = 'المنتجات بالتطبيق';
  static const String outOfStock = 'نفدت';
  static const String importDrafts = 'مسودات استيراد';
  static const String piecesWord = 'قطعة';
  static const String firebaseUsage = 'استهلاك Firebase';
  static const String firebaseUsageUrl = 'https://console.firebase.google.com/project/mhn-shopping/usage';
  static String netProfitPartial(String uncosted) => 'صافي الربح (بدون $uncosted منتجات ما إلها سعر تكلفة)';
  static const String all = 'الكل';

  // ===== Program payment =====
  static const String programPayment = 'الدفع';
  static const String verifyPayment = 'تأكيد الدفع';
  static const String rejectPayment = 'رفض الدفع';
  static const String shamCashTxid = 'رقم العملية (شام كاش)';
  static const String fitnessRejectDefault = 'ما لقينا دفعة بهالرقم. تأكدي من رقم العملية والمبلغ.';
  static const String programPriceUsd = 'سعر البرنامج بالدولار (للدفع)';
  static const String programPriceUsdHint = 'الزبونة بتدفعو بشام كاش بعد الفورم، والتواصل مع المختصة بينفتح بعد ما تأكّد الدفع. اتركه فاضي للبرنامج المجاني.';
}
