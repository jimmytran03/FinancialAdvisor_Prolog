% Financial Advisor
% code to get you started

% declare predicates and their arity
% not necessary, but avoids warnings

:- dynamic amount_saved/1.
:- dynamic dependents/1.
:- dynamic earnings/2.

invest_in(savings) :-
	earnings(_, unsteady), !.

invest_in(job) :-
	amount_saved(0),
	earnings(0, _), !.

invest_in(roullete) :-
	amount_saved(X),
	number(X),
	X > 50000, !.

invest_in(stocks) :-
	savings_account(adequate),
	income(adequate), !.

invest_in(combination) :-
	savings_account(adequate),
	income(inadequate), !.

invest_in(savings) :-
	savings_account(inadequate).

% rules 6 & 7
% The next rule uses cut !. The order of the following
% 2 clauses is important. The second one only fires if 
% the first one fails. Does not allow backtracking. 
% Cut ! prevents this.

savings_account(adequate) :-
	amount_saved(X),
	dependents(Y),
	minsavings(Y, MS),
	X > MS, !.

savings_account(inadequate).

minsavings(D, S) :-
	S is 5000 * D.
	
income(adequate) :- 
	earnings(X, steady),
	dependents(Y),
	minincome(Y, MI),
	X > MI, !.

income(inadequate).
	
minincome(D, I) :-
	I is 15000 + D * 4000.

getSavings :-
	write('Input savings amount '),
	read(S),
	assert(amount_saved(S)).

getEarnings :-
	write('Input Income '),
	read(I),
	write('Input steady or unsteady '),
	read(Status),
	assert(earnings(I, Status)).

getDependents :-
	write('Input number of dependents '),
	read(D),
	assert(dependents(D)).

%  go is to run the whole program, makes it easier
go :- 
	getSavings,
	getDependents,
	getEarnings,

	% missing code
	invest_in(X),
	write('Invest in '), write(X), 
	earnings(_, Status),
	explain_reason(X, Status),
	cleanInputs, !.

% If the first attempt at go fails, Prolog will 
% backtract and try this instead
go :- 
	write('Cannot currently advise you'),
	cleanInputs.

explain_reason(savings, unsteady) :-
	write(' because income is unsteady, save up in case of emergency!!').

explain_reason(job, _) :-
	write(' because you have no savings and no income - time to look for a job buddy!').

explain_reason(savings, steady) :-
	savings_account(SAVINGS),
	income(INCOME),
	format(' because savings are ~w and income is ~w.', [SAVINGS, INCOME]).

explain_reason(stocks, _) :-
	savings_account(SAVINGS),
	income(INCOME),
	format(' because savings are ~w and income is ~w.', [SAVINGS, INCOME]).

explain_reason(combination, _) :-
	savings_account(SAVINGS),
	income(INCOME),
	format(' because savings are ~w and income is ~w.', [SAVINGS, INCOME]).

explain_reason(roullete, _) :-
	write(', put it all on RED!!').

cleanInputs :-
	retractall(amount_saved(_)),
	retractall(dependents(_)),
	retractall(earnings(_, _)).