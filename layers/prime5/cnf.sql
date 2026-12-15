WITH RECURSIVE
V AS (SELECT value n, value%5 x, value/5 y, (1<<( ((5-value%5)%5)+5*((5-value/5)%5))) inv FROM generate_series(1,24)), 
R(i,last,terms,s1,s2,s3,s4) AS (
 SELECT 2,1,char(66,70),34,64,0,0
 UNION ALL
 SELECT i+1,n,terms||char(65+n),s1|(1<<n),s2|(SELECT coalesce(sum(1<<(((u.value%5+x)%5)+5*((u.value/5+y)%5))),0) FROM generate_series(0,24) u WHERE (s1>>u.value)&1), s3|(SELECT coalesce(sum(1<<(((u.value%5+x)%5)+5*((u.value/5+y)%5))),0) FROM generate_series(0,24) u WHERE (s2>>u.value)&1),s4|(SELECT coalesce(sum(1<<(((u.value%5+x)%5)+5*((u.value/5+y)%5))),0) FROM generate_series(0,24) u WHERE (s3>>u.value)&1)
 FROM R CROSS JOIN V WHERE i<11 and n>=last and ((s1|s2|s3|s4)&inv)=0
), 
L AS MATERIALIZED (SELECT *,13-i k FROM R WHERE i>=9),
O AS MATERIALIZED (SELECT terms,n,length(terms)-length(replace(terms,char(65+n),'')) cnt FROM L CROSS JOIN V),
A AS MATERIALIZED (SELECT * FROM L WHERE terms IN (SELECT terms FROM O GROUP BY terms HAVING max(case n when 1 then cnt else 0 end)=max(cnt) AND max(case n when 5 then cnt else 0 end)=max(case when n>=5 then cnt else 0 end)))
,
pow25(j,w) AS (SELECT 0,1 UNION ALL SELECT j+1,w*25 FROM pow25 WHERE j<10),
pos AS MATERIALIZED (
 SELECT A.terms,1<<g.value bit,unicode(substr(A.terms,g.value+1,1))-65 val,w
 FROM A CROSS JOIN generate_series(0,10) g JOIN pow25 ON j=instr(A.terms,substr(A.terms,g.value+1,1))-1
 WHERE g.value<A.i),
B AS MATERIALIZED (
 SELECT A.terms,g.value m,sum(pos.val%5)%5+5*(sum(pos.val/5)%5) n,sum(pos.w) code
 FROM A CROSS JOIN generate_series(1,(1<<A.i)-1) g JOIN pos ON pos.terms=A.terms
 WHERE (g.value&pos.bit)<>0 GROUP BY A.terms,g.value),
