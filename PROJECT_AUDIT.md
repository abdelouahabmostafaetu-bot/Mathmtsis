# التدقيق الشامل للمشروع (`PROJECT_AUDIT.md`)

> **المستودع:** `Mathmtsis` — قالب مذكرة ماستر في الرياضيات (جامعة عبد الحفيظ بوالصوف – ميلة)  
> **النسخة الاحتياطية قبل التدقيق:** محفوظة في سجل Git عند الالتزام `35a7203` + نسخة كاملة في مجلد العمل المؤقت.

---

## 1. جرد ملفات المشروع ووظيفة كل ملف

### أ) الملفات الجذرية (`Root`)
| الملف | الوظيفة | هل تعدّله؟ |
|---|---|---|
| `main.tex` | نقطة الدخول الرئيسية للمذكرة (`\documentclass[12pt,a4paper,oneside]{book}`)؛ يجمع `frontmatter` ثم `mainmatter` ثم `appendix` ثم `backmatter`. | **فقط عند إضافة/حذف فصل كامل**. |
| `preamble.tex` | جميع الحزم، الهوامش، الخطوط، الترويسات، تصميم الفصول، الترقيم التلقائي (`thmtools` + `cleveref`)، والماكروهات الرياضية المختصرة. | **لا تعدّله يومياً** (إلا لتغيير خط أو إضافة حزمة ضرورية). |
| `layout_demo.tex` / `layout_demo.pdf` | ملف معاينة تجريبي مستقل (\emph{DEMONSTRATION CONTENT}) يوضح شكل القالب كاملاً بمثال كلاسيكي عام. | **للمعاينة فقط** (ليس جزءاً من مذكرتك). |
| `Makefile` | أتمتة أوامر الترجمة (`make`، `make demo`، `make clean`). | لا يحتاج تعديلاً. |
| `.gitignore` | يمنع رفع الملفات المؤقتة (`.aux`, `.log`, `.toc`, `.bbl`...) إلى GitHub. | لا يحتاج تعديلاً. |
| `PROJECT_AUDIT.md` | تقرير التدقيق الفني هذا. | للقراءة فقط. |
| `WRITING_GUIDE.md` | الدليل التطبيقي الكامل للكتابة بالفرنسية داخل القالب. | مرجعك اليومي أثناء الكتابة. |

### ب) مجلد الصفحات التمهيدية (`frontmatter/`)
| الملف | الوظيفة | هل تعدّله؟ |
|---|---|---|
| `frontmatter/titlepage.tex` | صفحة الغلاف الرسمية لجامعة ميلة (الإطار المزدوج، الشعار، العنوان، الطلبة، لجنة المناقشة). | **نعم** (عدّل `N° Réf`، أسماء الرئيس والممتحن، وتاريخ المناقشة). |
| `frontmatter/dedicace.tex` | صفحة الإهداء (`Dédicace`). | **نعم**. |
| `frontmatter/remerciements.tex` | صفحة الشكر (`Remerciements`). | **نعم**. |
| `frontmatter/abstract_fr.tex` | الملخص بالفرنسية (`Résumé`) + الكلمات المفتاحية + تصنيف `MSC 2020`. | **نعم**. |
| `frontmatter/abstract_en.tex` | الملخص بالإنجليزية (`Abstract`) + `Keywords` + `MSC 2020`. | **نعم**. |
| `frontmatter/abstract_ar.tex` | يدرج `abstract_ar.pdf` داخل المذكرة عبر `\includepdf`. | **لا تعدّله**. |
| `frontmatter/abstract_ar.pdf` | ملف PDF لصفحة الملخص العربي. | **نعم** (استبدله بملف PDF لملخصك العربي النهائي). |
| `frontmatter/contents.tex` | يولّد `Table des matières` تلقائياً. | **لا تعدّله أبداً**. |
| `frontmatter/listfigures.tex` | يولّد `Table des figures` تلقائياً. | **لا تعدّله أبداً**. |
| `frontmatter/listtables.tex` | يولّد `Liste des tableaux` تلقائياً. | **لا تعدّله أبداً**. |
| `frontmatter/notations.tex` | جدول الرموز والاختصارات (`Notations et abréviations`). | **نعم** (أضف أي رمز جديد تستعمله). |

