WITH RECURSIVE
t(x,y,z) AS (
 SELECT 3,value,value FROM generate_series(1,7)
 UNION ALL VALUES (1,4,6),(1,5,7),(2,4,5),(2,6,7)),
types AS (
 SELECT x,y,z,json_array(3,4,5,6,7,x,y,z) colors,json_array('r3','r4','r5','r6','r7','x','y','z') symbols,
 printf('(and (= ((_ extract 2 0) x) (_ bv%d 3)) (= ((_ extract 2 0) y) (_ bv%d 3)) (= ((_ extract 2 0) z) (_ bv%d 3))',x,y,z) prefix
 FROM t),
masks(x,y,z,prefix,colors,symbols,m,i,s,e) AS (
 SELECT x,y,z,prefix,colors,symbols,value,0,0,'' FROM types CROSS JOIN generate_series(1,254)
 UNION ALL
 SELECT x,y,z,prefix,colors,symbols,m,i+1,
 case when (m>>i)&1 then (s | (colors->>i)) - (s & (colors->>i)) else s end,
 case when (m>>i)&1 then case when e='' then symbols->>i else '(pl '||e||' '||(symbols->>i)||')' end else e end
 FROM masks WHERE i<8),
zeroes AS MATERIALIZED (SELECT prefix,m,e FROM masks WHERE i=8 AND s=0),
parts AS (
 SELECT a.prefix,a.m a,b.m b,c.m c,'(valid '||a.e||' '||b.e||' '||c.e||')' test
 FROM zeroes a JOIN zeroes b USING(prefix) JOIN zeroes c USING(prefix)
 WHERE a.m<b.m AND b.m<c.m AND (a.m & b.m)=0 AND c.m=255-a.m-b.m),
groups0 AS (
 SELECT prefix, prefix||' '||group_concat(test,' ')||')' fragment,count(*) n
 FROM (SELECT * FROM parts ORDER BY prefix,a,b,c) GROUP BY prefix),
src AS (SELECT cast(readfile('extra.smt2') AS text) f)
SELECT count(*),sum(n),sum(instr(f,fragment)>0), (length(f)-length(replace(f,'(valid ','')))/7
FROM groups0,src;
