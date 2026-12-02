
% Assignment 8: Building a Family Tree in Prolog
% Course: Advanced Programming Languages
% File: family_tree.pl

% ==========================================
% 1. BASIC FAMILY FACTS
% ==========================================

% Male members
male(john).
male(robert).
male(michael).
male(david).
male(james).

% Female members
female(linda).
female(susan).
female(karen).
female(emma).
female(olivia).

% First generation
parent(john, robert).
parent(linda, robert).
parent(john, michael).
parent(linda, michael).

% Second generation - Robert's family
parent(robert, david).
parent(susan, david).
parent(robert, emma).
parent(susan, emma).

% Second generation - Michael's family
parent(michael, james).
parent(karen, james).
parent(michael, olivia).
parent(karen, olivia).

% ==========================================
% 2. DERIVED RELATIONSHIP RULES
% ==========================================

% Child relationship
child(X, Y) :-
    parent(Y, X).

% Father relationship
father(X, Y) :-
    male(X),
    parent(X, Y).

% Mother relationship
mother(X, Y) :-
    female(X),
    parent(X, Y).

% Recursive ancestor relationship
% Base case
ancestor(X, Y) :-
    parent(X, Y).

% Recursive case
ancestor(X, Y) :-
    parent(X, Z),
    ancestor(Z, Y).

% Grandparent relationship
grandparent(X, Y) :-
    parent(X, Z),
    parent(Z, Y),
    ancestor(X, Y).

% Grandfather relationship
grandfather(X, Y) :-
    male(X),
    grandparent(X, Y).

% Grandmother relationship
grandmother(X, Y) :-
    female(X),
    grandparent(X, Y).

% Sibling relationship
sibling(X, Y) :-
    parent(P, X),
    parent(P, Y),
    X \= Y.

% Brother relationship
brother(X, Y) :-
    male(X),
    sibling(X, Y).

% Sister relationship
sister(X, Y) :-
    female(X),
    sibling(X, Y).

% Cousin relationship
cousin(X, Y) :-
    parent(P1, X),
    parent(P2, Y),
    sibling(P1, P2),
    X \= Y,
    \+ sibling(X, Y).

% ==========================================
% 3. RECURSIVE DESCENDANT RELATIONSHIP
% ==========================================

% Base case
descendant(X, Y) :-
    parent(Y, X).

% Recursive case
descendant(X, Y) :-
    parent(Y, Z),
    descendant(X, Z).

% ==========================================
% 4. LOGICAL INFERENCE QUERIES
% ==========================================

% Find all children
children_of(Person, Children) :-
    findall(X, parent(Person, X), List),
    sort(List, Children).

% Find all siblings
siblings_of(Person, Siblings) :-
    findall(X, sibling(Person, X), List),
    sort(List, Siblings).

% Find all cousins
cousins_of(Person, Cousins) :-
    findall(X, cousin(Person, X), List),
    sort(List, Cousins).

% Find all grandparents
grandparents_of(Person, Grandparents) :-
    findall(X, grandparent(X, Person), List),
    sort(List, Grandparents).

% Find all ancestors
ancestors_of(Person, Ancestors) :-
    findall(X, ancestor(X, Person), List),
    sort(List, Ancestors).

% Find all descendants
descendants_of(Person, Descendants) :-
    findall(X, descendant(X, Person), List),
    sort(List, Descendants).

% ==========================================
% END OF PROGRAM
% ==========================================
