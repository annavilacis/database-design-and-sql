SET FOREIGN_KEY_CHECKS = 0;

drop table if exists User;
drop table if exists Worker;
drop table if exists CleaningStaff;
drop table if exists RoomsCleaned;
drop table if exists ReceptionStaff;
drop table if exists SalesStaff;
drop table if exists Traveler;
drop table if exists FidelityCard;
drop table if exists Wishlist;
drop table if exists WishlistHotel;
drop table if exists Address;
drop table if exists City;
drop table if exists Country;
drop table if exists Hotel;
drop table if exists Arrival;
drop table if exists Rooms;
drop table if exists Payment;
drop table if exists HotelPayment;
drop table if exists FlightPayment;
drop table if exists ActivityPayment;
drop table if exists Refund;
drop table if exists Flights;
drop table if exists Activity;
drop table if exists Review;
drop table if exists Package;

SET FOREIGN_KEY_CHECKS = 1;

create table User(
id int unsigned auto_increment primary key,
documentation_num varchar(20) unique not null,
documentation_type enum('DNI', 'Passport', 'NIF', 'ID') not null,
email varchar(30) unique not null,
phone_number varchar(20) unique ,
password varchar(255) not null,
age  tinyint unsigned not null,
name varchar(15) not null,
surname varchar(15) null,
nationality varchar(15),
address_id int unsigned
);

create table Worker(
worker_id int unsigned primary key,
ssnum varchar(20) unique not null,
hire_date date not null,
supervisor int unsigned null
);

create table CleaningStaff(
cleaner_id int unsigned primary key,
shift enum('Morning', 'Afternoon', 'Night') not null
);

create table RoomsCleaned(
room_num int unsigned,
cleaner_id int unsigned,
date_cleaned date not null,
minutes_spent smallint unsigned not null,
primary key(room_num, cleaner_id)
);

create table ReceptionStaff(
receptionist_id int unsigned primary key,
acces_level tinyint unsigned not null check(acces_level between 1 and 5)
);

create table SalesStaff(
saler_id int unsigned primary key,
ms_quota decimal(10,2) unsigned default 0
);

create table Traveler(
traveler_id int unsigned primary key
);

create table FidelityCard(
barcode varchar(20) primary key,
traveler_id int unsigned not null,
level enum('bronze', 'silver','gold','platinum') not null
);

create table Wishlist(
wishlist_id int unsigned auto_increment,
barcode varchar(20),
name varchar(20) not null,
is_private bool default false,
primary key(wishlist_id, barcode)
);

create table WishlistHotel(
wishlist_id int unsigned,
hotel_id int unsigned,
primary key(wishlist_id, hotel_id)
);

create table Address(
address_id int unsigned auto_increment primary key,
street varchar(30) not null,
city varchar(20) null,
door_num int,
floor int
);

create table City(
city_name varchar(20) primary key,
latitude float null,
longitude float null,
country_name varchar(20) not null
);

create table Country(
country_name varchar(20) primary key,
total_population bigint unsigned,
safety_score tinyint unsigned not null check(safety_score between 1 and 10)
);

create table Hotel(
hotel_id int unsigned auto_increment primary key,
hotel_name varchar(30) not null,
hotel_chain varchar(20),
address_id int unsigned  null,
stars_number tinyint unsigned not null check(stars_number between 1 and 5),
users_rating decimal(2,1) unsigned not null,
type enum('Hostel', 'Hotel', 'B&B', 'Apartment'),
is_wifi bool not null default false,
is_pool bool not null  default false,
is_spa bool not null  default false,
is_kitchen bool not null  default false
);

create table Arrival(
arr_id int unsigned auto_increment primary key,
reception_id int unsigned  null,
arrival_datetime datetime not null,
room_number int unsigned not null,
hotel_id int unsigned not null,
departure_date date not null,
traveler_id int unsigned not null
);

