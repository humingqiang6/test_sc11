% База фактов о семье (Family facts database in Prolog)

% Предикаты для обозначения пола
male(igor).
male(alex).
male(mikhail).
male(dmitry).
male(pavel).
male(sergey).
male(andrey).

female(anna).
female(maria).
female(olga).
female(elena).
female(natalia).
female(irina).
female(tatiana).

% Отношения родитель-ребенок
parent(igor, alex).
parent(anna, alex).
parent(igor, mikhail).
parent(anna, mikhail).
parent(mikhail, dmitry).
parent(olga, dmitry).
parent(mikhail, natalia).
parent(olga, natalia).
parent(alex, pavel).
parent(maria, pavel).
parent(alex, irina).
parent(maria, irina).
parent(dmitry, sergey).
parent(elena, sergey).
parent(dmitry, andrey).
parent(elena, andrey).

% Предикаты для определения детей
child(X, Y) :- parent(Y, X).

% Предикаты для определения отца и матери
father(X, Y) :- parent(X, Y), male(X).
mother(X, Y) :- parent(X, Y), female(X).

% Предикаты для определения братьев и сестер
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.

% Предикаты для определения братьев
brother(X, Y) :- sibling(X, Y), male(X).

% Предикаты для определения сестер
sister(X, Y) :- sibling(X, Y), female(X).

% Предикаты для определения дедушек и бабушек
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).
grandfather(X, Z) :- grandparent(X, Z), male(X).
grandmother(X, Z) :- grandparent(X, Z), female(X).

% Предикаты для определения внуков и внучек
grandchild(X, Z) :- grandparent(Z, X).