Z AS MATERIALIZED (SELECT terms,m red FROM B WHERE n=0),
Y AS MATERIALIZED (SELECT DISTINCT terms,n FROM Z JOIN B USING(terms) WHERE (red & m)=0),
F AS MATERIALIZED (SELECT A.terms,A.k,V.n,x,y FROM A CROSS JOIN V LEFT JOIN Y ON Y.terms=A.terms AND Y.n=V.n WHERE Y.n is null),
R0 AS MATERIALIZED (SELECT terms,k,i FROM A),
c1 AS MATERIALIZED (SELECT DISTINCT B.terms,B.n,code FROM B LEFT JOIN F ON F.terms=B.terms AND F.n=B.n WHERE B.n=0 OR F.n IS NOT NULL),
dif AS MATERIALIZED (SELECT distinct a.terms,a.n,a.code-b.code d FROM c1 a JOIN c1 b ON a.terms=b.terms AND a.n=b.n WHERE a.code>b.code),
ds0 AS MATERIALIZED (SELECT terms,d FROM dif UNION SELECT terms,code d FROM c1 WHERE n=0),
ds AS MATERIALIZED (SELECT terms,d FROM ds0 UNION select a.terms,abs(a.d-b.d) d FROM ds0 a JOIN ds0 b USING(terms) WHERE a.d>b.d),
sums AS MATERIALIZED (SELECT a.terms,a.d l,b.d r,c.d v FROM ds0 a JOIN ds b ON a.terms=b.terms JOIN ds c ON c.terms=a.terms AND c.d=a.d+b.d),
lines0 AS MATERIALIZED (SELECT F.terms,F.k,F.n,V.n ell FROM F JOIN R0 USING(terms,k) CROSS JOIN V WHERE (V.x*F.x+V.y*F.y)%5=1),
lines AS MATERIALIZED (SELECT terms,k,ell,sum(1<<n) m FROM lines0 GROUP BY terms,ell),
p0(terms,k,i,ell,m) AS (SELECT terms,k,1,ell,m FROM lines UNION ALL SELECT p0.terms,p0.k,p0.i+1,lines.ell,p0.m|lines.m FROM p0 JOIN lines USING(terms,k) WHERE p0.i<p0.k AND lines.ell>=p0.ell AND (p0.m|lines.m)<>p0.m),
p1 AS (SELECT terms,sum(1<<n) allm FROM F JOIN R0 USING(terms) GROUP BY terms),
p2 AS MATERIALIZED (SELECT distinct terms,allm-m holes FROM p0 JOIN p1 USING(terms)),
Uni(l) AS (SELECT value FROM generate_series(1,31) WHERE value&1),
poly4 AS (SELECT R0.terms,sum(case when ((a.l>>F.x)&1)<>((r.value>>F.y)&1) then (1<<F.n) else 0 end) holes
FROM R0 JOIN F using(terms) CROSS JOIN Uni a CROSS JOIN generate_series(0,30,2) r WHERE R0.k=4  GROUP BY R0.terms,a.l,r.value
UNION ALL SELECT R0.terms,sum(case when ((a.l>>F.y)&1)<>((r.value>>F.x)&1) then (1<<F.n) else 0 end) holes
FROM R0 JOIN F using(terms) CROSS JOIN Uni a CROSS JOIN generate_series(0,30,2) r WHERE R0.k=4  GROUP BY R0.terms,a.l,r.value),
poly3 AS (SELECT R0.terms,sum(case when ((F.x*(F.x-1)*(F.x-2)+(F.y-2)*(F.y-3)*(F.y-4))%5)<>0 then 1<<F.n else 0 end) holes FROM R0 JOIN F USING(terms) WHERE R0.k=3 GROUP BY R0.terms
UNION ALL SELECT R0.terms,sum(case when ((F.y*(F.y-1)*(F.y-2)+(F.x-2)*(F.x-3)*(F.x-4))%5)<>0 then 1<<F.n else 0 end) holes FROM R0 JOIN F USING(terms) WHERE R0.k=3 GROUP BY R0.terms),
special AS (SELECT R0.terms,sum(case when (((F.x-2)*(F.x-3)*(F.x-4)*(4-F.y-2*F.x)+(F.y-4)*(F.y-2)*(F.y-1)*F.y)%5)<>0 then 1<<F.n else 0 end) holes FROM R0 JOIN F USING(terms) WHERE R0.k=4 GROUP BY R0.terms
UNION ALL SELECT R0.terms,sum(case when ((F.x*(F.x-1)*(F.x-2)*(3*F.x+2-F.y)+F.y*F.y*F.y*F.y-1)%5)<>0 then 1<<F.n else 0 end) holes FROM R0 JOIN F USING(terms) WHERE R0.k=4 GROUP BY R0.terms
UNION ALL SELECT R0.terms,sum(case when ((F.y*(F.y-1)*(F.y-2)*(3*F.y+2-F.x)+F.x*F.x*F.x*F.x-1)%5)<>0 then 1<<F.n else 0 end) holes FROM R0 JOIN F USING(terms) WHERE R0.k=4 GROUP BY R0.terms),
p3 AS MATERIALIZED (SELECT * FROM p2 UNION SELECT terms,holes FROM special UNION SELECT terms,holes FROM poly4 UNION SELECT terms,holes FROM poly3),

sel AS MATERIALIZED (SELECT terms, row_number() OVER(ORDER BY terms) id FROM R0),
tag AS MATERIALIZED (SELECT terms,d, 5150+row_number() OVER(ORDER BY terms,d) j FROM ds),
col AS MATERIALIZED (SELECT terms,n,206+24*(id-1)+n j FROM sel JOIN F USING(terms)),
tri AS MATERIALIZED (SELECT a.terms,sel.id i,a.j aa,b.j bb,c.j cc FROM sums s JOIN tag a ON a.terms=s.terms AND a.d=s.l JOIN tag b ON b.terms=s.terms AND b.d=s.r JOIN tag c ON c.terms=s.terms AND c.d=s.v JOIN sel ON sel.terms=s.terms),
stats AS (
 SELECT (SELECT max(j) FROM tag) nv,
 1+(SELECT count(*) FROM c1 WHERE n=0)+(SELECT count(*) FROM dif)+3*(SELECT count(*) FROM tri)+(SELECT count(*) FROM p3) nc)
SELECT printf('p cnf %d %d',nv,nc) FROM stats
UNION ALL 
SELECT group_concat(id,' ')||' 0' FROM sel
UNION ALL
SELECT printf('-%d -%d 0',sel.id,tag.j) FROM c1 JOIN sel USING(terms) JOIN tag ON tag.terms=c1.terms AND tag.d=c1.code WHERE c1.n=0
UNION ALL
SELECT printf('-%d %d 0',sel.id,tag.j) FROM dif JOIN sel USING(terms) JOIN tag USING(terms,d) WHERE dif.n=0
UNION ALL
SELECT printf('-%d -%d %d 0',sel.id,col.j,tag.j) FROM dif JOIN sel USING(terms) JOIN tag USING(terms,d) JOIN col USING(terms,n) WHERE dif.n!=0
UNION ALL
SELECT printf('-%d -%d -%d %d 0',i,aa,bb,cc) FROM tri
UNION ALL
SELECT printf('-%d -%d -%d %d 0',i,aa,cc,bb) FROM tri
UNION ALL
SELECT printf('-%d -%d -%d %d 0',i,bb,cc,aa) FROM tri
UNION ALL
SELECT '-'||id||' '||coalesce((SELECT group_concat(j,' ') FROM col WHERE col.terms=p3.terms AND ((p3.holes>>col.n)&1)!=0),'')||' 0' FROM p3 JOIN sel USING(terms);
