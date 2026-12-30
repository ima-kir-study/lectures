#import "@local/notes:0.1.0": *
#import "@preview/cetz:0.5.3" as ct
#import "@preview/lilaq:0.6.0" as lq

#show: conf.with(
    title: [Линейная алгебра],
    term: [1 семестр],
    period: [сентябрь --- декабрь 2026],
)

= Основные алгебраические структуры
== Бинарная операция на множестве
#lecture("08.09.2026")

#definition[
    Пусть $M$ --- непустое множество. Бинарной операцией на $M$ называется отображение, которое каждой упорядоченной паре элементов множества $M$ сопоставляет элемент множества $M$.

    $ (a, b) -> c quad a, b, c, in M | a dot b = c $
]

#example[
    $2 dot ZZ$ --- чётные целые числа --- бинарная операция сложения --- $(2ZZ, +)$
]

== Аксиомы группы

#definition[
    Группой $(G, *)$ называют непустое множество $G$ с заданной на нём бинарной операцией, удовлетворяющее трём аксиомам группы:
    1. Ассоциативность: $forall a, b, c in G: (a dot b) dot c = a dot (b dot c)$
    2. Существование нейтрального элемента: $exists e in G: a dot e = e dot a = a quad forall a in G$
    3. Существование обратного элемента: $forall a in G: exists a^(-1) in G: a dot a^(-1) = a^(-1) dot a = e$
]

== Абелевы (коммутативные) группы

#definition[
    Группа $(G, dot)$ называется абелевой, если $forall a, b in G: a dot b = b dot a$
]

#example[
    1. $(2ZZ, +)$
    2. Группы симметрий геометрической фигуры --- множество всех её изометрических преобразований (не меняет расположение, но меняет положение вершин --- повороты и отражения), переводящих фигуру в себя, с операцией композиции преобразований; коммутативности у этой группы нет (не абелевы).
    3. Группы перестановок
]

#definition[
    Перестановка множества из $n$ элементов --- взаимно однозначное отображение (биекция) этого множества на себя. Множество перестановок --- это множество биекций. Группа перестановок $(S_n, compose)$, где $compose$ --- композиция перестановок.
]

#example[
    $ M = {1, 2, 3} wide sigma = mat(1, 2, 3; 2, 1, 3) quad tau = mat(1, 2, 3; 3, 2, 1) $
    $ tau(sigma) = tau compose sigma = mat(1, 2, 3; 2, 3, 1) $
    Нейтральный элемент $e = mat(1, 2, 3; 1, 2, 3)$.

    Обратный элемент $sigma^(-1) = mat(1, 2, 3; 2, 1, 3)$.
]

== Аксиоматика кольца

#definition[
    Кольцо $(K, +, dot)$ --- непустое множество $K$, на котором заданы 2 бинарные операции $(+)$ и $(dot)$, удовлетворяющее аксиомам:
    1. Множество $K$ является абелевой группой по отношению к операции $(+)$. Нейтральный элемент обозначается $0$ (или $theta$).
    2. Ассоциативность операции $(dot)$: $(a dot b) dot c = a dot (b dot c) quad forall a, b, c in K$.
    3. Дистрибутивность: $(b + c) dot a = b dot a + c dot a$.

    Если есть нейтральный элемент по $(dot)$, то это "кольцо с единицей".
]

#example[
    Примеры кольца:
    1. Множество $ZZ$ (коммутативное с единицей): $(ZZ, +, dot)$.
    2. $(2ZZ, +, dot)$ --- коммутативное без единицы.
]

#exercise[
    Доказать: $x dot 0 = 0 dot x = 0$
]

== Некоммутативность и делители нуля

#definition[
    Кольцо $(K, +, dot)$ называется коммутативным, если $forall a, b in K: a dot b = b dot a$.
]

#definition[
    Кольцо $(K, +, dot)$ называется кольцом с единицей $1$, если $exists 1 in K : 1 dot a = a dot 1 = a quad forall a in K$
]

#definition[
    Элемент кольца $a != 0$ называется делителем нуля, если $exists b in K, b != 0: a dot b = 0 and b dot a = 0$
]

#example[
    $ Z_6 = {0, 1, 2, 3, 4, 5} $

    $2$ и $3$ --- делители нуля, т.к.:

    $ a = 2, b = 3\
    2 dot 3 = 0 thin (mod 6) $
]

== Аксиоматика поля

#definition[
    Полем $(P, +, dot)$ называется коммутативное кольцо с $1 (1 != 0)$ (единица и ноль не совпадают), в котором каждый ненулевой элемент обратим по умножению, то есть:
    $ forall a in P, a != 0: exists a^(-1) in P: a^(-1) dot a = a dot a^(-1) = 1 $
]

#exercise[
    Выписать явно все аксиомы поля (10 шт.)

    4 для $(+)$, 4 для $(dot)$, нетривиальность, дистрибутивность.
]

#example[
    1. Поле $(QQ, +, dot)$
    2. Поле $(RR, +, dot)$
    3. $(CC, +, dot)$
]

== Конечные поля (поля Галуа)
$F_p quad Z_p$, где $p$ --- простое число.

#example[
    $p = 5, z = 5 wide 0, 1, 2, 3, 4$
    #table(
        columns: 5,
        align: center,
        table.header([*$dot$*], [*$1$*], [*$2$*], [*$3$*], [*$4$*]),
        [*$1$*], [$1$], [$2$], [$3$], [$4$],
        [*$2$*], [$2$], [$4$], [$1$], [$3$],
        [*$3$*], [$3$], [$1$], [$4$], [$2$],
        [*$4$*], [$4$], [$3$], [$2$], [$1$],
    )
]

= Поле комплексных чисел ($CC$)
#lecture("15.09.2026")

#definition[
    Поле комплексных чисел --- множество упорядоченных пар вещественных чисел $(a, b)$ с действиями $(+)$ и $(dot)$:
    1. $(a, b) + (c, d) = (a + c, b + d)$
    2. $(a, b) dot (c, d) = (a dot c - b dot d, a dot d + b dot c)$

    Нейтральные элементы:
    - $(0, 0)$ по сложению;
    - $(1, 0)$ по умножению.
]

#definition[
    Мнимая единица $i = (0; 1)$. Свойство:
    $ i^2 = (0; 1) dot (0; 1) = (-1; 0) $
]

#remark[
    Если вторая компонента равна $0$, то число можно сопоставить с вещественным.
]

== Алгебраическая форма записи комплексного числа

$ z = (a, b) in CC $

Алгебраическая форма:

$ z = a + b dot i quad (a, b) in RR $

#definition[
    - $"Re" z = a$ --- вещественная часть
    - $"Im" z = b$ --- мнимая часть
]

#definition[
    $ z_1 = z_2 <=> cases(
        "Re" z_1 = "Re" z_2,
        "Im" z_1 = "Im" z_2,
    )$
]

== Операция комплексного сопряжения

#definition[
    $z = a + b dot i quad a, b in RR$. Сопряжённым к $z$ называют комплексное число $overline(z) = a - b dot i$
]

#remark[
    Обратный элемент по умножению:
    $ z^(-1) = frac(1, z) = frac(overline(z), z dot overline(z)) = frac(a - i b, a^2 + b^2) = frac(a, a^2 + b^2) - i frac(b, a^2 + b^2) $
]

#property[
    $ z dot overline(z) = (a + b i)(a - b i) = a^2 - a b i + a b i + b^2 = a^2 + b^2 = ("Re" z)^2 + ("Im" z)^2 in RR $
]

#property[$ overline(z_1 + z_2) = overline(a_1 + i b_1 + a_2 + i b_2) = (a_1 + a_2) - i (b_1 + b_2) = (a_1 - b_1 i) + (a_2 - b_2 i) = overline(z_1) + overline(z_2) $]

#property[$ overline(z_1 dot z_2) = overline(z_1) dot overline(z_2) $]

#property[$ overline((frac(z_1, z_2))) = frac(overline(z_1), overline(z_2)) $]

#property[$ overline(overline(z)) = z $]

#property[$ "Re" z = frac(z + overline(z), 2) quad "Im" z = frac(z - overline(z), 2 i) $]

== Геометрическое представление комплексного числа

#ct.canvas({
    ct.draw.line((-0.5, 0), (1.5, 0), mark: (end: "stealth"))
    ct.draw.content((), "Re", anchor: "west", padding: 0.1)
    ct.draw.line((0, -1.5), (0, 1.5), mark: (end: "stealth"))
    ct.draw.content((), "Im", anchor: "east", padding: 0.2)

    ct.draw.line((0, 0), (1, 1), mark:(end: "stealth"))
    ct.draw.line((0, 0), (1, -1), mark: (end: "stealth"))

    ct.draw.line((0, 1), (1, 1), stroke: (dash: "dashed"))
    ct.draw.line((0, -1), (1, -1), stroke: (dash: "dashed"))
    
    ct.draw.line((1, 0), (1, 1), stroke: (dash: "dashed"))
    ct.draw.line((1, 0), (1, -1), stroke: (dash: "dashed"))
    
    ct.draw.circle((0, 1), radius: 0.05, fill: black, stroke: none, name: "b")
    ct.draw.content("b", anchor: "east", padding: 0.2, $b$)

    ct.draw.circle((0, -1), radius: 0.05, fill: black, stroke: none, name: "-b")
    ct.draw.content("-b", anchor: "east", padding: 0.2, $-b$)

    ct.draw.circle((1, 0), radius: 0.05, fill: black, stroke: none, name: "a")
    ct.draw.content("a", anchor: "north-east", padding: 0.1, $a$)

    ct.draw.content((1, 1), anchor: "south-west", padding: 0.1, $z = a + b i$)
    ct.draw.content((1, -1), anchor: "north-west", padding: 0.1, $overline(z) = a + b i$)
})



== Тригонометрическая форма записи комплексного числа

#ct.canvas({
    ct.draw.line((-0.5, 0), (2, 0), mark: (end: "stealth"))
    ct.draw.content((), "Re", anchor: "west", padding: 0.1)
    ct.draw.line((0, -0.5), (0, 2), mark: (end: "stealth"))
    ct.draw.content((), "Im", anchor: "east", padding: 0.2)

    ct.draw.line((0, 0), (1.5, 1.5), mark:(end: "stealth"))

    ct.draw.line((0, 1.5), (1.5, 1.5), stroke: (dash: "dashed"))
    ct.draw.line((1.5, 0), (1.5, 1.5), stroke: (dash: "dashed"))

    ct.draw.content((1.5, 1.5), anchor: "south-west", padding: 0.1, $z$)
    ct.draw.content((0.3, 0.7), anchor: "south-west", padding: 0.1, $abs(z)$)

    ct.draw.arc(
        (0.5, 0),
        start: 0deg,
        stop: 25deg,
        radius: 1,
        mark: (end: "stealth"),
    )
    ct.draw.content((0.5, 0.1), anchor: "south-west", padding: 0.1, $phi$)
})

#definition[
    - Модулем к.ч. $z = a + b i$ называют $abs(z) = sqrt(a^2 + b^2)$
    - Аргументом к.ч. $z$ называют угол $phi = "Arg" z$:

    $ cos phi = frac(a, sqrt(a^2 + b^2)) = frac("Re" z, abs(z)) $

    $ sin phi = frac(b, sqrt(a^2 + b^2)) = frac("Im" z, abs(z)) $
]

#definition[
    Тригонометрическая форма записи к.ч. $z$:

    $ z = abs(z) (cos phi + i sin phi) $
]

#example[
    $ z = 1 + i\
    abs(z) = sqrt(2)\
    "Arg" z = pi/4\
    z = sqrt(2) (cos pi/4 + i sin pi/4) $
]

#example[
    $z = i = 1 (cos pi/2 + i sin pi/2) = cos pi/2 + i sin pi/2$
]

#ct.canvas({
    ct.draw.line((-0.5, 0), (1, 0), mark: (end: "stealth"))
    ct.draw.content((), "Re", anchor: "west", padding: 0.1)
    ct.draw.line((0, -0.5), (0, 1), mark: (end: "stealth"))
    ct.draw.content((), "Im", anchor: "east", padding: 0.2)

    ct.draw.content((1.1, 0.8), $CC$, anchor: "east", padding: 0.2)

    ct.draw.circle((0, 0.5), radius: 0.05, fill: black, stroke: none, name: "b")
    ct.draw.content((0, 0.5), anchor: "east", padding: 0.2, $1$)
    ct.draw.content((0, 0.5), anchor: "west", padding: 0.2, $i$)
})


== Умножение к.ч. в триг. форме записи

$z_1 = abs(z_1) (cos phi_1 + i sin phi_1)$

$z_2 = abs(z_2) (cos phi_2 + i sin phi_2) z_1 dot z_2 =\
=abs(z_1) dot abs(z_2) (cos phi_1 cos phi_2 - sin phi_1 sin phi_2 + i (cos phi_1 sin phi_2 + sin phi_1 cos phi_2)) =\
= abs(z_1) dot abs(z_2) (cos(phi_1 + phi_2) + i sin(phi_1 + phi_2)) $

Теперь умножим $z$ на себя $n$ раз.

#theorem("Формула Муавра")[
    $ z = abs(z) (cos phi + i sin phi) =>\
    n in NN quad z^n = abs(z)^n (cos n phi + i sin n phi) $
]

#example[
    $ (1 + i)^10 = (sqrt(2))^10 (cos(10 dot pi/4) + i sin (10 dot pi/4)) = 32 (cos (5 pi)/2 + i sin (5 pi)/2) = 32 (0 + i) = 32 i $
]

#example[
    $cos 3 phi$ --- ?
    $ z = cos phi + i sin phi\
    abs(z) = 1 =>\
    z^3 = cos 3 phi + i sin 3 phi =>\
    cos 3 phi = "Re" z^3 $
]

#property[$z dot overline(z) = abs(z)^2$]
#property[$abs(z) >= 0; abs(z) = 0 <=> z = 0$]
#property[$abs(overline(z)) = abs(z)$]
#property[$abs(z_1 dot z_2) = abs(z_1) dot abs(z_2)$]
#property[$abs(frac(z_1, z_2)) = frac(abs(z_1), abs(z_2))$]
#property[$abs(z_1 + z_2) <= abs(z_1) + abs(z_2)$ (неравенство треугольника)]

#proof[
    Свойство 4.

    $abs(z_1 dot z_2)^2 = (z_1 dot z_2) (overline(z_1 dot z_2)) = z_1 dot z_2 dot overline(z_1) dot overline(z_2) = (z_1 dot overline(z_1)) dot (z_2 dot overline(z_2)) = abs(z_1)^2 dot abs(z_2)^2$
]

#exercise[
    Свойство 6.

    $abs(z_1 + z_2)^2 = ...$
]

== Извлечение корней $n$-й степени

#definition[
    $n in NN$ #h(0.3cm) Корнем $n$-й степени из $z in CC$ называется к.ч. $W: W^n = z$
    $ z = abs(z) (cos phi + i sin phi)\
    W = abs(W) (cos psi + i sin psi)\
    "Значит," W^n = abs(W)^n (cos n psi + i sin n psi) = abs(z) (cos phi + i sin phi)\
    <=> cases(abs(w)^n = abs(z), n psi = phi + 2 pi k)
    <=> cases(abs(w) = root(n, abs(z)), psi_k = frac(phi + 2 pi k, n)) quad k = 0, 1, ..., n-1 quad k in ZZ
    $
]

