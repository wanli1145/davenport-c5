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
SELECT terms FROM A ORDER BY terms;