create table Rooms(
room_num int unsigned,
hotel_id int unsigned,
room_type enum('single', 'double', 'suite', 'shared') not null,
key_type enum('classic', 'code', 'nfc'),
is_air bool not null default false,
is_TV bool not null default false,
is_prvt_bathroom bool not null default false,
primary key(room_num, hotel_id)
);

create table Payment(
payment_id int unsigned auto_increment primary key,
payment_type enum('transfer', 'bizum', 'paypal', 'credit card') not null,
is_verified bool not null default false,
transaction_date date not null, 
total_amount decimal(10,2) unsigned not null,
payer_id int unsigned not null
);

create table HotelPayment(
h_payment_id int unsigned primary key,
room_type enum('single', 'double', 'suite', 'shared') not null,
hotel_id int unsigned not null
);

create table FlightPayment(
f_payment_id int unsigned primary key,
is_xtralug bool not null default false,
class enum('1st class', 'business', 'tourist') not null
);

create table ActivityPayment(
a_payment_id int unsigned primary key,
saler_id int unsigned  null,
act_name varchar(20)  null
);

create table Refund(
ref_id int unsigned auto_increment primary key,
refund_amount decimal(10,2) unsigned not null,
refund_reason varchar(20),
is_processed bool not null default false,
payment_id int unsigned not null
);

create table Flights(
flight_num varchar(10) primary key,
company varchar(20) not null,
f_payment_id int unsigned not null, 
base_price decimal(10,2) unsigned not null,
aircraft_model varchar(15) not null,
max_passangers int unsigned,
datetime_off datetime not null,
datetime_landing datetime not null,
flight_status enum('Delayed', 'Cancelled') null,
city_depart varchar(15)  null,
city_arrival varchar(15)  null
);

create table Activity(
act_name varchar(20) primary key,
description varchar(100) not null,
price decimal(10,2) unsigned not null,
duration time not null,
start_datetime datetime not null,
hotel_id int unsigned  null,
is_inside bool default false
);

create table Review(
review_id int unsigned auto_increment,
act_name varchar(20),
user_id int unsigned not null,
rating decimal(2,1) unsigned not null,
title varchar(30),
content varchar(100),
pub_date date not null,
primary key(review_id, act_name)
);

create table Package(
activity_name1 varchar(20),
activity_name2 varchar(20),
primary key(activity_name1, activity_name2)
);

#USER
alter table User add constraint fk_UserToAddress foreign key (address_id) references Address (address_id) on update cascade on delete set null;

#Worker
alter table Worker add constraint fk_WorkerToUser foreign key (worker_id) references User (id) on update cascade on delete cascade;
alter table Worker add constraint fk_WorkerToWorker foreign key (supervisor) references Worker (worker_id) on update cascade on delete set null;

#Cleaning Staff
alter table CleaningStaff add constraint fk_CleaningStaffToWorker foreign key (cleaner_id) references Worker (worker_ID) on update cascade on delete cascade;

#Rooms Cleaned
alter table RoomsCleaned add constraint fk_RoomsCleanedToCleanningStaff foreign key (cleaner_id) references CleaningStaff (cleaner_id) on update cascade on delete cascade;
alter table RoomsCleaned add constraint fk_RoomsCleanedToRooms foreign key (room_num) references Rooms (room_num) on update cascade on delete cascade;

#Reception Staff
alter table ReceptionStaff add constraint fk_ReceptionStaffToWorker foreign key (receptionist_id) references Worker (worker_ID) on update cascade on delete cascade;

#Sales Staff
alter table SalesStaff add constraint fk_SalesStaffToWorker foreign key (saler_id) references Worker (worker_ID) on update cascade on delete cascade;

#Traveler
alter table Traveler add constraint fk_TravelerToUser foreign key (traveler_id) references User (id) on update cascade on delete cascade;

#Fidelity Card
alter table FidelityCard add constraint fk_FidelityCardToTraveler foreign key (traveler_id) references Traveler (traveler_id) on update cascade on delete cascade;