#theorem[
    $forall z != 0: z = abs(z) (cos phi + i sin phi): exists$ ровно $n$ различных корней $n-й$ степени:
    $ W_k = root(n, abs(z)) (cos frac(phi + 2 pi k, n) + i sin frac(phi + 2 pi k, n)) quad k = 0, 1, 2, ..., n-1 $
]

#example[


]

#ct.canvas({
    ct.draw.line((-2.5, 0), (2.5, 0), mark: (end: "stealth"))
    ct.draw.line((0, -2.5), (0, 2.5), mark: (end: "stealth"))
    ct.draw.content((2.5, 0), "Re", anchor: "west")
    ct.draw.content((0, 2.5), "Im", anchor: "south-east", padding: 0.04)

    ct.draw.circle((0, 0), radius: 2)

    ct.draw.circle((60deg, 2), radius: 1pt, fill: black)
    ct.draw.content((60deg, 2), $W_0$, anchor: "south-west")

    ct.draw.circle((180deg, 2), radius: 1pt, fill: black)
    ct.draw.content((180deg, 2), $W_1$, anchor: "north-east", padding: 0.1)

    ct.draw.circle((300deg, 2), radius: 1pt, fill: black)
    ct.draw.content((300deg, 2), $W_2$, anchor: "north-west", padding: 0.03)

    ct.draw.content((2, 0), $2$, anchor: "south-east", padding: 0.1)
    ct.draw.content((0, 2), $2$, anchor: "north-east", padding: 0.1)
    ct.draw.content((0, 0), $0$, anchor: "north-east", padding: 0.1)
    ct.draw.content((2.3, 2.3), $CC$, anchor: "south-east")
})

== Формула Эйлера и показательная (экспоненциальная) форма записи к.ч.

$ z = abs(z) (cos phi + i sin phi) $

Формула Эйлера:

$ e^(i phi) = cos phi + i sin phi $

#definition[
    Показательная форма записи к.ч.: $z = abs(z) e^(i phi)$
]

= Кольцо многочленов над полем
#lecture("22.09.2026")

#exercise[
    $ cos 0 x + cos x + cos 2 x + ... + cos n x = sum_(k=0)^n cos k x\
    z = e^(i x) = cos x + i sin x\
    "Re" z = frac(z + overline(z), 2) wide z dot overline(z) = abs(z)^2 $
]

#definition[
    Многочленом от переменной $x$ над полем $K$ называют $P(x) = a_n x^n + a_(n-1) x^(n-1) + ... + a_0$, где $a_i in K$ или: $ P(x) = sum_(k=0)^n a_k x^k $

    Если $a_n != 0$, то $n$ называют степенью $P(x)$. Обозначают $deg(P(x)) = n$.
]

#definition[
    Множество всех многочленов обозначают $K[x]$, напр., $RR[x], CC[x]$.
]

#theorem[
    $K[x]$ является коммутативным кольцом с $1$.
]

== Степени многочленов
1. $deg(P(x) dot Q(x)) = deg(P(x)) + deg(Q(x))$
2. $deg(P(x) + Q(x)) <= max(deg(P(x), Q(x)))$
3. $deg C = 0 quad C != 0 wide deg 0 = -infinity$

== Деление с остатком. Теорема Безу

#theorem[
    $A(x), B(x) in K[x] => exists!$ пара многочленов $Q(x)$ и $R(x)$: $A(x) = B(x) dot Q(x) + R(x)$, где $deg R(X) < deg B(x)$

    $Q(x)$ --- неполное частное #h(0.3cm) $R(x)$ --- остаток
]

#proof[
    1. Докажем существование. ММИ. #h(0.3cm) $deg A(x) = n quad deg B(x) = m$

    База.

    ММИ по степени $n$ ($n$ --- фиксированное)
    
    Пусть $n < m => A(x) = 0 dot B(x) + A(x) wide (A(x) = R(x))$

    Индукционное предположение: $A(x) = B(x) dot Q(x) + R(x)$ для $deg A = n$

    Пусть $deg A(x) = n + 1$

    $A(x) = a_(n+1) dot x^(n+1) + a_n x^n + ... + a_0$

    $B(x) = b_m x^m + ...$

    $ tilde(A)(x) = A(x) - frac(a_(n+1), b_m) dot x^(n+1-m) dot B(x)\
    deg tilde(A)(x) <= n =>\
    A(x) = tilde(A)(x) + frac(a_(n+1), b_m) dot x^(n+1-m) dot B(x) =\
    = B(x) dot tilde(Q)(x) + tilde(R)(x) + frac(a_(n+1), b_m) dot x^(n+1-m) dot B(x) =\
    = B(x) (tilde(Q)(x) + frac(Q_(n+1), b_m) x^(n+1-m)) + tilde(R)(x) $

    $ (deg tilde(R)(x) < deg B(x)) $

    2. Докажем единственность разложения (от противного).
    Предположим:
    $ A(x) = B(x) dot Q(x) + R(x)\
    A(x) = B(x) dot Q^*(x) + R*(x) $

    Тогда:
    $ 0 = B(x) dot (Q(x) - Q^*(x)) + (R(x) - R^*(x))\
    B(x) dot (Q(x) - Q^*(x)) = R^*(x) - R(x) wide "(здесь" (Q(x) - Q^*(x)) equiv 0")" $

    $ cases(deg B(x)(Q(x) - Q^*(x)) >= m, deg(R^*(x) - R(x)) < m) => ?! $
]

#theorem("Безу")[
    Остаток от деления $P(x)$ на $(x -c )$ равен $P(c)$

    $ P(x) = (x - c)Q(x) + P(c) wide P(c) = R $
]

#proof[
    $ P(x) = (x - c)Q(x) + R forall x $
    Пусть $x = c$, тогда:
    $ P(c) = 0 dot Q(x) + R => R = P(c) $
]

#definition[
    $c in K$ #h(0.3cm) $c$ называется корнем $P(x) in K[x]$, если $P(c) = 0$.
]

#corollary[
    $c$ --- корень $P(x) <=> P(x) = (x-c) dot Q(x) quad (R = 0)$
]

#example[
    $RR[x] quad P(x) = x^3 - 3 x^2 + 4 x - 2$

    $c = 1 quad P(1) = 0 => P(x) = (x - 1)(x^2 -2 x + 2)$
]

== Основная теорема алгебры. Разложение на множители

#theorem("Гаусса")[
    Любой многочлен $P(x) in CC[x] quad (deg P(x) >= 1)$ имеет по крайней мере $1$ корень.
]

#corollary([Полное разложение на множители над полем $CC$])[
    Любой многочлен $P(x) in CC[x] quad P(x) = a_n x^n + ... + a_0 quad a_n != 0 quad n >= 1$ раскладывается на множители:

    $P(x) = (x - c_1)(x - c_2)...(x - c_n) wide c_1, c_2, ..., c_n in CC$ --- корни $P(x)$.
]

#definition[
    Если в полном разложении многочлена $P(x)$ множитель $(x - c)$ повторяется $k$ раз, то $c$ называется кратным корнем, а $k$ --- его кратностью.

    $ P(x) = (x - c_1)^(k_1) dot (x - c_2)^(k_2) ... (x - c_p)^(k_p) wide sum_(i=1)^p k_i = n wide k = 1, 2, ...$
]

#example[
    $ P(x) = x^3 - i x^2 - x + i $
    $ x = i wide P(i) = -i + i - i + i = 0 wide i " " dash.em " корень" $
    // в тетради здесь столбиком делим
    
    $P(x) = (x-i)(x^2 - 1) = (x - i)(x-1)(x+1)$
]


== Многочлены с вещественными коэффициентами

#theorem[
    $ P(x) = sum_(k = 0)^n a_k x^k wide a_k in RR wide a_n != 0 $

    $c in CC$ --- корень $P(x) => overline(c)$ --- тоже корень.

    $ c = a + i b wide b != 0 $
]

#proof[
    $c$ --- корень. $P(c) = 0$.

    $P(overline(c)) = sum_(k=0)^n a_k (overline(c))^k = sum_(k=0)^n a_k overline(c^k) = sum_(k=0)^n overline(a_k c^k) = overline(sum_(k=0)^n a_k c^k) = overline(P(c)) = overline(0) = 0 $

    (здесь $a_k$ вещественное, поэтому $"Im" a_k = 0 i$)
]

== Разложение вещественного многочлена на множители.

#theorem[
    Любой многочлен $P(x) in RR[x]$ можно разложить в произведение линейных и неприводимых квадратичных множителей.
]

#proof[
    $P(x)$ имеет $n$ корней над $CC$.

    $c in RR => (x-c) | P(x)$

    $c = a + i b quad b != 0 => overline(c) = a - i b$ --- тоже корень.

    Тогда $(x-c)(x-overline(c)) | P(x)$, где $(x-c)(x-overline(c)) = (x-a-i b)(x - a + i b) = (x - a)^2 + b^2 = x^2 - 2 a x + a^2 + b^2$ --- неприводимый.
]

== Теорема Виета
$P(x) = CC[x]$

$P(x) = a_n (x - c_1)(x - c_2) ... (x - c_n)$

$P(x) = a_n x^n + a_(n-1) x^(n-1) + ... + a_0$

#theorem[
    $c_1, ..., c_n$ --- корни $P(x) => c_1 + ... + c_n = - frac(a_(n-1), a_n)$

    $c_1 c_2 + c_1 c_3 + ... + c_(n-1) c_n = sum_(i < j) c_i c_j = frac(a_(n-2), a_n)$

    $c_1 c_2 c_3 + ... = sum_(i < j < k) c_i c_j c_k = - frac(a_(n-3), a_n)$

    ...

    и т.д.

    $c_1 c_2 ... c_n = (-1)^n frac(a_0, a_n)$
]

#example[
    $ P(x) = x^5 - 5 x^4 + 12 x^3 - 24 x^2 + 32 x - 17\
    S = c_1^2 + c_2^2 + ... + c_5^2 - ?\
    (c_1 + ... + c_5)^2 = c_1^2 + ... + c_5^2 + 2 (c_1 c_2 + c_1 c_3 + c_1 c_4 + ...)\
    S = (c_1 + ... c_5)^2 - 2 (c_1 c_2 + ...) = 5^2 - 2 dot 12 = 1 $


    $c_1 + ... c_5 = - frac(-5, 1) = 5$

    $c_1 c_2 + ... = 12/1 = 12$
]

= Аксиомы линейного (векторного) пространства
#lecture("29.09.2026")

#definition[
    Линейным пространством над полем называют непустое множество элементов (векторов), на котором заданы 2 операции: сложение элементов и умножение на элементы поля $K$. Причём эти операции должны удовлетворять аксиомам.

    $V$ --- линейное пространство #h(0.3cm) $x, y, z in V$ #h(0.3cm) $alpha, beta in K$

    1. $forall x, y in V: x + y = y + x$
    2. $forall x, y, z in V: (x+y)+z = x+(y+z)$
    3. $exists Theta in V$ --- нейтральный элемент: $forall x in V: x + Theta = Theta+x = x$
    4. $exists (-x) in V$ --- обратный элемент: $forall x in V: x + (-x) = Theta$
    5. $forall alpha, beta in K: forall x in V: alpha (beta x) = (alpha beta) x$
    6. Нормировка: $1 in K; forall x in V: 1 dot x = x$
    7. $forall alpha, beta in K: forall x in V: (alpha + beta) x = alpha x + beta x$
    8. $forall alpha in K: forall x, y in V: alpha (x + y) = alpha x + alpha y$
]

== Простейшие следствия из аксиом

#corollary[
    Единственность нулевого вектора $Theta$.
]

#proof[
    Пусть $exists Theta_1, Theta_2 => Theta_1 = Theta_1 + Theta_2 = Theta_2 + Theta_1 = Theta_2$
]

#corollary[
    Единственность обратного элемента.

    $forall x in V: exists! (-x): x + (-x) = Theta$
]

#proof[
    Пусть $exists y, z$ --- обратные к $x$.

    $y = y + Theta = y + (x + z) = (y + x) + z = Theta + z = z$
]

#corollary[
    $forall x in V: 0 dot x = Theta$
]

#proof[
    $x + 0 dot x = 1 dot x + 0 dot x = (1+0) dot x = 1 dot x = x => 0 dot x = Theta$
]

== Важнейшие примеры линейных пространств

=== Арифметическое линейное пространство

$K^n quad n in NN quad (RR^n, CC^n)$

$K^n = V = {(a_1, a_2, ..., a_n) | a_i in K}$

Сложение: $(a_1, a_2, ..., a_n) + (b_1, b_2, ..., b_n) = (a_1+b_1, a_2+b_2, ..., a_n+b_n)$

Умножение на элементы $K$: $alpha in K => alpha dot (a_1, ..., a_k) = (alpha dot a_1, alpha dot a_2, ..., alpha dot a_n)$

#exercise[
    Проверить аксиомы.

    $Theta = (0, 0, ..., 0)$

    $forall x in K^n quad -x = (-x_1, -x_2, ..., -x_n)$

    $x = (x_1, x_2, ..., x_n)$
]

=== Пространство многочленов

$K[x] quad K_n [x]$

$K[x]$ --- пространство всех многочленов от $x$ с коэффициентом из поля $K$.

$K_n [x]$ --- пространство многочленов степени не выше $n$.

== Пространство матриц

=== Прямоугольная матрица над полем $K$

#definition[
    Прямоугольной матрицей размерности $m times n$ называется таблица элементов поля $K$, состоящая из $m$ строк и $n$ столбцов. ($m, n in NN$)
]

$ A = mat(a_11, a_12, ..., a_(1n); a_21, a_22, ..., a_(2n); ..., ..., ..., ...; a_(m 1), a_(m 2), ..., a_(m n)) = (a_(i j)) quad i = 1 ... m quad j = 1 ... n $

Множество матриц $m times n$ обозначается $M_(m,n)$.

== Линейные операции над матрицами

1. Сложение: $forall A, B in M_(m,n): A+B = (a_(i j) + b_(i j))$
2. Умножение на элемент поля $K$: $forall alpha in K: forall A in M(m,n): alpha dot A = (alpha dot a_(i j))$

#exercise[
    Проверить аксиомы.

    $Theta in M_(m,n) quad Theta = mat(0, ..., 0; ..., ..., ...; 0, ..., 0) = mat(0)$
]

== Транспонирование матриц

#definition[
    Это отображение над полем $K$ из пространства матриц:

    $ M_(m,n) -> M_(n,m)\
    A in M_(m,n) quad A^T in M_(n, m)\
    A^T = (a_(j i)) $
]

#example[
    $A = (1, 2, 3; 4, 5, 6) <=> A^T = (1, 4; 2, 5; 3, 6)$
]

== Свойства транспонирования

#property[$(A^T)^T = A$]
#property[$forall A, B in M_(m,n): (A+B)^T = A^T + B^T$]
#property[$(alpha dot A)^T = alpha dot A^T$]

== Умножение матриц

Пусть $A in M_(m,n) quad B in M_(n, p)$

#remark[
    Обратить внимание: $n$ --- общий индекс.
]

Тогда:

#definition[
    Произведение $A$ и $B$ называется матрица $C in M_(m,p)$, элементы которой вычисляются:

    $ c_(i j) = sum_(k=1)^n a_(i k) dot b_(k j) = a_(i 1) dot b_(1 j) + a_(i 2) dot b_(2 j) + ... + a_(i n) dot b_(n j) $
    $ i = 1, ..., m wide j = 1, ..., p $

    // TODO в тетради нарисовано
]