### ج) مجلد الفصول (`chapters/`)
| الملف | الوظيفة | هل تعدّله؟ |
|---|---|---|
| `chapters/introduction.tex` | المقدمة العامة (`Introduction générale`). | **نعم**. |
| `chapters/chapitre1/chapitre1.tex` | عنوان الفصل 1 ويستدعي أقسامه الثلاثة. | عدّل العنوان فقط عند الحاجة. |
| `chapters/chapitre1/section1.tex` | `1.1 État de l'art et motivation`. | **نعم**. |
| `chapters/chapitre1/section2.tex` | `1.2 Définitions générales et stabilité`. | **نعم**. |
| `chapters/chapitre1/section3.tex` | `1.3 Outils algébriques et asymptotiques`. | **نعم**. |
| `chapters/chapitre2/chapitre2.tex` + `section1.tex`, `section2.tex` | الفصل 2 (دراسة النظام الأول) وأقسامه. | **نعم**. |
| `chapters/chapitre3/chapitre3.tex` + `section1.tex`, `section2.tex` | الفصل 3 (دراسة النظام الثاني) وأقسامه. | **نعم**. |
| `chapters/conclusion.tex` | الخاتمة العامة (`Conclusion générale`). | **نعم**. |

### د) مجلد الملاحق والمراجع والأشكال (`backmatter/` و `figures/`)
| الملف | الوظيفة | هل تعدّله؟ |
|---|---|---|
| `backmatter/annexes.tex` | الملاحق (`Annexe A`: أكواد Python/MATLAB أو حسابات طويلة). | **نعم** (أو احذف استدعاءه من `main.tex` إن لم تحتجه). |
| `backmatter/references.bib` | قاعدة بيانات المراجع بصيغة BibTeX (13 مرجعاً حقيقياً موثّقاً). | **نعم** (أضف مراجعك الجديدة هنا). |
| `figures/entete_mesrs.png` | الترويسة الوزارية الرسمية بالعربية والفرنسية. | **لا تعدّله**. |
| `figures/logo_mila.png` | الشعار الرسمي لجامعة ميلة. | **لا تعدّله**. |

---

## 2. الأخطاء والمشكلات والنواقص التي كشفها التدقيق (وتم إصلاحها)

### أ) أخطاء تقنية وروابط داخلية (`hyperref` و `LaTeX`)
1. **خلل روابط الفهرس للفصول غير المرقّمة:** سابقاً كانت ملفات `dedicace.tex`, `remerciements.tex`, `abstract_fr.tex`, `abstract_en.tex`, `notations.tex`, `introduction.tex`, `conclusion.tex` تستعمل `\chapter*{...}` ثم `\addcontentsline` دون `\clearpage\phantomsection`، مما يجعل النقر على الرابط في الفهرس يقفز للصفحة السابقة.  
   **الإصلاح:** إنشاء الأمر الموحّد `\unnumberedchapter{...}` في `preamble.tex` وتطبيقه على جميعها، وإضافة `\clearpage\phantomsection` في `abstract_ar.tex`.
2. **تكرار كلمة `Annexe A` في الملحق:** كان `backmatter/annexes.tex` يحتوي `\chapter{Annexe A}`، ومع تصميم الفصل يصبح `A | Annexe A`.  
   **الإصلاح:** تغييره إلى `\chapter{Programmes et compléments de calcul}\label{app:programmes}`.
3. **غياب `.gitignore` وأتمتة الترجمة (`Makefile`):** كان أي تشغيل محلي لـ `pdflatex` يملأ المستودع بـ 12 ملفاً مؤقتاً.  
   **الإصلاح:** إضافة `.gitignore` و`Makefile`.

