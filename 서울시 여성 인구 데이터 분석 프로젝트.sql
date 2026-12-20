use population;

create or replace view seoul as
select* 
from local_statistics
where 시도명='서울특별시';


describe local_statistics;
select* from seoul limit 10;
select distinct 시군구명 from seoul;

select count(*) as 행정동수,
count(distinct(시군구명)) as 구수,
sum(계<>남자+여자)as 불일치수
from seoul;


select 시군구명,
sum(계) as 1인가구수,
sum(남자)as 남성,
sum(여자)as 여성,
round(sum(남자)/sum(계)*100,1)as 남성비율,
round(sum(여자)/sum(계)*100,1)as 여성비율
from seoul
group by 시군구명
order by 여성 desc;


select s.시군구명 as 구,
sum(`10세여자`+`11세여자`+`12세여자`+`13세여자`+`14세여자`+`15세여자`+`16세여자`+
`17세여자`+`18세여자`+`19세여자`)as 10대,
sum(`20세여자`+`21세여자`+`22세여자`+`23세여자`+`24세여자`+`25세여자`+`26세여자`+
`27세여자`+`28세여자`+`29세여자`)as 20대,
sum(`30세여자`+`31세여자`+`32세여자`+`33세여자`+`34세여자`+`35세여자`+`36세여자`+
`37세여자`+`38세여자`+`39세여자`)as 30대,
sum(`40세여자`+`41세여자`+`42세여자`+`43세여자`+`44세여자`+`45세여자`+`46세여자`+
`47세여자`+`48세여자`+`49세여자`)as 40대,
sum(`50세여자`+`51세여자`+`52세여자`+`53세여자`+`54세여자`+`55세여자`+`56세여자`+
`57세여자`+`58세여자`+`59세여자`)as 50대,
sum(`60세여자`+`61세여자`+`62세여자`+`63세여자`+`64세여자`+`65세여자`+`66세여자`+
`67세여자`+`68세여자`+`69세여자`)as 60대,
sum(`70세여자`+`71세여자`+`72세여자`+`73세여자`+`74세여자`+`75세여자`+`76세여자`+
`77세여자`+`78세여자`+`79세여자`)as 70대,
sum(`80세여자`+`81세여자`+`82세여자`+`83세여자`+`84세여자`+`85세여자`+`86세여자`+
`87세여자`+`88세여자`+`89세여자`)as 80대,
sum(`90세여자`+`91세여자`+`92세여자`+`93세여자`+`94세여자`+`95세여자`+`96세여자`+
`97세여자`+`98세여자`+`99세여자`)as 90대,
sum(`100세여자`+`101세여자`+`102세여자`+`103세여자`+`104세여자`+`105세여자`+`106세여자`+
`107세여자`+`108세여자`+`109세여자`+`110세이상 여자`)as 100세이상
from seoul s
join(select 시군구명
from seoul
group by 시군구명
order by sum(여자) desc
limit 5)t
on s.시군구명=t.시군구명
group by s.시군구명
order by sum(s.여자) desc;


select count(distinct 자치구_코드_명) as 구수,
       min(기준_년분기_코드) as 시작,
       max(기준_년분기_코드) as 끝
from 전처리;


select count(*) as 일치구수
from (select distinct 시군구명 from seoul) r
join (select distinct 자치구_코드_명 from 전처리) s
  on r.시군구명 = s.자치구_코드_명;


select s.서비스_업종_코드_명 as 업종,
s.자치구_코드_명 as 구,
round(s.여성_매출_금액 / 100000000.0, 1) as 여성매출_억
from 전처리 s
join (select 시군구명
      from seoul
      group by 시군구명
      order by sum(여자) desc
      limit 5) t
  on s.자치구_코드_명 = t.시군구명
where s.기준_년분기_코드 = 20253
  and s.서비스_업종_코드_명 in ('화장품','일반의류','커피-음료')
order by 업종, s.여성_매출_금액 desc;


select s.서비스_업종_코드_명 as 업종,
s.자치구_코드_명 as 구,
round(s.여성_매출_금액 / 100000000.0, 1) as 여성매출_억
from 전처리 s
join (select 시군구명
      from seoul
      group by 시군구명
      order by sum(여자) / sum(계) desc
      limit 5) t
  on s.자치구_코드_명 = t.시군구명
where s.기준_년분기_코드 = 20253
  and s.서비스_업종_코드_명 in ('화장품','일반의류','커피-음료')
order by 업종, s.여성_매출_금액 desc;


select 서비스_업종_코드_명 as 업종,
round(sum(여성_매출_금액) / 100000000.0, 1) as 수상위3개구_합계_억
from 전처리
where 기준_년분기_코드 = 20253
  and 서비스_업종_코드_명 in ('화장품','일반의류','커피-음료')
  and 자치구_코드_명 in ('관악구','강서구','송파구')
group by 서비스_업종_코드_명;

select 서비스_업종_코드_명 as 업종,
round(sum(여성_매출_금액) / 100000000.0, 1) as 비율상위3개구_합계_억
from 전처리
where 기준_년분기_코드 = 20253
  and 서비스_업종_코드_명 in ('화장품','일반의류','커피-음료')
  and 자치구_코드_명 in ('마포구','노원구','서대문구')
group by 서비스_업종_코드_명;




