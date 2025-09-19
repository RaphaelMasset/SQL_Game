-- Keep a log of any SQL queries you execute as you solve the mystery.
-- getting more hints about the theft
SELECT description FROM crime_scene_reports WHERE year =2021 AND month = 7 AND day =28 AND street = 'Humphrey Street';
-- we learn that 3 witness where there at 10:15am, the moment of the theft, and they mention the bakery
-- now we want the full details of the interviews
SELECT name,year,month,day, transcript FROM interviews WHERE year =2021 AND month = 7 AND day =28;
-- the theft left the bakery around 10m after the act and withdraw money on the morning at an ATM on Leggett Street, he took a phone call of less than a minute while leaving asking his accomplice to buy a ticket to leave the day after
-- now we try to determine the license plate of the thief, for that we look for a time of exit no more than 10m after the act
SELECT activity, license_plate,day,hour,minute FROM bakery_security_logs WHERE year=2021 AND month = 7 AND day =28 AND  hour BETWEEN 10 AND 11  ;
-- those plate correspond :5P2BI95 - 94KL13X - 6P58WS2 - 4328GD8 - G412CB7 - L93JTIZ - 322W7JE - 0NTHK55 - 1106N58
--now we search for info from the ATM
SELECT account_number,year,month,day,atm_location,transaction_type,amount FROM atm_transactions WHERE year=2021 AND month = 7 AND day =28 AND transaction_type = 'withdraw'AND atm_location='Leggett Street' ;
--this quiery give us 8 account number that will will intersect with the info from the licenseplate and the call
-- now we try to get info from the phone call
SELECT id,caller,receiver,year,month,day,duration FROM phone_calls WHERE year=2021 AND month = 7 AND day =28;
--this request give US many phoen number from receiver and caller
--now wee will merge the 3 last request to narrow down our results and add the info we got from the flight that departed the day after from fiftyville
SELECT name FROM people
WHERE people.license_plate IN (SELECT license_plate FROM bakery_security_logs WHERE year=2021 AND month = 7 AND day =28 AND  hour BETWEEN 10 AND 11 AND minute BETWEEN 15 AND 25)
AND people.phone_number IN (SELECT caller FROM phone_calls WHERE year=2021 AND month = 7 AND day =28 AND duration <60)
AND people.name IN (SELECT people.name FROM people
                    JOIN bank_accounts ON bank_accounts.person_id = people.id
                    JOIN atm_transactions ON atm_transactions.account_number = bank_accounts.account_number
                    WHERE atm_transactions.year=2021 AND atm_transactions.month = 7 AND atm_transactions.day=28 AND atm_transactions.transaction_type = 'withdraw' AND atm_transactions.atm_location='Leggett Street' AND bank_accounts.creation_year<2023)

AND people.passport_number IN (SELECT passengers.passport_number FROM passengers
                               JOIN flights ON flights.id = passengers.flight_id
                               JOIN airports ON airports.id = flights.origin_airport_id
                               WHERE flights.year=2021 AND flights.month = 7 AND flights.day = 29 AND flights.hour < 10 AND flights.origin_airport_id IN (SELECT id FROM airports WHERE full_name  LIKE '%fifty%'))
GROUP By name;

--at this point we know that Bruce was the thief
--to find his accomplice let look for who he called this morning

SELECT name FROM people WHERE phone_number IN (SELECT receiver FROM phone_calls WHERE caller IN (SELECT phone_number FROM people WHERE name = 'Bruce' ) AND year=2021 AND month = 7 AND day =28 AND duration <60);

-- His accomplice is robin (this is the funniest SQL exercie i did in my entire life)
-- Now lets check where did they went ? for that we need their passport number

SELECT name, passport_number FROM people  WHERE name = 'Bruce' OR name = 'Robin';

--Only robin dont have a passport number - Bruce's :  5773159633
-- to locate destination of the flight:
SELECT flights.hour, airports.full_name, airports.city FROM Flights JOIN passengers ON passengers.flight_id = flights.id JOIN airports ON airports.id = flights.destination_airport_id
WHERE passengers.passport_number = 5773159633  AND flights.year=2021 AND flights.month = 7 AND flights.day = 29 AND flights.origin_airport_id IN (SELECT id FROM airports WHERE full_name  LIKE '%fifty%')
ORDER BY flights.hour
;

-- we kmow that the thief took the first flight so he flew to :  LaGuardia Airport at New York City