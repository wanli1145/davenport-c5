WITH
L(id,V,omit,r,l0,l1,l2,l3,x0,x1,x2,x3,x4,x5,w0,w1,w2,r3,r4,r5,r6,r7) AS (
 SELECT key+1, value->>'V', value->>'omit', 2+json_array_length(value->'acceptedSplits'),
 (value->>'$.o.L[0]')+8*(value->>'$.val[0]'),
 (value->>'$.o.L[1]')+8*(value->>'$.val[1]'),
 (value->>'$.o.L[2]')+8*(value->>'$.val[2]'),
 (value->>'$.o.L[3]')+8*(value->>'$.val[3]'),
 (value->>'$.o.X[0]')+8*(value->>'$.val[4]'),
 (value->>'$.o.X[1]')+8*(value->>'$.val[5]'),
 (value->>'$.o.X[2]')+8*(value->>'$.val[6]'),
 (value->>'$.o.X[3]')+8*(value->>'$.val[7]'),
 (value->>'$.o.X[4]')+8*(value->>'$.val[8]'),
 (value->>'$.o.X[5]')+8*(value->>'$.val[9]'),
 (value->>'$.o.W[0]')+8*(value->>'$.val[10]'),
 (value->>'$.o.W[1]')+8*(value->>'$.val[11]'),
 (value->>'$.o.W[2]')+8*(value->>'$.val[12]'),
 3,4,5,6+8*(value->>'i'),7+8*(value->>'j')
 FROM json_each(CAST(readfile('roster.json') AS TEXT))),
