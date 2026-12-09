# دليل كتابة المذكرة في قالب `Mathmtsis` (`WRITING_GUIDE.md`)

هذا الدليل يشرح لك بالعربية (مع الحفاظ على المصطلحات الأكاديمية الفرنسية) **أين تكتب كل عنصر في مذكرتك**، **الأوامر المتوافقة مع قالبك الحالي**، **أفضل الممارسات**، و**الأخطاء الشائعة التي يجب تجنبها**.

---

## الفهرس السريع للترقيم والإحالات التلقائية

في قالبك ([preamble.tex](preamble.tex)) تم تفعيل `thmtools` + `cleveref` + `natbib`:
- **الترقيم التلقائي الموحّد داخل كل قسم:** كل من `definition`, `lemma`, `proposition`, `theorem`, `corollary`, `example`, `notation`, `hypothesis`, `remark` يتشارك عدّاداً متسلسلاً واحداً (`1.2.1`, `1.2.2`, `1.2.3`...) حتى يجد القارئ أي نتيجة فوراً.
- **ترقيم المعادلات:** تلقائي حسب القسم `(1.2.1)`, `(1.2.2)` عبر `\numberwithin{equation}{section}`.
- **ترقيم الأشكال والجداول:** تلقائي حسب الفصل (`Figure 1.1`, `Tableau 1.1`).
- **الأمر الذكي `\cref` و`\Cref`:**
  - `\cref{thm:mon-thm}` ← يكتب تلقائياً `théorème 1.2.3` (وسط الجملة، مع رابط قابل للنقر).
  - `\Cref{def:ma-def}` ← يكتب تلقائياً `Définition 1.2.1` (بداية الجملة).
  - `\cref{eq:1,eq:2,eq:3}` ← يكتب تلقائياً `équations (1.2.1) à (1.2.3)`.
  - `\eqref{eq:1}` ← يكتب الرقم بين قوسين فقط `(1.2.1)`.
  - `\ref{sec:1}` ← يكتب الرقم المجرد فقط `1.2` (استعمل `\cref` بدلاً منه غالباً).
- **الاستشهاد بالمراجع (`natbib`):**
  - `\cite{Elaydi2005}` ← `[1]`، و`\cite{Elaydi2005,Agarwal2000}` ← `[1, 2]` (يُفرَز ويُضغَط تلقائياً).
  - `\citet{Elaydi2005}` ← `Elaydi [1]` (عندما يكون اسم المؤلف فاعلاً في الجملة).
- **الاختصارات الرياضية الجاهزة في `preamble.tex`:**
  `\N` ($\mathbb{N}$)، `\Nz` ($\mathbb{N}_0$)، `\Z` ($\mathbb{Z}$)، `\Q` ($\mathbb{Q}$)، `\R` ($\mathbb{R}$)، `\Rp` ($\mathbb{R}_+^*$)، `\C` ($\mathbb{C}$)، `\abs{x}` ($|x|$)، `\norm{u}` ($\|u\|$)، `\inner{u}{v}` ($\langle u,v\rangle$)، `\dd x` ($\,\mathrm{d}x$).

> **قاعدة تسمية `\label` الذهبية:** استعمل دائماً بادئات واضحة مثل `ch:`, `sec:`, `def:`, `lem:`, `prop:`, `thm:`, `cor:`, `rem:`, `ex:`, `eq:`, `fig:`, `tab:`, `app:`.

---

