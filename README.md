# ChatGPT Tawfeer Plus | توفير بلس

**Pick a suitable model. Resume a task from a checked handoff.** Arabic-first instructions for ChatGPT and two standalone Codex skills.

تساعدك **AutoMode** في اختيار مستوى التفكير المناسب. تحفظ **توفير** الأرقام والقرارات والخطوة التالية في ملف صغير تراجعه قبل الانتقال إلى محادثة جديدة.

## تجربة في دقيقة

1. افتح [تعليمات الحساب](instructions.txt) وادمج النص مع تعليماتك الشخصية في ChatGPT. إن كنت تستخدم Codex Cloud فله خانة منفصلة. احتفظ بتفضيلاتك الحالية.
2. جرّب مهمة افتراضية مثل تجهيز 12 مقعدًا، ثم اطلب «توفير». راجع الملف، وافتح محادثة جديدة وأرفقه مع «كمّل من التسليم».
3. تأكد أن الرد يستعيد العدد والقرار المعلق. قارن مع [مثال تجريبي](example.txt).

## Codex

Copy [automode](skills/automode) and [tawfeer-plus](skills/tawfeer-plus) as separate folders under `~/.agents/skills/`. Merge [instructions.txt](instructions.txt) into your user-level `AGENTS.md` for default routing. Restart Codex and try `$automode` or `$tawfeer-plus`. The optional local checker requires PowerShell 7.

| الطلب | التصنيف المتوقع |
| --- | --- |
| ترجمة جملة | بسيط |
| تحليل جدول | متوسط |
| مراجعة مواصفات | ثقيل |
| اعتماد دفعة كبيرة بعد مراجعة عقد | ثقيل جدا |

## Limits & privacy

Model choice is advisory. Voice output depends on the client. No guaranteed savings or automatic account synchronization. Review sensitive facts locally and exclude credentials. Keep real handoffs outside this repository. For feedback use a synthetic example.

[Claude edition](https://github.com/jwmvw5tmk2-oss/claude-tawfeer-plus-public)
