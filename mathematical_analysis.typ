#import "@local/notes:0.1.0": *


#show: conf.with(
    title: [Математический анализ],
    term: [1 семестр],
    period: [сентябрь --- декабрь 2026],
)


= Поле вещественных чисел.
#lecture("04.09.2026")

#remark[
    Актуальная бесконечность --- всё перед нами, от начала до конца ($NN$); становящаяся --- алгоритм до заданного числа, процесс.
]

== Язык кванторов и действия над множествами

#definition[
    $A$ и $B$ --- множества универсального множества $U$.
    1. Пересечение: $A inter B = {x in U | (x in A) or (x in B)}$
    2. Объединение: $A union B = {x in U | (x in A) or (x in B)}$
    3. Разность: $A \ B = {x in U | (x in A) and (x cancel(in) B)}$
    4. Симметрическая разность: $A triangle B = {(A \\ B) union (B \\ A)}$
    5. Дополнение множества $A$ до $X$: $X \\ A$; $A$ до $U$: $U\\A = overline(A)$
]

== Сравнение множеств:
1. $A subset B <=> forall x in A: x in B$
2. $A = B <=> (A subset B) and (B subset A)$

== Законы де Моргана
1. $overline(A union B) = overline(A) inter overline(B)$
2. $overline(A inter B) = overline(A) union overline(B)$


Пусть $A$ --- множество индексов.

$ {Y_alpha}_(alpha in A) " " dash.em " семейство множеств" $
$ limits(U)_(alpha in A) " " dash.em " объединение" $

#theorem[

    $X \\ (limits(U)_(alpha in A) Y_alpha) = limits(inter)_(alpha in A) (X \\ Y_alpha)$

    $not (forall x: exists y:P(x,y)) <=> exists x: forall y: overline(P(x, y))$, где $P(x,y)$ --- просто утверждение, зависящее от $x$ и $y$.
]

#proof[

  $"Пусть" x in X \\ (limits(U)_(alpha in A) Y_alpha)<=>$
   $ <=>(x in X) and (x cancel(in) limits(U)_(alpha in A) Y_alpha) <=>\ <=>(x in X) and (forall alpha in A: x in Y_alpha) <=> forall alpha in A: (x in X) and (x cancel(in) Y_alpha) <=>\ <=> forall alpha in A: x in (x\\Y_alpha) <=> x in limits(inter.big)_(alpha in A) (x \\ Y_alpha)$
]

== Декартово произведение множеств
#definition[
  Декартовым произведением множеств $A$ и $B$ называют множество, состоящее из упорядоченных пар:
  $ A times B = {(a,b) | a in A and b in B} $
]

#example[
  рис.1
]

== Свойства
#property("Отсутствие коммутативности")[
  $ A times B != B times A $
]

#property[Дистрибутивность][
  $ A times (B inter C) = (A times B) inter (A times C) $
  $ A times (B union C) = (A times B) union (A times C) $
]

Множества не упорядочены, все элементы уникальны.

== Отображение (функция)

рис.2

#definition[
  $X$ и $Y$ --- множества.

  $f: X -> Y$ называется правило, которое каждому элементу $x in X$ сопоставляет единственный элемент $y = f(x) in Y$.
]

#definition[
  Если $y = f(x)$, то $y$ --- образ $x$ при этом отображении, а $x$ --- прообраз $y$ (при отображении $f$).
]

#definition[
  Областью определения $"Dom" (f)$ называют множество $X$.

  $Y$ называют областью прибытия.
]

#definition[
  Областью значений или образом $f$ называется множество тех элементов $Y$, которые имеют прообраз в $X$.

  $ "Im" (f) = f(X) = {y in Y | exists x in X: f(x) = y} $

  $"Im"$ здесь --- образ, т.е. всё, что получается под воздействием $f$.
]

#remark[
  $"Im" (f) subset Y$
]

#example[
  $f(x) = x^2 quad f: [-1; 1]->RR quad "Im" (f) = [0;1]$
]

== Образ и прообраз при отображении
$ f: X -> Y $

#definition[
  Образом множества $A subset X$ при отображении $f$ называется множество $f(A) = { y in Y | exists x in A: y = f(x)}$
]

#definition[
  Полным прообразом множества $B subset Y$ при отображении $f$, где $Y$ --- область прибытия, называют множество $f^(-1) (B) = {x in X | exists y in B: f(x) = y}$.
]

== Неравноправие операций
#theorem[
  Прообраз дистрибутивен относительно операций объединения и пересечения, а образ только относительно операций объединения.
  $ f^(-1) (A union B) = f^(-1) (A) union f^(-1) (B) $
  $ f^(-1) (A inter B) = f^(-1) (A) inter f^(-1) (B) $
  $ f(A union B) = f(A) union f(B) $
  $ f(A inter B) subset f(A) inter f(B) $
]

#exercise[
  Доказать.
]

#lecture[11.09.2026]
== Классификация отображений

#definition[
  $ f: A -> B $
  $f$ называется инъективным отображением (инъекция, мономорфизм) $<=> f$ двум разным элементам $A$ сопоставляет два разных элемента $B$. Переводит разные $x_1, x_2 in A$ в разные $f(x_1), f(x_2) in B$.

  $ forall x_1, x_2 in A: x_1 != x_2: f(x_1) != f(x_2) $

  Т.е.:
  $ f(x_1) = f(x_2) <=> x_1 = x_2 $
]

#definition[
  $f$ называется сюръекцией (эпиморфизм) $<=>$
  $ <=> forall y in B: exists x in A: f(x) = y $
  Т.е.:
  $ f(x) = Y $
]

#example[
  $ f(x) = x^2 $
  - $f[0;1] -> [0;4]$ --- инъективно
  - $f[-1;2] -> [0;4]$ --- сюръективно (не инъективно, т.к. $limits(-1^2)_x = limits(1^2)_x = limits(1)_y$
]

#definition[
  $f$ называется биекцией, если оно является инъективным и сюръективным.
]

#example[
  $f(x) = x^2 quad f: [0;1] -> [0;1]$
]

== Композиция отображений

#definition[
  $f: X -> Y quad g: Y->Z$, причём $f(X) = Y$. Тогда композицией $f$ и $g$ называется отображение: $g compose f: X -> Z$, которое определяется: $g compose f(x) = g(f(x))$.
]

== Ассоциативность композиции
#theorem[Ассоциативность композиции][
  $f: X -> Y quad g: Y->Z quad h: Z->W =>$

  $ h compose (g compose f) <=> (h compose g) compose f $
]

#exercise[
  Доказать.

  $h compose (g compose f): h(g(f(x)))$

  $(h compose g) compose f => t = h(g(x)) quad t(f)$
]

#definition[
  Отображение $id_X: X -> X$ называется тождественным, если:
  $ forall x in X: id_X (x) = x $
]

== Обратное отображение и критерий его существования

#definition[
  Пусть $f: X-> Y quad g: Y->X$.

  Отображение $g$ называется обратным к $f <=>$ $ <=>f compose g = id_Y "и" g compose f = id_X $

Т.е. $f(g(Y)) = f(X) = Y = id_Y$

$g = f^(-1)$ --- обозначение
]

== Критерий
#theorem[
  $f: X->Y$ обратимо $<=> f$ --- биективно.
]
#proof[

  $=>$

  $f$ обратимо.
  + Докажем инъективность.

    Пусть $f(x_1) = f(x_2)$. Применим $f^(-1): f^(-1)(f(x_1)) = f^(-1)(f(x_2)) => x_1 = x_2$

  + Докажем сюръективность.

    $exists y in Y$. Применим $f^(-1): f^(-1)(y) = x => f(f^(-1)(y)) = f(x) => y = f(x)$ --- сюръекция.

  $arrow.double.l$

  $f$ биективно.

  Пусть $f(x) = y$. Тогда пусть $g: Y -> X: g(y) = x$. Т.к. $f$ сюръективно, $g$ задано $forall y in Y$; $f$ биективно $=> exists! x = g(y)$

  $g(f(x)) = x quad f(g(y)) = y$
]

== Аксиоматика Пеано и определение натурального ряда ($NN$)

Пусть $NN$ --- непустое множество, на котором задано отображение $S: NN -> NN$.

#definition[
  Множество $NN$ с выбранным элементом 1 называется натуральным рядом, если для него выполняется 5 аксиом.
]

#axiom[
  Существует 1: $1 in NN$.
]

#axiom[
  Замкнутость относительно следования: $forall n in NN: S(n) in NN$.
]

#axiom[
  $forall n in NN: S(n) != 1$ --- у 1 нет прообраза, несюръективное отображение.
]

#axiom[
  $forall n_1 != n_2: S(n_1) != S(n_2)$, т.е. $S$ --- инъективно.
]

#axiom[
  Индукция: не бывает множеств, меньших $NN$, обладающих теми же свойствами.

  #align(center)[
    $forall M subset NN$, если $1 in M$ и $forall n in M$, то $S(n) in M => M = NN$.

    или же

    $(1 in M) and (forall n: S(n) in M) => M = NN$
  ]
]

#example[
  Если нет аксиомы 4.

  $ M = {1;2} quad S(1) = 2 quad S(2) = 2 $
]

#example[
  Если нет аксиомы 5.
  $ M = NN union {a; b} quad S(a) = b quad S(b) = a $
]

== Классический принцип математической индукции

#theorem[
  Утверждение $P(n) quad n in NN$ истинно $forall n$, если выполнены условия:
  + База индукции: $P(1)$ --- истинно.
  + Индукционный переход: $forall n in NN: P(n) = T => P(n+1) = T$, где $P(n)$ --- предикат, $T$ --- истинное значение.
]
#proof[
  Пусть $M = {n | P(n) = T}$. Для $M$ выполнена 5-я аксиома.
]

== Рекурсивное определение арифметических действий
#definition[
  Сложением $(+)$ в $NN$ называется бинарная операция, задаваемая рекурсивно:
  + $m+1 = S(m)$
  + $m+S(n) = S(m+n)$ --- рекурсия, где $n$ --- предшествующее. $forall m,n in NN$.
]

#definition[
  Произведением $(dot)$ в $NN$ называется операция, задаваемая рекурсивно:
  + $m dot 1 = m$
  + $m dot S(n) = m dot (n+1) = m+m dot n$
]

#remark[
  Коммутативность, ассоциативность и дистрибутивность умножения и сложения доказываются по индукции.
]

== Отношение линейного порядка на $NN$
#definition[
  Отношение строгого линейного порядка на $NN$ ($<$) задаётся условием: $n < m <=> exists k in NN: m = n + k$ ($0$ здесь не входит в $NN$).
]

== Теорема о вполне упорядоченности множества $NN$
#theorem[
  $forall A subset NN: (A != nothing): exists m_0 in A: forall m in A: m_0 <= m$, т.е. $(m_0 < m) or (m_0 = m)$
]

#exercise[
  Доказать.

  $B = {n | forall a in A: n < a}$
]

== Сильный метод математической индукции
#theorem[
  Утверждение $P(n)$ истинно $forall n in NN$, если:
  + База: $P(1)$ истинно.
  + Индукционный переход: если $P(1), P(2), ..., P(n)$ истинны $=> P(n+1)$ истинно.

]

#example[
  Числа Фибоначчи.

  $F_1 = 1 quad F_2 = 2 quad F_n = F_(n-1) + F_(n-2) wide n = 3, ...$

  Нам не хватает индукционного предположения об одном предыдущем, надо из двух, поэтому сильный ММИ.
]

== Примеры применения ММИ
#example[
  Неравенство Бернули:
  $ (1+x)^n >= 1 + x n wide x > -1 quad n in NN $

  + База: $n = 1 quad 1 + x >= 1 + x$.
  + Переход:
    $(1+x)^(n+1) >= 1 + x(n+1)$ --- надо прийти сюда

    $(1+x)^n >= 1 + x n$

    $(1+x)^n (1+x) >= (1 + x n)(1+x)$

    $(1+x)^n (1+x) >= 1 + x k + x + underbrace(x^2 k, >= 0)$ (можно выкинуть, т.к. знак нер-ва $>=$)

    $(1+x)^(n+1) >= x(1+k)+1$
]

#example[
  Бином Ньютона:
  $(a+b)^n = sum_(k=0)^n C_n^k a^(n-k) b^k$, где $C_n^k = frac(n!, k! (n-k)!) quad n in NN$

  Используем $C_(n+1)^k = C_n^k + C_n^(k-1)$

  Треугольник Паскаля:
  
  рис.3
]

== Мощность множества
#definition[
  Множества $X$ и $Y$ называют равномощными, если существует биекция $X -> Y$.

  Если $X$ и $Y$ равномощны: $X tilde Y$ или $abs(X) = abs(Y)$.
]

#definition[
  Мощность множества --- называние класса равномощных множеств, к которому оно принадлежит.
]

=== Свойства отношения равномощности

#property[Рефлексивность][
  Множество всегда равномощно самому себе:
  $ X tilde X $
]

#property[Симметричность][
  $ X tilde Y => Y tilde X $
]

#property[Транзитивность][
  $ X tilde Y and Y tilde Z => X tilde Z $
]

#definition[
  $A$ называется счётным, если $A tilde NN$ (элементы $A$ можно занумеровать).
  $ abs(NN) = aleph_0" "dash.em" алеф-ноль" $
]

#example[Парадокс Дедекинда][
  $ NN tilde 2 NN $
  $2 NN = {2, 4, 6, ...} quad NN = {1, 2, 3, ...}$

  Биекция $phi: NN -> 2 NN quad phi(n) = 2 n$.
]

#example[
  $(0;1)tilde (0; +oo)$

  Биекция: $phi(x) = 1/x - 1$
]

