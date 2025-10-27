% База фактов о семье (Family facts database in Prolog)

% Мужчины
male(иван).
male(пётр).
male(сергей).
male(андрей).
male(дмитрий).

% Женщины
female(мария).
female(ольга).
female(анна).
female(екатерина).
female(татьяна).

% Родители (parent/2: parent(родитель, ребёнок))
parent(иван, сергей).
parent(иван, анна).
parent(мария, сергей).
parent(мария, анна).
parent(пётр, алексей).
parent(ольга, алексей).
parent(сергей, дмитрий).
parent(екатерина, дмитрий).
parent(андрей, татьяна).
parent(анна, татьяна).

% Браки (married/2)
married(иван, мария).
married(мария, иван).
married(пётр, ольга).
married(ольга, пётр).
married(сергей, екатерина).
married(екатерина, сергей).
married(андрей, анна).
married(анна, андрей).

% Правила (Rules)

% Отец (father/2)
father(X, Y) :- male(X), parent(X, Y).

% Мать (mother/2)
mother(X, Y) :- female(X), parent(X, Y).

% Ребёнок (child/2)
child(X, Y) :- parent(Y, X).

% Сын (son/2)
son(X, Y) :- male(X), parent(Y, X).

% Дочь (daughter/2)
daughter(X, Y) :- female(X), parent(Y, X).

% Брат (brother/2)
brother(X, Y) :- male(X), father(F, X), father(F, Y), mother(M, X), mother(M, Y), X \= Y.

% Сестра (sister/2)
sister(X, Y) :- female(X), father(F, X), father(F, Y), mother(M, X), mother(M, Y), X \= Y.

% Дедушка (grandfather/2)
grandfather(X, Z) :- male(X), parent(X, Y), parent(Y, Z).

% Бабушка (grandmother/2)
grandmother(X, Z) :- female(X), parent(X, Y), parent(Y, Z).

% Дядя (uncle/2)
uncle(X, Z) :- male(X), parent(Y, Z), brother(X, Y).

% Тётя (aunt/2)
aunt(X, Z) :- female(X), parent(Y, Z), sister(X, Y).