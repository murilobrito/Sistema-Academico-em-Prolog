%cursos
curso(1, informatica).
curso(2, eletro_eletronica).

%mateira
% materia(Codigo, Nome, AulasSemana)
materia(1, tecnicas_de_programacao, 8).
materia(2, programacao_orientada_a_objetos, 5).
materia(3, estruturas_de_dados, 4).
materia(4, topicos_em_metodologias_de_programacao, 3).
materia(5, circuitos_eletricos, 4).
materia(6, eletronica_digital, 5).
materia(7, arquitetura_de_computadores, 6).
materia(8, microcontroladores, 4).

%curriculo
% curriculo(Curso, ListaDeMaterias)
curriculo(1, [1,2,3,4]).
curriculo(2, [5,6,7,8]).

%alunos
aluno(12808, jose).
aluno(12080, marcos).
aluno(12909, joao).
aluno(12090, ana).
aluno(99999, teste).

%cursa o que
cursa(12909, 1).
cursa(12080, 2).
cursa(12090, 2).
cursa(12808, 1).
cursa(11111, 1).

%historicos
% item(Materia, Semestre, Ano, Nota, Frequencia)
historico(12808, [
    item(1,1,2012,3.0,0.77),
    item(1,2,2013,6.5,0.90),
    item(5,1,2014,8.0,0.80)
]).

historico(12909, [
    item(1,1,2012,7.0,0.80),
    item(2,2,2013,8.5,0.80),
    item(3,1,2014,5.0,0.75)
]).

historico(12080, [
    item(5,1,2012,6.0,0.70),
    item(5,2,2013,7.5,0.90),
    item(6,1,2014,5.0,0.90)
]).

historico(12090, [
    item(7,1,2012,6.0,0.75),
    item(8,2,2014,8.0,0.89)
]).

historico(11111, [
    item(1,1,2020,7.0,0.80),
    item(2,1,2020,8.0,0.90),
    item(3,1,2020,6.0,0.75),
    item(4,1,2020,9.0,0.85)
]).

% Item 1.

existe(X, [X|_]).

existe(X, [_|Resto]) :-
    existe(X, Resto).
    
passou(RA, CM) :-
    historico(RA, Itens),
    existe(item(CM,_,_,Nota,Freq), Itens),
    Nota >= 5.0,
    Freq >= 0.75.

passou_em_todas(_, []).
passou_em_todas(RA, [E|R]) :-
    passou(RA, E),
    passou_em_todas(RA, R).

concluiu(RA, CC) :-
    cursa(RA, CC),
    curriculo(CC, Materias),
    passou_em_todas(RA, Materias).


% Item 2.

falta_codigos(_, [], []).
falta_codigos(RA, [M|R], Faltam) :-
    passou(RA, M),
    !,
    falta_codigos(RA, R, Faltam).
falta_codigos(RA, [M|R], [M|Faltam]) :-
    falta_codigos(RA, R, Faltam).


converte_nomes([], []).
converte_nomes([C|R], [N|RN]) :-
    materia(C, N, _),
    converte_nomes(R, RN).

falta(RA, CC, OQUE) :-
    curriculo(CC, Materias),
    falta_codigos(RA, Materias, CodigosFaltantes),
    converte_nomes(CodigosFaltantes, OQUE).	

% Item 3.

pertence(X, [X|_]).
pertence(X, [_|T]) :- pertence(X, T).

materias_aprovadas(_, [], []).
materias_aprovadas(RA, [item(CM,_,_,Nota,Freq)|T], [CM|R]) :-
    Nota >= 5.0,
    Freq >= 0.75,
    materias_aprovadas(RA, T, R).
materias_aprovadas(RA, [item(_,_,_,Nota,Freq)|T], R) :-
    ( Nota < 5.0 ; Freq < 0.75 ),
    materias_aprovadas(RA, T, R).

extra_lista([], _, []).
extra_lista([CM|T], Curriculo, [NM|R]) :-
    \+ pertence(CM, Curriculo),
    materia(CM, NM, _),
    extra_lista(T, Curriculo, R).
extra_lista([CM|T], Curriculo, R) :-
    pertence(CM, Curriculo),
    extra_lista(T, Curriculo, R).

extra(RA, CC, Quais) :-
    historico(RA, Itens),
    materias_aprovadas(RA, Itens, Aprovadas),
    curriculo(CC, Curriculo),
    extra_lista(Aprovadas, Curriculo, Quais).

% Item 4.

conta_cumpridas(_, [], 0).
conta_cumpridas(RA, [CM|T], N) :-
    passou(RA, CM), !,
    conta_cumpridas(RA, T, N1),
    N is N1 + 1.
conta_cumpridas(RA, [_|T], N) :-
    conta_cumpridas(RA, T, N).

tamanho([], 0).
tamanho([_|T], N) :-
    tamanho(T, N1),
    N is N1 + 1.

jafoi(CC, RA, Quanto) :-
    curriculo(CC, Curriculo),
    tamanho(Curriculo, Total),
    Total > 0,
    conta_cumpridas(RA, Curriculo, Cumpridas),
    Quanto is (Cumpridas / Total) * 100.0.