== Кольцо квадратных матриц

$M_(n,n) = M_n$ --- множество матриц $n times n$.

$forall A,B in M_n quad A dot B in M_n$

Проверим аксиомы кольца:
1. $M_n$ --- абелева группа по сложению (акс. 1--4).
2. ассоциативность умножения

#theorem[
    $forall A,B,C in M_n: (A dot B) dot C = A dot (B dot C)$
]

#proof[

    $(A dot (B dot C))_(i j) = sum a_(i k) (B dot C)_(k j) = sum_(k=1)^n a_(i k) sum_(s=1)^n b_(k s) dot c_(s j) = sum_(k = 1)^n sum_(s=1)^n a_(i k) dot b_(k s) dot c_(s j)$

    $((A dot B) dot C)_(i j) = sum_(s=1)^n (A B)_(i s) dot c_(s j) = sum_(s = 1)^n sum_(k=1)^n a_(i k) b_(k s) c_(s j)$
]

#exercise[
    Доказать ассоциативность произведения матриц $A in M_(m,n) quad B in M_(n,p) quad C in M_(p,q)$.
]

#exercise[
    Проверить дистрибутивность.
]

3. Дистрибутивность:

$forall A,B,C in M_n quad A dot (B + C) = A dot B + A dot C$

== Свойства кольца матриц

#property[
    Это кольцо с единицей: единичная матрица. $E_n = mat(1,0,0; 0,1,0; 0,0,1) = (delta_(i j))$

    $delta_(i j)$ --- дельта Кронекера

    $ delta_(i j) = cases(1\, i=j, 0\, i!=j) $

    $forall A in M_n: A dot E_n = E_n dot A = A$
]

#property[
    $M_n$ --- не коммутативное кольцо
]

#counter-example[
    $ A = mat(0, 1; 0, 0) quad B = mat(0, 0; 1, 0) $

    $ A dot B = mat(1, 0; 0, 0) quad B dot A = mat(0, 0; 0, 1) quad A B != B A $
]

#property[
    Делители нуля

    $ A = mat(0, 1; 0, 0) quad A^2 = A dot A = mat(0, 0; 0, 0) = Theta $
]

= Линейная комбинация
#lecture("06.10.2026")

#definition[
    $ {x_1, x_2, ..., x_k} subset V quad {alpha_1, alpha_2, ..., alpha_k} subset K $

    ($V$ --- линейное пространство над полем $K$)

    Линейной комбинацией называется:
    $ alpha_1 x_1 + alpha_2 x_2 + ... + alpha_k x_k = sum_(i=1)^k alpha_i x_i $

    $alpha_i$ --- коэффициенты линейной комбинации (л.к.)
]

#definition[
    Л.к. называется тривиальной, если $alpha_1 = alpha_2 = ... = alpha_k = 0$

    $ sum_(i = 1)^k 0 dot x_i = Theta $
]


== Линейная независимость и зависимость

#definition[
    Система векторов ${x_1, x_2, ..., x_k} subset V$ называется линейно независимой (л.н.з., ЛНЗ), если из равенства линейной комбинации этих векторов $Theta$ следует, что эта л.к. тривиальна.

    $ {x_1, ..., x_k} "ЛНЗ" <=> sum_(i=1)^k alpha_i x_i = Theta => alpha_1 = alpha_2 = ... = alpha_k = 0 $
]

#definition[
    ${x_1, ..., x_k}$ называется линейно зависимой (ЛЗ), если существует их нетривиальная л.к., равная $Theta$.

    $ {x_1, ..., x_k} "л.з." <=> exists limits(alpha_i != 0)_(i=1, ..., k): sum_(i=1)^k alpha_i x_i = Theta $
]

== Критерии линейной зависимости

#theorem[
    ${x_1, ..., x_k} "л.з." =>$ один из векторов равен линейной комбинации остальных.
]

#proof[
    #box(stroke: black, inset: 3pt)[$=>$]
    
    $x_1, ..., x_k "л.з." => alpha_1 x_1 + ... + alpha_k x_k = Theta quad exists i: alpha_i != 0 => x_i = 1/alpha_i underbrace((-alpha_1 x_1 - ... - alpha_k x_k), "нет i-го слагаемого") = - frac(alpha_1, alpha_i) x_1 - ... - frac(alpha_k, alpha_i) x_k$

    #box(stroke: black, inset: 3pt)[$arrow.l.double$] НУО (не умаляя общности)

    $ x_1 = alpha_2 x_2 + ... + alpha_k x_k\
    1 dot x_1 - alpha_2 x_2 - ... - alpha_k x_k = Theta $

    $1 != 0 =>$ л.к. нетривиальна
]

#example[
    $RR^2 quad x_1 = mat(2; -4) quad x_2 = mat(-6; 12)$

    $x_2 = -3 x_1 => {x_1, x_2} "л.з."$
]

== Свойства линейной зависимости и независимости


#property[Система векторов содержит $Theta =>$ эта система линейно зависима.]

#proof[

    $ 1 dot Theta + 0 dot x_2 + ... + 0 dot x_k = Theta\
    alpha_1 = 1 quad alpha_2 = ... = alpha_k = 0 " " dash.em " нетривиальная л.к." $
]

#property[Подсистема линейно зависима $=>$ вся система линейно зависима.]

#proof[
    Пусть ${underbrace(x_1"," ..."," x_k, "л.з."), x_(k+1), ..., x_m} => exists underbrace(alpha_1 x_1 + ... + alpha_k x_k, "нетрив.") = Theta => underbrace(alpha_1 x_1 + ... + alpha_k x_k + 0 dot x_(k+1) + 0 dot x(k+2) + ... 0 dot x_m, "нетрив. л.к.") = Theta$
]

#property[Система векторов линейно независима $=>$ любая подсистема тоже линейно независима (следствие свойства 2).]

== Линейное подпространство
#definition[
    Линейное пространство $V$ над полем $K$. $L subset V$ называется линейным подпространством $V$, если оно является линейным пр-м с действиями $(+)$ и $(dot)$, заданным в $V$.
]

#theorem("Критерий подпространства")[
    Непустое подмножество $L subset V$ является линейным подпространством $V <=>$
    1. $forall x, y in L: x + y in L$
    2. $forall alpha in K: forall x in L: alpha dot x in L$
]

#proof[
    #box(stroke: black, inset: 3pt)[$=>$]

    $L$ --- линейное подпространство $=> L$ --- линейное пространство $=>$ замкнуто относительно $(+)$ и $(dot)$.

    #box(stroke: black, inset: 3pt)[$arrow.l.double$]

    Коммутативность, ассоциативность сложения, нормированность, дистрибутивность (2 акс.) выполнены, т.к. $L subset V$.

    Проверим, что $Theta in L$.

    $ x in L => 0 dot x = Theta in L $

    Проверим, что $forall x in L: exists -x in L$

    $ (-1) dot x = -x in L $
]

== Линейная оболочка системы векторов
#definition[
    Линейной оболочкой (span) системы векторов ${x_1, ..., x_k}$ называют множество всех их возможных линейных комбинаций:

    $ "span"(x_1, ..., x_k) = <x_1, ..., x_k> = {sum_(i=1)^k alpha_i x_i | alpha_i in K} $
]

#theorem[
    $x_1, ..., x_k in V => "span"(x_1, ..., x_k)$ --- линейное подпространство $V$.
]

== Полная система векторов
#definition[
    $ {x_1, ..., x_k} subset V $

    Эта система называется полной, если её линейная оболочка совпадает с $V$.

    $ "span"(x_1, ..., x_k) = V $
]

== Связь между полными и л.н.з. системами

#theorem("Лемма Стейнца, о замещении")[
    $V$ --- линейное пространство

    $X = {x_1, ..., x_k}$ --- л.н.з. система

    $Y = {y_1, ..., y_m}$ --- полная система

    Значит, $k <= m$
]

#proof[
    1. Возьмём $x_1$ из $X$. Так как $x_1 != Theta$:

    $ x_1 = alpha_1 y_1 + ... + alpha_m y_m\
    => "(НУО)" alpha_1 != 0\
    => y_1 = 1/alpha_1 (x_1 - alpha_2 y_2 - ... - alpha_m y_m) $

    Заменим $y_1$ на $x_1$ в $Y$

    $Y^(1) = {x_1, y_2, ..., y_m}$ --- тоже полная система

    2. Возьмём $x_2$

    $ x_2 = beta_1 x_1 + beta_2 y_2 + ... + beta_m y_m $

    Так как $x_2 != Theta$, НУО $beta_2 != 0 => y_2$ --- л.к.

    $ x_1, x_2, y_3, ..., y_m $

    $Y^(2) = {x_1, x_2, y_3, ..., y_m}$ --- полная

    И т.д.

    Предположим, что $k > m$, т.е. $k >= m + 1$

    $exists x_(m+1) in X$, а $Y^(m) = {x_1, ..., x_m}$ --- полная $=> x_(m+1) = gamma_1 x_1 + ... + gamma_m x_m$ --- противоречие, т.к. $x$ л.н.з. система.
]

= Базис и размерность линейного пространства
#lecture("13.10.2026")

#definition[
    $V$ --- линейное пространство.

    $e = {e_1, e_2, ..., e_n} subset V$ --- упорядоченная система векторов.
    $e$ --- базис $V$, если удовлетворяет двум условиям:
    1. $e$ --- полная система
    2. $e$ --- линейно независимая система
]

== Теорема об инвариантности количества векторов базиса

#theorem[
    Количество векторов в любом базисе линейного пространства $V$ одинаково.
]

#proof[
    Пусть $e = {e_1, ..., e_n}$ --- базис $V$.

    $e' = {e'_1, ..., e_m}$ --- тоже базис.

    - $e$ --- полная по определению, а $e'$ --- л.н.з. $=>$ по лемме Стейнса, $n >= m$
    - $e$ --- л.н.з., а $e'$ --- полная $=> m >= n$

    Значит, $n = m$.
]

#definition[
    Размерность линейного пространства $V$ --- это количество векторов в любом его базисе. Обозначается $dim V = n$.
]

#example[
    Стандартный базис в $RR^n$

    Базис: $e_1 = mat(1; 0; ...; 0) quad e_2 = mat(0; 1; 0; ...; 0) quad ... quad e_n = (0; 0; ...; 1)$

    Полнота: $mat(a_1; a_2; ...; a_n) = a_1 e_1 + a_2 e_2 + ... + a_n e_n$

    ЛНЗ: $sum_(k=1)^n alpha_k e_k = mat(alpha_1; alpha_2; ...; alpha_n) = Theta <=> limits(alpha_k = 0)_(k=1, ..., n)$
]

== Теорема о расширении базиса

#theorem[
    $x_1, x_2, ..., x_k subset V wide (dim V = n)$

    Эту систему всегда можно дополнить до базиса $V$.
]

#proof[
    - Если $k = n =>$ система полная $=>$ она итак базис
    - Если $k < n =>$ система неполная $=> exists x_(k+1)$ --- не является л.к. $x_1, ..., x_k => x_1, ..., x_k, x_(k+1)$ --- л.н.з.

    И т.д., пока не дополним до системы из $n$ ЛНЗ векторов.
]

== Единственность разложения вектора по базису

#theorem[
    $e = {e_1, ..., e_n}$ --- базис $V => forall x in V : exists!$ представление:
    $ x = alpha_1 e_1 + ... + alpha_n e_n = sum_(k=1)^n alpha_k e_k $
]

#proof[
    Пусть $x = alpha_1 e_1 + ... + alpha_n e_n$ и $x = beta_1 e_1 + ... + beta_n e_n$. Вычтем:

    $ Theta = (alpha_1 - beta_1) e_1 + ... + (alpha_n - beta_n) e_n $

    $e_1, ..., e_n$ --- л.н.з. $=> alpha_k - beta_k = 0$

    $(k = 1, ..., n) => alpha_k = beta_k => $ разложение единственно
]

#definition[
    $e = {e_1, ..., e_n}$ --- базис $V$. Пусть $x in V$.

    $ x = sum_(k = 1)^n alpha_k e_k $

    Коэффициенты $alpha_1, alpha_2, ..., alpha_n$ называется координатами вектора $x$ в базисе $e$.

    $ x = mat(alpha_1; ...; alpha_k)_e $
]

#theorem("Линейность координат")[
    $ x = mat(alpha_1; ...; alpha_k)_e quad y = mat(beta_1; ...; beta_n)_e => x + y = mat(alpha_1 + beta_1; ...; alpha_n + beta_n)_e $

    $ lambda in K => lambda dot x = mat(lambda alpha_1; ...; lambda alpha_n)_e $
]

#exercise[Доказать]

#example[
    $RR_2 [x]$ --- многочлен степени $<= 2$

    $ P(x) = a_2 x^2 + a_1 x + a_0 $

    ${x^2, x, 1}$ --- л.н.з., полная $=>$ базис

    Координаты: $mat(a_2; a_1; a_0)_e$
]

== Изоморфизм конечномерных линейных пространств

#definition[
    Два линейных пространства $V$ и $W$ над полем $K$ называется изоморфными, если между их элементами существует биекция.

    $ f: V -> W $

    Она сохраняет линейную структуру этих пространств;
    1. $forall x, y in V: f(x+y) = f(x) + f(y)$
    2. $forall alpha in K: f(alpha x) = alpha f(x)$

    Отображение $f$ называют изоморфизмом. $V tilde.eq W$ --- изоморфны.
]

== Свойства изоморфизма

#property[$f: V -> W$ --- изоморфизм $=> f^(-1): W -> V$ --- тоже изоморфизм.]

#proof[
    1. $f^(-1)$ существует и биективно
    2. Пусть $u, v in W. f$ --- биекция
    $=> exists x = f^(-1)(u), exists y = f^(-1)(v)$

    $ x, y in V; f(x+y) = f(x) + f(y)\
    => f^(-1)(f(x+y)) = f^(-1)(f(x) + f(y))\
    => x + y = f^(-1)(u + v) $

    $ f^(-1)(u + v) = f^(-1)(u) + f^(-1)(v) $
]

#property("Рефлексивность отношения изоморфизма")[
    $f$ --- изоморфизм

    $ V tilde.eq V quad (id: V -> V " " dash.em "изоморфизм") $
]


#property("Симметричность изоморфизма")[
    $f^(-1): W -> V$ --- изоморфизм

    $ V tilde.eq W => W tilde.eq V $
]

#property("Транзитивность")[
    $ (V tilde.eq W) and (W tilde.eq U) => V tilde.eq U $
]

#exercise[
    Доказательство --- проверить, что композиция изоморфизмов --- изоморфизм.
]

== Критерий изоморфизма пространств

#theorem[
    $V tilde.eq W <=> dim V = dim W$
]

#proof[
    #box(stroke: black, inset: 3pt)[$=>$]

    Пусть $dim V = n => V tilde.eq RR^n$

    Изоморфизм: $x in V limits(arrow.r.bar mat(alpha_1; ...; alpha_n)_e in)_("координаты "x" в базисе") RR$

    $ W tilde.eq V tilde.eq RR^n => W tilde.eq RR^n => dim W = n $

    #box(stroke: black, inset: 3pt)[$arrow.l.double$]

    $ dim V = dim W = n => (V tilde.eq RR^n) and (W tilde.eq RR^n) => V tilde.eq W $
]

