genealogia([
    familia(padre(abraham), madre(mona), hijos([homero, herbert])),
    familia(padre(clancy), madre(jacqueline), hijos([marge, patty, selma])),
    familia(padre(homero), madre(marge), hijos([bart, lisa, maggie])),
    familia(padre(sin_padre), madre(selma), hijos([ling]))
]).

% Definiciones de género para las reglas
hombre(X) :- member(X, [abraham, homero, herbert, bart, clancy]).
mujer(X) :- member(X, [mona, marge, lisa, maggie, patty, selma, jacqueline, ling]).

/* 1. Relaciones Directas */
es_padre_de(P, Hijo) :-
    genealogia(L),
    member(familia(padre(P), _, hijos(Hijos)), L),
    member(Hijo, Hijos).

es_madre_de(M, Hijo) :-
    genealogia(L),
    member(familia(_, madre(M), hijos(Hijos)), L),
    member(Hijo, Hijos).

/* 2. Hijos e Hijas */
es_hijo_de(Hijo, Progenitor) :-
    (es_padre_de(Progenitor, Hijo) ; es_madre_de(Progenitor, Hijo)),
    hombre(Hijo).

es_hija_de(Hija, Progenitor) :-
    (es_padre_de(Progenitor, Hija) ; es_madre_de(Progenitor, Hija)),
    mujer(Hija).

/* 3. Hermanos (están en la misma lista de hijos) */
son_hermanos_generico(X, Y) :-
    genealogia(L),
    member(familia(_, _, hijos(Hijos)), L),
    member(X, Hijos),
    member(Y, Hijos),
    X \= Y.

/* 4. Abuelos */
es_abuelo_de(Abuelo, Nieto) :-
    hombre(Abuelo),
    es_padre_de(Abuelo, PadreOMadre),
    (es_padre_de(PadreOMadre, Nieto) ; es_madre_de(PadreOMadre, Nieto)).

/* 5. Tíos */
es_tio_de(Tio, Sobrino) :-
    hombre(Tio),
    son_hermanos_generico(Tio, Progenitor),
    (es_padre_de(Progenitor, Sobrino) ; es_madre_de(Progenitor, Sobrino)).