## 1. المقدمة العامة (`Introduction générale`)
- **الملف:** `chapters/introduction.tex`
- **مثال LaTeX:**
```latex
\unnumberedchapter{Introduction générale}

L'étude des systèmes d'équations aux différences non linéaires occupe une place
centrale en systèmes dynamiques discrets \cite{Elaydi2005,KulenovicLadas2002}.
Dans ce mémoire, nous étudions deux systèmes rationnels couplés.

Ce travail est organisé comme suit. Dans le \cref{ch:preliminaires}, nous présentons
l'état de l'art et les outils mathématiques nécessaires. Le \cref{ch:systeme1} est
consacré à l'étude analytique du premier système, tandis que le \cref{ch:systeme2}
traite l'analyse qualitative du second système.
```
- **شرح الأوامر:** `\unnumberedchapter{...}` يُنشئ عنواناً غير مرقّم ويضيفه للفهرس والترويسة مع مرساة `hyperref` صحيحة.
- **أفضل الممارسات:** بين 1 و3 صفحات؛ تشمل السياق، الإشكالية، المنهجية، وخطة المذكرة (إعلان الفصول باستخدام `\cref{ch:...}`).
- **أخطاء شائعة:** إدراج براهين طويلة أو تعاريف تقنية مفصّلة داخل المقدمة، أو كتابة رقم الفصل يدوياً (`Chapitre 2`) بدل `\cref{ch:systeme1}`.

---

## 2. الحالة الراهنة للأبحاث (`État de l'art`)
- **الملف:** `chapters/chapitre1/section1.tex`
- **مثال LaTeX:**
```latex
\section{État de l'art et motivation}\label{sec:etat-art}

\subsection{Contexte historique et travaux antérieurs}
Les systèmes rationnels d'ordre supérieur ont fait l'objet de nombreux travaux récents.
En particulier, \citet{TouafekElsayed2015} ont étudié des systèmes rationnels d'ordre deux,
tandis que \citet{GhezalZemmouri2023a} et \citet{AlthagafiGhezal2024} ont développé des
techniques de résolution explicite pour des systèmes à coefficients variables et bilinéaires.
```
- **شرح الأوامر:** `\citet{...}` يُظهر اسم المؤلف متبوعاً برقمه، وهو الأسلوب الأرقى في سرد الأعمال السابقة.
- **أفضل الممارسات:** رتّب الأعمال زمنياً أو موضوعياً، واربطها مباشرة بسؤال بحثك؛ احرص أن يكون نصف مراجعك حديثاً (أقل من 5 سنوات).
- **أخطاء شائعة:** سرد مقالات متفرقة دون ربطها بموضوعك، أو نسخ فقرات من مقالات سابقة دون إعادة صياغة واستشهاد (يُعدّ سرقة علمية).

---

## 3. التمهيدات الرياضية (`Préliminaires mathématiques`)
- **الملفات:** `chapters/chapitre1/section2.tex` و `chapters/chapitre1/section3.tex`
- **مثال LaTeX:**
```latex
\section{Définitions générales et stabilité}\label{sec:def-stabilite}

Dans cette section, nous rappelons les notions fondamentales de stabilité issues de
\cite{Elaydi2005,KocicLadas1993} qui seront utilisées dans les \cref{ch:systeme1,ch:systeme2}.
```
- **أفضل الممارسات:** لا تضع في التمهيدات إلا التعاريف والمبرهنات التي ستستعملها فعلياً لاحقاً، واذكر دائماً المصدر المرجعي لكل مبرهنة معروفة (`\begin{theorem}[{\cite[Théorème 4.1]{Elaydi2005}}]`).
- **أخطاء شائعة:** حشو 30 صفحة من أساسيات الجبر الخطي التي لا تُستخدم في الفصول اللاحقة.

---

## 4. الفصول الرئيسية (`Chapitres principaux`)
- **الملفات:**
  - `chapters/chapitre2/chapitre2.tex` (مع `section1.tex`, `section2.tex`)
  - `chapters/chapitre3/chapitre3.tex` (مع `section1.tex`, `section2.tex`)
- **مثال LaTeX (`chapitre2.tex`):**
```latex
\chapter{Étude analytique d'un système rationnel non autonome}\label{ch:systeme1}

\input{chapters/chapitre2/section1}
\input{chapters/chapitre2/section2}
```
- **شرح الأوامر:** ملف `chapitreN.tex` يبقى خفيفاً ومخصّصاً للعنوان وتمهيد قصير (فقرة واحدة اختيارية) ثم استدعاء الأقسام بـ `\input{...}` (وليس `\include` الذي يجبر على صفحة جديدة لكل قسم).
- **أفضل الممارسات:** تقسيم كل فصل إلى ملفات أقسام مستقلة يسهّل التعديل والعمل الثنائي مع زميلتك دون تعارضات.
- **أخطاء شائعة:** كتابة 40 صفحة في ملف واحد أو وضع `\begin{document}` داخل ملف فرعي.