== Сравнение мощностей. Теорема Кантора-Бернштейна
#definition[
  $abs(A) <= abs(B) <=> exists$ инъективное отображение $A->B$.

  рис.4
]

#definition[
  $abs(A) >= abs(B) <=> exists$ сюръекция $A->B$
  рис.5
]


#theorem[
  $abs(A) <= abs(B)$ и $abs(B) <= abs(A) => abs(A) = abs(B)$
]

#example[
  $(0;1) tilde [0;1]$

  $phi: (0;1) -> [0;1] quad phi(x) = (x+1)/3$

  $psi: [0;1] -> (0;1) quad psi(x) = (x+1)/3$

  $phi$, $psi$ --- инъективны

  Тогда $abs([0;1]) >= abs((0;1))$ и $abs((0;1)) >= abs([0;1]) => (0;1) tilde [0;1]$
]

#example[
  Биекция: $f: [0;1] -> (0;1)$.

  ${1/2^n} quad 1/2, 1/4, 1/8, ...$

  $f: 0->1/2 quad 1->1/4 quad 1/2^n -> 1/2^(n+2) quad n = 1, 2, ...$ --- назначим такую биекцию.

  $forall x != 1/2^n: f(x) = x$
]

== Свойства счётных множеств
#property[
  Любое подмножество счётного множества либо конечно, либо счётно (НБЧС = не более, чем счётно).
]

#property[
  Любое бесконечное подмножество счётного множества счётно.
]

#property[
  Удаление конечного подмножества из счётного множества не меняет мощность счётного множества.
]

#theorem[О счётности объединения][
  Счётное объединение счётных множеств счётно.
]

#proof[
  ${A_k}_(k=1)^(oo) quad A_k = {a_(k 1), a_(k 2), a_(k 3), ...}$
]


- Диагональ 1: $a_11 quad i+j = 2$
- Диагональ 2: $a_21; a_12 quad i+j = 3$
- Диагональ 3: $a_31; a_22; a_13 quad i+j = 4$

рис.6

#lecture[18.09.2026]
== Счётность множества $QQ$

$ QQ = {p/q "несокр." | p in ZZ, q in NN} $

#theorem[
  $abs(QQ) = aleph$ --- счётное множество

  $ QQ tilde NN $
]

#proof[
  $Q -> ZZ times NN quad p/q -> (p,q)$

  $ZZ tilde NN: {0, 1, -1, 2, -2, ...}$

  $ZZ times NN tilde NN$
]

#definition[
  $A$ --- множество.

  Булеаном $A$ называют множество всех подмножеств $A$.

  $ 2^A = cal(P)(A) $
]

#theorem[Кантора, башня Кантора][
  $ abs(A) < abs(cal(P)(A)) $
]

#proof[
  Инъекция $A -> cal(P)(A): a -> {a} in cal(P)(A)$.

  Сюръекция $cancel(exists)$. От противного: пусть $exists$ сюръекция $g: A -> cal(P)(A)$.

  - $forall X in cal(P)(A): exists x in A: g(x) = X$
  - Построим множество $B = {x in A | x cancel(in) g(x)}$

    $B in cal(P)(A) => exists b in A: g(b) = B$

  - Вопрос: $b in B$?

    Если $b in B => b cancel(in) g(b) = B$

    Если $b cancel(in) B => b in g(b) = B$

    Противоречие $=>$ сюръекция $cancel(exists)$.
]

#corollary[
  $exists$ бесконечно много мощностей.

  $ abs(A) < abs(cal(P)(A)) < abs(cal(P)(cal(P)(A))) < ... < abs(cal(P)(...(cal(P)(A)))) < ... $
]


== Поле вещественных чисел
#definition[
  Поле вещественных чисел $RR$ --- множество с действиями $(+)$ и $(dot)$, удовлетворяющее 3-м группам аксиом:
  + Аксиомы поля.
  + Аксиомы упорядоченного поля.
  + Аксиомы непрерывности (Дедекинда).
]

=== Аксиомы поля
$ forall a, b, c in RR $
#axiom[Коммутативность слож.][
  $ a+b=b+a $
]

#axiom[Ассоциативность слож.][
  $ (a+b)+c = a+(b+c) $
]

#axiom[Существование нуля][
  $ exists 0 in RR: a + 0 = 0 + a = a $
]

#axiom[Существование обратного элемента по слож.][
  $ forall a: exists -a: a + (-a) = 0 $
]

#axiom[Коммутативность умнож.][
  $ a dot b=b dot a $
]

#axiom[Ассоциативность умнож.][
  $ (a dot b) dot c = a dot (b dot c) $
]

#axiom[Существование единицы][
  $ exists 1 in RR: a dot 1 = 1 dot a = a $
]

#axiom[Существование обратного элемента по умнож.][
  $ forall a != 0: exists a^(-1): a dot a^(-1) = a^(-1) dot a = 1 $
]

#axiom[Дистрибутивность][
  $ (a+b) dot c = a dot c + b dot c $
]

#axiom[Невырожденность][
  $ 0 != 1 $
]

=== Аксиомы порядка (упорядоченного поля, линейная упорядоченность)
#definition[
  Множество называется упорядоченным полем, если оно поле и на нём введено отношение порядка ($<=$), удовлетворяющее следующим аксиомам.
]

#axiom[Рефлексивность][
  $ forall a: a <= a $
]

#axiom[Антисимметричность][
  $ forall a,b: (a<=b) and (b <= a) => a = b $
]

#axiom[Транзитивность][
  $ forall a,b,c: (a<=b) and (b <=c) => a <= c $
]

#axiom[Линейность][
  $ forall a,b: (a<=b) or (b<=a) $
  Т.е. любые 2 элемента сравнимы.
]

#axiom[Устойчивость сложения][
  $ a<= b => forall c: a+c <= b+c $
]

#axiom[Устойчивость умножения][
  $ (a>=0) and (b >= 0) => a dot b >= 0 $
]

#axiom[Непрерывность, Дедекинд][
  Пусть $A$ и $B$ --- непустые множества.

  рис.7

  $A$ левее $B$, если $forall a in A: forall b in B: a<=b$

  Тогда $forall a in A: forall b in B: exists$ точка $c: a <= c <= b$
]



// текущй конспект, нет в тетради 

= Непрерывность функции в точке
#lecture("30.10.2026")

$D(f)$ --- область определения. Пусть $x_0 in D(f)$ ($x_0$ --- не обязательно предельная точка).

#definition[
    (Коши) $f$ непрерывна в точке $x_0 in D(f)$, если:
    $ forall epsilon > 0: exists delta(epsilon) > 0: forall x: abs(x - x_0) < delta => abs(f(x) - f(x_0)) < epsilon\ "или"\ x in U_delta (x_0) => f(x) in U_epsilon (f(x_0))) $
]

#definition[
    (Гейне) $f$ непрерывна в точке $x_0 in D(f)$, если:
    $ forall {x_n} : x_n in D(f) lim_(n->oo) x_n = x_0 => lim_(n -> oo) f(x_n) = f(x_0) $
]

#definition[
    Если $x_0$ --- предельная точка $D(f) quad (x_0 in D(f))$, то $f(x)$ непрерывна в точке $x_0 <=> lim_(x-> x_0) f(x) = f(x_0)$.
]

#remark[
    Если $x_0 in D(f)$, но не предельная $=> x_0$ --- изолированная.
]

#note[
    Вспомним: $x_0$ --- изолированная точка множества $E <=> exists circle(U)(x_0): circle(U)(x_0) inter E = nothing$
]

#definition[
    (Определение на языке приращений)
    
    Пусть $Delta x = x-x_0 quad (x, x_0 in D(f))$

    $Delta f = f(x) - f(x_0)$

    $x_0$ --- предельная для $D(f)$. Тогда $f$ непрерывна в точке $x_0 <=> lim_(Delta x -> 0) Delta f = 0$
]

== Локальные свойства непрерывных функций

Пусть $x_0$ --- предельная точка $D(f)$.

#theorem[
    $f$ непрерывна в точке $x_0 => f$ ограничена в некоторой окрестности $x_0$.
]

#proof[
    $f$ непрерывна в точке $x_0 => exists lim_(x->x_0)f(x) = f(x_0) =>$ по свойству функции, имеющей предел $=>$ требуемое.
]

#theorem[
    (Локальное сохранение знака). $f(x)$ непрерывна в точке $x_0$ и $f(x_0) != 0 => exists$ окрестность $x_0$, в которой $f(x)$ сохраняет знак:

    Если $f(x_0) > 0$, то $exists delta > 0:$ если $abs(x - x_0) < delta => f(x) > 0$
]

// гр.1

#exercise[
    Сформулировать свойства о предельном переходе в неравенстве для непрерывной функции.
]

#theorem("Арифметические свойства")[
    $f, g$ --- непрерывны в точке $x_0 =>$
    1. $f(x) plus.minus g(x)$ --- непрерывна в точке $x_0$
    2. $f(x) dot g(x)$ --- непрерывно в точке $x_0$
    3. $g(x_0) != 0 => frac(f(x), g(x))$ --- непрерывна
]

#theorem("Непрерывность композиции")[
    $g(x) : X -> Y quad x_0 in X quad g(x)$ непрерывна в точке $x_0$

    $f(y) : Y-> RR quad y_0 in Y quad f(y)$ непрерывна в точке $y_0$

    $y_0 = g(x_0) => f(g(x))$ непрерывна в точке $x_0$.
]

== Одностороння непрерывность в точке
#definition[
    $f(x)$ является непрерывной слева в точке $x_0 <=> lim_(x->x_0-0) f(x) = f(x_0)\ "или"\ f(x_0-0) = f(x_0)$

    $f(x)$ является непрерывной справа в точке $x_0 <=> lim_(x-> x_0+0) f(x) = f(x_0)$
]

#theorem("Критерий непрерывности")[
    $f$ непрерывна в точке $x_0 <=> exists f(x_0+0), exists f(x_0-0) quad f(x_0+0) = f(x_0-0) = f(x_0)$
]

== Классификация точек разрыва

#definition[
    $x_0$ называется точкой разрыва $f(x)$, если $x_0$ не является точкой непрерывности.
]

=== Устранимый разрыв

#definition[
    $x_0$ --- точка устранимого разрыва функции $f(x)$, если:
    $ exists f(x_0+0) quad exists f(x_0-0) quad f(x_0+0) = f(x_0-0) != f(x_0) $
]

=== Разрыв 1-го рода (скачок)

#definition[
    $x_0$ --- точка разрыва 1-го рода функции $f(x)$, если:
    $ exists f(x_0-0) quad exists f(x_0+0) quad f(x_0+0) != f(x_0-0) $
]

=== Разрыв 2-го рода

Все остальные виды разрывов (предела вообще не существует, он бесконечный, и т.д.)

#example[
    $f(x) = (sin x) / x quad D(f) = RR \\ {0} quad x_0 = 0$

    $lim_(x->0) (sin x)/x = 1=> x_0 = 0$ --- точка устранимого разрыва.
]

#example[
    $f(x) = "sign" (x) = cases(1"," x > 0, 0"," x = 0, -1"," x < 0)$

    $f(0+0) = 1 quad f(0-0) = -1 =>$ разрыв 1-го рода.

    $x_0 = 0$
]

#example[
    $f(x) = sin(1/x) quad$ не $exists lim_(x->0) f(x) => x_0 = 0$ --- разрыв 2-го рода.
]

#example[
    Функция Римана: $R(x) = cases(0"," x cancel(in) QQ, 1/q"," x = p/q in QQ)$

    $R(x)$ непрерывна $forall x cancel(in) QQ$
]

== Глобальные свойства непрерывных функций
#definition[
    Если $f(x)$ непрерывна в $forall x in [a, b]$, то $f(x)$ называется непрерывной на $[a, b]$.

    $ f(x) in C[a, b] $
]

== Две теоремы Вейерштрасса (ограниченность и экстремумы)

#theorem("1-я Вейерштрасса, об ограниченности")[

    $f in C[a, b] => f$ ограничена на $[a, b]$, т.е. $exists M > 0: abs(f(x)) <= M forall x in [a, b]$.
]

#proof[
    От противного (т.е. $forall M > 0: exists x in [a, b]: abs(f(x)) > M$)

    Пусть $n in NN quad exists x_n in [a, b]: abs(f(x_n)) > n$

    Последовательность ${x_n} subset [a, b] => x_n$ --- ограничена $=>$ по теореме Больцано-Вейерштрасса $exists {x_k_n}$ --- сходящаяся подпоследовательность.

    $exists lim_(n->oo) x_k_n = x_0 in [a, b]$, т.к. $[a, b]$ замкнут.

    Но $f$ непрерывна в $x_0 => lim_(n-> oo)f(x_k_n) = f(x_0)$. $f(x)$ ограничена в точке $x_0$, но $abs(f(x_k_n)) > k_n$ (не ограничена) $=> ?!$
]

#theorem("2-я Вейерштрасса, об экстремумах")[

    $f(x) in C[a, b] => $ она достигает своих минимального и максимального значений.

    $ exists x_* in [a, b]: f(x_*) min_(x in [a, b])f(x)\
    exists x^* in [a, b]: f(x^*) = max_(x in [a, b])f(x) $
]

#proof[
    $f(x)$ по 1-й теореме Вейерштрасса ограничена на $[a, b] => Y = {f(x) | x in [a, b]}$

    $Y$ --- ограниченное множество $=> exists sup Y = M$.

    Докажем, что $exists x^* in [a, b]: f(x^*) = M$

    От противного. Пусть не $exists x^*: f(x^*) = M$

    Рассмотрим функцию $g(x) = (-1)/(f(x)-M)$, если $f(x) != M => g(x) in C[a, b]$

    $=> g(x)$ ограничена, т.е. $g(x) < K quad (exists K > 0) quad forall x in [a, b]$

    $1/underbrace(M-f(x), >0) <= K$

    $M - f(x) >= 1/K$

    $f(x) <= M - 1/K => M - 1/K$ --- верхняя граница $< M = sup => ?!$
]

