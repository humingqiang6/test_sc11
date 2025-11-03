% База фактов о семье (Family facts in Prolog)
% Родители
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% Мужчины
male(tom).
male(bob).
male(jim).

% Женщины
female(liz).
female(ann).
female(pat).

% Браки
married(tom, liz_mother).
married(bob, ann_father).
married(pat, jim_wife).

% Дедушки и бабушки
grandparent(tom, ann).
grandparent(tom, pat).
grandparent(bob, jim).

% Семейные отношения
mother(liz_mother, tom).
mother(ann_father, bob).
mother(jim_wife, pat).

father(tom, bob).
father(tom, liz).
father(bob, ann).
father(bob, pat).
father(pat, jim).

% Брат и сестра
sibling(bob, liz).
sibling(ann, pat).

% Дяди и тети
uncle(tom, ann).
uncle(tom, pat).
aunt(liz, jim).

% Возраст (в годах)
age(tom, 65).
age(liz_mother, 62).
age(bob, 40).
age(ann_father, 38).
age(liz, 37).
age(pat, 35).
age(jim_wife, 33).
age(jim, 10).

% Профессии
works_as(tom, doctor).
works_as(liz_mother, teacher).
works_as(bob, engineer).
works_as(ann_father, nurse).
works_as(liz, artist).
works_as(pat, lawyer).
works_as(jim_wife, accountant).
works_as(jim, student).