== Действия над подпространствами

#definition[

    $V$ --- линейное пространство #h(1cm) ${Theta}, V$ --- тривиальные подпространства
]

=== Пересечение подпространств

#definition[
    $V$ --- линейное пространство #h(1cm) $L_1, L_2$ --- подпространства

    Пересечением $L_1$ и $L_2$ называется $L_1 inter L_2 = {x | x in L_1 and x in L_2}$
]

#theorem[
    $L_1$ и $L_2$ --- подпространства $V => L_1 inter L_2$ --- подпространство $V$.
]

#exercise[
    Доказательство: проверить критерий замкнутости относительно действий. 2 вектора в $L_1 inter L_2$, сумма...
]

=== Объединение подпространств

В общем случае $L_1 union L_2$ не является подпространством.

#exercise[
    Привести примеры.
]

=== Сложение подпространств

#definition[
    $L_1$ и $L_2$ --- подпространства $V$. Суммой $L_1$ и $L_2$ называют $L_1 + L_2 = {x + y | x in L_1 and y in L_2}$
]

#remark[
    $L_1 + L_2$ --- подпространство.
]

#lecture("20.10.2026")


#theorem("Грасмана")[
    $L_1$ и $L_2$ --- подпространства $V => dim(L_1 + L_2) = dim L_1 + dim L_2 - dim(L_1 inter L_2)$
]

#proof[
    $L_1 inter L_2$ --- подпространство $V$.

    $dim(L_1 inter L_2) = k$

    То есть $exists$ базис $e = {e_1, ..., e_k}$.

    Пусть $dim L_1 = k + p quad dim L_2 = k + q$, тогда:

    $exists x$ --- базис $L_1: x = {e_1, e_2, ..., e_k, x_1, ..., x_p}$
    $exists y$ --- базис $L_2: y = {e_1, e_2, ..., e_k, y_1, ..., y_q}$

    Проверим, что $x union y = {x_1, ..., x_p, e_1, ..., e_k, y_1, ..., y_q}$ --- базис $L_1 + L_2$:

    1. $x union y$ --- полная система векторов $L_1 + L_2$ (очев.)
    2. Проверим, что $x union y$ --- л.н.з.

    Возьмём линейную комбинацию.

    $ sum_(i=1)^p alpha_i x_i + sum_(i=1)^k beta_i e_i + sum_(i=1)^q gamma_i y_i = Theta $
    $ underbrace(sum alpha_i x_i + sum beta_i e_i, in L_1) = underbrace(-sum gamma_i y_i, in L_2) quad (*) $

    $ => -sum gamma_i y_i in L_1 inter L_2\
    => "можно разложить по базису" e":"\
    -sum gamma_i y_i = sum_(i=1)^k delta_i e_i\
    => underbrace(sum^k delta_i e_i + sum^q gamma_i y_i, "лин. комб. базиса" L_2 "("y")") = Theta\
    => "лин. комб. тривиальная"\
    => forall i = 1...q: gamma_i = 0\
    => (*): underbrace(sum alpha_i x_i + sum beta_i e_i, "л.к. базиса" L_1) = Theta\
    => "л.к. тривиальная"\
    => forall i = 1...p: alpha_i = 0 quad forall j = 1...k: beta_j = 0\
    => {x_1, ..., x_p, e_1, ..., e_k, y_1, ..., y_q} " " dash.em " базис" L_1 + L_2 $

    $ dim(L_1 + L_2) = p + k + q = underbrace((p + k), dim L_1) + underbrace((q + k), dim L_2) - underbrace(k, dim(L_1 inter L_2)) $
]

== Прямая сумма подпространств

#definition[
    $L_1, L_2$ --- подпространства $V$.

    Сумма $L_1 + L_2$ называется прямой суммой, если $L_1 inter L_2 = {Theta}$. Обозначается: $L_1 plus.o L_2$.
]

#corollary[
    $dim(L_1 plus.o L_2) = dim L_1 + dim L_2$
]

== Критерий прямой суммы

#theorem[
    $ L_1 + L_2 = L_1 plus.o L_2 <=> forall x in (L_1 + L_2): exists! x_1 in L_1 and exists! x_2 in L_2: x = x_1 + x_2 $
]

#proof[
    #box(stroke: black, inset: 3pt)[$=>$]

    $L_1 inter L_2 = {Theta}$

    Пусть:

    $ x in (L_1 + L_2) quad x_1, y_1 in L_1 quad x_2, y_2 in L_2\
    x = x_1 + x_2 quad x = y_1 + y_2 $

    Тогда:

    $ Theta = (x_1 - y_1) + (x_2 - y_2)\
    => underbrace(-(x_1 - y_1), in L_1) = underbrace(x_2 - y_2, in L_2)\
    => x_1 - y_1 in L_1 inter L_2 quad x_2 - y_2 in L_1 inter L_2\
    => cases(x_1 - y_1 = Theta, x_2 - y_2 = Theta)\
    => cases(x_1 = y_1, x_2 = y_2) $
]

#exercise[Доказать #box(stroke: black, inset: 3pt)[$arrow.l.double$]]

== Определитель (детерминант)
Пусть $A in M_n => A = (A_1, ..., A_n)$.

- $A_i$ --- $i$-я строка $A$
- $A_i = (a_(i 1), ..., a_(i n))$

#definition[
    Определителем называют функцию
    $ det: M_n -> K quad (RR "или" CC) $
    удовлетворяющую трём аксиомам определителя:
    1. $det$ полилинейна по строкам матрицы, т.е. если строка $A_i = alpha X + beta Y$, то: $ det(A_1, ..., underbrace(alpha X + beta Y, i), ..., A_n) = alpha det(A_1, ..., underbrace(X, i), ..., A_n) + beta det(A_1, ..., underbrace(Y, i), ..., A_n) $
    2. кососимметричность:
    $ det(A_1, ..., A_i, ..., A_j, ..., A_n) = -det(A_1, ..., A_j, ..., A_i, ..., A_n) $
    3. нормированность на единичной матрице:
    Пусть $e_1, ..., e_n$ --- стандартный базис $K^n$.
    $ det(e_1, e_2, ..., e_n) = 1 $
]

== Свойства определителя

#property("Равные строки")[
    Если у матрицы $A$ есть 2 одинаковые строки, то $det A = 0$.

    $ det(A_1, ..., underbrace(X, i), ..., underbrace(X, j), ..., A_n) = 0 $
]

#proof[
    Следует из кососимметричности:
    $ det(A_1, ..., underbrace(X, i), ..., underbrace(X, j), ..., A_n) = -det(A_1, ..., underbrace(X, j), ..., underbrace(X, i), ..., A_n) = 0 $
]

#property("Пропорциональные строки")[
    Если одна строка матрицы пропорциональна другой строке, то её определитель равен 0.
]

#property("Линейная комбинация строк")[
    $ det(A_1, ..., A_i + lambda A_j, ..., A_j, ..., A_n) =\
    = det(A_1, ..., A_i, ..., A_j, ..., A_n) + lambda underbrace(det(A_1, ..., A_j, ..., A_j, ..., A_n), =0) $
]

#property[
    $ det(A_1, ..., underbrace(Theta, "нулевая\nстрока"), ..., A_n) = 0 quad "(из полилинейности)" $
]

#example[
    Выведем из определения формулу для определителя матрицы $2 times 2$.

    $A in M_2$. Выведем $det A$.

    $ A = mat(a_11, a_12; a_21, a_22) quad A_1 = mat(a_11, a_12) quad A_2 = (a_21, a_22) $

    $ e_1 = mat(1, 0) quad e_2 = mat(0, 1) " " dash.em " базис" RR^2 $

    $ => cases(A_1 = a_11 e_1 + a_12 e_2, A_2 = a_21 e_1 + a_22 e_2) $

    $det(A) = det(a_11 e_1 + a_12 e_2, A_2) = a_11 det(e_1, A_2) + a_12 det(e_2, A_2)=\
    a_11 (a_21 det(e_1, e_1) + a_22 det(e_1, e_2))+ a_12 (a_21 det(e_2, e_1) + a_22 underbrace(det(e_2, e_2), 0)) =\
    a_11 a_22 det(e_1, e_2) + a_12 a_21 det(e_2, e_1) = (a_11 a_22 - a_12 a_21) underbrace(det(e_1, e_2), 1) = a_11 a_22 - a_12 a_21$
]

#theorem[
    Функция $det: M_n -> K$, удовлетворяющая трём аксиомам единственна.
]

#proof[
    $A in M_n quad A = (A_1, ..., A_n)$

    $A_i = sum_(j=1)^n a_(i j) e_j$, где $i = 1, ..., n quad e = {e_1, ..., e_n}$ --- стандартный базис

    $det(sum_(j_1 = 1)^n a_1 j_1 e_j_1, sum_(j_2 = 1)^n a_2 j_2 e_j_2, ..., sum_(j_n = 1)^n a_n j_n e_j_n) =\
    underbrace(sum_(j_1 = 1)^n sum_(j_2 = 1)^n ... sum_(j_n=1)^n a_(1 j_1) ... a_(n j_n) det(e_j_1, e_j_2, ..., e_j_n), n^n "слагаемых")=\
    underbrace(sum a_(1 sigma (1)) ... a_(n sigma (n)) det (e_(sigma (1)), ..., e_(sigma (n))), n! "слагаемых")$

    $sigma = {1, 2, ..., n}$ --- перестановка
]


#lecture("27.10.2026")

Вспомним.
$ det(A) = det(A_1, A_2, ..., A_n) = sum_(sigma in S_n) a_(1 sigma(1)) a_(2 sigma(2)) ... a_(n sigma(n)) dot underbrace(det(e_(sigma(1)), ..., e_(sigma(n))), +1 "или" -1 "в завис. от" sigma) $
Стандартный базис:
$ e = {e_1, ..., e_n}$ в $RR^n $.

Значит, $exists!$ функция-определитель $det A$.

== Структура полилинейной кососимметрической функции строк

#theorem[
    
    $F: M_n -> RR$, $F$ --- полилинейная, кососимметрическая

    $=> F(A_1, ..., A_n) = sum_(sigma in S_n) a_(1 sigma(1)) ... a_(n sigma(n)) dot (plus.minus 1) dot F(e_1, ..., e_n)$
]

== Знак перестановки
#definition[
    Любая смена мест двух элементов перестановки называется транспозицией.
]

#theorem("О чётности перестановок")[
    Количество транспозиций, необходимых для приведения перестановки $sigma$ к тождественной не определяется однозначно, однако его чётность неизменна для данной перестановки $sigma$.
]

#definition[
    Знаком перестановки $sigma$ называется
    $ "sgn"(sigma) = cases(1", если число транспозиций чётное", -1", если нечётное") $
]

#corollary[
    $ det(e_(sigma (1)), ..., e_(sigma (n))) = "sgn"(sigma) $

    Формула Лейбница для определителя

    $ det(A) = sum_(sigma in S_n) a_(1 sigma(1)) ... a_(n sigma(n)) dot "sgn"(sigma) $
]

#example[
    $A in M_2 quad det(A) = a_11 dot a_22 dot (+1) + a_12 dot a_21 dot (-1) = a_11 a_22 - a_12 a_21 $
]

== Дальнейшие свойства определителя

=== Определитель транспонированной матрицы

$ B = A^T <=> b_(i j) = a_(j i) $

#theorem[
    $ det(A^T) = det(A) $
]

#remark[
    $"sgn"(sigma^(-1)) = "sgn"(sigma)$
]


#proof[
    $B = A^T$
    $ det(B) = sum_(sigma in S_n) b_(1 sigma(1)) ... b_(n sigma(n)) dot "sgn"(sigma) = sum_(sigma in S_n) a_(sigma(1) 1) ... a_(sigma(n) n) dot "sgn"(sigma) = $

    Переставим сомножители в соответствии с перестановкой $sigma^(-1)$:

    $ = sum_(sigma in S_n) a_(1 sigma^(-1)(1)) ... a_(n sigma^(-1)(n)) dot "sgn"(sigma) =\
    = sum_(sigma^(-1) in S_n) a_(1 sigma^(-1)(1)) ... a_(n sigma^(-1)(n)) dot "sgn"(sigma^(-1)) " " dash.em " сумма"\ "из определителя с переставленными слагаемыми." $
]

== Определитель произведения матриц

#theorem[
    $A, B in M_n => det(A dot B) = det(A) dot det(B)$
]


#proof[

    $underbrace((A dot B)_i, i"-я строка "A dot B) = A_i dot B => det(A B) = det(A_1 dot B, ..., A_n dot B) := F_B(A_1, ..., A_n)$
]

#exercise[
    Доказать полилинейность и кососимметричность функции $F_B (A_1, ..., A_n)$.

    $ "det": F_B (A) = F_B(A_1, ..., A_n) = det(A_1 dot B, ..., A_n dot B)\
    => F_B(A_1, ..., A_n) = underbrace(sum_(sigma in S_n) "sgn"(sigma) a_(1 sigma(1)) ... a_(n sigma (n)), det(A)) dot underbrace(F_B(e_1, ..., e_n), det(B))=\
    = det(A) dot det(B) $
]

== Разложение определителя по строке (по столбцу)

#definition[
    $A in M_n$. Дополнительным минором элемента $a_(i j)$ называется определитель $M_(i j)$ (порядка $n-1$), полученный вычёркиванием из матрицы $A$ $i$-й строки и $j$-го столбца.
]

#definition[
    Алгебраическое дополнение элемента $a_(i j)$ --- это
    $ A_(i j) = (-1)^(i+j) dot M_(i j) $
]

#theorem("Лаплас")[

    Разложение по $i$-й строке ($i = 1, ..., n$):

    $ det(A) = sum_(j = 1)^n a_(i j) dot A_(i j) =\
    = a_(i 1) A_(i 1) + a_(i 2) A_(i 2) + ... + a_(i n) A_(i n) $

    Разложение по $j$-му столбцу:
    $ det(A) = sum_(i = 1)^n a_(i j) A_(i j) = a_(1 j) A_(1 j) + ... + a_(n j) A_(n j) $
]