= Теоремы Больцано-Коши о промежуточных значениях
#lecture("06.11.2026")

#theorem("1-я Больцано-Коши")[

    $f in C[a,b]$ (непрерывна на отрезке $[a,b]$) и $f(a) dot f(b) <0 => exists c in (a,b): f(c) = 0$
]

рис.1

#proof[
    Пусть $f(a) > 0 and f(b) < 0$.

    Делим $[a, b]$ пополам точкой $c: c = (a+b)/2$.

    Пусть $I_1$ --- половинчатый отрезок, на котором $f(a) dot f(c) < 0$ или $f(c) dot f(b) < 0$.

    $I_1 = [a_1; b_1]$

    И т.д. $I_(k+1) = [a_(k+1); b_(k+1)]: f(a_(k+1)) dot f(b_(k+1)) < 0 quad c_k = (a_k+b_k)/2$

    Тогда $abs(I_k) = (b-a)/2^k wide ... subset I_3 subset I_2 subset I_1$

    Получили систему стягивающихся отрезков $=> exists c in [a_k; b_k] forall k$.

    $lim_(k->oo) a_k= c quad lim_(k->oo) b_k = c$

    $=> lim_(k->oo) f(a_k) = f(c) >= 0$, т.к. $f$ непрерывна.

    $lim_(k->oo) f(b_k) = f(c) <= 0$

    Значит, $f(c) = 0$.
]

#theorem("2-я Больцано-Коши")[
    $f in C[a,b]$

    Пусть $A in [overbrace(limits(min)_[a,b] f(x), m); overbrace(limits(max)_[a,b] f(x), M)]$

    $=> exists c in [a,b]: f(c) = A$

    рис.2
]

#proof[
    Пусть  $g(x) = f(x) - A$

    Пусть $x_m$ --- точка минимума $f(x)$, $x_M$ --- точка максимума

    $cases(g(x_m) <= 0, g(x_M) >=0) =>$ по 1-й т. Больцано-Коши $exists c in [x_m, x_M] subset [a,b]$

    $g(c) = 0 <=> f(c) - A = 0 =>$ требуемое
]

== Монотонные функции. Непрерывность. Точки разрыва. Односторонние пределы монотонных функций

Пусть $f$ возрастает на $(a, b)$.

#theorem[
    $f$ неубывает на $(a, b) => forall x_0 in (a,b): exists f(x_0-0), f(x_0+0)$

    Причём $f(x_0-0)<=f(x_0 + 0)$.

    рис.3
]

#proof[
    рис.4
    Рассмотрим значения $f$ на $(a; x_0)$.

    $E_- = {f(x) | x in (a, x_0)}$, $E_-$ огранич. $=> exists sup E_(-) = A$

    Докажем, что $lim_(x->x_0-0) f(x) = A$.

    $A$ --- супремум $<=>$
    1. $forall x in (a; x_0): f(x) <= A$
    2. $forall epsilon > 0: exists x_* in (a; x_0): f(x_*) > A - epsilon$

    Пусть $delta = x_0 - x_* > 0 => forall x in (x_0-delta,x_0) wide x_0-delta=x_*$

    $A-epsilon < f(x_*) <= f(x) <= A < A+ epsilon => abs(f(x) - A) < epsilon$

    $=>f(x_0-0)=A$

    Аналогично $exists f(x_0+0) = limits(inf)_((x_0;b)) f(x) wide (E_+ = {f(x) | x in (x_0;b)})$
]

== Структура множества точек разрыва монотонной функции

#theorem[
    Множество точек разрыва монотонной на интервале функции не более чем счётно.
]

#proof[
    Пусть $D$ --- множество точек разрыва монотонно возрастающей на $(a;b)$ функции $f(x)$.

    Скачок в точке $x_0 in D quad f(x_0+0) > f(x_0-0)$.

    Сопоставим $x_0$ интервал $(f(x_0-0); f(x_0+0))$.

    Возьмём $x_1$ и $x_2 in D quad x_1 < x_2$.

    $limits(inf)_(x>x_1) f(x) <= f((x_1+x_2)/2) <= limits(sup)_(x<x_2) f(x)$

    $limits(inf)_(x>x_1) f(x) = f(x_1+0) wide limits(sup)_(x<x_2) f(x) = f(x_2-0)$
    
    рис.5

    Значит, интервалы, соответствующие $x_1$ и $x_2$, не пересекаются.

    Докажем, что интервалов, соот. скачкам, не более чем счётное количество.

    Выберем в каждом интервале рациональное число. Разным интервалам соответствуют разные числа (инъекция) $=>$ мощность множества интервалов не больше, чем $QQ$. А это и означает н.б.ч.с.
]

== Связь между непрерывностью и обратимостью функций

$f in C(<a,b>)$ (границы могут вкл., а могут и нет)

$f: <a,b> -> E = {f(x) | x in <a,b>}$

$f$ сюръективна.

Тогда $f$ обратима, если она инъективна: $x_1 != x_2 => f(x_1) != f(x_2).$

#theorem[
    $f in C(<a,b>) quad f$ обратима $<=> f$ строго монотонна на $<a,b>$.
]

#exercise[
    Доказать в обе стороны ($arrow.double.l$ очев., $=>$ от противного).

    рис.6
]

#remark[
    Если $f$ не непрерывна:
    рис.7  не сфоткал
]

#theorem("О непрерывности обратной функции")[
    $f in C<a,b>$, строго возрастает $=> exists f^(-1): E-><a,b>$, причём $f^(-1)$ тоже строго возрастает и непрерывна на $E$.

    рис.8
]

== Производная и дифференциал
=== Дифференцируемость как возможность линейной аппроксимации функции

рис.9

#definition[
    $f(x)$ определена в некоторой окрестности точки $x_0$.

    Приращение аргумента $Delta x: x_0 + Delta x in U(x_0)$.

    Приращение функции $Delta f(x_0) = Delta f = f(x_0+Delta x) - f(x_0)$
]

#definition[
    $f(x)$ дифференцируема в точке $x_0$, если её приращение можно представить так: $Delta f = A dot Delta x + o (Delta x) quad Delta x -> 0$

    т.е. $exists$ число $A$

    или: $f(x_0+Delta x) = f(x_0) + A dot Delta x + o(Delta x)$
]

рис.10

#definition[
    $A dot Delta x$ называют главной линейной частью приращения функции.

    $o(Delta x)$ --- отклонение $f(x)$ от линейной в окрестности $x_0$.
]

#definition[
    $x_0$ вместе с некоторой окрестностью является подмножеством $D(f)$.

    Производной $f(x)$ в точке $x_0$ называется:

    $ f'(x_0) = lim_(Delta x -> 0) frac(Delta f, Delta x) = lim_(Delta x -> 0) frac(f(x_0+Delta x) - f(x_0), Delta x) $
]

#theorem("Связь дифференцируемости и производной")[
    Функция $f$ дифференцируема в точке $x_0 <=> exists f'(x_0)$, причём $A = f'(x_0)$.
]

#proof[
    1. $=>$

    $f(x_0 + Delta x) = f(x_0) + A dot Delta x + o(Delta x) =>$

    $=> (f(x_0+ Delta x) - f(x_0))/(Delta x) = A + o(Delta x) / (Delta x)=>$

    $=> exists lim_(Delta x -> 0) frac(Delta f, Delta x) = A + lim_(Delta x -> 0) o(Delta x)/(Delta x) = A =>$

    $=> exists f'(x_0) = A$

    2. $arrow.double.l$

    $exists f'(x_0) = lim_(Delta x -> 0) (Delta f)/(Delta x) <=> f'(x_0) = (Delta f)/(Delta x) + alpha(Delta x)$, где $alpha(Delta x)$ --- б.м. при $Delta x -> 0$

    $=> f'(x_0) dot Delta x = Delta f + alpha(Delta x) dot Delta x$

    $Delta f = f'(x_0) Delta x - underbrace(alpha(Delta x) dot Delta x, o(Delta x))$, т.е. $Delta f = underbrace(f'(x_0), A) dot Delta x + o(Delta x) wide Delta x -> 0$

]

#remark[
    Геом. смысл: график $f(x)$ вблизи точки $x_0$ можно приблизить касательной: $ y = f(x_0) + f'(x_0)(x - x_0) $
]

== Дифференциал функции

#definition[
    Дифференциал $f(x)$ в точке $x_0$ --- это главная линейная часть приращения функции, т.е.:
    $ d f(x_0) = f'(x_0) Delta x $
    
    На рис.10 $A dot Delta x = d f(x_0)$
]



Теперь дифференциал переменной. Пусть $f(x) = x quad d x = 1 dot Delta x=> $

$ => d f (x_0) = f'(x_0) dot d x $

#example[
    $f(x) = root(5, x)$

    Оценить $root(5, 33) quad x_0 = 32 quad Delta x = 1 quad f(32) = 2$

    $root(5, 33) = root(5, 32) + f'(32) dot underbrace(1, Delta x) + o(Delta x)$

    $f'(x) = (x^(1/5))' = (1/5)^x^(- 4/5) quad f'(32) = 1/5 dot 1/16 = 1/80 = 0.0125$

    $root(5, 33) approx 2 + 0.0125 = 2.0125$

    А на самом деле $root(5, 33) approx 2.012348$
]

== Связь между непрерывностью и дифференцируемостью
#theorem[
    $f$ дифференцируема в точке $x_0 => f$ непрерывна в $x_0$.
]

#proof[
    $f$ непрерывна в $x_0 <=> lim_(Delta x -> 0) f (x_0 + Delta x) = f(x_0)$

    или $f(x_0 + Delta x) = f(x_0) + limits(underbrace(alpha(Delta x), -> 0 "при" Delta x -> 0))^"б.м."$
    
    $Delta f = alpha (Delta x)$

    $f$ дифференцируема в $x_0 <=> Delta f = underbrace(f'(x_0) dot Delta x + o(Delta x), -> 0 "при" Delta x-> 0)$
]

#remark[
    Обратное неверно.

    $f(x) = abs(x) wide x_0 = 0$

    $abs(x) = cases(-x quad x<0, x quad x >= 0)$

    $f'(0-0) = lim_(Delta x -> 0-0) frac(- Delta x, Delta x) = -1 quad f'(0+0) = lim_(Delta x -> 0+0) frac(Delta x, Delta x) = 1 => cancel(exists)f'(0) $
]

#example[
    $f(x) = sin(x) quad f'(x) - ?$

    $f'(x) = lim_(Delta x -> 0) frac(sin(x + Delta x) - sin x, Delta x) = lim_(Delta x -> 0) frac(2 sin((Delta x) / 2) cos (x + (Delta x)/2), Delta x) = cos x$
    
    Здесь синус и знам. стремятся к 1, косинус к $cos x$
]

#example[
    $f(x) = ln x$

    $f'(x) = lim_(Delta x -> 0) frac(ln (x + Delta x) - ln x, Delta x) = lim_(Delta x -> 0) frac(ln(1+frac(Delta x, x)), Delta x) = lim_(Delta x -> 0) ln (1 + frac(Delta x, x)) ^ (x/(Delta x) dot 1/x) = 1/x$

    Замечательный предел, стремится к $e$.
]

#example[
    $f(x) = x^alpha quad alpha != 0$

    $f'(x) = lim_(Delta x -> 0) frac((x + Delta x)^alpha - x^alpha, Delta x) = lim_(Delta x -> 0)frac(x^alpha [1+ (frac(Delta x, x)) ^ alpha - 1], Delta x) = lim_(Delta x -> 0) frac(x^alpha alpha dot frac(Delta x, x), Delta x) = alpha dot x^(alpha -1)$

    Здесь $[1+ (frac(Delta x, x)) ^ alpha - 1] tilde alpha frac(Delta x, x)$
]

== Арифметические свойства производных

#theorem[
    $u(x)$ и $v(x)$ дифференцируемы в точке $x_0 =>$

    1. $exists (u(x) plus.minus v(x))' = u'(x) plus.minus v'(x)$ в точке $x_0$
    2. $exists (u(x) dot v(x))' = u'(x) dot v(x) + u(x) dot v'(x)$ в точке $x_0$
    3. $exists (frac(u(x), v(x)))' = frac(u'(x) dot v(x) - u(x) dot v'(x), v^2(x))$ в точке $x_0$
]

#proof[
    Для произведения.

    $Delta (u dot v) = u(x_0 + Delta x) v (x_0 + Delta x) - u(x_0) v(x_0) = (u(x_0) + Delta u(x_0))(v(x_0) + Delta v(x_0)) - u(x_0) v(x_0) = Delta u(x_0) v(x_0) + u(x_0) Delta v(x_0) + Delta u(x_0) Delta v(x_0)$

    $lim_(Delta x -> 0) frac(Delta (u v), Delta x)  = underbrace(lim_(Delta x -> 0) frac(Delta u(x_0), Delta x), u'(x_0)) v (x_0) + underbrace(lim_(Delta x-> 0) frac(Delta v(x_0), Delta x), v'(x_0)) u(x_0) + lim_(Delta x->0) frac(Delta u(x_0) dot Delta v(x_0), Delta x) = u'(x_0) dot v(x_0) + u(x_0) dot v'(x_0)$
]

#exercise[
    Доказать третье. Сначала доказать, что $(frac(1, v(x)))' = frac(-v'(x), v^2(x))$.
]

= Производная композиции
#lecture("13.11.2026")