### ب) تدقيق الببليوغرافيا (`backmatter/references.bib`)
1. **خطأ مؤلف حقيقي تم اكتشافه وتصحيحه:** المرجع السابق `Elsayed2015` (*On a second order rational systems of difference equations*, *Hokkaido Mathematical Journal*, 44(1), 2015, 29–45) كان يذكر مؤلفاً واحداً فقط (`E. M. Elsayed`)، بينما المؤلفان الفعليان المنشوران في Project Euclid هما **`Nouressadat Touafek and Elsayed M. Elsayed`** (مفتاحه الآن `TouafekElsayed2015` مع DOI موثّق `10.14492/hokmj/1470052352`).
2. **غياب دعم `DOI` و`URL` وفرز الاستشهادات:** كان `main.tex` يستعمل `\bibliographystyle{plain}` الذي يتجاهل حقول `doi` و`url`.  
   **الإصلاح:** الترقية إلى `\usepackage[numbers,sort&compress]{natbib}` + `\usepackage{doi}` + `\bibliographystyle{plainnat}`، وإضافة معرّفات **DOI / URL / ISBN** موثّقة لجميع المراجع القابلة للتحقق، وإضافة المرجع الكلاسيكي `Pituk2002` (مبرهنة Poincaré–Perron).
3. **مراجع لم يُستشهد بها بعد:** جميع المراجع الـ 13 في `references.bib` غير مستشهَد بها بعد في فصول `main.tex` (لأن الفصول ما تزال فارغة بانتظار كتابتك)، وستظهر تلقائياً في صفحة `Bibliographie` بمجرد كتابة `\cite{...}` أو `\citet{...}` داخل فصولك.

### ج) تدقيق التصميم والطباعة (`Design & Typography`)
1. **تحسين التبرير الطباعي (`microtype`):** إضافة `microtype` لمنع تجاوز الأسطر (Overfull `\hbox`) وتحسين تناسق الكلمات الفرنسية.
2. **تحسين المعادلات الطويلة (`mathtools` + `\allowdisplaybreaks`):** استبدال `amsmath` بـ `mathtools` (يحمّل `amsmath` ويضيف `\DeclarePairedDelimiter` و`\coloneqq`)، وتفعيل `\allowdisplaybreaks` للسماح بتقسيم البراهين الطويلة عبر الصفحات دون فراغات قبيحة.
3. **تنسيق تسميات الأشكال والجداول والقوائم:** إضافة `caption` (`labelfont=bf, font=small, labelsep=endash`) و`subcaption` و`enumitem` و`pgfplots` و`bookmark` مع تعبئة `pdftitle` و`pdfauthor` في `hypersetup`.
4. **أسلوب الصفحة الأولى لكل فصل:** تعريف `\fancypagestyle{plain}` بوضوح لضمان إخفاء خط الترويسة في الصفحة الأولى من كل فصل والإبقاء على رقم الصفحة في الأسفل.
5. **إضافة قسم صريح لـ `État de l'art`:** إضافته كقسم `1.1` في الفصل الأول ليتوافق مع المنهجية الأكاديمية الكاملة.
6. **تقييم شامل للتصميم الحالي:**
   - الهوامش (`3.5cm` يمين/يسار، `3cm` أعلى/أسفل) والخط (`pxfonts`، `12pt`) وتباعد الأسطر (`1.5`) مطابقة تماماً لمعايير جامعة ميلة.
   - لوحة الألوان محصورة في لونين أكاديميين هادئين (`EgyptBlue` و`ForestGreen`) دون إفراط بصري.
   - عناوين الفصول (النمط 3: رقم كبير + خط عمودي) نظيفة، حديثة، ومحافظة على الطابع الرياضي الرصين.

---

## 3. ما الذي يبقى عليك إكماله قبل التسليم النهائي؟
- تعبئة `N° Réf`، أسماء رئيس اللجنة والممتحن، وتاريخ المناقشة الدقيق في `frontmatter/titlepage.tex`.
- التحقق من التهجئة الرسمية لاسمك (`Abdelouahab Mostafa`)، زميلتك (`Khebbat Roumaissa`)، ورتبة المشرف (`MCA` أو `Prof`) في `titlepage.tex`.
- استبدال `frontmatter/abstract_ar.pdf` بملخصك العربي النهائي.
- كتابة محتوى: `dedicace.tex`, `remerciements.tex`, `introduction.tex`, الفصول 1–3, `conclusion.tex`, و`annexes.tex` (عند الحاجة).