#proof[
    Возьмём 1-ю строку. Докажем, что $det(A) = a_11 A_11 + a_12 A_12 + ... + a_(1 n) A_(1 n)$

    $ A_1 = mat(a_11, a_12, ..., a_(1 n)) = (a_111, 0, ..., 0) + (0, a_12, 0, ..., 0) + ... + (0, 0, ..., a_(1 n))\
    det(A) = sum_(j=1)^n det mat(0, ..., 0, a_(1 j), 0, ..., 0; a_21, ..., ..., ..., ..., ..., a_(2 n); ..., ..., ..., ..., ..., ..., ...; a_(n 1), ..., ..., ..., ..., ..., a_(n n))$
     
    Рассмотрим:
    $det mat(0, ..., 0, a_(1 j), 0, ..., 0; ..., ..., ..., ..., ..., ..., ...; ..., ..., ..., ..., ..., ..., ...; ..., ..., ..., ..., ..., ..., ...) = a_(1 j) det mat(0, ..., 0, 1, 0, ..., 0; ..., ..., ..., ..., ..., ..., ...; ..., ..., ..., ..., ..., ..., ...; ..., ..., ..., ..., ..., ..., ...) =$

    С помощью $j-1$ транспозиции переставим $j$-й столбец на 1-е место

    $= a_(1 j) (-1)^(j - 1) det mat(1, 0, ..., 0; a_(2 j), a_21, ..., a_(2 n); ..., ..., ..., ...; a_(n j), a_(n 1), ..., a_(n n)) =\
    = a_(1 j) (-1)^(j+1) det mat(1, 0, ... ,0; 0, a_21, .., a_(2 n); ..., ..., ..., ...; 0, a_(n 1), ..., a_(n n)) := F underbrace((A'_2, A'_3, ..., A'_n), n-1 "строка")$

    $a_(1 j) (-1)^(j+1) det mat(1, 0, ... ,0; 0, a_21, .., a_(2 n); ..., ..., ..., ...; 0, a_(n 1), ..., a_(n n)) = a_(1 j) (-1)^(j+1) sum_(sigma in S_n) "sgn"(sigma) dot a_(1 sigma (1)) ... a_(n sigma (n)) = a_(1 j)(-1)^(j+1) sum_(sigma in S_(n-1)) "sgn" (sigma) dot underbrace(a_11, =1) a_(2 sigma (2)) ... a_(n sigma (n)) = a_(1 j) (-1)^(j+1) dot det (underbrace(mat(a_22, ..., a_(2 n); ..., ..., ...; a_(n 2), ..., a_(n n)), M_(1 j))) = a_(1 j) A_(1 j) wide forall j = 1, ..., n$

    При разложении по $i$-й строке используем $i-1$ транспозицию для перемещения этой строки на место первой строки $=>$

    $det(A) = a_(i 1) underbrace(M_(i 1) (-1)^(i+1), A_(i 1) quad j = 1) + a_(i 2) M_(i 2) (-1)^(i+2) + ...$
]

= Ранг матрицы
#lecture("03.11.2026")
$A in M_(m,n)$

#definition[
    Рангом матрицы называется максимальное количество л.н.з. её строк.

    Или: ранг матрицы --- это размерность линейной оболочки её строк.

    $"span" (A_1, ..., A_n)$ --- лин. оболочка строк $A$.

    $"rg"(A) = "rang" (A) = "rk" (A) = dim "span" (A_1, ..., A_n)$
]

== Элементарные преобразования над строками матрицы
#definition[
    Элементарными преобразованиями называются:
    1. Перестановка двух строк.
    2. Умножение строки на число $lambda != 0$.
    3. Прибавление к строке другой строки, умноженной на число.
]

#remark[
    Все элементарные преобразования обратимы ($exists$ обратные элементарные преобразования)
]

#remark[
    Всем элементарным преобразованиям соответствуют матрицы преобразований.
    1. $P_(i_j)$ (перестановка двух строк)
    #image("assets/la/1.png", width: 40%)
    $limits(P_(i j))_(m times m) dot limits(A)_(m times n) = $
    #image("assets/la/2.png", width: 40%)
    2. 
    #image("assets/la/3II.png", width: 40%)
    3. 
    #image("assets/la/3III.png", width: 40%)
]

== Ступенчатый вид матрицы
#definition[
    Первый (слева) ненулевой элемент строки называется её ведущим элементом.
]

#definition[
    Матрица $A in M_(m,n)$ имеет ступенчатый вид, если:
    1. Все нулевые строки находятся ниже ненулевых.
    2. Для любых двух соседних ненулевых строк номера их ведущих элементов строго возрастают.
    $j_1 < j_2 < ... < j_k$, где $k$ --- количество ненулевых строк, $j_1, ..., j_k$ --- номера ведущих элементов.
]

#example[
    $A = mat(2, 3, 4; 0, 1, 2; 0, 0, -1) quad B = mat(1, 5, 0; 0, 0, 3; 0, 0, 0)$
]

== Метод Гаусса-Жордана

#theorem[
    Любую матрицу $A in M_(m,n)$ можно привести к ступенчатому виду с помощью 3-х элементарных преобразований.
]

#proof[
    Индукция по числу столбцов ($n$).
    1. База. $n = 1$ --- тривиально
    2. Индукционное предположение. Пусть утверждение верно для $1, 2, ..., n-1$.
    Пусть $A in M_(m,n)$
    Пусть $A$ --- ненулевая ($A != OO$). Пусть первый ненулевой столбец имеет номер $j$.

    #image("assets/la/4.png", width: 30%)

    $A^1, A^2, ..., A^n$ --- столбец $A$.

    $A^j != OO$, возьмём строку $i: a_(i j) != 0$ и переставим на место 1-й строки

    С помощью преобразований III типа занулим элементы во $2, 3, ..., m$ строке в $j$-м столбце:

    $A_i |-> A_i - a_(i j)/a_(i 1) A_1$

    #image("assets/la/5.png", width: 40%)

    Переходим к подматрице (без первых $j$ столбцов и без первой строки).

    По индукционному предположению её можно привести к ступенчатому виду.
]

#definition[
    Ступенчатая матрица $A$ имеет улучшенный ступенчатый вид, если все ведущие элементы у неё равны 1 и в столбцах, содержащих ведущие элементы, все остальные элементы равны 0.
]

#remark[
    Т.е. после приведения к ступенчатому виду делим каждую строку на ведущих элемент, а затем зануляем не только снизу, но и сверху.
]

#exercise[
    Доказать, что любую матрицу можно привести к улучшенному ступенчатому виду.
]

#example[
    $mat(0, 1, 0, 3, 0, 5; 0, 0, 1, 4, 0, 2; 0, 0, 0, 0, 1, 2; 0, 0, 0, 0, 0, 0; dots.v, dots.v, dots.v, dots.v, dots.v, dots.v; 0, 0, 0, 0, 0, 0)$
]

== Свойства ранга матрицы

#theorem[
    Ранг матрицы не меняется при элементарных преобразованиях строк.
]

#proof[
    $A limits(-->)^"элем."_"преоб." A'$. Надо доказать, что $"rg"(A) = "rg"(A')$.

    Докажем, что $"span"(A_1, ..., A_n) = "span"(A'_1, ..., A'_n)$.

    $A'_1, ..., A'_n$ --- линейные комбинации строк $A_1, ..., A_n =>$

    $=> "span"(A'_1, ..., A'_n) subset "span"(A_1, ..., A_n)$

    Но $exists$ обратные элементарные преобразования $A' limits(-->)^"элем."_"преоб." A =>$

    $=>"span"(A_1, ..., A_n) subset "span" (A'_1, ..., A'_n) =>$

    $=>"span" (A_1, ..., A_n) = "span" (A'_1, ..., A'_n) =>$

    $=>dim "span"(A_1, ..., A_n) = dim "span" (A'_1, ..., A'_n)$.
]

#theorem[
    Строчный ранг матрицы равен её столбцовому рангу.
]


#lecture("10.11.2026")

#theorem[
    При элементарных преобразованиях над строками столбцовый ранг не меняется.
]

#proof[
    $A ->^"элем."_"преоб" B <=> exists E_1, E_2, ..., E_k$ --- матрицы элементарных преобразований. $B = underbrace(E_k dot E_(k-1) dot ... dot E_1, P) dot A$, т.е. $B=P dot A$, причём $exists$ матрица $P^(-1)$ --- обратных элементарных преобразований.

    Пусть $A^1, A^2, ..., A^S$ --- система столбцов матрицы $A$. Рассмотрим л.к., равную $Theta$: $alpha_1 A^1 + alpha_2 A^2 + ... + alpha_S A^S = Theta => alpha_1 P A' + ... + alpha_S P A^S = P dot Theta = Theta <=>$

    $<=>P dot A^j = B^j$

    $alpha_1 B^1 + ... + alpha_S B^S = Theta$, из л.з. столбцов $A$ следует л.з. столбцов $B$.

    Аналогично в обратную сторону, с помощью матрицы $P^(-1)$.
]


#corollary[
    Строчный и столбцовый ранги равны.
]

#proof[
    В улучшенном ступенчатом виде матрицы строчный и столбцовый ранги равны числу ведущих элементов.
]

== Связь между определителем и линейной зависимостью строк матрицы

$A in M_n quad (n times n)$

#theorem("Критерий вырожденности матрицы")[
    $det A = 0 <=>$ строки (столбцы) матрицы $A$ л.з.
]

#proof[
    - $arrow.double.l$

    Следует из свойств определителя (строки л.з. $<=>$ одна строка --- л.к. остальных).

    - $=>$

    При элементарных преобразованиях, если $det A = 0 <=> det underbrace(A', "преобр.") = 0$.

    Приведём $A$ с помощью элементарных преобразований к диагональному виду.

    $A' = "diag"(a'_11, ..., a'_(n n)) quad det A' = (a'_11 dot a'_22 dot ... dot a'_(n n))$

    Если $det A = 0 => 0 = det A' = a'_11 ... a'_(n n) => exists a'_(j j) = 0=>$

    $=> j$-я строка $A'$ --- нулевая $=>$ система строк $A'$ л.з. $=>$ строки $A$ л.з.
]

#exercise[
    Либо по формуле Лейбница, либо через разложение Лапласа, доказать, что определитель матрицы диагонального вида равен произведению её диагональных элементов.
]

#definition[
    Если $det A = 0$, $A$ называют вырожденной матрицей.
]

== Решение систем линейных (алгебраических) уравнений

#definition[

    $(*) cases(a_11 x_1 + a_12 x_2 + ... + a_(1 n) x_n = b_1, a_21 x_1 + a_22 x_2 + ... + a_(2 n) x_n = b_2, ..., a_(m 1)x_1 + a_(m 2)x_2 + ... + a_(m n) x_n = b_m)$ --- СЛУ (СЛАУ)

    $A = mat(a_11, ..., a_(1 n); ...; a_(m 1), ..., a_(m n))$ --- матрица системы

    $x = mat(x_1; dots.v; x_n)$ --- столбец неизвестных

    $b = mat(b_1, dots.v, b_m)$ --- свободный столбец
]

== Матричная запись СЛУ

СЛУ$(*) <=> A dot x = b$

== Столбцовая запись СЛУ

Пусть $A^1, A^2, ..., A^n$ --- столбцы $A => (*) <=> x_1 dot A^1 + x_2 dot A^2 + ... + x_n A^n = b$, т.е. столбец $b$ разложен в л.к. столбцов матрицы $A$ с неизвестными коэффициентами $x_1, ..., x_n$.

== Теорема Крамера

$"СЛУ" quad A dot x = b quad A in M_n quad x = mat(x_1; dots.v; x_n) quad b = mat(b_1; dots.v; b_n)$

$Delta_j = det (A^1, ..., A^(j-1), underbrace(b, j), A^(j+1), ..., A^n) quad Delta = det A$

#theorem("Крамер")[
    У СЛУ $A x = b$ $exists!$ решение $<=> det A != 0$.

    Причём $x_j = frac(Delta_j, Delta) quad j=1,...,n$.
]

#proof[
    1. Существование и единственность

    $det A != 0 <=> A^1, ..., A^n$ --- л.н.з. $<=>$ они являются базисом $RR^n => b$ единственным образом раскладывается по этому базису, т.е. $exists!$ набор $x_1, ..., x_n$:

    $b = x_1 dot A^1 + ... + x_n A^n = sum_(j=1)^n x_j A^j$

    2. Формулы Крамера

    $Delta_j = det(A^1, ..., underbrace(b, j), ..., A^n) = det (A^1, ..., underbrace(sum_(i=1)^n limits(x_i)_b A^i, j), ..., A^n) =$

    $=sum_(i=1)^n x_i underbrace(det (A^1, ..., underbrace(A^i, j), ..., A^n), =0", если"i != j) = x_j det (A^1, ..., underbrace(A^j, j), ..., A^n) = x_j dot det A =>$

    $=>x_j = frac(Delta_j, Delta)$
]

== Обратная матрица

$A in M_n$

#definition[
    Матрицей, обратной к $A$, называется матрица $A^(-1)$, для которой выполняется равенство:

    $A dot A^(-1) = A^(-1) dot A = E_n wide E_n$ --- единичная матрица.
]

#theorem("Необходимое условие обратимости матрицы")[
    $exists A^(-1) => det A != 0$
]

#proof[
    $A^(-1) dot A = E => det (A dot A^(-1)) = det(E) = 1 =>$

    $=> det (A) dot det (a^(-1)) = 1 => det A != 0$
]

== Свойства обратной матрицы

#property[
    Если $exists A^(-1)$, то она определяется единственным образом.
]

#proof[
    Пусть $exists$ две обратные к $A$ матрицы $B$ и $C =>$

    $=>B = B dot E = B A C = underbrace((B A), E) dot C = C$
]

#property[
    $(A^(-1))^(-1) = A$
]

#property[
    $(A B)^(-1) = B^(-1) dot A^(-1)$
]

#proof[
    $(A B) (B^(-1) dot A^(-1)) = A underbrace((B B^(-1)), E) A^(-1) = A E A^(-1) = E$
]

#property[
    $(A^T)^(-1) = (A^(-1))^T$
]

#exercise[Доказать]

== Формула вычисления обратной матрицы

Рассмотрим матричное уравнение: $limits(A)_(n times n) dot limits(X)_(n times n) = E_n$, решение $X = A^(-1)$.

$X = (X^1, X^2, ..., X^n) quad E_n = (e^1, e^2, ..., e^n)$

Тогда $A dot X = E_n <=> n$ СЛУ: $A dot X^j = e^j quad j = 1, ..., n$

Если $det A != 0 => exists !$ решение СЛУ $A dot X^j = e^j$: по формуле Крамера:

$x_(i j) = Delta_(i j)/Delta$, где $Delta_(i j) = $
#image("assets/la/6.png", width: 40%)
$ = A_(j i) - "алг. доп. эл-та" a_(j i)$

$x_(i j) = A_(j i) => A^(-1) = 1/det dot A_(j i)$

#theorem[
    Для матрицы $A$ $exists A^(-1) <=> det(A) != 0$, причём $A^(-1) = 1/det dot A_(j i)$
]

#example[
    Пусть $A = mat(a, b; c, d) quad a d - b c != 0$

    $A_11 = d(-1)^(1+1) wide A_12 = -c wide A_21 = -b wide A_22 = a$

    $A^(-1) = 1/(a d - b c) mat(d, -b; -c, a)$

]

= Матрица перехода и преобразования координат вектора
#lecture("17.11.2026")
$V$ --- линейное пространство

$E = {e_1, ..., e_n}$ --- "старый" базис

$E' = {e'_1, ..., e'_n}$ --- "новый" базис

Разложение нового базиса по старому:

$cases(e'_1 = t_11 e_1 + t_21 e_2 + ... + t_(n 1) e_n, e'_2 = t_12 e_1 + ... + t_(n 2) e_n, e'_n = t_(1n) e_1 + ... + t_(n n) e_n) <=> (e'_1, ... e'_n) = (e_1, ..., e_n) dot limits(T)_(n times n)$, где $T = (t_(i j))$

#definition[
    $T = T_(E -> E')$ называется матрицей перехода от базиса $E$ к базису $E'$.

    $E' = E dot T_(E -> E')$
]

== Свойства матрицы перехода
#theorem[
    Определитель матрицы перехода не равен 0, т.е. матрица перехода невырожденная.

    $det (T_(E -> E')) != 0$
]

#proof[
    $e'_1, ..., e'_n$ --- л.н.з. (т.к. базис).

    $T^1, T^2, ..., T^n$ --- столбцы $T$.

    $T^i$ столбец координат $e'_i$.

    $sum_(i = 1)^n lambda_i T^i = Theta_(RR^n) <=> sum_(i = 1)^n lambda_i e'_i = Theta_V =>$ если $e'_i$ л.н.з $=> T^i$ --- л.н.з.

    $T^1, ..., T^n$ --- л.н.з. $=> det T != 0$
]

