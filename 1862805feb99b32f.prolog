% Family facts in Prolog
% Parents and their children
parent(alex, bob).
parent(alex, carol).
parent(mary, bob).
parent(mary, carol).
parent(bob, dave).
parent(bob, eve).
parent(jane, dave).
parent(jane, eve).

% Gender facts
male(alex).
female(mary).
male(bob).
female(carol).
male(dave).
female(eve).

% Spouse relationships
spouse(alex, mary).
spouse(mary, alex).
spouse(bob, jane).
spouse(jane, bob).

% Rules derived from facts
father(Father, Child) :- parent(Father, Child), male(Father).
mother(Mother, Child) :- parent(Mother, Child), female(Mother).
grandparent(GP, GC) :- parent(GP, X), parent(X, GC).
grandfather(GF, GC) :- grandparent(GF, GC), male(GF).
grandmother(GM, GC) :- grandparent(GM, GC), female(GM).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(X, Y) :- sibling(X, Y), male(X).
sister(X, Y) :- sibling(X, Y), female(X).