---

## 5. الأقسام والأقسام الفرعية (`Sections et sous-sections`)
- **الملفات:** `chapters/chapitre*/section*.tex`
- **مثال LaTeX:**
```latex
\section{Transformation linéaire et ensemble interdit}\label{sec:sys1-transfo}

\subsection{Réduction linéaire par changement de variable}\label{subsec:sys1-red}

\subsubsection{Cas des coefficients constants}
```
- **شرح الأوامر:** الترقيم مفعّل تلقائياً حتى `\subsubsection` (`secnumdepth=3`)، بينما يظهر في الفهرس حتى `\subsection` (`tocdepth=2`) للحفاظ على نظافة الفهرس.
- **أفضل الممارسات:** لا تترك قسماً بـ `\subsection` واحد يتيم؛ إن كان هناك `1.1.1` فليكن هناك `1.1.2` على الأقل.
- **أخطاء شائعة:** وضع نقطتين `:` أو نقطة `.` في نهاية عناوين الأقسام، أو استخدام `\textbf{...}` لتقليد عنوان قسم بدلاً من `\subsection{...}`.

---

## 6. التعاريف (`Définitions`)
- **الملف:** داخل القسم المناسب (غالباً `chapitre1/section2.tex` أو بداية أي فصل).
- **مثال LaTeX:**
```latex
\begin{definition}\label{def:equilibre}
Un point $\bar{W} \in \R^k$ est appelé \emph{point d'équilibre} du système
$W_{n+1} = H(W_n)$ si $H(\bar{W}) = \bar{W}$.
\end{definition}
```
- **أفضل الممارسات:** أبرز المصطلح المُعرَّف بـ `\emph{...}`، واحرص أن تكون كل الرموز معرّفة بوضوح.
- **أخطاء شائعة:** دمج تعريف ومبرهنة داخل نفس البيئة، أو نسيان `\label{def:...}`.

---

## 7. المبرهنات / النظريات (`Théorèmes`)
- **الملف:** في الفصول الرئيسية (`chapters/chapitre2/` و `chapters/chapitre3/`) أو النتائج المرجعية الكبرى في الفصل 1.
- **مثال LaTeX:**
```latex
\begin{theorem}[Critère de stabilité locale]\label{thm:stab-loc}
Soit $\bar{W}$ un point d'équilibre de $W_{n+1} = H(W_n)$, où $H$ est de classe $\mathcal{C}^1$
au voisinage de $\bar{W}$. Si le rayon spectral vérifie $\rho(J(\bar{W})) < 1$, alors
$\bar{W}$ est localement asymptotiquement stable.
\end{theorem}
```
- **شرح الأوامر:** النص بين معقوفتين `[...]` اختياري ويظهر كعنوان وصفي بين قوسين بجانب رقم النظرية.
- **أفضل الممارسات:** احتفظ بـ `theorem` للنتائج الرئيسية في المذكرة فقط؛ النص يظهر تلقائياً بالمائل (`italic`) حسب العرف الرياضي.
- **أخطاء شائعة:** إطلاق تسمية `Théorème` على كل حساب بسيط أو خطوة مساعدة.

---

## 8. القضايا (`Propositions`)
- **الملف:** داخل الأقسام لتقديم نتائج مهمة ولكنها أقل مركزية من المبرهنات الرئيسية.
- **مثال LaTeX:**
```latex
\begin{proposition}\label{prop:unicite}
Sous les hypothèses de la \cref{def:equilibre}, le système admet au plus un
point d'équilibre dans $\Rp \times \Rp \times \Rp$.
\end{proposition}
```
- **أفضل الممارسات:** تُستعمل لخصائص مستقلة ومفيدة (مثل المحدودية، الرتابة، وجود نقطة التوازن).
- **أخطاء شائعة:** الخلط العشوائي بين `Proposition` و`Lemme`.