#theorem[
    Если $T_(E -> E')$, то $exists T^(-1)_(E -> E')$
]

#theorem[
    $T_(E->E')^(-1) = T_(E'->E)$
]

#proof[
    $E' = E dot T_(E -> E') => E' dot T^(-1)_(E->E') = E => T_(E'->E) = T^(-1)_(E->E')$
]

== Преобразование координат вектора

$E, E'$ --- базисы $wide x in V$

Значит, $x = E dot (x)_E = (e_1, ..., e_n) dot mat(x_1; dots.v; x_n) = sum_(i=1)^n x_i e_i wide x = E'(x)_E'$

Тогда $E (x)_E = E'(x)_E' =>$

$=> E dot (x)_E = E dot T_(E -> E') dot (x)_E' =>$

$=> (x)_E = T_(E->E')(x)_E' =>$

$=> (x)_E' = T_(E'->E) dot (x)_E$

Запомнить:

$ (x)_E = T_(E->E')(x)_E' wide (x)_E' = T_(E'->E) dot (x)_E $

#example[
    $RR^2$

    а) $E = (e_1, e_2)$, где $e_1 = mat(1;2) quad e_2 = mat(1;3)$

    $E' = (e'_1, e'_2)$, где $e'_1 = mat(3;7) quad e'_2 = mat(2;1)$

    $cases(e'_1 = t_11 e_1 + t_21 e_2, e'_2 = t_12 e_1 + t_22 e_2) wide E' = E dot T$

    $limits(mat(1, 2, 3, 2; 2, 3, 7, 1; augment: #2))_(e_1 e_2 e'_1 e'_2) -> mat(1, 1, 3, 2; 0, 1, 1, -3; augment: #2) -> mat(1, 0, 2, 5; 0, 1, 1, -3; augment: #2)$

    Тогда $T_(E->E') = mat(2,5;1,-3)$.

    б) $x=mat(5;8) wide$ Найти координаты в $E$ и $E'$.

    В $E$: $x = x_1 e_1 + x_2 e_2$

    $x = x_1 mat(1;2) + x_2 mat(1;3) => mat(1, 1, 5; 2, 3, 8; augment:#2) => (x)_E = mat(7;-2)$

    В $E'$: $(x)_E' = T_(E -> E')^(-1)(x_E) = -1/11 mat(-3, -5; -1, 2) dot mat(7; -2) = -1/11 mat(-11;-11) = mat(1;1)$
]

== Системы линейных уравнений общего вида

$cases(a_11 x_1 + ... + a_(1n) x_n = b_1, ..., a_(m 1) x_1 + ... + a_(m n) x_n = b_m)$ СЛУ, СЛАУ

$x = mat(x_1; dots.v; x_n) quad b = mat(b_1; dots.v; b_m)$

$A = (a_(i j)) in M_(m, n)$

$A dot x = b$

#definition[
    Расширенная матрица СЛУ $tilde(A) = (A|b) in M_(m, n+1)$.
]

== Совместность СЛУ
#definition[
    СЛУ $A x = b$ называется совместной, если $exists$ хотя бы одно решение этой СЛУ.
]

Система совместна $<=>$ столбец $b$ можно разложить в л.к. столбцов $A$:

$b = x_1 A^1 + x_2 A^2 + ... + x_n A^n$

== Теорема Кронекера-Капелли
#theorem[
    СЛУ $A x = b <=> "rg"A = "rg"tilde(A)$
]

#proof[
    $=>$

    $A x = b$ совместна $=> exists x_1, ..., x_n: b = x_1 A^1 + ... + x_n A^n$

    Рассмотрим линейную оболочку столбцов $tilde(A):$

    $"span"{A^1, ..., A^n, b} = "span"{A^1, ..., A^n, sum_(i=1)^n x_i A^i} = "span"{A^1, ..., A^n} => "rg"tilde(A) = dim "span" {A^1, A^2, ..., A^n, b} = dim "span" {A^1, ..., A^n} = "rg"A$.

    $arrow.double.l$

    $"rg"A = "rg"tilde(A)$

    Пусть $"rg"A = k => exists k$ л.н.з. столбцов $A$.

    $"rg"tilde(A) = k => exists k$ л.н.з. столбцов в наборе $A^1, ..., A^n, b =>$

    $=> b$ линейнозависим от этих $k$ столбцов $A =>$

    $=> exists$ л.к.: $b = x_1 A^1 + x_2 A^2 + ... + x_n A^n$.
]

== Структура решения совместной СЛУ
$A x = b quad A in M_(m,n)$

$"rg"A = "rg"tilde(A) = k$

=== Разделение переменных на базисные и свободные

Приведём СЛУ к улучшенному ступенчатому виду.

Пусть первые $k$ столбцов содержат ведущие единицы.

#image("assets/la/7.png", width: 40%)

Назовём переменные, соответствующие ведущим столбцам, базисными ($k$ штук), а остальные --- свободными  ($n-k$ штук).

#example[
    $limits(mat(1, 2, 0, 0, -3, 4; 0, 0, 1, 0, 5, -1; 0, 0, 0, 1, -2, 7; augment:#5))_(x_1x_2x_3..."             ")$

    $cases(x_1 = 4 - 2 x_2 + 3 x_5, x_3 -1 -5x_5, x_4 = 7 + 2 x_5)$ --- выразили базисные переменные через л.к. свободных
]

=== Критерий единственности решения СЛУ

#theorem[

    Совместная СЛУ $A x = b$ имеет единственное решение $<=> "rg"A = n$ ($n$ --- число неизвестных).
]

#exercise[
    Доказать через улучшенный ступенчатый вид.
]

= Пространство решений однородной СЛУ
#lecture("24.11.2026")

$limits(A)_(m times n) limits(x)_(n times 1) = limits(Theta)_(m times 1)$ --- ОСЛУ

#theorem[
    $V subset RR^n quad V$ --- множество решений $A x = Theta$ является линейным подпространтством $RR^n$.
]

#proof[
    Проверим замкнутость относительно действий в линейном пространстве.

    1) Пусть $x^((1)), x^((2))$  --- решения $A x = Theta$.

    $A(x^((1)) + x^((2))) = A x^((1)) + A x^((2)) = Theta + Theta = Theta => x^((1)) + x^((2))$ --- тоже решение

    2) $x$ --- решение

    $A (alpha dot x ) = alpha A x = alpha dot Theta = Theta$ --- тоже решение #h(0.5cm) $alpha in RR$
]

== Определение фундаментальной системы решений ОСЛУ. Размерность пространства решений.

#definition[
    ФСР --- базис пространства решений ОСЛУ.

    Т.е. ФСР --- это $x^((1)), x^((2)), ..., x^((r))$ --- решения ОСЛУ:
    1. $x^((i))$ л.н.з.
    2. ${x^((i))}$ --- полная система, т.е. любое решение $x = sum_(i=1)^r alpha_i x^((i))$
]

#theorem[
    Пусть $"rg" A = k$, число неизвестных --- $n$. Тогда размерность пространства решений равна $n-k$.

    $ dim V = n - k $
]

#proof[
    Приведём ОСЛУ к улучшенному ступенчатому виду.

    #image("assets/la/8.png", width: 40%)

    $<=>cases(x_1 = -(alpha_(1 k + 1) x_(x+1) + ... + alpha_(1n)x_n), x_2 = -(alpha_(2 k + 1)x_(k+1) + ... + alpha_(2n) x_n), ..., x_k = -(alpha_(k k + 1)x_(k+1) + ... + alpha_(k n) x_n))$ --- общее решение

    $x_1, ..., x_k$ --- базисные переменные #h(0.5cm) $x_(k+1), ..., x_n$ --- свободные


    Пусть $x^((1)) = mat(- alpha_(1 k + 1); dots.v; -alpha_(k k + 1); 1; 0; dots.v; 0) ; x^((2)) = mat(-alpha_(1 k + 2); dots.v; -alpha_(k k + 2); 0; 1; 0; dots.v); ...; x^((n-k)) = mat(-alpha_(1 n); dots.v; -alpha_(k n); 0; 0; dots.v; 1)$

    Проверим, что $x^((1)), ..., x^((n-k))$ --- базис.

    1. Полнота --- следует из построения этих столбцов.
    2. ЛНЗ --- последние $(n-k)$ элементов (которые под $alpha$) каждого $x^((i))$ --- это элемент стандартного базиса $RR^(n-k): e^i = mat(0; 0; 1; 0; 0)$ #h(0.5cm) $1$ --- $i$.
]

== Структура решений произвольной СЛУ

$A x = b$ --- СЛУ

Соответствующая однородная система $A x = Theta$.

Пусть множество решений $A x = b$ --- $U$, тогда $(x in U <=> A x = b)$.

#theorem[
    Общее решение неоднородной системы $A x = b$ является суммой частного решения этой системы и общего решения соответствующей однородной системы.

    $ U = x_0 + V = {x_0 + x | x in V} $
]

#proof[
    Докажем, что $U = x_0 + V$.

    1) $x_0 + V subset U$

    Пусть $x in V$, т.е. $A x = Theta => A(x_0 + x) = A x_0 + A_x = b + Theta = b => x_0 + x in U$

    2) $U subset x_0 + V$

    Пусть $x in U$ ($A x = b$). Возьмём $x - x_0: A (x-x_0) = b - b = Theta$
]

== Векторная запись решения СЛУ

Общее решение СЛУ $A x = b$:

$ x = x_0 + c_1 x^((1)) + ... + c_(n-k) x^((n-k)) $

Где $x^((1)), ..., x^((n-k))$ --- ФСР.

= Векторная алгебра в геометрическом пространстве $V_3$

#definition[
    Направленный отрезок --- это упорядоченная пара точек пространства.

    $ arrow(A B) $
]

#definition[
    Два направленных отрезка равны, если:
    1. Их длины равны.
    2. Они параллельны.
    3. Они одинаково ориентированы.
]

#definition[
    Свободный вектор --- это классы эквивалентности по отношению равенства направленных отрезков.
]

#remark[
    Т.е. он не привязан к координатам, его можно параллельно переносить.

    Свободные вектора не могут пересекаться или лежать в плоскостях.
]

== Линейные операции над векторами
1) Сложение --- по правилу треугольника или параллелограмма

#image("assets/la/9.png", width: 20%)

2) Умножение на скаляр $alpha in RR: alpha dot arrow(a) : $

1. $abs(alpha arrow(a)) = abs(alpha) dot abs(arrow(a))$
2. $alpha arrow(a) parallel arrow(a)$
3. $alpha arrow(a) arrow.t arrow.t arrow(a)$, если $alpha > 0 quad alpha arrow(a) arrow.t arrow.b arrow(a)$, если $alpha < 0$

#definition[
    Нулевой вектор $arrow(0): abs(arrow(0)) = 0$
]

#definition[
    $arrow(a)$ коллинеарен $arrow(b)$ ($arrow(a) parallel arrow(b)$), если они параллельны одной прямой.
]

#definition[
    $arrow(a), arrow(b), arrow(c)$ компланарны, если они параллельны одной плоскости.
]

#theorem[
    Множество свободных векторов с линейными операциями сложения и умножения на число --- это линейное пространство.
]

#proof[
    Проверим ассоциативность сложения: $(arrow(a) + arrow(b)) + arrow(c) = arrow(a) + (arrow(b) + arrow(c))$
    
    #image("assets/la/10.png", width: 40%)
]

== Коллинеарность, компланарность и линейная зависимость

#theorem[
    1. Два вектора лин. зависимы $<=>$ они коллинеарны.
    2. Три вектора лин. зависимы $<=>$ они компланарны.
    3. Четыре вектора всегда линейно зависимы.
]

#lecture("01.12.2026")

#proof[
    Доказать: $a parallel b <=> arrow(a)$ и $arrow(b)$ л.з.

    $arrow(a) parallel arrow(b) <=> arrow(a) = frac(abs(arrow(a)), abs(arrow(b))) dot arrow(b)$ (если $arrow(a) arrow.t arrow.t arrow(b)$) $quad arrow(a) = -frac(abs(arrow(a)), abs(arrow(b))) dot arrow(b)$ (если $arrow(a) arrow.t arrow.b arrow(b)$)
]

#proof[
    Доказать: $arrow(a), arrow(b), arrow(c)$ компланарны $<=> arrow(a), arrow(b), arrow(c)$ --- л.з.

    #image("assets/la/11.png", width: 40%)

    $arrow(c) = arrow(a)' + arrow(b)' = alpha arrow(a) + beta arrow(b) quad$ ($exists alpha$ и $beta$)
]

#proof[
    Доказать: $arrow(a), arrow(b), arrow(c), arrow(d)$ --- всегда л.з.

    Никакие 3 не компланарны. Рассмотрим ${arrow(a), arrow(b)}$ и ${arrow(c), arrow(d)}$.

    Пусть $arrow(a), arrow(b) parallel P_1$ --- плоскость, $arrow(c), arrow(d) parallel P_2$ --- плоскость $=> P_1 cancel(parallel) P_2 => exists limits(L)_"прямая" = P_1 inter P_2$.

    Пусть $arrow(f) parallel L => arrow(f) parallel P_1 => arrow(a), arrow(b), arrow(f)$ --- компланарны $=> arrow(f) = alpha arrow(a) + beta arrow(b) $.

    Аналогично, $arrow(f) parallel P_2 => arrow(c), arrow(d), arrow(f)$ компланарны $=> arrow(f) = gamma arrow(c) + delta arrow(d) => arrow(a), arrow(b), arrow(c), arrow(d)$ --- л.з.
]

== Базис и декартовы координаты

#claim[
    $dim V_3 = 3$
]

#definition[
    Базисом $V_3$ называется (является) любая тройка некомпланарных векторов.
]

#definition[
    Ортонормированным базисом (ОНБ) пространства $V_3$ называется тройка попарно перпендикулярных единичных векторов:
    $ abs(arrow(a)) = abs(arrow(b)) = abs(arrow(c)) = 1 quad arrow(a) perp arrow(b), arrow(b) perp arrow(c), arrow(c) perp arrow(a) $
]

#definition[
    Упорядоченная тройка векторов называется правой, если с "верхушки" третьего вектора кратчайший поворот от первого ко второму виден как поворот против часовой стрелки.

    #image("assets/la/12.png", width: 40%)
]

#definition[
    Стандартный базис $V_3$ --- это ОНБ $arrow(i), arrow(j), arrow(k)$ --- правая тройка.
    #image("assets/la/13.png", width: 40%)
]

== Аффинная система координат. Связь между векторным и точечным пространствами

Зафиксируем точку $O$ --- начало координат.

Установим биекцию между точками геометрического точечного пространства и их радиус-векторами.

#image("assets/la/14.png", width: 20%)

#definition[
    Аффинной системой координат в пространстве называется совокупность точки $O$ --- начала координат --- и базиса $V_3$ ($arrow(e_1), arrow(e_2), arrow(e_3)$).
]

#definition[
    Координатами точки $M$ в аффинной системе координат ($O, arrow(e_1), arrow(e_2), arrow(e_3)$) называют координаты её радиус-вектора $arrow(O M)$:

    $ arrow(O M) = x_1 arrow(e_1) + x_2 arrow(e_2) + x_3 arrow(e_3) => M(x_1, x_2, x_3) $
]