#theorem[
    $x = phi(t)$ --- дифференцируема в точке $t_0$, $f(x)$ --- в точке $x_0 = phi(t_0) => f(phi(t))$ дифференцируема в точке $t_0$ и $[f(phi(t))]' = f'(phi(t)) dot phi'(t)$ в $t = t_0$.

    $y = f compose phi wide y'_t = f'(x_0) dot phi'(t_0)$
]

#proof[
    $f$ дифференцируема в $x_0 =>$

    $=> Delta f = f'(x_0) dot Delta x + underbrace(epsilon (Delta x) dot Delta x, o(Delta x)"," Delta x -> 0)$, где $epsilon (Delta x) limits(-> 0)_(Delta x -> 0)$

    Т.к. $x = phi(t)$

    $Delta x = phi'(t_0) dot Delta t + o(Delta t) quad Delta t -> 0 =>$

    $=> Delta f = f'(x_0) dot (phi'(t_0) Delta t + o(Delta t)) + epsilon(Delta x) dot (phi'(t_0) Delta t + o(Delta t)) = f'(x_0) dot phi'(t_0) dot Delta t + f'(x_0) dot o(Delta t) + epsilon(Delta x) dot phi'(t_0) dot Delta t + epsilon(Delta x) dot o(Delta t)$

    1. $f'(x_0) dot o (Delta t) = o(Delta t)$, т.к. $f'(x_0)$ --- число
    2. $epsilon(Delta x) phi'(t_0) dot Delta t = o(Delta t)$, т.к. $epsilon(Delta x)$ --- непрерывна в нуле ($lim_(Delta x -> 0) epsilon (Delta x) = 0$), $Delta x -> 0$ при $Delta t -> 0 => epsilon(Delta x) limits(-> 0)_(Delta t -> 0)$
    3. $epsilon(Delta x) dot o(Delta t) = o(Delta t) quad Delta t -> 0$

    $=> Delta f = underbrace(f'(x_0) dot phi'(t_0), (f compose phi)'(t_0)) dot Delta t + o(Delta t) =>$ требуемое
]

== Пример разрывной производной

#example[
    $f(x) = cases(x^2 sin(1/x)"," x != 0, 0"," x = 0)$

    $lim_(x->0)(x^2 underbrace(sin(1/x), "огр.")) = 0$

    1) Исследуем в $x=0$.

    $f'(0) = lim_(Delta x -> 0) frac(f(0+Delta x) - f(0), Delta x) = lim_(Delta x -> 0) frac((Delta x)^2 sin (1/(Delta x)) - 0, Delta x) = lim_(Delta x -> 0) underbrace(Delta x, -> 0) underbrace(sin 1/(Delta x), "огр.") = 0$

    2) $x_0 != 0 quad (x^2 dot sin(1/x))' = 2 x sin(1/x) + x^2 cos(1/x) (1/(x^2)) = underbrace(2 x sin(1/x), ->0) - underbrace(cos(1/x), lim cancel(exists))$

    $lim_(x -> 0) f'(x) - ? quad cancel(exists)$
]

#remark[
    Если у производной есть разрыв, то он второго рода.
]

== Инвариантность формы первого дифференциала

Дифференциал: $y = f(x) quad d y = f'(x) dot d x$

#theorem[
    Форма первого дифференциала функции $y = f(x)$ не зависит от того, является ли $x$ независимой переменной или функцией.
]

#proof[

    Пусть $x = phi(t) quad d y(x) = d y(phi(t)) = (y(phi(t)))' d t = y'(x) dot underbrace(phi'(t) d t, d phi (t)) = y'(x) d x$
]

== Дифференцирование обратной функции

#theorem("Производная обратной функции")[

    $y = f(x)$ --- строго монотонна, непрерывна в окрестности точки $x_0$.

    $exists f'(x_0) != 0$

    Тогда в окрестности $y_0 = f(x_0)$ $exists$ обратная функция $x = f^(-1) (y)$ и она дифференцируема в $y_0$, причём производная равна $(f^(-1))'(y_0) = 1/(f'(x_0)) = 1/(f'underbrace((f^(-1)(y_0)), x_0))$.
]

#proof[
    $Delta x = f^(-1)(y_0 + Delta y) - f^(-1)(y_0) != 0$, т.к. $f^(-1)(y)$ строго монотонна.

    $(Delta x)/(Delta y) = 1/((Delta y)/(Delta x)) => exists lim_(Delta y -> 0) frac(Delta x, Delta y) = lim_(Delta y -> 0) frac(1, (Delta y)/(Delta x))$

    $f(f^(-1)(y)) = y => f'(f^(-1)(y))(f^(-1)(y))' = 1$
]

#example[
    $y = x^3 wide x = root(3, y)$

    $y'(x) = 3 x^2 quad y'(0) = 0$

    $x'(y) = 1/(3 y^(2/3)) quad x'(0) = oo$


    #image("assets/ma/11.png", width: 40%)
]

#example[
    $y = "arctg" x quad y' = 1/(tg ' ("arctg" x)) = cos^2("arctg" x) = 1/(1 + tg^2("arctg" x)) = 1/(1 + x^2)$

    $(tg x)' = 1/(cos^2 x) wide cos^2 x = 1/(1 + tg^x)$
]

== Дифференцирование функций, заданных параметрически, в полярных координатах и неявно
=== Дифференцирование функций, заданных параметрически

$cases(x = phi(t), y = psi(t))$, $t$ --- параметр

#theorem[
    Пусть $phi(t)$ и $psi(t)$ дифференцируемы в точке $t_0$, причём $phi(t)$ обратима в окрестности точки $t_0 =>$

    $=>$ в некоторой окрестности $x_0 = phi(t_0)$ $exists y = f(x)$, дифференцирума в $x_0$ и $y'(x_0) = (psi'(t_0))/(phi'(t_0))$
]

#proof[
    $y = psi(t) = psi(phi^(-1)(x))$

    $exists phi^(-1)(t)$

    $=> y' = [psi(phi^(-1)(x))]' = psi' underbrace((phi^(-1)(x)), t) dot (phi^(-1)(x))' = psi'(t) dot 1/(psi'underbrace((phi^(-1)(x)), t)) = frac(psi'(t), phi'(t))$ при $t = t_0$
]


#example[
    Найти уравнение касательной к циклоиде в точке $t_0 = pi/2$

    $cases(x = a(t - sin t), y = a(1 - cos t))$

    #image("assets/ma/12.png", width: 40%)

    $y' = frac(psi'(t), phi'(t)) = frac(a dot sin t, a (1 - cos t))$

    при $t = pi/2 quad y'=1$

    $y - y_0 = y'(x_0)(x-x_0) => y - a = 1(x - a dot pi/2 + a)$

    $(x_0 = x(pi/2) = a (pi/2-1) quad y_0 = y(pi/2) = a)$

    $y = x - pi/2 dot a + 2 a$
]

= Дифференцирование функций, заданных в полярных координатых
#lecture("20.11.2026")

#image("assets/ma/13.png", width: 40%)

Уравнение функции в полярных координатах: $rho = rho(phi)$

#theorem[
    Пусть функция $rho(phi)$ дифференцируема и $x'(phi_0) != 0 =>$

    $=> $ в некоторой окрестности точки $x_0 = x(phi_0): exists y'_x (x_0)= frac(rho'(phi_0) sin phi_0 + rho(phi_0) cos phi_0, rho'(phi_0) cos phi_0 - rho(phi_0) sin phi_0)$
]

#proof[
    $rho = rho (phi) <=>$ парам. $cases(x(phi) = rho(phi) cos (phi), y (phi) = rho(phi) sin phi)$ $phi$ --- параметр $=>$

    $=> y' = frac(y'(phi), x'(phi)) = frac(rho'(phi) sin phi + rho(phi) cos phi, rho' (phi) cos phi - rho (phi) sin phi)$

]

Пусть $mu(phi)$ --- это угол между касательной к кривой $rho = rho(phi)$ и радиус-вектором точки $(phi, rho(phi))$.

#theorem[
    $tg mu (phi) = frac(rho(phi), rho'(phi))$
]

#exercise[
    Вывести.
]

#example[
    $rho = e^phi quad phi_0 = pi/4$

    #image("assets/ma/14.png", width: 40%)

    $rho' (phi) = e^phi quad y'(x) = frac(e^phi sin phi + e^phi cos phi, e^phi cos phi - e^phi sin phi) = frac(sin phi + cos phi, cos phi - sin phi)$

    Если подставим $phi_0 = pi/4$, получим $oo$.

    Геометрический угол касания $tg mu(phi) = frac(rho(phi), rho'(phi)) = frac(e^phi, e^phi) = 1 => mu(phi) = pi/4$
]

== Локальные экстремумы функции

Пусть $f(x)$ задана на окрестности $U(x_0)$.

#definition[
    $x_0$ --- точка локального максимума, если $forall$ точек из некоторой проколотой окрестности $circle(U)(x_0)$ выполняется: $f(x_0) > f(x)$.
]

Аналогично для локального минимума.

== Великие французские теоремы

=== Теорема Ферма --- необходимое условие экстремума
#theorem("Ферма")[
    $x_0$ --- точка локального экстремума $f(x)$ и $exists f'(x_0) => f'(x_0) = 0$.
]

#proof[
    #image("assets/ma/15.png", width: 40%)

    Пусть $x_0$ --- точка локального максимума $f(x)$.

    $exists U(x_0): Delta f(x_0) = f(x_0 + Delta x) - f(x_0) <= 0$

    Пусть $Delta x > 0 quad lim_(Delta x -> 0) frac(Delta f(x), Delta x) <= 0$

    $Delta x < 0 quad lim_(Delta x -> 0) frac(Delta f(x), Delta x) >= 0$

    Тогда $f'(x_0) >= 0$ и $f'(x_0) <= 0 => f'(x_0) = 0$.
]

=== Теорема Ролля --- о корнях производной

#theorem("Ролля")[
    $f(x)$ задана, $f in C[a,b]$, $f$ дифференцируема на $(a, b)$ и $f(a) = f(b) =>$

    $=> exists c in (a,b): f'(c) = 0$

    #image("assets/ma/16.png", width: 40%)
]

#proof[
    По теореме Вейерштрасса, $exists M = max f(x)$ и $exists m = min f(x)$ (достигаются макс. и мин.), т.к. $f$ непрерывна на компактном множестве $[a,b]$.

    1) $M = m => forall x: f(x) = m = M = f(a) = f(b) quad f(x) = "const" => forall x in (a,b): f'(x) = 0$

    2) $M > m =>$ хотя бы одно значение ($M$ или $m$) не совпадает с $f(a) = f(b)$. Пусть это $M = max f(x) => c: f(c) = M quad c in (a, b) => $ по т. Ферма $f'(c) = 0$.
]

#example[
    $P_n (x) = x^n + p x + q$. Доказать: $P_n (x)$ имеет не более 2-х вещественных корней, если $n$ --- чётное.
]

#proof[
    От противного. Пусть есть 3 корня: $x_1 < x_2 < x_3 => P_n (x)$ непрерывен на $[x_1, x_2]$ и $[x_2, x_3]$, при этом $P_n (x_1) = P_n (x_2) = P_n (x_3) = 0 =>$ по т. Ролля: $exists c_1 in (x_1; x_2)$ и $exists c_2 in (x_2; x_3): P'_n (c_1) = 0 quad P'_n (c_2) = 0$

    $P'_n (x) = n x^(n-1) + p$ имеет 2 корня $c_1$ и $c_2$. Но $n-1$ нечётная $=> exists 1$ корень $P'_n (x) => ?!$
]

=== Теорема Лангранжа --- о конечном прирощении

#theorem("Лагранджа")[
    $f(x): f(x) in C[a;b]$, $f$ дифференцируема на $(a,b) =>$

    $=> exists c in (a;b): frac(f(b) - f(a), b - a) = f'(c)$

    или $f(b) - f(a) = f'(c) (b-a)$
    
    #image("assets/ma/17.png", width: 40%)
]

#proof[
    Построим вспомогательную функцию $F(x) = f(x) - f(a) - frac(f(b) - f(a), b- a) (x-a)$ (уравнение хорды через $(a, f(a))$ и $(b, f(b)) quad y = y(a) + frac(f(b) - f(a), b-a)(x-a)$).

    $F(a) = 0$ и $F(b) = 0 =>$ по теореме Ролля $exists c in (a,b): F'(c) = 0$

    $F'(x) = f'(x) - frac(f(b) - f(a), b-a)=>$

    $=> 0 = F'(c) = f'(c) - frac(f(b) - f(a), b-a) => f'(c) = frac(f(b) - f(a), b - a)$
]

=== Теорема Коши --- о синхронизации скоростей

#theorem("Коши")[
    Пусть $f(x)$ и $g(x)$ удовлетворяют условиям:

    1. $f, g in C[a,b]$
    2. $f,g$ дифференцируемы на $(a,b)$
    3. $g'(x)!=0$ на $(a,b)$

    $=> exists c in (a,b): frac(f(b) - f(a), g(b) - g(a)) = frac(f'(c), g'(c))$

    #image("assets/ma/18.png", width: 40%)
]

#exercise[
    Доказать. Вспомогательная функция: $H(x) = (f(b) - f(a)) g(x) - (g(b) - g(a)) f(x)$ --- проверить, что на концах интервала получается одно и то же значение.
]

== Глобальные следствия из локальных теорем
=== Критерий постоянства функции

#theorem[
    $f in C[a,b]$, $f$ дифференцируема на $(a,b)$. Тогда $f(x) = C "(const)" <=> forall x: f'(x) = 0$.
]

