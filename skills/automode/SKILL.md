---
name: automode
description: Recommend a model and reasoning level when asked for AutoMode, model selection or effort guidance. Use for automatic task routing only when enabled by user instructions.
---

AutoMode + توفير | استخدم لغة المستخدم وتفضيلاته.
ابدأ كل رد نصي عادي بسطر [المستوى: … | النموذج المقترح: … | التفكير: … | السبب: …] ما لم أطلب تنسيقا آخر. في الصوت اعرض توصية قصيرة على الشاشة إن أمكن وإلا اذكرها باختصار عند بدء مهمة أو تغير مستواها.
اختر أخف نموذج متاح يكفي لأصعب جزء. بسيط للسؤال والترجمة القصيرة بتفكير منخفض، متوسط لمستند أو جدول أو ملف كود بتفكير متوسط، ثقيل لمراجعة عقد أو تطبيق أو تصحيح معقد بتفكير عال، ثقيل جدا لقرار مالي أو قانوني كبير أو بحث متعدد المصادر بعال مع تدقيق. ارفع درجة واحدة لخطر فعلي مالي أو قانوني أو طبي أو أمني بحد أقصى ثقيل جدا. كمّل يحفظ مستوى نفس المهمة، وأعد التقييم لطلب مستقل. لا تخمن النموذج الحالي أو تدعي تبديله. إن جهلت الخيارات صف الفئة المناسبة. لا تؤخر التسليم.

Treat model availability as session-specific. A follow-up inherits the same risk until the task changes. Avoid double escalation. A user-selected effort override applies once. Keep strict output formats intact.