== Координаты вектора и деление отрезка в данном отношении

#theorem[
    Координаты вектора $arrow(A B)$ равны разности координат его конца и начала.

    $ A(a_1, a_2, a_3) quad B(b_1, b_2, b_3) => arrow(A B) = {b_1 - a_1, b_2 - a_2, b_3 - a_3} $
]

#proof[
    #image("assets/la/15.png", width: 40%)

    $arrow(A B) = arrow(O B) - arrow(O A)$
]

== Деление отрезка в данном отношении

#definition[
    #image("assets/la/16.png", width: 40%)

    Точка $M$, лежащая на прямой $(A B)$, делит отрезок $A B$ в отношении $lambda in RR$, если выполнено: $frac(abs(A M), abs(M B)) = abs(lambda)$, точнее $arrow(A M) = lambda dot arrow(M B)$.
]

#image("assets/la/17.png", width: 40%)

$arrow(A M) = arrow(O M) - arrow(O A) wide arrow(M B) = arrow(O B) - arrow(O M)$

$arrow(A M) = lambda dot arrow(M B)$

$arrow(O M) - arrow(O A) = lambda (arrow(O B) - arrow(O M))$

$(1 + lambda) arrow(O M) = lambda dot arrow(O B) + arrow(O A)$

$arrow(O M) = frac(lambda, 1 + lambda) arrow(O B) + frac(1, 1 + lambda) arrow(O A)$

$=> M(x, y, z)$

$x = frac(1, 1 + lambda) a_1 + frac(1, 1 + lambda) b_1 wide y = frac(1, 1 + lambda) a_2 + frac(1, 1 + lambda) b_2 wide z = frac(1, 1 + lambda) a_3 + frac(1, 1 + lambda) b_3$

$ x = frac(a_1 + lambda b_1, 1 + lambda) wide y = frac(a_2 + lambda b_2, 1 + lambda) wide z = frac(a_3 + lambda b_3, 1 + lambda) $

== Скалярное произведение векторов $V_3$

#definition[
    Скалярным произведением векторов $arrow(a)$ и $arrow(b) in V_3$ называется вещественное число, равное:
    $ (arrow(a), arrow(b)) = arrow(a) dot arrow(b) = abs(arrow(a)) dot abs(arrow(b)) dot cos angle(arrow(a), arrow(b)) $

    #image("assets/la/18.png", width: 40%)
]

#definition[
    Проекция вектора $arrow(a)$ на направление вектора $arrow(b)$ --- это число, равное:
    $ "Pr"_arrow(b) (arrow(a)) = abs(arrow(a)) dot cos angle(arrow(a), arrow(b)) $

    #image("assets/la/19.png", width: 40%)
]

#remark[
    $"Pr"_arrow(b) (arrow(a)) = frac((arrow(a), arrow(b)), abs(arrow(b))) wide (arrow(a), arrow(b)) = "Pr"_arrow(b) (arrow(a)) dot abs(arrow(b)) = "Pr"_arrow(b) (arrow(b)) dot abs(arrow(a))$
]

== Свойства скалярного произведения

$ forall arrow(a), arrow(b), arrow(c) in V_3: $

#property([Коммутативность])[
    $ (arrow(a), arrow(b)) = (arrow(b), arrow(a)) $
]

#property([Однородность])[
    $ forall lambda in RR: (lambda arrow(a), arrow(b)) = lambda (arrow(a), arrow(b)) $
]

#property([Дистрибутивность])[
    $ (arrow(a) + arrow(b), arrow(c)) = (arrow(a), arrow(c)) + (arrow(b), arrow(c)) $
]
#proof[
    #image("assets/la/20.png", width: 40%)

    Свойство проекций:

    $"Pr"_arrow(c) (arrow(a) + arrow(b)) = "Pr"_arrow(c)(arrow(a)) + "Pr"_arrow(c)(arrow(b))$

    $"Pr"_arrow(c) (alpha arrow(a)) = alpha "Pr"_c (arrow(a))$

    $(arrow(a) + arrow(b), arrow(e)) = "Pr"_arrow(c) (arrow(a) + arrow(b)) dot abs(arrow(c)) = ("Pr"_arrow(c) (arrow(a)) + "Pr"_arrow(c) (arrow(b))) dot abs(arrow(c)) = "Pr"_arrow(c) (arrow(a)) dot abs(arrow(c)) + "Pr"_arrow(c) (arrow(b)) dot abs(arrow(c)) = (arrow(a), arrow(c)) + (arrow(b), arrow(c))$


    #image("assets/la/21.png", width: 40%)
]

#property([Положительная определённость])[
    $ (arrow(a), arrow(a)) >= 0 $
    Причём $(arrow(a), arrow(a)) = 0 <=> arrow(a) = arrow(0)$
]


#theorem([Критерий ортогональности])[
    $arrow(a) perp arrow(b) <=> (arrow(a), arrow(b)) = 0$
]
#proof[
    $arrow.double.l$

    $(arrow(a), arrow(b)) = 0 <=> abs(arrow(a)) dot abs(arrow(b)) dot cos angle(arrow(a), arrow(b)) = 0 <=> cases(delim: "[", arrow(a) = arrow(0), arrow(b) = arrow(0), cos angle(arrow(a), arrow(b)) = 0) <=> arrow(a) perp arrow(b)$
]

#theorem[
    $arrow(a) = a_1 arrow(i) + a_2 arrow(j) + a_3 arrow(k) quad arrow(b) = b_1 arrow(i) + b_2 arrow(j) + b_3 arrow(k) quad => quad$

    $ (arrow(a), arrow(b)) = a_1 b_1 + a_2 b_2 + a_3 b_3 $
]

#proof[
    $arrow(a) dot arrow(b) = a_1 b_1 arrow(i)^2 + a_1 b_2 underbrace(arrow(i) dot arrow(j), =0"," arrow(i) perp arrow(j)) + ... + a_2 b_2 arrow(j)^2 + a_3 b_3 arrow(k)^2 = a_1 b_1 + a_2 b_2 + a_3 b_3$, т.к. $arrow(i)^2 = arrow(j)^2 = arrow(k)^2 = 1$
]

#note[
    Формат экзамена:
    + формулировки основных определений и теорем
    + ответ по билету:
       + теорема с доказательством
       + теоритическая задача или упр. с лекции
]

== Векторное произведение векторов
#lecture("08.12.2026")

#definition[
    $arrow(a), arrow(b) in V_3$

    Векторным произведением $arrow(a)$ и $arrow(b)$ (обозначается $[arrow(a), arrow(b)]$ или $arrow(a) times arrow(b)$) --- это вектор, который:

    + имеет длину $abs(arrow(a) times arrow(b)) = abs(arrow(a)) dot abs(arrow(b)) dot sin angle(arrow(a), arrow(b))$
    + $arrow(a) times arrow(b) perp arrow(a) wide arrow(a) times arrow(b) perp arrow(b)$
    + тройка векторов $arrow(a), arrow(b), arrow(a) times arrow(b)$ --- правая

    #image("assets/la/22.png", width: 40%)
]

== Свойства векторного произведения

$ forall arrow(a), arrow(b), arrow(c) in V_3 "и" forall lambda in RR $

#property("Антикоммутативность")[
    $ [arrow(a), arrow(b)] = - [arrow(b), arrow(a)] $
]

#property("Критерий коллинеарности векторов")[
    $ [arrow(a), arrow(b)] = arrow(0) <=> arrow(a) parallel arrow(b) $
]

#property("Однородность")[
    $ [lambda dot arrow(a), arrow(b)] = lambda dot [arrow(a), arrow(b)] $
]

#exercise[
    Доказать.
]

#property("Дистрибутивность")[
    $[arrow(a) + arrow(c), arrow(b)] = [arrow(a), arrow(b)] + [arrow(c), arrow(b)]$
]


== Вычисление в координатах в ортонормированном базисе

$arrow(i), arrow(j), arrow(k)$ --- стандартный базис $V_3$

=== Таблица умножения

#image("assets/la/23.png", width: 40%)

$ [arrow(i), arrow(j)] = arrow(k) wide [arrow(i), arrow(k)] = - arrow(j) wide [arrow(j), arrow(k)] = arrow(i) $

#image("assets/la/24.png", width: 40%)

$arrow(a) = a_1 arrow(i) + a_2 arrow(j) + a_3 arrow(k)$

$arrow(b) = b_1 arrow(i) + b_2 arrow(j) + b_3 arrow(k)$

$arrow(a) times arrow(b) = a_1 b_1 underbrace(arrow(i) times arrow(i), arrow(0)) + a_1 b_2 arrow(i) times arrow(j) + a_1 b_3 arrow(i) times arrow(k) + a_2 b_1 arrow(j) times arrow(i) + a_2 b_3 arrow(j) times arrow(k) + a_3 b_1 arrow(k) times arrow(i) + a_3 b_2 arrow(k) times arrow(j) = a_1 b_2 arrow(k) - a_1 b_3 arrow(j) - a_2 b_1 arrow(k) + a_2 b_3 arrow(i) + a_3 b_1 arrow(j) - a_3 b_2 arrow(i) = arrow(i) (a_2 b_3 - a_3 b_2) - arrow(j) (a_1 b_3 - a_3 b_1) + arrow(k) (a_1 b_2 - a_2 b_1) = mat(delim: "|", arrow(i), arrow(j), arrow(k); a_1, a_2, a_3; b_1, b_2, b_3)$

#theorem[
    $cases(arrow(a) = (a_1, a_2, a_3), arrow(b) = (b_1, b_2, b_3)) - b(arrow(i), arrow(j), arrow(k)) => arrow(a) times arrow(b) = mat(delim: "|", arrow(i), arrow(j), arrow(k); a_1, a_2, a_3; b_1, b_2, b_3)$
]

== Смешанное произведение
#definition[
    Смешанным произведением векторов $arrow(a), arrow(b), arrow(c) in V_3$ называется число:
    $ (arrow(a), arrow(b), arrow(c)) = (arrow(a) times arrow(b)) dot arrow(c) $
]

== Свойства смешанного произведения
$ arrow(a), arrow(b), arrow(c) in V_3 $

#property[
    $abs((arrow(a), arrow(b), arrow(c))) = V_"парал."$ --- объём параллелепипеда, построенного на $arrow(a), arrow(b), arrow(c)$
]

#proof[
    #image("assets/la/25.png", width: 40%)
    $abs((arrow(a), arrow(b), arrow(c))) = abs((arrow(a) times arrow(b)) dot arrow(c)) = abs(arrow(a) times arrow(b)) dot abs(arrow(c)) dot abs(cos alpha) = underbrace(abs(arrow(a)) dot abs(arrow(b)) dot sin angle(arrow(a), arrow(b)), S_"осн. пар-да") dot underbrace(abs(cos alpha) dot abs(arrow(c)), abs("Pr"_(arrow(a) times arrow(b)) (arrow(c))) = h_"пар-да") = V_"пар-да"$
]

#property[

    $(a, b, c) > 0 <=> arrow(a), arrow(b), arrow(c)$ --- правая тройка

    $(a, b, c) < 0 <=> arrow(a), arrow(b), arrow(c)$ --- левая тройка
]

#proof[
    $(arrow(a), arrow(b), arrow(c)) > 0 => cos alpha > 0 => arrow(a), arrow(b), arrow(c)$ --- правая тройка
]

#property[
    $(arrow(a), arrow(b), arrow(c)) = 0 <=> arrow(a), arrow(b), arrow(c)$ --- л.з., т.е. компланарны.
]

#proof[
    $(arrow(a), arrow(b), arrow(c)) = 0 <=> V = 0 => arrow(a), arrow(b), arrow(c)$ --- компланарны.
]

#property("Циклические свойства смешанного произведения")[
    $ (arrow(a), arrow(b), arrow(c)) = (arrow(b), arrow(c), arrow(a)) = (arrow(c), arrow(a), arrow(b)) = - (arrow(b), arrow(a), arrow(c)) = - (arrow(a), arrow(c), arrow(b)) = -(arrow(c), arrow(b), arrow(a)) $

    (1-е и 2-е геометрические свойства смешанного произведения).
]

#property("Дистрибутивность по всем аргументам --- трилинейность")[
    
    $(alpha arrow(a) + beta arrow(b), arrow(c), arrow(d)) = alpha(arrow(a), arrow(c), arrow(d)) + beta (arrow(b), arrow(c), arrow(d))$
]

#proof[
    $(alpha arrow(a) + beta arrow(b), arrow(c), arrow(d)) = (arrow(c), arrow(d), alpha arrow(a) + beta arrow(b)) = (arrow(c) times arrow(d)) dot (alpha arrow(a) + beta arrow(b)) = alpha(arrow(c) times arrow(d)) dot arrow(a) + beta(arrow(c) times arrow(d)) dot arrow(b) = alpha(arrow(c), arrow(d), arrow(a)) + beta(arrow(c), arrow(d), arrow(b)) = alpha (arrow(a), arrow(c), arrow(d)) + beta (arrow(b), arrow(c), arrow(d))$
]

#corollary("Дистрибутивность векторного произведения")[
    $ (arrow(a) + arrow(b)) times arrow(c) = arrow(a) times arrow(c) + arrow(b) times arrow(c) $
]
#proof[
    Возьмём $d in V_3$.

    $(arrow(a) + arrow(b), arrow(c), arrow(d)) = (arrow(a), arrow(c), arrow(d)) + (arrow(b), arrow(c), arrow(d))$

    $((arrow(a) + arrow(b)), arrow(c), arrow(d)) = (arrow(a) + arrow(c), arrow(d)) + (arrow(b) + arrow(c), arrow(d))$

    $(underbrace((arrow(a) + arrow(b)) times arrow(c) - arrow(a) times arrow(c) - arrow(b) times arrow(c), arrow(y)), arrow(d)) = 0$

    $forall arrow(d): (arrow(y), arrow(d)) = 0 <=> arrow(y) = arrow(0)$

    (Пусть $arrow(d) = arrow(y) quad (arrow(y), arrow(y)) = 0 <=> arrow(y) = arrow(0)$)

    $=> (arrow(a) + arrow(b)) times arrow(c) = arrow(a) times arrow(c) + arrow(b) times arrow(c)$
]

== Вычисление смешанного произведения в координатах ортонормированного базиса

$ arrow(a) = (a_1, a_2, a_3) quad arrow(b) = (b_1, b_2, b_3) quad arrow(c) = (c_1, c_2, c_3) wide "в" arrow(i), arrow(j), arrow(k) $

$(arrow(a), arrow(b), arrow(c)) = (arrow(a) times arrow(b)) dot arrow(c) = [arrow(i) (a_2 b_3 - a_3 b_2) - arrow(j) (a_1 b_3 - a_3 b_1) + arrow(k) (a_1 b_2 - a_2 b_1)] dot (c_1 arrow(i) + c_2 arrow(j) + c_3 arrow(k)) = mat(delim: "|", a_1, a_2, a_3; b_1, b_2, b_3; c_1, c_2, c_3)$

#theorem[
    Если $arrow(a), arrow(b), arrow(c) in V_3$, то в ОНБ (правая тройка) $wide (arrow(a), arrow(b), arrow(c)) = mat(delim: "|", a_1, a_2, a_3; b_1, b_2, b_3; c_1, c_2, c_3)$
]