---

## 9. التمهيديات / اللمّات (`Lemmes`)
- **الملف:** مباشرة قبل النظرية أو القضية التي تعتمد عليها.
- **مثال LaTeX:**
```latex
\begin{lemma}\label{lem:matrice}
Pour toute matrice $A \in \R^{d \times d}$, on a $\lim_{n \to \infty} A^n = 0$
si et seulement si $\rho(A) < 1$.
\end{lemma}
```
- **أفضل الممارسات:** اللمّة نتيجة تقنية مساعدة تُفصل خارج البرهان الطويل لتجعله مقروءاً ومنظماً.
- **أخطاء شائعة:** كتابة لمّة دون الإشارة إليها أبداً بـ `\cref{lem:...}` داخل برهان لاحق.

---

## 10. النتائج المباشرة (`Corollaires`)
- **الملف:** مباشرة بعد `theorem` أو `proposition`.
- **مثال LaTeX:**
```latex
\begin{corollary}\label{cor:sym}
Dans le cas symétrique où tous les coefficients coïncident, l'équilibre positif
est donné explicitement par $\bar{x} = \frac{(\beta - A) + \sqrt{(\beta - A)^2 + 4\alpha B}}{2B}$.
\end{corollary}
```
- **أفضل الممارسات:** يُستعمل لحالة خاصة مهمة أو نتيجة فورية من المبرهنة السابقة (لا تحتاج برهاناً طويلاً).
- **أخطاء شائعة:** وضع نتيجة تحتاج برهاناً معقّداً ومستقلاً داخل `corollary` (مكانها `proposition` أو `theorem`).

---

## 11. الملاحظات (`Remarques`)
- **الملف:** بعد تعريف أو نظرية لتوضيح حالة حدّية أو مقارنة مع الأدبيات.
- **مثال LaTeX:**
```latex
\begin{remark}\label{rem:cas-critique}
Lorsque $\rho(J(\bar{W})) = 1$, la linéarisation ne permet pas de conclure sur
la stabilité locale de $\bar{W}$ ; une étude non linéaire directe s'impose.
\end{remark}
```
- **أفضل الممارسات:** تظهر الملاحظة بخط مستقيم (غير مائل) وتكون مقتضبة ومركّزة.
- **أخطاء شائعة:** إخفاء شرط رياضي أساسي داخل ملاحظة بدلاً من ذكره في نص النظرية.

---

## 12. الأمثلة (`Exemples`)
- **الملف:** في نهاية كل قسم أو في قسم المحاكاة العددية لتوضيح النظريات عملياً.
- **مثال LaTeX:**
```latex
\begin{example}\label{ex:num1}
Considérons les paramètres $\alpha = 1.5$, $\beta = 0.7$, $A = 2.2$ et $B = 0.5$.
Les conditions du \cref{thm:stab-loc} sont vérifiées et la trajectoire converge
vers l'équilibre positif.
\end{example}
```
- **أفضل الممارسات:** اربط كل مثال عددي بالرقم الدقيق للنظرية التي يتحقق منها (`\cref{thm:...}`) وبالشكل الموافق (`\cref{fig:...}`).
- **أخطاء شائعة:** اختيار أرقام عشوائية لا تحقق فرضيات النظرية!

---

## 13. البراهين (`Démonstrations / Preuves`)
- **الملف:** مباشرة بعد `lemma`, `proposition`, `theorem`, أو `corollary`.
- **مثال LaTeX:**
```latex
\begin{proof}
Soit $(x_n)_{n \in \Nz}$ une solution positive. D'après la \cref{prop:unicite}
et l'\cref{eq:sys-base}, on obtient pour tout $n \ge 0$ :
\begin{align}
\norm{W_{n+1} - \bar{W}}
  &\le \norm{J(\bar{W})} \norm{W_n - \bar{W}} + o(\norm{W_n - \bar{W}}). \label{eq:err}
\end{align}
Comme $\rho(J(\bar{W})) < 1$, le résultat découle du \cref{lem:matrice}.
\end{proof}
```
- **شرح الأوامر:** يبدأ البرهان تلقائياً بـ **Preuve.** وينتهي بمربع أسود ممتلئ ($\blacksquare$) وفق معيار جامعة ميلة.
- **أفضل الممارسات:** إذا انتهى البرهان بمعادلة معروضة، ضع `\qedhere` في آخر سطر داخل `equation` أو `align` حتى لا ينزل المربع إلى سطر فارغ.
- **أخطاء شائعة:** كتابة `\textbf{Preuve :}` يدوياً بدلاً من بيئة `\begin{proof}...\end{proof}`.