#proof[
    а) $arrow.double.l$

    $forall x in (a,b): f'(x) = 0$

    Пусть $x_0 in (a,b) quad f(x) - f(x_0) = f'(c) (x-x_0)$ (по т. Лагранжа $exists c in (a,b)$).

    $=> forall x: f(x) - f(x_0) = 0 => f(x) = f(x_0) => f(x) = "const"$

    б) $=>$

    $f(x) = "const" => f'(x) = 0$ --- очев.
]

=== Правило Лопиталя --- для неопределённости типа ${frac(0,0)}$

#theorem("Правило Лопиталя")[
    Пусть $f, g$ дифференцируемы в некоторой окрестности $circle(U)(x_0)$, причём $forall x in circle(U) (x_0): g'(x)!= 0 =>$

    $=>$ если $lim_(x->x_0) f(x) = lim_(x->x_0) g(x) = 0$ и $exists lim_(x->x_0) frac(f'(x), g'(x)) = L$, то $exists lim_(x->x_0) frac(f(x), g(x)) = L$.
]

#proof[
    Доопределим $f$ и $g$ в точке $x = x_0$ значением 0. Пусть $f(x_0) = g(x_0) = 0$. Они стали непрерывными.

    $frac(f(x) - f(x_0), g(x) - g(x_0)) = frac(f'(c), g'(c))$ по т. Коши $exists c in (x; x_0)$

    Если $x->x_0$, то $c->x_0$.

    $frac(f(x), g(x)) = frac(f'(c), g'(c))$ и $lim_(x->x_0) frac(f(x), g(x)) = lim_(x->x_0) frac(f'(c), g'(c)) = lim_(c->x_0) frac(f'(c), g'(c)) = L$
]

#example[
    $lim_(x->oo) frac(x+sin x, x) = lim_(x->oo) (x/x + frac(sin x, x)) = 1+0 = 1$

    $frac((x + sin x)', x') = frac(1 + cos x, 1)$ не $exists lim_(x->oo)frac(1+cos x, 1)$
]

== Критерий монотонности функции
$f(x)$ дифференцируема на $(a;b)$

$f(x)$ монотонно возрастает $<=> forall x in (a;b): f'(x) >= 0$


#proof[
    а) $=>$

    $x_1 < x_2 quad f(x_1) <= f(x_2) quad $ ($f$ --- неубывающая)

    $Delta f (x_0) >= 0$, если $Delta x > 0 => frac(Delta f(x_0), Delta x) >= 0 => f'(x_0) >= 0$

    $f(x_0 + Delta x) f(x_0)$

    $Delta f(x_0) <= 0$, если $Delta x < 0 => frac(Delta f(x_0), Delta x) >= 0 => f'(x) >= 0$.

    б) $arrow.double.l$

    Используем т. Лагранжа

    $f(x_0 + Delta x) - f(x_0) = underbrace(f'(c), >= 0) Delta x => $

    $=> $ при $Delta x > 0: Delta f >= 0 wide Delta x < 0: Delta f <= 0$
]

#example[
    $f(x) = x + sin x$ --- исследуем на монотонность

    $f'(x) = 1 + cos x >= 0$
]

== Производные высших порядков

Рассмотрим производную $f(x)$ как функцию, заданную на $(a,b)$.

#definition[
    Производной $n$-го порядка функции $f(x)$ в точке $x_0$ называется производная от производной $(n-1)$-го порядка в этой точке:
    $ f^((n)) (x_0) = (f^((n-1)) (x))' |_(x = x_0) $
]

=== Свойства производной $n$-го порядка
==== Линейность

$(alpha f(x) + beta g(x))^((n)) = alpha f^((n)) (x) + beta g^((n)) (x)$

==== Производная произведения

#theorem("Лейбниц")[
    $[U (x) V(x)]^((n)) = sum_(k=0)^n C_n^k U^((n-k))(x)V^((k))(x)$
]


#exercise[
    Доказать через ММИ (формула Паскаля: $C^k_(n+1) = C^k_n + C^(k+1)_n$)
]

== Дифференциалы высших порядков

$d f(x) = f'(x) d x$

#definition[
    Дифференциал 2-го порядка $f(x)$ --- дифференциал от $d f (x)$, в предположении, что $d x = Delta x$ является постоянным, т.е. $d (d x) = d^2 x = 0$

    $d^2 f(x) = d (d f(x)) = d(f'(x) d x) = f''(x) d x d x = f''(x) (d x)^2$

    $d^((n)) f(x) = f^((n)) (x) (d x)^n$
]

=== Отсутствии инвариантности $d^2 f(x)$

Пусть $x = phi(t) => d^2 f(x) = d(d f(x)) =>$

$=> d(f'(x) underbrace(d x, "не const, а ф-я")) = (f'(x) d x)' d x = f''(x) (d x)^2 + f'(x) underbrace(d (d x), != 0) d x$

#example[
    $f(x) = sin x$

    $f^((0)) (x) = f(x) = sin x$

    $f'(x) = cos x quad f''(x) = -sin x quad f'''(x) = - cos x quad f^(I V) (x) = sin x =>$

    $ => f^((n)) (x) = sin(x + (n pi)/2) $
]

== Многочлен Тейлора

Пусть $exists f^((n)) (x_0)$.

#definition[
    Многочлен $P_n (f, x_0)(x) = P_n (x) = f(x_0) + frac(f'(x_0), 1!)(x-x_0) + frac(f''(x_0), 2!)(x-x_0)^2 + ... + frac(f^((n)) (x_0), n!) (x-x_0)^n = sum_(k=0)^n frac(f^((k)) (x_0), k!) (x-x_0)^k$ называется многочленом Тейлора функции $f(x)$ с центром в точке $x_0$.
]

=== Свойство --- равенство производных

$ f^((k)) (x_0) = P^((k))_n (x_0) quad k = 0, 1, 2, ... $

#proof[
    $P_n (x_0) = f(x_0)$

    $P'_n (x) = frac(f'(x_0), 1!) + f''(x_0)(x-x_0) + frac(f'''(x_0), 2!)(x-x_0)^2 + ... + frac(f^((n))(x_0), (n-1)!)(x-x_0)^(n-1)$

    $P'_n (x_0) = f'(x_0)$

    $P''_n (x) = f'' (x_0) + f''' (x_0)(x-x_0) + ... + frac(f^((n)) (x_0), (n-2)!) (x-x_0)^(n-2) => P''_n (x_0) = f''(x_0)$, и т.д.
]


== Формула Тейлора с остатком в форме Пеано
#definition[
    $R_n (x) = f(x) - P_n (f,x)$
]

#theorem("Пеано")[
    Если $f$ $n$ раз дифференцируема в точке $x_0$, то в некоторой окрестности $U(x_0) quad f(x) = P_n (x) + o((x - x_0)^n) quad x-> x_0$
]


#lecture("27.11.2026")

$f(x) quad exists f^((n)) (x_0)$

Многочлен Тейлора: $P_n (x) = f(x_0) + frac(f'(x_0), 1!) (x -x_0) + frac(f''(x_0), 2!) (x-x_0)^2 + ... + frac(f^((n)) (x_0), n!)(x-x_0)^n$.

$f(x) = P_n (x) + R_n (x) quad R_n (x) = f(x) - P_n (x)$

$d f (x_0) = f'(x_0) d x = f'(x_0) Delta x = f'(x_0) (x-x_0)$

$d^n f (x_0) = f^((n)) (x_0) (d x)^n$

$f(x) - f(x_0) = frac(d f(x_0), 1!) + frac(d^2 f(x_0), 2!) + ... + frac(d^n f(x_0), n!) + R_n (x)$

== Теорема Пеано
#theorem("Остаток формулы Тейлора в форме Пеано")[
    Если $f$ дифференцируема $n$ раз в точке $x_0$, то в некоторой окрестности $U(x_0)$ справедливо равенство:
    $ f(x) = P_n (x) + limits(o((x-x_0)^n))_(x->x_0) $

    Т.е. $R_n (x) = o((x-x_0)^n)$.
]

#proof[
    Нужно доказать: $R_n (x) = f(x) - P_n (x) = o((x-x_0)^n)$ при $x->x_0$.

    Вспомним: $f(x_0) = P_n (x_0) wide f^((k)) (x_0) = P_n^((k)) (x_0) quad k = 1, ..., n$

    Рассм. $lim_(x->x_0) frac(f(x) - P_n (x), (x-x_0)^n) = {0/0} = lim_(x->x_0) frac(f'(x) - P'_n (x), n (x-x_0)^(n-1)) = {0/0} = ... = lim_(x->x_0) frac(f^((n)) (x) - P^((n)) (x), n! dot 1) = 0/1 = 0$.

]

== Классические разложения по формуле Тейлора (Маклорена)

#remark[
    Если $x_0 = 0$, то формула Тейлора называется формулой Маклорена.

    $f(x) = f(0) + frac(f'(0), 1!) x + frac(f''(0), 2!) x^2 + ... + frac(f^((n)) (0), n!) x^n + o limits((x^n))_(x->0) = sum_(k = 0)^n = frac(f^((k)) (0), k!) dot x^k + o limits((x^n))_(x->0)$
]

#example[
    $f(x) = e^x$

    $f^((k)) (x) = e^x quad f^((k)) (0) = 1 => e^x = sum_(k = 0)^n frac(x^k, k!) + o(x^n) = 1 + frac(x, 1!) + frac(x^2, 2!) + frac(x^3, 3!) + ... + frac(x^n, n!) + o limits((x^n))_(x->0)$
]

#example[
    $sin x = sum_(k=0)^n frac((-1)^k x^(2 k + 1), (2 k + 1)!) = x - frac(x^3, 3!) + frac(x^5, 5!) - ... + frac(x^(2 n + 1), (2 n+1)!) dot (-1)^n + o limits((x^(2 n + 1)))_(x->0)$
]

#example[
    $cos x = sum_(k = 0)^n frac((-1)^k x^(2 k), (2 k )!) + o(x^(2n)) = 1-frac(x^2, 2!) + frac(x^4, 4!) - ... + (-1)^n frac(x^(2 n), (2 n)!) + o(x^(2 n))$
]

#example[
    $f(x) = ln (1+x)$

    Выведем аккуратно.

    $f'(x) = 1/(1+x) quad f'(0) = 1$

    $f''(x) = 1/((1 + x)^2) quad f''(0) = -1$

    $f'''(x) = 1/((1+x)^3) quad f'''(0) = 2!$

    $f^((k)) (x) = (-1)^(k-1) frac((k-1)!, (1+x)^k) quad f^((k)) (0) = (-1)^(k-1) (k-1)!$

    $ln(1+x) = sum_(k=1)^n frac((-1)^(k-1) (k-1)!, k!) x^k + o(x^n) = sum_(k=1)^n frac((-1)^(k-1) x^k, k) + o(x^n) = x- frac(x^2, 2) + frac(x^3, 3) - ... + (-1)^(n-1) frac(x^n, n) + o(x^n)$
]

#example[
    $ln 2 = ln(1+1) = 1 - 1/2 + 1/3 - 1/4 + ... + (-1)^(n-1) dot 1/n + o(1^n)$
]

#example[
    $(1+x)^alpha = 1 + alpha x + frac(alpha (alpha - 1), 2!) x^2 + frac(alpha(alpha - 1) (alpha -2), 3!) x^3+ ... + frac(alpha (alpha -1) ... (alpha -n + 1), n!) x^n + o limits((x^n))_(x->0)$
]

== Теорема о единственности многочлена Тейлора
#theorem[
    Пусть $f$ $n$ раз дифференцируема в точке $x_0$ и пусть многочлен $Q_n (x)$ удовлетворяет:

    $f(x) = Q_n (x) + o limits(((x-x_0)^n))_(x->x_0)$, тогда:

    $ Q_n (x) = sum_(k=0)^n frac(f^((k)) (x_0), k!) (x-x_0)^k $
]

#proof[
    $f(x)-P_n (x) = o((x-x_0)^n)$ и $f(x) - Q_n (x) = o((x-x_0)^n)$

    Тогда $S_n (x) = P_n (x) - Q_n (x) = o((x-x_0)^n)$. $S_n (x)$ --- многочлен $n$-й степени.

    $S_n (x) = a_0 + a_1 (x - x_0) + ... + a_n (x-x_0)^n$

    $a_0 + a_1 (x-x_0) + ... + a_n (x-x_0)^n = o limits(((x-x_0)^n))_(x->x_0)quad(*)$

    При $x->x_0 quad a_0 = 0$.

    Поделим $(*)$ на $x-x_0$:

    $a_1 + a_2 (x-x_0) + ... + a_n (x-x_0)^(n-1) = frac(o((x-x_0)^n), x-x_0) = o((x-x_0)^(n-1))$

    $x->x_0 => a_1 = 0$

    И т.д.

    $a_n = 0 => S_n (x) eq.triple 0 => P_n (x) eq.triple Q_n (x)$

]

#remark[
    $frac((frac(o((x-x_0)^n), (x-x_0))), (x-x_0)^(n-1)) limits(->)_(x->x_0) 0$
]

#example[
    $f(x) = frac(x^2, 1 - 2 x^3) quad f^((10)) (0) - ?$

    $frac(1, 1-t)$ --- сумма геометрической прогрессии: $1 + t + t^2 + t^3 + ...$

    $sum_(k_0)^n t^k = 1+t+...+t^n = frac(1 - t^(n+1), 1-t) -> 1/(1-t) wide abs(t) < 1$

    $f(x) = x^2 (1/(1 - underbrace(2 x^3, t))) = x^2 (1 + 2 x^3 + 4 x^6 + 8 x^9) + o(x^11) = x^2 + 2 x^5 + 4 x^8 + 8 x^11 + o(x^11) => f^((10)) (0) = 0$

    $f^((8)) (0) - ?$

    $4 = frac(f^((8)) (0), 8!) => f^((8)) (0) = 4 dot 8! = 161280$
]

