create role hr nosuperuser nocreatedb nocreaterole nologin;

create role programmers nosuperuser nocreatedb nocreaterole nologin;

create role gungun nosuperuser nocreatedb nocreaterole login password 'navneet';

revoke all on database hr from public;

grant gungun to navneet;

grant hr to programmers;

GRANT  connect on database hr to hr;

grant connect on database hr to programmers;