C(axis,m) AS (VALUES(0,4),(1,8),(2,8)),
D AS (SELECT id,V,omit,r,axis,m,2*((l0>>axis)&1)+case when axis>0 then 4*((l0>>(axis+2))&1) else 0 end as l0,
2*((l1>>axis)&1)+case when axis>0 then 4*((l1>>(axis+2))&1) else 0 end as l1,
2*((l2>>axis)&1)+case when axis>0 then 4*((l2>>(axis+2))&1) else 0 end as l2,
2*((l3>>axis)&1)+case when axis>0 then 4*((l3>>(axis+2))&1) else 0 end as l3,
2*((x0>>axis)&1)+case when axis>0 then 4*((x0>>(axis+2))&1) else 0 end as x0,
2*((x1>>axis)&1)+case when axis>0 then 4*((x1>>(axis+2))&1) else 0 end as x1,
2*((x2>>axis)&1)+case when axis>0 then 4*((x2>>(axis+2))&1) else 0 end as x2,
2*((x3>>axis)&1)+case when axis>0 then 4*((x3>>(axis+2))&1) else 0 end as x3,
2*((x4>>axis)&1)+case when axis>0 then 4*((x4>>(axis+2))&1) else 0 end as x4,
2*((x5>>axis)&1)+case when axis>0 then 4*((x5>>(axis+2))&1) else 0 end as x5,
2*((w0>>axis)&1)+case when axis>0 then 4*((w0>>(axis+2))&1) else 0 end as w0,
2*((w1>>axis)&1)+case when axis>0 then 4*((w1>>(axis+2))&1) else 0 end as w1,
2*((w2>>axis)&1)+case when axis>0 then 4*((w2>>(axis+2))&1) else 0 end as w2,
2*((r3>>axis)&1)+case when axis>0 then 4*((r3>>(axis+2))&1) else 0 end as r3,
2*((r4>>axis)&1)+case when axis>0 then 4*((r4>>(axis+2))&1) else 0 end as r4,
2*((r5>>axis)&1)+case when axis>0 then 4*((r5>>(axis+2))&1) else 0 end as r5,
2*((r6>>axis)&1)+case when axis>0 then 4*((r6>>(axis+2))&1) else 0 end as r6,
2*((r7>>axis)&1)+case when axis>0 then 4*((r7>>(axis+2))&1) else 0 end as r7 FROM L CROSS JOIN C),
P AS (SELECT *, ((l0+l1-w0+8)%m)/2 s0, ((l0+l2-w1+8)%m)/2 s1, ((l2+l3-w0+8)%m)/2 s3 FROM D),
Q AS (SELECT *, (l0-s0-s1+16)%m s2, (l2-s1-s3+16)%m s5 FROM P),
T AS (SELECT *, (l1-s0-s5+16)%m s4 FROM Q),
E AS (SELECT *,value e FROM T CROSS JOIN generate_series(0,2)),
Rows0 AS (SELECT id,V,omit,r,axis,m,e,
s0 b0,s1 b1,s2 b2,s3 b3,s4 b4,s5 b5,
case when r>3 then r3 else r4 end b6,
case when r>4 then r4 else r5 end b7,
case when r>5 then r5 else r6 end b8,
case when r>6 then r6 else r7 end b9,
(case e when 0 then x0-s0 when 1 then x1-s1 else x2-s2 end + 8)%m b10,
(case e when 0 then x3-s3 when 1 then x4-s4 else x5-s5 end + 8)%m b11,
case r when 3 then r3 when 4 then r4 when 5 then r5 when 6 then r6 else r7 end b12
FROM E),
Masks as (
 SELECT *, p/67108864 e, p/16384%4096 A, p/4%4096 B, p%4 tag FROM cert
),
Components AS (
 SELECT t.id,t.w,t.tag,t.A,t.B,t.e,j.r original,t.r chosen,j.axis,j.m,j.V,j.omit,
 case j.axis when 0 then w%4 when 1 then w/4%8 else w/32 end z,
 j.b12 split,
 ((t.A >> 0) & 1)*b0+((t.A >> 1) & 1)*b1+((t.A >> 2) & 1)*b2+((t.A >> 3) & 1)*b3+((t.A >> 4) & 1)*b4+((t.A >> 5) & 1)*b5+((t.A >> 6) & 1)*b6+((t.A >> 7) & 1)*b7+((t.A >> 8) & 1)*b8+((t.A >> 9) & 1)*b9+((t.A >> 10) & 1)*b10+((t.A >> 11) & 1)*b11 as y0,
 ((t.B >> 0) & 1)*b0+((t.B >> 1) & 1)*b1+((t.B >> 2) & 1)*b2+((t.B >> 3) & 1)*b3+((t.B >> 4) & 1)*b4+((t.B >> 5) & 1)*b5+((t.B >> 6) & 1)*b6+((t.B >> 7) & 1)*b7+((t.B >> 8) & 1)*b8+((t.B >> 9) & 1)*b9+((t.B >> 10) & 1)*b10+((t.B >> 11) & 1)*b11 as y1,
 (((4095-A-B) >> 0) & 1)*b0+(((4095-A-B) >> 1) & 1)*b1+(((4095-A-B) >> 2) & 1)*b2+(((4095-A-B) >> 3) & 1)*b3+(((4095-A-B) >> 4) & 1)*b4+(((4095-A-B) >> 5) & 1)*b5+(((4095-A-B) >> 6) & 1)*b6+(((4095-A-B) >> 7) & 1)*b7+(((4095-A-B) >> 8) & 1)*b8+(((4095-A-B) >> 9) & 1)*b9+(((4095-A-B) >> 10) & 1)*b10+(((4095-A-B) >> 11) & 1)*b11 as y2
 FROM Masks t JOIN Rows0 j ON t.id=j.id AND t.e=j.e
),
Sums AS (
 SELECT *, y0%m u, (y1+z)%m secondres, (y2+split-z+32)%m c
 FROM Components
),
Tests AS (
 SELECT id,w,A,B,tag,V,omit, count(*) nc, sum(u%4+secondres%4+c%4) bad_residues,
 sum((u/4)*axis) ca, sum((secondres/4)*axis) cb, sum((c/4)*axis) cc,
 sum(original<>chosen) bad_label
 FROM Sums GROUP BY id,w
)
select 'certificates', count(*), count(distinct id*256+w),
 sum(id not between 1 and 64 or w not between 0 and 255 or (w & 37)=0) AS bad_id_or_w,
 sum(p<0 or e>2 or A=0 or (A&B)<>0) AS bad_masks FROM Masks
union all
select 'block checks',count(*),sum(nc<>3 or bad_label<>0),sum(bad_residues<>0 or cb<>tag),
 sum(ca<>0 and cb<>0 and cc<>0 and (ca=omit)+(cb=omit)+(cc=omit)<2)
FROM Tests;