#example[
    $ A(1, 1, 2) quad B(3, 2, 1) quad C(2, 4, 3) quad D(4, 3, 5) $

    #image("assets/la/26.png", width: 40%)

    $ arrow(A B) = (2, 1, -1) quad arrow(A C) = (1, 3, 1) quad arrow(A D) = (3, 2, 3) $

    $V_"тетр." = 1/6 V_"пар-да" = 1/6 abs((arrow(A B), arrow(A C), arrow(A D))) = 1/6 abs(mat(delim: "|", 2, 1, -1; 1, 3, 1; 3, 2, 3)) = 1/6 dot 21 = 7/2$
]

== Уравнение плоскости по точке и нормальному вектору

Пусть $M_0 in P quad arrow(n) perp P quad arrow(n)$ --- нормаль

#image("assets/la/27.png", width: 40%)

$ M_0 (x_0, y_0, z_0) quad arrow(n) = (A,B, C) $

$M(x, y, z)$ --- произвольная точка на плоскости.

$M in P <=> arrow(M_0 M) perp arrow(n) <=> arrow(M_0 M) dot arrow(n) = 0 <=>$

$ A(x-x_0) + B(y-y_0) + C(z-z_0) = 0 $

== Общее уравнение плоскости

$ A x + B y + C z = D $

где $D = A x_0 + B y_0 + C z_0$

$arrow(n) = (A, B, C)$

#lecture[15.12.2026]

#theorem("Общее уравнение плоскости")[

  Общее уравненеие плоскости $(*)$:
  $ A x + B y + C z = D $

  В прямоугольной ситеме координат всякая плоскость задаётся уравнением вида $(*)$. И обратно: любое уравнение вида $(*)$ задаёт плоскость в прямоугольной системе координат.
]
#proof[
  $=>$.

  Доказано раннее (при выводе).

  $arrow.double.l$.

  $A x + B y + C z = D$

  $A^2 + B^2 + C^2 != 0$ --- хотя бы одно число $!= 0$

  $=> exists M_0(x_0, y_0, z_0): A x_0 + B y_0 + C z_0 = D$

  Вычтем: $A (x - x_0) + B (y - y_0) + C (z - z_0) = 0 =>$

  $=> underbrace((A,B,C), arrow(n)) perp underbrace((x-x_0, y-y_0, z-z_0), arrow(M_0 M)) => arrow(n) perp arrow(M_0 M) => M in Pi$

  #image("assets/la/28.png", width: 40%)
]

== Специальные виды уравнений плоскости
=== Уравнение плоскости, проходящей через 3 точки
$M_1, M_2, M_3 in Pi$ и $arrow(M_1 M_2) cancel(parallel) arrow(M_1 M_3)$

$M(x,y,z) in Pi$ --- произвольная точка

$M_i (x_i, y_i, z_i) quad i = 1, 2, 3$

#image("assets/la/29.png", width: 40%)

$M in Pi <=> arrow(M_3 M_1), arrow(M_3 M_2), arrow(M_3 M)$ компланарны $<=> (arrow(M_3 M_1), arrow(M_3 M_2), arrow(M_3 M)) = 0 <=>$

$ mat(delim: "|", x-x_3, y-y_3, z-z_3; x_1 - x_3, y_1 - y_3, z_1 - z_3; x_2 - x_3, y_2 - y_3, z_2 - z_3) = 0 $

=== Уравнение плоскости "в отрезках"

#image("assets/la/30.png", width: 40%)

$M_1 (a; 0; 0) quad M_2 (0; b; 0) quad M_3 (0; 0; c) =>$

$ x/a + y/b + z/c = 1 $

=== Нормальное уравнение плоскости
Пусть $arrow(n_0)$ --- единичная нормаль плоскости $Pi$.

#note[
  Вспомним направляющие косинусы.

  #image("assets/la/31.png", width: 40%)

  $cos^2 alpha + cos^2 beta + cos^2 gamma = 1$

  $arrow(n) = abs(arrow(n)) (cos alpha arrow(i) + cos beta arrow(j) + cos gamma arrow(k))$
]


$abs(arrow(n_0)) = 1 quad arrow(n_0) = underbrace((cos alpha, cos beta, cos gamma), "направляющие косинусы")$

Нормальное уравнение плоскости:

$ cos alpha dot x + cos beta dot y + cos gamma dot z = p $

Пусть $Pi: A x + B y + C z = D: q/sqrt(A^2 + B^2 + C^2) =>$ нормальное уравнение

$ cos alpha = A/sqrt(A^2 + B^2 + C^2) quad cos beta = B/sqrt(A^2 + B^2 + C^2) quad cos gamma = C/sqrt(A^2 + B^2 + C^2) $
$ p = D/sqrt(A^2 + B^2 + C^2) $

=== Параметрическое уравнение плоскости

#image("assets/la/32.png", width: 40%)

$Pi: M_0 in Pi$

$arrow(p) cancel(parallel) arrow(q) quad arrow(p), arrow(q) parallel Pi$

$M in Pi <=> arrow(O M) = arrow(O M_0) + u dot arrow(p) + v dot arrow(q) quad u, v in RR$

$ cases(x = x_0 + u dot x_p + v dot x_q, y = y_0 + u dot y_p + v dot y_q, z = z_0 + u dot z_p + v dot z_q) $

$ arrow(p) = (x_p, y_p, z_p) quad arrow(q) = (x_q, y_q, z_q) $

== Расстояние от точки до плоскости в пространстве

$M_* (x_*, y_*, z_*) quad Pi: A x + B y + C z = D quad$ расстояние от $M_*$ до $Pi$ --- ?

$d = d(M_*, Pi)$

#image("assets/la/33.png", width: 40%)

$d = plus.minus "Pr"_arrow(n) arrow(M_0 M_*) = plus.minus frac((arrow(n), arrow(M_0 M_*)), abs(arrow(n))) = plus.minus frac(A (x_* - x_0) + B (y_* - y_0) + C(z_* - z_0), sqrt(A^2 + B^2 + C^2))$

$ d = plus.minus frac(A x_* + B y_* + C z_* - D, sqrt(A^2 + B^2 + C^2)) $

$ d = plus.minus (cos alpha dot x_* + cos beta dot y_* + cos gamma dot z_* - p) $

#corollary[
  Знак в формуле для $d$ зависит от взаимного расположения $M_*$ и нормали.
]

#corollary[
  $d(O, Pi) = plus.minus (- p) = minus.plus p =>$

  + $abs(p)$ --- расстояние от $O$ до $Pi$
  + Знак $p$ (или $D$) в нормальном (общем) уравнении плоскости говорит о направлении нормали относительно точки $O$.
]

== Взаимное расположение двух плоскостей
$ Pi_1: A_1 x + B_1 y + C_1 z = D_1 wide Pi_2: A_2 x + B_2 y + C_2 z = D_2 $

+ $Pi_1$ и $Pi_2$ пересекаются по прямой $<=> arrow(n_1) cancel(parallel) arrow(n_2) <=> A_1/A_2 != B_1/B_2$ или $B_1/B_2 != C_1/C_2$ или $A_1/A_2 != C_1/C_2$
+ $Pi_1 parallel Pi_2$ и $Pi_1 != Pi_2 <=> arrow(n_1) parallel arrow(n_2)$, т.е. $A_1/A_2 = B_1/B_2 = C_1/C_2 != D_1/D_2$
+ $Pi_1 = Pi_2 <=> A_1/A_2 = B_1/B_2 = C_1/C_2 = D_1/D_2$

== Угол между плоскостями

#definition[
  Угол между плоскостями --- это угол между их нормалями.

  $cos alpha = frac((arrow(n_1), arrow(n_2)), abs(arrow(n_1)) dot abs(arrow(n_2))) = frac(A_1 A_2 + B_1 B_2 + C_1 C_2, sqrt(A_1^2 + B_1^2 + C_1^2) sqrt(A_2^2 + B_2^2 + C_2^2))$

  $alpha$ --- угол между $Pi_1$ и $Pi_2$
]

= Уравнение прямой в пространстве

== Параметрическое уравнение прямой

#image("assets/la/34.png", width: 40%)

$M_0 in L quad arrow(s)(l, m, p) parallel L$

$arrow(s) != arrow(0) <=> l^2 + m^2 + p^2 != 0$

$M(x,y,z) in L <=> arrow(M_0 M) parallel arrow(s) <=> arrow(M_0 M) = t dot arrow(s) quad t in RR <=>$

$ <=>cases(x = x_0 + t dot l, y = y+ t dot m, z = z_0 + t dot p) quad t in RR $

Это параметрическое уравнение прямой в пространстве.

== Каноническое уравнение прямой

Из параметрического уравнения $<=> cases(t = (x-x_0)/l, t = (y-y_0)/m, t = (z-z_0)/p)<=>$
$ <=> (x-x_0)/l = (y-y_0)/m = (z-z_0)/p $

Это каноническое уравнение.

#remark[
  В уравнении прямой допустимо писать 0 в знаменателе, например:

  $arrow(s) = (0, 2, -3) quad M_0 = (-1, 2, 0)$, тогда $L$:

  $ (x+1)/0 = (y-2)/2 = z/(-3) $
]

== Уравнение прямой через 2 точки

#image("assets/la/35.png", width: 40%)

$M_1, M_2 in L => arrow(s) = arrow(M_1 M_2) = (x_2 - x_1; y_2 - y_1; z_2 - z_1)$

$M in L <=>$

$ <=> (x-x_1)/(x_2-x_1) = (y-y_1)/(y_2-y_1) = (z-z_1)/(z_2-z_1) $

== Общее уравнение прямой

$L$ --- пересечение $Pi_1$ и $Pi_2$ ($Pi_1 inter Pi_2 = L$, $Pi_1 cancel(parallel) Pi_2$)


$ L:cases(A_1 x + B_1 y + C_1 z = D_1, A_2 x + B_2 y + C_2 z = D_2) $

=== Направляющий вектор прямой

$arrow(n_1) perp L quad arrow(n_2) perp L => arrow(s) perp arrow(n_1) quad arrow(s) perp arrow(n_2) =>$

$ => arrow(s) = arrow(n_1) times arrow(n_2) = mat(delim: "|", arrow(i), arrow(j), arrow(k); A_1, B_1, C_1; A_2, B_2, C_2) $


#lecture[22.12.2026]
#example[
  $L : cases(x + 2 y - 3 z - 1 = 0, 2 x - y + z + 3 = 0)$

  Пусть $z=0$

  $cases(x + 2 y = 1, 2 x - y = -3)$

  $y = 2 x + 3$

  $x + 4 x + 6 = 1 => x = -1 => y = 1$

  + $=> M_0 (-1, 1, 0) in L$
  + $arrow(n_1) = (1, 2, -3) quad arrow(n_2) = (2, -1, 1)$
  $arrow(s) = arrow(n_1) times arrow(n_2) = mat(delim: "|", arrow(i), arrow(j), arrow(k); 1, 2, -3; 2, -1, 1) = arrow(i) dot (-1) - arrow(j) dot 7 - arrow(k) dot 5 = (-1, -7, -5)$
  + $(x-x_0)/l = (y-y_0)/m = (z-z_0)/p quad (x+1)/(-1) = (y-1)/(-7) = z/(-5)$

  #image("assets/la/36.png", width: 40%)
]

== Взаимное расположение прямых в пространстве
=== Прямые скрещиваются

#image("assets/la/37.png", width: 40%)

$ L_1: (x-x_1)/l_1 = (y-y_1)/m_1 = (z-z_1)/p_1 wide L_2: (x-x_2)/l_2 = (y-y_2)/m_2 = (z-z_2)/p_2 $

+ $arrow(s_1) cancel(parallel) arrow(s_2) quad L_1$ и $L_2$ скрещиваются $<=> arrow(s_1), arrow(s_2), arrow(M_1 M_2)$ не компланарны $<=>$

  $<=>(arrow(s_1), arrow(s_2), arrow(M_1 M_2) != 0) <=> mat(delim:"|", x_2-x_1, y_2-y_1, z_2-z_1; l_1, m_1, p_1; l_2, m_2, p_2)$

+ $L_1$ и $L_2$ пересекаются $<=> arrow(s_1) cancel(parallel) arrow(s_2)$ и $mat(delim: "|", x_2-x_1, y_2-y_1, z_2-z_1; l_1, m_1, p_1; l_2, m_2, p_2) = 0$

+ $L_1 parallel L_2$ ($L_1$ и $L_2$ лежат в одной плоскости, но не пересекаются) $<=>$

  $<=> arrow(s_1) parallel arrow(s_2)$ и $arrow(M_1 M_2) cancel(parallel) arrow(s_1)$ или $arrow(s_1) times arrow(s_2) = arrow(0)$ и $arrow(M_1 M_2) times arrow(s_1) != arrow(0)$

  #image("assets/la/38.png", width: 40%)

+ $L_1 = L_2 <=> arrow(s_1) parallel arrow(s_2)$ и $arrow(M_1 M_2) parallel arrow(s_1)$

== Угол между прямыми
#definition[
  Угол между прямыми --- это угол между их направляющими векторами.

  $ cos angle(L_1, L_2) = cos(arrow(s_1), arrow(s_2)) = frac(arrow(s_1) dot arrow(s_2), abs(arrow(s_1)) dot abs(arrow(s_2))) = frac(l_1 dot l_2 + m_1 dot m_2 + p_1 dot p_2, sqrt(l_1^2 + m_1^2 + p_1^2) dot sqrt(l_2^2 + m_2^2 + p_2^2)) $
]

== Расстояние от точки до прямой в пространстве
#image("assets/la/39.png", width: 40%)

$M_* (x_*, y_*, z_*)$

$frac(x-x_0, l) = frac(y-y_0, m)= frac(z-z_0, p)$

$d$ --- расстояние от $M_*$ до $L$ --- высота параллелограмма, построенного на $arrow(s)$ и $arrow(M_0 M_*) =>$

$ => d = frac(abs(arrow(M_0 M_*) times arrow(s)), abs(arrow(s))) $

#exercise[
  Как найти расстояние между скрещивающимися прямыми?

  Высота параллелепипеда, построенного на векторах.
]

#example[
  $ L_1: (x-1)/2 = (y+2)/(-1) = z/3 wide L_2 : (x+1)/1 = (y-1)/2 = (z-2)/(-2) $

  $arrow(s_1) = (2, -1, 3)$

  $arrow(s_2) = (1, 2, -2)$

  $arrow(s_1) cancel(parallel) arrow(s_2)$

  $arrow(M_2 M_1) = (2, -3, -2)$

  $(arrow(s_1), arrow(s_2), arrow(M_2 M_1)) = mat(delim: "|", 2, -1, 3; 1, 2, -2; 2, -3, -2) = -8 + 4 - 9 - (12 + 12 + 2) = -39 != 0 => "скрещив."$

  $arrow(s_1) times arrow(s_2) = mat(delim: "|", arrow(i), arrow(j), arrow(k); 2, -1, 3; 1, 2, -2) = -4 arrow(i) + 7 arrow(j) + 5 arrow(k)$

  $S_"осн." = abs(arrow(s_1) times arrow(s_2)) = sqrt(16 + 49 + 25) = sqrt(90) = 3 sqrt(10)$

  $d(L_1, L_2) = 39/(3 sqrt(10)) = 13/sqrt(10)$

]


