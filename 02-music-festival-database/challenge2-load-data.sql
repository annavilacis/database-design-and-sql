-- we converted the original table to the ExchangeRate one to facilitate the implementation of the requirements PART2

drop table if exists ExchangeRate;
create table ExchangeRate(
date date not null,
currency_code varchar(3) not null,
rate decimal(20,6),
primary key (date, currency_code)
);

create table ExchangeRateRaw (
    date varchar(20),
    USD varchar(20),
    JPY varchar(20),
    BGN varchar(20),
    CYP varchar(20),
    CZK varchar(20),
    DKK varchar(20),
    EEK varchar(20),
    GBP varchar(20),
    HUF varchar(20),
    LTL varchar(20),
    LVL varchar(20),
    MTL varchar(20),
    PLN varchar(20),
    ROL varchar(20),
    RON varchar(20),
    SEK varchar(20),
    SIT varchar(20),
    SKK varchar(20),
    CHF varchar(20),
    ISK varchar(20),
    NOK varchar(20),
    HRK varchar(20),
    RUB varchar(20),
    TRL varchar(20),
    TRY varchar(20),
    AUD varchar(20),
    BRL varchar(20),
    CAD varchar(20),
    CNY varchar(20),
    HKD varchar(20),
    IDR varchar(20),
    ILS varchar(20),
    INR varchar(20),
    KRW varchar(20),
    MXN varchar(20),
    MYR varchar(20),
    NZD varchar(20),
    PHP varchar(20),
    SGD varchar(20),
    THB varchar(20),
    ZAR varchar(20)
);


load data local infile '/Users/annavilacis/Documents/UNI/3r CURS/DATABASES/LAB02 - PART1-20251113/eurofxref-hist.csv'
into table ExchangeRateRaw
columns terminated by ','
optionally enclosed by '"'
lines terminated by '\n'
ignore 1 lines;

insert into ExchangeRate (date, currency_code, rate)
select str_to_date(date, '%Y-%m-%d'), 'USD', nullif(USD, 'N/A') from ExchangeRateRaw union all
select str_to_date(date, '%Y-%m-%d'), 'JPY', nullif(JPY, 'N/A') from ExchangeRateRaw union all
select str_to_date(date, '%Y-%m-%d'), 'BGN', nullif(BGN, 'N/A') from ExchangeRateRaw union all
select str_to_date(date, '%Y-%m-%d'), 'CYP', nullif(CYP, 'N/A') from ExchangeRateRaw union all
select str_to_date(date, '%Y-%m-%d'), 'CZK', nullif(CZK, 'N/A') from ExchangeRateRaw union all
select str_to_date(date, '%Y-%m-%d'), 'DKK', nullif(DKK, 'N/A') from ExchangeRateRaw union all
select str_to_date(date, '%Y-%m-%d'), 'EEK', nullif(EEK, 'N/A') from ExchangeRateRaw union all
select str_to_date(date, '%Y-%m-%d'), 'GBP', nullif(GBP, 'N/A') from ExchangeRateRaw union all
select str_to_date(date, '%Y-%m-%d'), 'HUF', nullif(HUF, 'N/A') from ExchangeRateRaw union all
select str_to_date(date, '%Y-%m-%d'), 'LTL', nullif(LTL, 'N/A') from ExchangeRateRaw union all
select str_to_date(date, '%Y-%m-%d'), 'LVL', nullif(LVL, 'N/A') from ExchangeRateRaw union all
select str_to_date(date, '%Y-%m-%d'), 'MTL', nullif(MTL, 'N/A') from ExchangeRateRaw union all
select str_to_date(date, '%Y-%m-%d'), 'PLN', nullif(PLN, 'N/A') from ExchangeRateRaw union all
select str_to_date(date, '%Y-%m-%d'), 'ROL', nullif(ROL, 'N/A') from ExchangeRateRaw union all
select str_to_date(date, '%Y-%m-%d'), 'RON', nullif(RON, 'N/A') from ExchangeRateRaw union all
select str_to_date(date, '%Y-%m-%d'), 'SEK', nullif(SEK, 'N/A') from ExchangeRateRaw union all
select str_to_date(date, '%Y-%m-%d'), 'SIT', nullif(SIT, 'N/A') from ExchangeRateRaw union all
select str_to_date(date, '%Y-%m-%d'), 'SKK', nullif(SKK, 'N/A') from ExchangeRateRaw union all
select str_to_date(date, '%Y-%m-%d'), 'CHF', nullif(CHF, 'N/A') from ExchangeRateRaw union all
select str_to_date(date, '%Y-%m-%d'), 'ISK', nullif(ISK, 'N/A') from ExchangeRateRaw union all
select str_to_date(date, '%Y-%m-%d'), 'NOK', nullif(NOK, 'N/A') from ExchangeRateRaw union all
select str_to_date(date, '%Y-%m-%d'), 'HRK', nullif(HRK, 'N/A') from ExchangeRateRaw union all
select str_to_date(date, '%Y-%m-%d'), 'RUB', nullif(RUB, 'N/A') from ExchangeRateRaw union all
select str_to_date(date, '%Y-%m-%d'), 'TRL', nullif(TRL, 'N/A') from ExchangeRateRaw union all
select str_to_date(date, '%Y-%m-%d'), 'TRY', nullif(TRY, 'N/A') from ExchangeRateRaw union all
select str_to_date(date, '%Y-%m-%d'), 'AUD', nullif(AUD, 'N/A') from ExchangeRateRaw union all
select str_to_date(date, '%Y-%m-%d'), 'BRL', nullif(BRL, 'N/A') from ExchangeRateRaw union all
select str_to_date(date, '%Y-%m-%d'), 'CAD', nullif(CAD, 'N/A') from ExchangeRateRaw union all
select str_to_date(date, '%Y-%m-%d'), 'CNY', nullif(CNY, 'N/A') from ExchangeRateRaw union all
select str_to_date(date, '%Y-%m-%d'), 'HKD', nullif(HKD, 'N/A') from ExchangeRateRaw union all
select str_to_date(date, '%Y-%m-%d'), 'IDR', nullif(IDR, 'N/A') from ExchangeRateRaw union all
select str_to_date(date, '%Y-%m-%d'), 'ILS', nullif(ILS, 'N/A') from ExchangeRateRaw union all
select str_to_date(date, '%Y-%m-%d'), 'INR', nullif(INR, 'N/A') from ExchangeRateRaw union all
select str_to_date(date, '%Y-%m-%d'), 'KRW', nullif(KRW, 'N/A') from ExchangeRateRaw union all
select str_to_date(date, '%Y-%m-%d'), 'MXN', nullif(MXN, 'N/A') from ExchangeRateRaw union all
select str_to_date(date, '%Y-%m-%d'), 'MYR', nullif(MYR, 'N/A') from ExchangeRateRaw union all
select str_to_date(date, '%Y-%m-%d'), 'NZD', nullif(NZD, 'N/A') from ExchangeRateRaw union all
select str_to_date(date, '%Y-%m-%d'), 'PHP', nullif(PHP, 'N/A') from ExchangeRateRaw union all
select str_to_date(date, '%Y-%m-%d'), 'SGD', nullif(SGD, 'N/A') from ExchangeRateRaw union all
select str_to_date(date, '%Y-%m-%d'), 'THB', nullif(THB, 'N/A') from ExchangeRateRaw union all
select str_to_date(date, '%Y-%m-%d'), 'ZAR', nullif(ZAR, 'N/A') from ExchangeRateRaw;


drop table ExchangeRateRaw;