---

## 14. المعادلات والرموز الرياضية (`Équations et notations`)
- **الملفات:** في جميع الفصول (مع تسجيل الرموز الجديدة في `frontmatter/notations.tex`).
- **مثال LaTeX:**
```latex
\begin{equation}\label{eq:sys-base}
x_{n+1} = \frac{c_n x_{n-1}}{a_n + b_n y_n x_{n-1}}, \qquad
y_{n+1} = \frac{d_n y_{n-1}}{\alpha_n + \beta_n x_n y_{n-1}}, \qquad n \in \Nz.
\end{equation}

\begin{align}
u_{n+1} &= \frac{a_n}{c_n} v_n + \frac{b_n}{c_n}, \label{eq:lin-u} \\
v_{n+1} &= \frac{\alpha_n}{d_n} u_n + \frac{\beta_n}{d_n}. \label{eq:lin-v}
\end{align}
```
- **شرح الأوامر:** استعمل `equation` لمعادلة واحدة مرقّمة، `equation*` لمعادلة غير مرقّمة، و`align` لعدة معادلات محاذاة عند `&=`.
- **أفضل الممارسات:**
  - المعادلة جزء من الجملة الفرنسية؛ لا تنس علامات الترقيم (`,` أو `.`) في نهايتها.
  - لا تترك سطراً فارغاً قبل `\begin{equation}` أو بعده إلا إذا أردت بداية فقرة جديدة.
  - استعمل `\nonumber` في سطر داخل `align` لا تحتاج لترقيمه.
- **أخطاء شائعة:** استعمال `$$...$$` أو `eqnarray` (كلاهما قديم ويُفسد التباعد؛ استعمل `\[...\]` و`align` دائماً)، أو كتابة `sin(x)` بدل `\sin(x)`.

---

## 15. الجداول والأشكال (`Tableaux et figures`)
- **الملفات:** الصور داخل مجلد `figures/`، واستدعاؤها داخل `section*.tex` المناسب.
- **مثال جدول (`booktabs`):**
```latex
\begin{table}[htbp]
\centering
\caption{Comparaison des valeurs d'équilibre selon les paramètres.}\label{tab:eq}
\begin{tabular}{@{}cccc@{}}
\toprule
Cas & $\alpha$ & $\beta$ & $\bar{x}$ \\
\midrule
1 & 1.5 & 0.7 & 0.7811 \\
2 & 2.0 & 0.5 & 0.9124 \\
\bottomrule
\end{tabular}
\end{table}
```
- **مثال شكل (صورة أو رسم `pgfplots`):**
```latex
\begin{figure}[htbp]
\centering
\includegraphics[width=0.82\textwidth]{figures/trajectoire_sys1.png}
\caption{Comportement asymptotique des solutions $(x_n, y_n)$ du système 1.}\label{fig:sys1}
\end{figure}
```
- **أفضل الممارسات:**
  - ضع `\caption` **فوق** الجدول (`table`) و**تحت** الشكل (`figure`).
  - ضع `\label` دائماً **بعد** `\caption` (وإلا سيشير `\cref` إلى رقم القسم خطأً!).
  - اذكر كل جدول وشكل في النص صراحة (`comme le montre la \cref{fig:sys1}`).
  - تجنّب الخطوط العمودية `|` داخل الجداول؛ خطوط `booktabs` (`\toprule`, `\midrule`, `\bottomrule`) هي المعيار الأكاديمي.
