WITH files AS (
 SELECT cast(readfile('extra.smt2') AS text) ex,
        cast(readfile('roster.smt2') AS text) roster),
r AS (
 SELECT key+1 id, value obj,
 json_array(value->>'d',value->>'V',value->>'omit',value->>'i',value->>'j') hdr,
 json_array('d','V','O','i6','i7','l0','l1','l2','l3','x0','x1','x2','x3','x4','x5','w0','w1','w2') names
 FROM json_each(cast(readfile('roster.json') AS text))),
entries AS (
 SELECT id, value k, names->>value nm, case when value=0 then 3 when value<5 then 2 else 5 end width,
 CASE WHEN value<5 THEN hdr->>value ELSE 8*((obj->'val')->>(value-5))+
 CASE WHEN value<9 THEN (obj->'$.o.L')->>(value-5) WHEN value<15 THEN (obj->'$.o.X')->>(value-9)
 ELSE (obj->'$.o.W')->>(value-15) END END n
 FROM r CROSS JOIN generate_series(0,17)),
rows AS (
 SELECT id, '(and ' || group_concat(printf('(= %s (_ bv%d %d))',nm,n,width),' ') || ')' conjunction,
 sum(n is null or n<0 or n >= (1 << width) or (k=0 and n<>1)) bad
 FROM (SELECT * FROM entries ORDER BY id,k) GROUP BY id)
SELECT count(*), count(distinct conjunction), sum(bad),
 sum(instr(ex,'(assert (not '||conjunction||'))')>0),
 sum(instr(roster,'(assert '||conjunction||')')>0)
FROM rows, files;