== Вычисление сложных пределов

#example[
    $lim_(x->0) frac(e^(sin x) - 1 - x - frac(x^2, 2), x^3)$

    $sin x = x - (x^3)/(3!) + o(x^3)$

    $e^t = 1 + t^1 + (t^2)/(2!) + (t^3)/(3!) + o(t^3)$

    $e^(sin x) = 1 + x - (x^3)/6 + o(x^3) + 1/2 (x - (x^3)/6 + o(x^3))^2 - 1/6 (x - (x^3)/6 + o(x^3))^3 + o(t^3)$

    Первая степень. $x$
    
    Вторая степень. $1/2 x^2$

    Третья степень. $(-1/6 + 1/6) x^3$

    Остальные степени уйдут в $o(x^3)$.

    $e^(sin x) = 1 + x + 1/2 x^2 + o(x^3)$

    Тогда $lim_(x->0) frac(e^(sin x) - 1 - x - frac(x^2, 2), x^3) = lim_(x->0) frac(1+x +1/2 x^2 +o(x^3) -1 -x - (x^2)/2, x^3) = 0$.
]

== Формула Лагранжа

#theorem("Теорема Тейлора-Лагранжа")[
    Пусть $f(x)$ $n$ раз дифференцируема в точке $x_0$ и $exists f^((n+1))$ на $(x,x_0)$.

    Тогда $f(x) = P_n (x) + frac(f^((n+1)) xi, (n+1)!) (x-x_0)^(n+1) quad xi in (x_0; x)$

    Т.е. $f(x) = f(x_0) + frac(f'(x_0), 1!) (x-x_0) + ... + frac(f^((n)) (x_0), n!) (x-x_0)^n + frac(f^((n+1)) (xi), (n+1)!) (x-x_0)^(n+1)$
]

#example[
    Вычислить число $e$ с точностью $epsilon = 10^(-9)$.

    $e^x = 1 + x + (x^2)/2! + ... + (x^n)/n! + (e^xi)/(n+1)! x^(n+1)$

    $e^1 = 1 + 1 + 1/2 + 1/6 + ... + 1/n! + frac(e^xi, (n+1)!)$

    $e^xi / (n+1)! < 10^(-9) quad e^xi < 3 quad xi in (0;1)$

    $n - ? quad 3/(n+1)! < 10^(-9)$

    $n = 12 quad 3/13! < 10^(-9)$

    Понадобится 12 слагаемых.
]


= Исследование функций
#lecture("04.12.2026")
== Необходимое и достаточное условие локального экстремума
Достаточное условие:
#theorem[
    Пусть $f(x)$ $n$ раз дифференцируема в точке $x_0$, причём $f'(x_0) = f''(x_0) = ... = f^((n-1)) (x_0) = 0$, а $f^((n)) (x_0) != 0 =>$
    + $n$ --- чётное $=> x_0$ --- точка экстремума, причём если знак $f^((n)) (x_0) > 0 => x_0$ --- локальный минимум, если $f^((n)) (x_0) < 0 => x_0$ --- локальный максимум
    + $n$ --- нечётное $=> x_0$ --- не экстремум
]
#proof[
    Формула Тейлора с центром в точке $x_0$:

    $f(x) = f(x_0) + frac(f'(x_0), 1!) (x - x_0) + ... + frac(f^((n-1)) (x_0), (n-1)!) (x-x_0)^((n-1)) + frac(f^((n)) (x_0), n!) (x-x_0)^n + o limits(((x-x_0)^n))_(x->x_0) => f(x) = f(x_0) + frac(f^((n)) (x_0), n!) (x-x_0)^n + o((x-x_0)^n) = f(x_0) + (x-x_0)^n (frac(f^((n)) (x_0), n!) + frac(o((x-x_0)^n), (x-x_0)^n))$

    + Пусть $n$ --- чётное $=> f(x) = f(x_0) + underbrace((x-x_0)^n, >= 0) dot (frac(f^((n)) (x_0), n!) + alpha (x-x_0))$
      + $f^((n)) (x_0) > 0 =>$ по теореме о сохранении знака в пределе $=> f(x) >= f(x_0)$, т.к. в некоторой окрестности $U(x_0): frac(f^((n)) (x_0), n!) + alpha (x-x_0) >0$
      + $f^((n)) (x_0) < 0 => f(x) <= f(x_0) => x_0$ --- max
    + Пусть $n$ --- нечётное
    $f(x) = f(x_0) + (x-x_0)^n (frac(f^((n)) (x_0), n!) + alpha(x-x_0))$

    $f^((n)) (x_0) > 0 quad (x-x_0)^n > 0, x>x_0 quad (x-x_0)^n < 0, x<x_0 =>$

    $f(x) > f(x_0) quad x > x_0 wide f(x) < f(x_0) quad x < x_0$

    Аналогично для $f^((n)) (x_0) < 0$
]

#note[
    Гиперболический косинус:

    $ "ch" x = frac(e^x + e^(-x), 2) $

    Гиперболический синус:

    $ "sh" x = frac(e^x - e^(-x), 2) $

    Их производные:

    $ "ch"'x = "sh"x quad "sh"'x = "ch"x $

    Также:

    $ "ch"0 = 1 quad "sh"0 = 0 $
]

#example[
    $f(x) = cos x + "ch"x - frac(x^4, 12)$

    $f'(x) = -sin x + "sh" x - frac(x^3, 3) = 0$

    $x_0 = 0: f'(x_0) = 0$

    $f''(x) = -cos x + "ch" x - x^2 quad f''(0) = 0$

    $f'''(x) = sin x + "sh" x - 2 x quad f'''(0) = 0$

    $f^((I V)) = cos x + "ch"x - 2 quad f^((I V)) (0) = 0$

    $f^((V)) = -sin x + "sh"x quad f^((V)) (0) = 0$

    $f^((V I)) = -cos x + "ch"x quad f^((V I)) (0) = 0$

    $f^((V I I)) = sin x + "sh"x quad f^((V I I)) (0) = 0$

    $f^((V I I I)) = -cos x + "ch"x quad f^((V I I I)) (0) = 2$

    $=> x_0$ --- локальный минимум
]

== Геометрическое определение выпуклости
#image("assets/ma/19.png", width: 40%)

#definition[
    Функция $f(x)$ называется выпуклой вниз на интервале $X$, если $forall x_1, x_2 in X$ и $forall lambda in [0;1]$ выполняется:
    $ f(lambda dot x_1 + (1-lambda) dot x_2) <= lambda f(x_1) + (1-lambda) f(x_2) $
]

#remark[
    $ x_lambda = lambda x_1 + (1-lambda)x_2 $

    - $lambda = 1=>$ точка $x_1$

    - $lambda =0=>$ точка $x_2$

    Используя $lambda$, можем попасть в любую точку.
    $ x_lambda in [x_1, x_2] $

    Для $y$:

    $ y_lambda = lambda f(x_1) + (1-lambda) f(x_2) $
]

#definition[
    $f(x)$ выпуклая вверх на $X <=>$
    $ forall x_1, x_2 in X: forall lambda in [0;1]: f(lambda x_1 + (1-lambda)x_2) >= lambda f(x_1) + (1-lambda) f(x_2) $
]

== Лемма о трёх хордах
#image("assets/ma/20.png", width: 40%)


#lemma[
    Пусть $f$ --- выпукла вниз, $K(a,b) = frac(f(b) - f(a), b-a)$, тогда:
    $ K(x_1, x) <= K(x_1, x_2) <= K(x, x_2) $
    где $x_1 < x < x_2$, т.е. $frac(f(x) - f(x_1), x-x_1) <= frac(f(x_2) - f(x_1), x_2 - x_1) <= frac(f(x_2) -f(x), x_2-x)$

]
#proof[
    $x in (x_1, x_2) => x = x_lambda = lambda x_1 + (1-lambda)x_2$. Найдём $lambda$

    $lambda = frac(x_2-x, x_2-x_1) quad 1 - lambda = frac(x-x_1, x_2-x_1)$

    По определению, $f$ выпукла вниз $<=> f(x) <= lambda f(x_1) + (1-lambda)f(x_2)$

    $f(x) <= frac(x_2 - x, x_2 - x_1) f(x_1) + frac(x-x_1, x_2 - _1) f(x_2) | dot (x_2-x_1)$

    $(x_2 - x_1) f(x) <= (x_2 - x)f(x_1) + (x-x_1) f(x_2)$

    $((x_2 - x) - (x_1 - x)) f(x) <= (x_2-x) f(x_1) + (x-x_1)f(x_2)$

    $(x_2 -x)(f(x) - f(x_1)) <= (x-x_1)(f(x_2)-f(x)) =>$

    $=> frac(f(x) - f(x_1), x-x_1) <= frac(f(x_2)-f(x), x_2-x)=>$

    $=> K(x_1, x) <= K(x, x_2)$
    #exercise[
        Доказать другие составляющие этого неравенства. Написанное, возможно, лишнее.
    ]
]

#remark[
    Лемма действует в обе стороны --- все преобразования были эквивалентными. Это критерий выпуклости (необходимое и достаточное условие).
]

== Дифференциальный критерий выпуклости первого порядка

#theorem[
    $f(x)$, дифференцируемая на интервале $X$, выпукла вниз $<=> f'(x)$ не убывает на $X$.
]
#proof[
    $=>$. $f$ выпукла вниз $=>$ возьмём $x_1 <x_2 in X quad x in (x_1, x_2)$

    По лемме о трёх хордах, $frac(f(x) - f(x_1), x-x_1) <= frac(f(x_2) - f(x), x_2 - x) quad (*)$

    Перейдём к пределу при $x->x_1 + 0$ (справа) $=>$

    $=> f'(x_1) <= frac(f(x_2) - f(x_1), x_2 - x_1)$

    а теперь $x->x_2 - 0$ (слева) в $(*)$ $=>$

    $=> frac(f(x_2) - f(x_1), x_2 - x_1) <= f'(x_2)$

    Значит, $f'(x_1) <= f'(x_2) => f'(x)$ не убывает на $X$.

    #v(0.5cm)

    $arrow.double.l$. $f'(x)$ не убывает на $X$

    Пусть $x_1 < x < x_2$. Применим теорему Лагранжа на $(x_1, x)$ и $(x, x_2)$.
    $ frac(f(x) - f(x_1), x -x_1) = f'(xi_1) quad xi_1 in (x_1, x) $
    Аналогично:
    $ frac(f(x_2) - f(x), x_2 -x) = f'(xi_2) quad xi_2 in (x, x_2) $

    Т.к. $xi_1 < xi_2 quad f'(xi_1) <= f'(xi_2) => frac(f(x) - f(x_1), x-x_1) <= frac(f(x_2) - f(x_1), x_2-x)=> f$ --- выпукла вниз.
]

== Критерий второго порядка

#theorem[
    Если $f$ дважды дифференцируема на интервале $X$, то $f$ выпукла вниз на $x <=> f''(x) >= 0$ на $X$.
]

== Геометрический критерий выпуклости
#image("assets/ma/21.png", width: 40%)

#theorem[
    $f$ дифференцируема на интервале $X => f$ выпукла вниз на $X <=>$
    $ f(x) >= f(x_0) + f'(x_0) (x-x_0) $
]

#remark[
    Если $exists f''(x) =>$
    $ f(x) = f(x_0) + f'(x_0) (x-x_0) + frac(f''(xi), 2!) (x-x_0)^2 quad xi in (x, x_0) $
]


== Неравенство Йенсена

#theorem([Неравенство Йенсена])[
    Пусть $f$ выпукло вниз на интервале $X$.

    $x_1, x_2, ..., x_n in X$

    $lambda_1, lambda_2, ..., lambda_n in RR quad lambda_i >= 0 quad sum_(i=1)^n lambda_i = 1$

    Тогда:

    $ f(sum_(i=1)^n lambda_i dot x_i) <= sum_(i=1)^n lambda_i f(x_i) $
]

#proof[
    ММИ

    База: $n=2 quad lambda_1 + lambda_2 = 1 quad f(lambda_1 x_1 + lambda_2 x_2) <= lambda_1 f(x_1) + lambda_2 f(x_2)$ --- определение выпуклости вниз.

    Индукционное предположение: $f(sum_(i=1)^n lambda_i x_i) <= sum_(i=1)^n lambda_i f(x_i)$.

    Докажем для $n+1$ слагаемого.

    $sum_(i=1)^(n+1) lambda_i x_i = lambda_(n+1) x_(n+1) + sum_(i=1)^n lambda_i x_i = $

    $ sum_(i=1)^(n+1) lambda_i = 1 wide sum_(i=1)^(n) lambda_i = 1 - lambda_(n+1) $

    $= lambda_(n+1) x_(n+1) + (1-lambda_(n+1)) sum_(i=1)^n frac(lambda_i, 1-lambda_(n+1)) x_i$

    $sum_(i=1)^n frac(lambda_i, 1 - lambda_(n+1)) = 1 => f(sum_(i=1)^(n+1) lambda_i x_i) = f(lambda_(n+1) x_(n+1) + (1 - lambda_(n+1)) underbrace(sum_(i=1)^n frac(lambda_i, 1 - lambda_(n+1)) x_i, x_*)) <= lambda_(n+1) f(x_(n+1) + (1 - lambda_(n+1)) f(x_*) <= lambda_(n+1) f(x_(n+1)) + (1-lambda_(n+1))(sum_(i=1)^n frac(lambda_i, 1 - lambda_(n+1))f(x_i))) = sum_(i=1)^(n+1) lambda_i f(x_i)$
]