- **أخطاء شائعة:** وضع `\label` قبل `\caption`، أو استخدام `[H]` بقوة مما يترك فراغات كبيرة في الصفحات.

---

## 16. المراجع (`Bibliographie`)
- **الملفات:** أضف البيانات في `backmatter/references.bib`، واستشهد بها داخل الفصول عبر `\cite{...}` أو `\citet{...}`.
- **مثال إدخال في `references.bib`:**
```bibtex
@article{HalimTouafekYazlik2015,
  author  = {Yacine Halim and Nouressadat Touafek and Yasin Yazlik},
  title   = {Dynamic behavior of a second-order nonlinear rational difference equation},
  journal = {Turkish Journal of Mathematics},
  volume  = {39},
  number  = {6},
  pages   = {1004--1018},
  year    = {2015},
  doi     = {10.3906/mat-1503-80}
}
```
- **أفضل الممارسات:**
  - استعمل `--` (شرطتان) لمدى الصفحات `1004--1018`.
  - ضع أسماء الأعلام داخل `{...}` في العنوان (`{P}oincar{\'e}`, `{F}ibonacci`) ليحافظ BibTeX على الحروف الكبيرة.
  - أضف حقل `doi` أو `url` كلما وُجد وتحقّق منه قبل إضافته.
  - **مبدأ التطابق التام:** كل مرجع في `Bibliographie` يجب أن يكون مستشهداً به في النص (وهذا ما يضمنه `BibTeX` تلقائياً).
- **أخطاء شائعة:** اختراع DOI غير محقق، نسيان تشغيل `bibtex` بعد إضافة مرجع جديد، أو كتابة المراجع يدوياً بـ `\bibitem`.

---

## 17. الملاحق (`Annexes`)
- **الملف:** `backmatter/annexes.tex`
- **مثال LaTeX:**
```latex
\chapter{Programmes de simulation numérique}\label{app:programmes}

Cette annexe présente les scripts utilisés pour générer les figures des
\cref{ch:systeme1,ch:systeme2}.
```
- **أفضل الممارسات:** تُخصّص الملاحق للعناصر الداعمة غير الضرورية في صلب البرهان (أكواد Python/MATLAB، جداول عددية موسّعة، حسابات جبرية طويلة جداً).
- **أخطاء شائعة:** وضع برهان رئيسي في الملحق، أو ترك ملحق فارغ عند الطباعة النهائية.

---

## 18. الخاتمة العامة (`Conclusion générale`)
- **الملف:** `chapters/conclusion.tex`
- **مثال LaTeX:**
```latex
\unnumberedchapter{Conclusion générale}

Dans ce mémoire, nous avons étudié deux systèmes d'équations aux différences
non linéaires. Dans le \cref{ch:systeme1}, nous avons obtenu des formules explicites
et caractérisé l'ensemble interdit. Dans le \cref{ch:systeme2}, nous avons établi
des critères de stabilité locale et globale.

En perspective, il serait intéressant d'étendre cette étude au cas des coefficients
périodiques ou aux systèmes d'ordre arbitraire $k \ge 3$.
```
- **أفضل الممارسات:** من 2 إلى 4 صفحات؛ تذكّر بالإشكالية، تلخّص أبرز النتائج المحققة دون تكرار البراهين، وتختتم بآفاق بحثية مفتوحة (`Perspectives`).
- **أخطاء شائعة:** إدخال تعاريف أو نظريات جديدة تماماً في الخاتمة، أو نسخ المقدمة حرفياً.

---

## أوامر الترجمة (Compilation)

على **Overleaf**: يكفي النقر على **Recompile** (المحرك الافتراضي `pdfLaTeX`).

محلياً من الطرفية داخل مجلد `Mathmtsis`:
```bash
make          # ترجمة المذكرة كاملة (pdflatex + bibtex + pdflatex x2)
make demo     # ترجمة ملف المعاينة layout_demo.pdf
make clean    # تنظيف الملفات المؤقتة
```
أو يدوياً:
```bash
pdflatex main.tex
bibtex main
pdflatex main.tex
pdflatex main.tex
```