#Wishlist
alter table Wishlist add constraint fk_WishlistToFidelityCard foreign key (barcode) references FidelityCard (barcode) on update cascade on delete cascade;

#Wishlist Hotel
alter table WishlistHotel add constraint fk_WishlistHotelToWishlist foreign key (wishlist_id) references Wishlist (wishlist_id) on update cascade on delete cascade;
alter table WishlistHotel add constraint fk_WishlistHotelToHotel foreign key (hotel_id) references Hotel (hotel_id) on update cascade on delete cascade;

#Address
alter table Address add constraint fk_AddressToCity foreign key (city) references City (city_name) on update cascade on delete set null;

#City
alter table City add constraint fk_CityToCountry foreign key (country_name) references Country (country_name) on update cascade on delete cascade;

#Country

#Hotel
alter table Hotel add constraint fk_HotelToAddress foreign key (address_id) references Address (address_id) on update cascade on delete set null;

#Arrival
alter table Arrival add constraint fk_ArrivalToReceptionStaff foreign key (reception_id) references ReceptionStaff (receptionist_id) on update cascade on delete set null;
alter table Arrival add constraint fk_ArrivalToTraveler foreign key (traveler_id) references Traveler (traveler_id) on update cascade on delete cascade;
alter table Arrival add constraint fk_ArrivalToRooms foreign key (room_number, hotel_id) references Rooms (room_num, hotel_id) on update cascade on delete cascade;

#Rooms
alter table Rooms add constraint fk_RoomsToHotel foreign key (hotel_id) references Hotel (hotel_id) on update cascade on delete cascade;

#Payment
alter table Payment add constraint fk_PaymentToTraveler foreign key (payer_id) references Traveler (traveler_id) on update cascade on delete cascade;

#Flight Payment
alter table FlightPayment add constraint fk_FlightPaymentToPayment foreign key (f_payment_id) references Payment (payment_id) on update cascade on delete cascade;

#Hotel Payment
alter table HotelPayment add constraint fk_HotelPaymentToPayment foreign key (h_payment_id) references Payment (payment_id) on update cascade on delete cascade;
alter table HotelPayment add constraint fk_HotelPaymentToHotel foreign key (hotel_id) references Hotel (hotel_id);

#Activity Payment
alter table ActivityPayment add constraint fk_ActivityPaymentToPayment foreign key (a_payment_id) references Payment (payment_id);
alter table ActivityPayment add constraint fk_ActivityPaymentToSalesStaff foreign key (saler_id) references SalesStaff (saler_id) on update cascade on delete set null;
alter table ActivityPayment add constraint fk_ActivityPaymentToActivity foreign key (act_name) references Activity (act_name) on update cascade on delete set null;


#Refund
alter table Refund add constraint fk_RefundToPayment foreign key (payment_id) references Payment (payment_id) on update cascade on delete cascade;

#Flights
alter table Flights add constraint fk_FlightsToFlyghtPayment foreign key (f_payment_id) references Payment (payment_id) on update cascade on delete cascade;
alter table Flights add constraint fk_FlightsToCity foreign key (city_depart) references City (city_name) on update cascade on delete set null;
alter table Flights add constraint fk_FlightsToCity2 foreign key (city_arrival) references City (city_name) on update cascade on delete set null;

#Activity
alter table Activity add constraint fk_ActivityToHotel foreign key (hotel_id) references Hotel (hotel_id) on update cascade on delete set null;

#Review
alter table Review add constraint fk_ReviewToUser foreign key (user_id) references User (id) on update cascade on delete cascade;
alter table Review add constraint fk_ReviewToActivity foreign key (act_name) references Activity (act_name) on update cascade on delete cascade;

#Package
alter table Package add constraint fk_PackageToActivity foreign key (activity_name1) references Activity (act_name) on update cascade on delete cascade;
alter table Package add constraint fk_PackageToActivity2 foreign key (activity_name2) references Activity (act_name) on update cascade on delete cascade;