#example[
    Докажем неравенство:
    $ sqrt(frac(x_1^2 + ... + x_n^2, n)) >= frac(x_1 + ... + x_n, n) wide x_1, ..., x_n $

    Пусть $f(t) = t^2$

    $f''(t) = 2>0 =>$ выпукла вниз.

    $lambda_i = 1/n quad i = 1,...,n$

    $frac(x_1^2 + ... + x_n^2, n) = sum_(i=1)^n 1/n dot f(x_i) >= f(sum_(i=1)^n frac(x_i, n)) = (sum_(i=1)^n x_i/n)^2 =>$

    $=> sqrt(frac(x_1^2 + ... + x_n^2, n)) >= frac(x_1 + ... + x_n, n)$
]

= Функции нескольких переменных
== Предел и непрерывность ф.н.п.

$RR^n$ --- арифметическое пространство

$x in RR^n <=> x = (x_1, x_2, ..., x_n)$

$D subset RR^n quad$ ФНП: $quad f: D -> RR$

$y = f(x)$ или $y = f(x_1, x_2, ...,x_n)$

== Метрика
#definition[
    Метрикой (или расстоянием) в $RR^n$ называется функция
    $ rho: RR^n times RR^n -> RR_+ $
    если она подчиняется трём аксиомам метрики.
]

#axiom("Неотрицательность и тождество")[
    $ forall x, y in RR^n: rho(x,y) >= 0 $
    причём
    $ rho(x,y) = 0 <=> x = y $
]

#axiom("Симметрия")[
    $ rho(x,y) = rho(y,x) $
]

#axiom("Неравенство треугольника")[
    $ forall x,y,z in RR^n: rho(x,y) <= rho(x,z) + rho(z,y) $
]

#definition[
    Евклидова метрика
    $ d(x,y) = sqrt((x_1 - y_1)^2 + ... + (x_n-y_n)^2) = sqrt(sum_(i=1)^n (x_i-y_i)^2) $
]

#definition[
    Открытым $n$-мерным шаром (или $epsilon$-окрестностью точки $x_0 in RR^n$) называют:
    $ B_epsilon (x_0) = U_epsilon (x_0) = {x in RR^n | rho(x, x_0) < epsilon} $
    #image("assets/ma/22.png", width: 40%)
]

#definition[
    Проколотая окрестность $x_0$:
    $ circle(U)_epsilon (x_0) = U_epsilon (x_0)\\{x_0} $
]

#definition[
    $D subset RR^n quad x_0$ называют внутренней точкой $D$, если
    $ exists circle(U)_epsilon (x_0) subset D $
]

#definition[
    $x_0$ называют предельной точкой $D subset RR^n$, если $forall circle(U)_epsilon (x_0)$:
    $ circle(U)_epsilon (x_0) inter D != nothing $
]

#image("assets/ma/23.png", width: 40%)

#definition[
    $x_0$ называют граничной множества $D$, если $forall circle(U) (x_0)$:
    $ circle(U) (x_0) inter D != 0 $
    $ circle(U) (x_0) inter overline(D) != 0 $

    Множество всех граничных точек $D$ называется границей и обозначается:
    $ partial D $
]

#image("assets/ma/24.png", width: 40%)

#definition[
    Норма $x in RR^n$

    $ norm(x)_2 = rho(x, Theta) quad Theta = (0, 0, ..., 0) $

    (Евклидова норма).
]

#definition[
    Скалярное произведение в $RR^n:$

    $ (x,y) = sum_(i=1)^n x_i y_i $

    $ norm(x)_2 = sqrt((x,x)) = sqrt(sum_(i=1)^n x_i^2) $
]

== Свойства скалярного произведения

#property[
    $ (x,y) = (y,x) $
]

#property[
    $ (alpha x + beta y, z) = alpha (x, z) + beta (y,z) $
]

== Неравенство Коши-Буняковского-Шварца (К-Б-Ш)

#theorem[
    $forall x = (x_1, ..., x_n), y = (y_1, ..., y_n) in RR^n$ выполняется:
    $ abs((x,y)) <= norm(x) dot norm(y) $
    #align(center)[или]
    $ abs(sum_(i=1)^n x_i y_i) <= sqrt(sum_(i=1)^n x_i^2 sum_(i=1)^n y_i^2) $
    причём $abs((x,y)) = norm(x) dot norm(y)$, если $x = lambda y quad lambda in RR$
]

#proof[
    1. Если $x$ или $y = Theta => abs((x, 0)) = norm(x) dot norm(0)$, т.е. $0 = 0$.
    2. Пусть $x!= Theta, y!= Theta quad z = x + t dot y in RR^n quad t in RR$.

    Рассмотрим $0 <= (z,z) = (x + t y, x + t y) = (x,x) + 2 t (x,y) + t^2 (y,y)$

    $t^2 (y,y) + 2 t (x,y) + (x,x) >= 0 => D <= 0$

    $D = 4(x, y)^2 - 4 underbrace((y, y), norm(y)^2) underbrace((x, x),norm(x)^2) <= 0$

    $(x, y)^2 <= norm(x)^2 dot norm(y)^2$
    
    $=> abs((x,y)) <= norm(x) dot norm(y)$
]

== Неравенство треугольника в $RR^n$

$ norm(x+y) <= norm(x) + norm(y) $
$ sqrt(sum_(i=1)^n (x_i + y_i)^2) <= sqrt(sum_(i=1)^n x_i^2) dot sqrt(sum_(i=1)^n y_i^2) $

#proof[

    $norm(x+y)^2 = (x+y, x+y) = (x, x) + 2(x,y) + (y,y) = norm(x)^2 + 2 (x,y) + norm(y)^2$

    $(x,y)<= abs((x,y)) <= norm(x) dot norm(y) =>$

    $=>$ по К-Б-Ш, $norm(x)^2 + 2 (x,y) + norm(y)^2 <= norm(x)^2 + 2 norm(x) dot norm(y) + norm(y)^2 = (norm(x) + norm(y))^2 => norm(x+y) <= norm(x) + norm(y)$
]


#lecture("11.12.2026")

== Предел функции нескольких переменных

$f: E->RR quad E subset RR^n$

$x_0$ --- предельная точка $E quad x_0 = (x_01, x_02, ..., x_(0 n))$

#definition[
    Число $A$ называется пределом $f(x)$ при $x->x_0$, если:

    #align(center)[$forall epsilon > 0. exists delta:$ если $x in circle(U)_delta (x_0)$, то $f(x) in U_epsilon (A)$]

    $(abs(f(x) - A) < epsilon)$
]

#remark[
    $x in circle(U)_delta (x_0) <=> 0 < underbrace(sqrt(sum_(i=1)^n (x_i - x_(0 i))^2), rho(x,x_0)) < delta$
]

#remark[
    $rho(x,x_0) -> 0 <=> forall i = 1, ..., n quad x_i - x_(0 i) -> 0$
]

#example("Анри Лебег")[
    $ f(x,y) = frac(x y, x^2 + y^2) $

    $(0,0)$ --- предельная точка

    $lim_((x,y) -> (0;0)) f(x,y)$ --- ?

    $lim_(y->0) (lim_(y!= 0, x->0) frac(x y, x^2 + y^2)) = lim_(y->0) 0 = 0$

    #image("assets/ma/25.png", width: 40%)

    $lim_(x->0, y = k x -> 0) frac(x y, x^2 + x^2) = lim_(x->0) frac(k x^2, x^2 + k^2 x^2) = lim_(x->0) frac(k, 1 + k^2)$

    Предел зависит от $k = tg alpha => cancel(exists)$

]

#example("Параболический")[
    $ f(x,y) = frac(x^2 y, x^4 + y^2) quad lim_((x,y)->(0;0)) f(x,y) $

    $y = k x$

    $lim_(x->0, y = k x -> 0) frac(x^2 y, x^4 + y^2) = lim_(x->0) frac(k x^3, x^4 + k^2 x^2) = lim_(x->0) frac(k x, x^2 + k^2) = 0$

    #image("assets/ma/26.png", width: 40%)

    $y = x^2  => lim_(x->0, y = x^2 -> 0) frac(x^2 y, x^4 + y^2) = lim_(x->0) frac(x^4, x^4 + x^4) = 1/2$
]

== Непрерывность ФНП в точке

#definition[
    $f(x)$ называется непрерывной в точке $x_0 in E$, если:
    $ lim_(x->x_0) f(x) = f(x_0) $
]

#definition[
    Пусть $Delta x = x - x_0 quad Delta f = f(x_0 + Delta x) - f(x_0)$

    $f(x)$ непрерывна в точке $x_0$, если:

    $Delta f = alpha (Delta x)$

    где $alpha (Delta x) limits(-> 0)_(Delta x->Theta)$ --- бесконечно малая при $norm(Delta x) -> 0$
]

== Локальные свойства непрерывных ФНП
#theorem[
    Пусть $f(x)$ и $g(x)$ непрерывны в точке $x_0 in E subset RR^n => f(x) dot g(x)$ непрерывна в точке $x_0$.
]


#proof[
    $Delta (f dot g) = f(x_0 + Delta x) dot g(x_0 + Delta x) - f(x_0) dot g(x_0) =$

    $=(f (x_0) + limits(alpha)_("б.м.") (Delta x)) (g(x_0) + limits(beta)_("б.м.")(Delta x)) - f(x_0) dot g(x_0) =$

    $=f(x_0) dot beta(Delta x) + g(x_0) dot alpha(Delta x) + alpha(Delta x) dot beta(Delta x) limits(-> 0)_(Delta x->0)$
]

#remark[
    Остальные арифметические свойства непрерывности также выполняются.
]

== Глобальные свойства непрерывных ФНП

#definition[
    Если $f(x)$ непрерывна в $forall x in E$, то $f$ называют непрерывной на множестве $E$:
    $ f in C(E) $
]

#definition[
    $E subset RR^n$ называется открытым, если все его точки внутренние
]

#definition[
    $E$ называется замкнутым, если все его точки предельные
]

#definition[
    $E$ называется компактным множеством в $RR^n$, если оно замкнуто и ограничено.
]

#theorem([1-я Вейерштрасса])[
    $f in C(E) quad E subset RR^n quad E$ --- компактное множество.

    $f$ ограничена на $E$.
]

#theorem([2-я Вейерштрасса])[
    $f in C(E) quad E subset RR^n quad E$ --- компактное множество.

    $f$ достигает максимума и минимума на $E$.
]


#theorem[
    $f in C(E) quad E subset RR^n quad E$ --- компактное множество.

    Если $E$ --- связное множество $=> f$ принимает все значения от минимального до максимального.
]

#remark[
    Множество линейно связно, если любые две точки можно соединить непрерывной кривой.

    Связно:

    #image("assets/ma/27.png", width: 40%)

    Не связно:

    #image("assets/ma/28.png", width: 40%)
]

#example[
    $f(x,y) = x^2 - y^2 quad E = {(x,y) | 1 <= x^2 + y^2 <= 4} quad E$ --- компактное

    #image("assets/ma/29.png", width: 40%)

    #image("assets/ma/30.png", width: 40%)
]

#note[
    Гиперболический параболоид, седловитая поверхность.
]

== Дифференцируемость ФНП. Частные производные

$f: E -> RR quad x_0 in E quad x_0$ --- предельная

Фиксируем все переменные, кроме $x_k$

$Delta_k = (0, 0, ..., underbrace(Delta x_k,k), 0, ..., 0)$

#definition[
    Частной производной $f(x)$ в точке $x_0$ по переменной $x_k$ называется:
    $frac(partial f, partial x_k) (x_0) = lim_(Delta x_k -> 0) frac(f(x_01, ..., x_(0 k) + Delta x_k, ..., x_(0 n)) - f(x_01, ..., x_(0 n)), Delta x_k) = lim_(norm(Delta k)->0) frac(f(x_0 + Delta k) - f(x_0), Delta x_k)$
]

#example[
    $f(x,y) = cases(frac(x y, x^2 + y^2) quad (x,y)!= (0;0), 0 quad (x,y) = (0,0))$

    Частная производная в $(0,0)$ --- ?

    $frac(partial f, partial x)(0,0) = f'_x (0,0) = lim_(Delta x->0)frac(f(0 + Delta x, 0) - f(0,0), Delta x) = lim_(Delta x -> 0) frac(0-0, Delta x) = 0$

    $(partial f)/(partial y) (0,0) = 0$
]

#remark[
    Эта функция разрывна в $(0;0)$, но имеет частные производные в этой точке.
]

#remark[
    Наличие частных производных не гарантирует даже непрерывности.
]

Для функции $f: RR->RR$ дифференцируемость в точке $x_0$ означает:

$Delta f = A dot Delta x + o(Delta x)$

$f(x_0 + Delta x) - f(x_0) = A dot Delta x + o(Delta x)$

(Касательная: $y = f(x_0) + A dot underbrace(x - x_0, Delta x)$)

Пусть $Delta x = (Delta x_1, Delta x_2, ..., Delta x_n)$

#image("assets/ma/31.png", width: 40%)

#definition[
    $f: E -> RR quad x_0 in E$ называется дифференцируемой в точке $x_0$, если:
    $ f(x_0 + Delta x) - f(x_0) = A_1 dot Delta x_1 + A_2 dot Delta x_2 + ... + A_n Delta x_n + o(norm(Delta x)) $

    (при $norm(Delta x) -> 0$)

    ($exists A_1, ..., A_n in RR$)

    Или:

    $A = (A_1, ..., A_n)$

    $f$ дифференцируема в точке $x_0 <=>$
    $ f(x_0 + Delta x) - f(x_0) = (A, Delta x) + limits(o(norm(Delta x)))_(norm(Delta x)->0) $
]


== Необходимое условие дифференцируемости
#theorem[
    $f$ дифференцируема в точке $x_0 in E => exists$ все частные производные в этой точке.

    $ exists (partial f)/limits((partial x_k))_(k=1,...,n) (x_0) $

    причём $A_k = (partial f)/(partial x_k)(x_0)$
]

#lecture[18.12.2026]

#theorem("Необходимое условие дифференцируемости ФНП")[
  $f$ дифференцируема в точке $x_0 =>$

  + $f$ непрерывна в $x_0$
  + $forall i = 1, ..., n: exists frac(partial f, partial x_i) (x_0)$ и $A_i = frac(partial f, partial x_i) (x_0)$
]

#proof[

  $Delta f(x_0) = f(x_0 + Delta x)- f(x_0) = sum_(i=1)^n A_i dot Delta x_i + o(norm(Delta x))$, при $norm(Delta x) -> 0$

  1. непрерывность

  Пусть $norm(Delta x) -> 0 => lim_(norm(Delta x)-> 0) Delta f (x_0) = 0$, т.к. $Delta x_i -> 0$

  2. частные производные
  Пусть $Delta_i = (0, 0, ..., Delta x_i, 0, ...)$.

  $Delta_i f(x_0) = f(x_0 + Delta i) - f(x_0) = A_i dot Delta x_i + o underbrace((abs(Delta x_i)), norm(Delta_i))$

  Делим на $Delta x_i$

  Тогда $frac(Delta_i f(x_0), Delta x_i) = A_i + frac(o(abs(Delta x_i)), Delta x_i) limits(-->)_(abs(Delta x_i) -> 0) A_i => exists frac(partial f, partial x_i)(x_0) = A_i$
]

#definition[
  Градиент функции $f$ в точке $x_0$ --- это вектор частной производной:

  $ "grad" f(x_0) = nabla f(x_0) = (frac(partial f, partial x_1)(x_0), ..., frac(partial f, partial x_n)(x_0)) $
]

#remark[
  $f$ дифференцируема в точке $x_0 <=>$

  $ Delta f(x_0) = underbrace((nabla f(x_0), Delta x), "скаляр. произв.") = sum_(i=1)^n frac(partial f, partial x_i)(x_0) dot Delta x_i $
]

== Геометрический смысл дифференцируемости ФНП

#definition[
  $f: E->RR quad E subset RR^n$

  Графиком функции $f$ называется гиперповерхность $S = {(x,y) in RR^(n+1) | y = f(x)}$.

  $x in E subset RR^n$

  $M_0 in S quad M_0(x_0, f(x_0)) quad M in S$
]

#definition[
  Гиперплоскость $Pi subset RR^(n+1)$, проходящая через точку $M_0$ называется касательной гиперплоскостью к графику $S$, если острый угол между $M M_0: phi(M)$ и $Pi$ стремится к $0$ при $M -> M_0 wide rho(M, M_0)->0$

  $ lim_(rho(M, M_0)->0) phi(M) = 0 $
]

#theorem[

  $f$ имеет в точке $x_0$ касательную гиперплоскость $<=> f$ дифференцируема в этой точке.
]

#example[
  Уравнение касательной плоскости и вектор нормали к поверхности, заданной: $ z = x^2 - x y + 2 y^2 $

  Уравнение касательной гиперплоскости:

  $ y = f(x_0) + sum_(i=1)^n frac(partial f, partial x_i)(x_0) dot (x_i - x_(0 i)) $
  $ y = f(x_0) + (nabla f(x_0), Delta x) $

  $n=2 quad z=f(x,y)$
  $ z = f(x_0, y_0) + frac(partial f, partial x)(x_0, y_0)(x-x_0) + frac(partial f, partial y)(x_0, y_0)(y-y_0) $

  $z = x^2 - x y + 2 y^2$

  в точке $M_0 (1, 2, z_0)$ и оценим погрешность линейной аппроксимации в точке $(1.02, 1.99)$

  Решение:

  + $z_0 = 1^2 - 1 dot 2 + 2 dot 2^2 = 7$
  + $frac(partial z, partial x) = 2 x - y quad frac(partial z, partial x)(1,2) = 0$

    $frac(partial z, partial y) = -x + 4 y quad frac(partial z, partial y)(1,2) = -1 + 8 = 7$

    $nabla f(1,2) = (0;7)$

    $z - z_0 = (nabla f(1,2), (x-x_0, y-y_0))$

    $z - underbrace(z_0, 7) = 0 dot (x-1) + 7 dot (y-2)$

    $z = 7(y-2) + 7$

    $7(y-2) - z = 7$

    $7 y - z = 7 => arrow(n) = (0, 7, -1)$

  + Погрешность приближения:

    $Delta x = 0.02$

    $Delta y = -0.01$

    $(1.02, 1.99)$

    $(x, y) = (1.02, 1.99)$

    $z_"прибл." = 0 dot Delta x + 7 dot Delta y + 7 = 7 - 0.07 = 6.93$

    $z_"точн." = 6.9308$

    $abs(z_"точн." - z_"прибл.") = 0.0008$
]

== Достаточное условие дифференцируемости

#theorem("Достаточное условие дифференцируемости")[
  $f: E->RR quad E subset RR^n$ и $exists frac(partial f, partial x_1), ..., frac(partial f, partial x_n)$ в некоторой окрестности точки $x_0$ --- внутренней точке $E$, и все частные производные непрерывны в точке $=> f$ дифференцируема в точке $x_0$.
]

== Производная по направлению
#definition[
  $f$ задана на окрестности $x_0 in E; arrow(l) = (l_1, ..., l_n) quad norm(arrow(l)) = 1$

  Производная $f$ в точке $x_0$ по направлению вектора $arrow(l)$ --- это предел

  $ frac(partial f, partial l)(x_0) = lim_(t->0+) frac(f(x_0 + t dot arrow(l)) - f(x_0), t) quad (t > 0) $
]

#theorem[
  Если $f$ дифференцируема в $x_0 => forall arrow(l): norm(arrow(l)) = 1: exists frac(partial f, partial arrow(l))(x_0)$, причём:
  $ frac(partial f, partial arrow(l))(x_0) = sum_(i=1)^n l_i frac(partial f, partial x_i)(x_0) = underbrace((nabla f(x_0), arrow(l)), "скаляр. произв.") $
]

#proof[
  $Delta f(x_0) = sum_(i=1)^n frac(partial f, partial x_i)(x_0) dot Delta x_i + o(norm(Delta x))$

  Пусть $Delta x = t dot arrow(l) quad (t > 0)$

  $norm(Delta x) = t$

  $f(x_0 + t dot arrow(l)) - f(x_0) = sum_(i=1)^n frac(partial f, partial x_i)(x_0) dot t dot l_i + o(t) quad t->0$

  Делим на $t$.

  $frac(f(x_0 + t dot arrow(l)) - f(x_0), t) = sum frac(partial  f, partial x_i) (x_0) dot l_i + frac(o(t), t)$

  При $t-> 0+ => frac(partial f, partial arrow(l))(x_0) = sum_(i=1)^n frac(partial f, partial x_i) (x_0) dot l_i$
]

== Свойства градиентов

$f$ дифференцируема в окрестности точки $x_0 in E subset RR^n$

$nabla f(x_0) != Theta =>$


#property[
  Производная по направлению $arrow(l)$ достигает максимального значения, когда $arrow(l) arrow.t arrow.t nabla f(x_0)$
]

#proof[
  $frac(partial f, partial arrow(l)) (x_0) = (nabla f(x_0), arrow(l))$

  $abs(frac(partial f, partial arrow(l)) (x_0)) = abs((nabla f(x_0), arrow(l))) <= norm(nabla f(x_0)) dot underbrace(norm(arrow(l)), =1) = norm(nabla f(x_0))$ (неравенство К-Б-Ш)

  $(nabla f(x_0), arrow(l)) = norm(nabla f(x_0)) dot norm(arrow(l)) dot cos gamma wide (cos gamma = frac((a,b), norm(a) dot norm(b)))$

  $cos gamma = 1 => gamma = 0 => arrow(l) arrow.t arrow.t nabla f(x_0)$
]

#property[
  Максимальная скорость роста функции равна норме градиента.

  $ max_arrow(l) frac(partial f, partial l)(x_0) = norm(nabla f (x_0)) $
]
#proof[
  Пусть $arrow(l)_max = frac(nabla f(x_0), norm(nabla f(x_0)))$

  $frac(nabla f, nabla arrow(l)_max) (x_0) = (nabla f(x_0), frac(nabla f(x_0), norm(nabla f(x_0)))) = frac(norm(nabla f(x_0))^2, norm(nabla f(x_0))) = norm(nabla f(x_0))$
]

#property[
  Градиент ортогонален касательной гиперплоскости к гиперповерхности уровня, проходящего через точку $x_0$.
]

#example[
  $f(x,y) = 1/2 (x^2 + 4 y^2)$

  Проверим, что $nabla f(2,1) perp$ линии уровня.

  $f'_x = x quad f'_x (2,1) = 2 quad nabla f(2,1) = (2,4)$

  $f'_y = 4 y quad f'_y (2,1) = 4$

  Линии уровня: $f(x,y) = c$

  #image("assets/ma/32.png", width: 40%)
  #image("assets/ma/33.png", width: 40%)

  $c = 1 quad x^2 + 4 y^2 = 2 quad x^2/2 + y^2/(1/2) = 1$

  $c = 2 quad x^2 + 4 y^2 = 4 quad x^2/4 + y^2/1 = 1$

  $f(2,1) = 1/2 (2^2 + 4 dot 1^2) = 4$

  $(*)$ $x^2 + r y^2 = 8$ --- линии уровня

  $x^2/8 + y^2/2 = 1$

  $y = sqrt(2 - x^2/4)$

  #image("assets/ma/34.png", width: 40%)

  $(*)$ $2 x + 8 dot y dot y' = 0 => y' = - frac(2 x, 8 y) = - frac(x, 4 y) => y'(2,1) = -1/2 =>$ касат. $y - 1 = -1/2 (x-2)$

  $1/2 x + y = 2$

  $x + 2 y = 4 quad arrow(n) (1,2)$

  $=> nabla f(x_0, y_0) parallel arrow(n) => nabla f(x_0, y_0) perp$ линии уровня
]

#example[
  $T(x,y) = x^2 - 3 x y + y^3$.

  $M_0 (2,1) quad$ скорость изменения температуры.

  По направлению к $M_1 (5,5)$.

  Определить направление максимального остывания.

  Решение:

  $arrow(M_0 M_1) = (3,4) quad norm(arrow(M_0 M_1)) = sqrt(9+16) = 5$

  1. $arrow(l) = (3/5, 4/5)$
     $f'_x = 2 x - 3 y quad f'_x (M_0) = 1$

     $f'_y = -3 x + 3 y^2 quad f'_y (M_0) = -3$

     $frac(partial f, partial arrow(l)) (M_0) = 3/5 dot 1 + 4/5 dot (-3) = -9/5$

  2. $nabla f(M_0) = (1,-3)$

     Направление максимального остывания: $-nabla f(M_0) = (-1,3)$

]


== Локальный экстремум ФНП и стационарные точки

#definition[
  $f: E-> RR quad E subset RR^n$

  $x_0 in E quad exists U(x_0) subset E$

  $x_0$ является точкой локального максимума $f(x)$, если:
  $ exists delta"-окрестность" U_delta (x_0): forall x in U_delta (x_0) quad f(x) <= f(x_0) $
]

#definition[
  $x_0 in E$ называют стационарной точкой $f(x)$, если:
  $ exists frac(partial f, partial x_1)(x_0) = ... = frac(partial f, partial x_n) (x_0) = 0 $
  т.е.:
  $ exists nabla f(x_0) = Theta $
]

== Необходимое условие экстремума ФНП


#theorem([Необходимое условие экстремума ФНП])[
  $f: E->RR^n quad E subset RR^n$

  $x_0$ --- внутренняя точка $E$, $x_0$ --- локальный экстремум

  Если в $x_0 exists frac(partial f, partial x_i)(x_0)$, то $frac(partial f, partial x_i)(x_0) = 0$
]
#proof[
  $x_0 = (x_01, ..., x_(0 n))$ --- локальный максимум.

  $exists U_delta (x_0): forall x in U_delta (x_0) quad f(x) <= f(x_0)$

  Пусть $exists frac(partial f, partial x_i) (x_0)$, пусть $phi(t) = f(x_1, ..., x_(i-1), t, x_(i+1), ..., x_n)$

  В $x_(0i)$ --- локальный максимум $phi(t): forall t in (x_(0i)-delta; x_(0i)+delta) quad phi(t) <= phi(x_(0i))$

  $phi'(x_(0i)) = frac(partial f, partial x_i)(x_0)$

  $=>$ по т. Ферма, $phi'(x_(0i)) = 0 = frac(partial f, partial x_i)(x_0)$
]

#note[
  Это аналог теоремы Ферма.
]

#example[
  $ f(x,y) = x^3 + y^3 - 3 x y $

  Найти стационарные точки.

  $frac(partial f, partial x) = 3x^2 - 3y$

  $frac(partial f, partial y) = 3y^2 - 3 x$

  $cases(3 x^2 - 3 y = 0, 3y^2 - 3x = 0)$

  $y = x^2$

  $x^4 - x = 0 quad x(x^3 - 1) => cases(delim:"[", x = 0quad y = 0, x = 1 quad y = 1) =>$

  $M_1 (0;0) quad f(0;0) = 0$

  #image("assets/ma/35.png", width: 40%)

  $f(x,x) = 2 x^3 - 3 x^2 = x^2 (2x-3) <0$ при $abs(x) < 1$

  $y = -x quad f(x, -x) = 3x^2 > 0$

  $M_1 (0;0)$ --- не является локальным экстремумом.
]



