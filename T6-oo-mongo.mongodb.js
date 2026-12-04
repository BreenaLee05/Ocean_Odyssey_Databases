// *****PLEASE ENTER YOUR DETAILS BELOW*****
// T6-oo-mongo.mongodb.js

// ====================================================================================
// DO NOT modify or relocate any of the comments below (items marked with //)
// You are required to add additional comments as described on page five of this brief.
// ====================================================================================

// Use (connect to) your database - you MUST update xyz001
// with your authcate username

use("blee0084");

// (b)
// PLEASE PLACE REQUIRED MONGODB COMMAND TO CREATE THE COLLECTION HERE
// YOU MAY PICK ANY COLLECTION NAME
// ENSURE that your statement is formatted and has a semicolon
// (;) at the end of each MongoDB statement

// Drop collection
db.getCollectionNames();
db.passengers.drop();

// Create collection and insert documents
db.passengers.insertMany([
    {
        "_id": 1,
        "passenger_name": "Alice Brown",
        "passenger_dob": "14-May-2008",
        "passenger_contact": "+61412000001",
        "guardian_name": "Henry Lim",
        "address": {
            "street": "123 Main St",
            "town": "Melbourne",
            "postcode": "3000",
            "country": "Australia"
        },
        "no_of_cruises": 2,
        "cruises": [
            {
                "cruise_id": 1,
                "cruise_name": "Australian Circumnavigation",
                "board_datetime": "01-Jun-2025 17:00",
                "cabin_no": "1011",
                "cabin_class": "Interior"
            },
            {
                "cruise_id": 4,
                "cruise_name": "Queensland Islands",
                "board_datetime": "06-Jul-2025 23:00",
                "cabin_no": "1012",
                "cabin_class": "Ocean View"
            }
        ]
    },
    {
        "_id": 2,
        "passenger_name": "Ben Lee",
        "passenger_dob": "22-Nov-1990",
        "passenger_contact": "+61412000002",
        "guardian_name": "-",
        "address": {
            "street": "45 King Rd",
            "town": "Sydney",
            "postcode": "2000",
            "country": "Australia"
        },
        "no_of_cruises": 2,
        "cruises": [
            {
                "cruise_id": 1,
                "cruise_name": "Australian Circumnavigation",
                "board_datetime": "02-Jun-2025 08:45",
                "cabin_no": "1012",
                "cabin_class": "Ocean View"
            },
            {
                "cruise_id": 2,
                "cruise_name": "Melbourne to Sydney",
                "board_datetime": "16-Jun-2025 07:30",
                "cabin_no": "2002",
                "cabin_class": "Ocean View"
            }
        ]
    },
    {
        "_id": 3,
        "passenger_name": "Chloe Smith",
        "passenger_dob": "03-Jan-2012",
        "passenger_contact": "+61412000003",
        "guardian_name": "Ben Lee",
        "address": {
            "street": "8 Bay Rd",
            "town": "Perth",
            "postcode": "6000",
            "country": "Australia"
        },
        "no_of_cruises": 1,
        "cruises": [
            {
                "cruise_id": 1,
                "cruise_name": "Australian Circumnavigation",
                "board_datetime": "02-Jun-2025 08:45",
                "cabin_no": "1012",
                "cabin_class": "Ocean View"
            }
        ]
    },
    {
        "_id": 4,
        "passenger_name": "Daniel Ng",
        "passenger_dob": "17-Feb-1985",
        "passenger_contact": "+64412000004",
        "guardian_name": "-",
        "address": {
            "street": "10 Queen Ave",
            "town": "Auckland",
            "postcode": "1010",
            "country": "New Zealand"
        },
        "no_of_cruises": 2,
        "cruises": [
            {
                "cruise_id": 1,
                "cruise_name": "Australian Circumnavigation",
                "board_datetime": "-",
                "cabin_no": "1013",
                "cabin_class": "Interior"
            },
            {
                "cruise_id": 3,
                "cruise_name": "New Zealand Delight",
                "board_datetime": "15-Jun-2025 15:45",
                "cabin_no": "112",
                "cabin_class": "Ocean View"
            }
        ]
    },
    {
        "_id": 5,
        "passenger_name": "Ella Tan",
        "passenger_dob": "05-Sep-2010",
        "passenger_contact": "+64412000005",
        "guardian_name": "Daniel Ng",
        "address": {
            "street": "78 River Dr",
            "town": "Christchurch",
            "postcode": "8011",
            "country": "New Zealand"
        },
        "no_of_cruises": 1,
        "cruises": [
            {
                "cruise_id": 3,
                "cruise_name": "New Zealand Delight",
                "board_datetime": "15-Jun-2025 15:45",
                "cabin_no": "112",
                "cabin_class": "Ocean View"
            }
        ]
    },
    {
        "_id": 6,
        "passenger_name": "Frank Wong",
        "passenger_dob": "25-Dec-1978",
        "passenger_contact": "+64412000006",
        "guardian_name": "-",
        "address": {
            "street": "15 Harbor Way",
            "town": "Wellington",
            "postcode": "6011",
            "country": "New Zealand"
        },
        "no_of_cruises": 2,
        "cruises": [
            {
                "cruise_id": 6,
                "cruise_name": "Australian Circumnavigation",
                "board_datetime": "18-Sep-2025 10:50",
                "cabin_no": "112",
                "cabin_class": "Ocean View"
            },
            {
                "cruise_id": 3,
                "cruise_name": "New Zealand Delight",
                "board_datetime": "11-Nov-2025 07:30",
                "cabin_no": "210",
                "cabin_class": "Balcony"
            }
        ]
    },
    {
        "_id": 7,
        "passenger_name": "Grace Adams",
        "passenger_dob": "19-Jul-2011",
        "passenger_contact": "+11412000007",
        "guardian_name": "Frank Wong",
        "address": {
            "street": "22 Ocean Blvd",
            "town": "Honolulu",
            "postcode": "96815",
            "country": "United States of America"
        },
        "no_of_cruises": 1,
        "cruises": [
            {
                "cruise_id": 3,
                "cruise_name": "New Zealand Delight",
                "board_datetime": "-",
                "cabin_no": "210",
                "cabin_class": "Balcony"
            }
        ]
    },
    {
        "_id": 8,
        "passenger_name": "Henry Lim",
        "passenger_dob": "08-Mar-2005",
        "passenger_contact": "+61412000008",
        "guardian_name": "-",
        "address": {
            "street": "123 Main St",
            "town": "Melbourne",
            "postcode": "3000",
            "country": "Australia"
        },
        "no_of_cruises": 4,
        "cruises": [
            {
                "cruise_id": 1,
                "cruise_name": "Australian Circumnavigation",
                "board_datetime": "01-Jun-2025 17:00",
                "cabin_no": "1011",
                "cabin_class": "Interior"
            },
            {
                "cruise_id": 6,
                "cruise_name": "Australian Circumnavigation",
                "board_datetime": "18-Sep-2025 12:55",
                "cabin_no": "113",
                "cabin_class": "Ocean View"
            },
            {
                "cruise_id": 3,
                "cruise_name": "New Zealand Delight",
                "board_datetime": "11-Nov-2025 07:45",
                "cabin_no": "110",
                "cabin_class": "Ocean View"
            },
            {
                "cruise_id": 4,
                "cruise_name": "Queensland Islands",
                "board_datetime": "06-Jul-2025 23:00",
                "cabin_no": "1012",
                "cabin_class": "Ocean View"
            }
        ]
    },
    {
        "_id": 9,
        "passenger_name": "Ivy Wells",
        "passenger_dob": "12-Jun-1995",
        "passenger_contact": "+10412000009",
        "guardian_name": "-",
        "address": {
            "street": "77 Palm St",
            "town": "Toronto",
            "postcode": "M4B1B3",
            "country": "Canada"
        },
        "no_of_cruises": 1,
        "cruises": [
            {
                "cruise_id": 3,
                "cruise_name": "New Zealand Delight",
                "board_datetime": "16-Jun-2025 06:15",
                "cabin_no": "113",
                "cabin_class": "Ocean View"
            }
        ]
    },
    {
        "_id": 10,
        "passenger_name": "Jack Nguyen",
        "passenger_dob": "01-Aug-1980",
        "passenger_contact": "+10412000010",
        "guardian_name": "-",
        "address": {
            "street": "99 Broadway Ave",
            "town": "Vancouver",
            "postcode": "V5K0A1",
            "country": "Canada"
        },
        "no_of_cruises": 2,
        "cruises": [
            {
                "cruise_id": 4,
                "cruise_name": "Queensland Islands",
                "board_datetime": "07-Jul-2025 07:35",
                "cabin_no": "1011",
                "cabin_class": "Interior"
            },
            {
                "cruise_id": 3,
                "cruise_name": "New Zealand Delight",
                "board_datetime": "16-Jun-2025 07:50",
                "cabin_no": "114",
                "cabin_class": "Ocean View"
            }
        ]
    },
    {
        "_id": 11,
        "passenger_name": "Karen Lopez",
        "passenger_dob": "18-Feb-2013",
        "passenger_contact": "+61041200001",
        "guardian_name": "Jack Nguyen",
        "address": {
            "street": "8 Bay Rd",
            "town": "Perth",
            "postcode": "6000",
            "country": "Australia"
        },
        "no_of_cruises": 1,
        "cruises": [
            {
                "cruise_id": 4,
                "cruise_name": "Queensland Islands",
                "board_datetime": "07-Jul-2025 07:30",
                "cabin_no": "1011",
                "cabin_class": "Interior"
            }
        ]
    },
    {
        "_id": 12,
        "passenger_name": "Liam Patel",
        "passenger_dob": "24-May-1999",
        "passenger_contact": "+61412000012",
        "guardian_name": "-",
        "address": {
            "street": "45 King Rd",
            "town": "Sydney",
            "postcode": "2000",
            "country": "Australia"
        },
        "no_of_cruises": 1,
        "cruises": [
            {
                "cruise_id": 3,
                "cruise_name": "New Zealand Delight",
                "board_datetime": "15-Jun-2025 14:30",
                "cabin_no": "111",
                "cabin_class": "Ocean View"
            }
        ]
    },
    {
        "_id": 13,
        "passenger_name": "Mia Chong",
        "passenger_dob": "03-Nov-2000",
        "passenger_contact": "+11412000013",
        "guardian_name": "-",
        "address": {
            "street": "56 Sunset St",
            "town": "Los Angeles",
            "postcode": "90001",
            "country": "United States of America"
        },
        "no_of_cruises": 1,
        "cruises": [
            {
                "cruise_id": 4,
                "cruise_name": "Queensland Islands",
                "board_datetime": "07-Jul-2025 13:00",
                "cabin_no": "1004",
                "cabin_class": "Ocean View"
            }
        ]
    },
    {
        "_id": 14,
        "passenger_name": "Noah Singh",
        "passenger_dob": "21-Sep-1988",
        "passenger_contact": "+61412000014",
        "guardian_name": "-",
        "address": {
            "street": "123 Main St",
            "town": "Melbourne",
            "postcode": "3000",
            "country": "Australia"
        },
        "no_of_cruises": 1,
        "cruises": [
            {
                "cruise_id": 5,
                "cruise_name": "Brisbane to Hobart",
                "board_datetime": "07-Jul-2025 15:30",
                "cabin_no": "2001",
                "cabin_class": "Ocean View"
            }
        ]
    },
    {
        "_id": 15,
        "passenger_name": "Olivia King",
        "passenger_dob": "30-Apr-1993",
        "passenger_contact": "+10412000015",
        "guardian_name": "-",
        "address": {
            "street": "77 Palm St",
            "town": "Toronto",
            "postcode": "M4B1B3",
            "country": "Canada"
        },
        "no_of_cruises": 1,
        "cruises": [
            {
                "cruise_id": 5,
                "cruise_name": "Brisbane to Hobart",
                "board_datetime": "07-Jul-2025 17:45",
                "cabin_no": "2001",
                "cabin_class": "Ocean View"
            }
        ]
    },
    {
        "_id": 16,
        "passenger_name": "Peter Hall",
        "passenger_dob": "16-Jun-2000",
        "passenger_contact": "+10412000016",
        "guardian_name": "-",
        "address": {
            "street": "22 Ocean Blvd",
            "town": "Honolulu",
            "postcode": "96815",
            "country": "United States of America"
        },
        "no_of_cruises": 1,
        "cruises": [
            {
                "cruise_id": 5,
                "cruise_name": "Brisbane to Hobart",
                "board_datetime": "08-Jul-2025 05:00",
                "cabin_no": "2003",
                "cabin_class": "Ocean View"
            }
        ]
    },
    {
        "_id": 17,
        "passenger_name": "Quinn Olsen",
        "passenger_dob": "25-Jan-1975",
        "passenger_contact": "+64412000017",
        "guardian_name": "-",
        "address": {
            "street": "10 Queen Ave",
            "town": "Auckland",
            "postcode": "1010",
            "country": "New Zealand"
        },
        "no_of_cruises": 3,
        "cruises": [
            {
                "cruise_id": 2,
                "cruise_name": "Melbourne to Sydney",
                "board_datetime": "16-Jun-2025 07:30",
                "cabin_no": "2001",
                "cabin_class": "Ocean View"
            },
            {
                "cruise_id": 6,
                "cruise_name": "Australian Circumnavigation",
                "board_datetime": "18-Sep-2025 14:00",
                "cabin_no": "114",
                "cabin_class": "Ocean View"
            },
            {
                "cruise_id": 5,
                "cruise_name": "Brisbane to Hobart",
                "board_datetime": "08-Jul-2025 06:35",
                "cabin_no": "2004",
                "cabin_class": "Ocean View"
            }
        ]
    },
    {
        "_id": 18,
        "passenger_name": "Ruby Ng",
        "passenger_dob": "22-Oct-2000",
        "passenger_contact": "+64412000018",
        "guardian_name": "-",
        "address": {
            "street": "78 River Dr",
            "town": "Christchurch",
            "postcode": "8011",
            "country": "New Zealand"
        },
        "no_of_cruises": 1,
        "cruises": [
            {
                "cruise_id": 5,
                "cruise_name": "Brisbane to Hobart",
                "board_datetime": "08-Jul-2025 07:35",
                "cabin_no": "2011",
                "cabin_class": "Interior"
            }
        ]
    },
    {
        "_id": 19,
        "passenger_name": "Sam Harris",
        "passenger_dob": "04-Mar-1984",
        "passenger_contact": "+64412000019",
        "guardian_name": "-",
        "address": {
            "street": "15 Harbor Way",
            "town": "Wellington",
            "postcode": "6011",
            "country": "New Zealand"
        },
        "no_of_cruises": 1,
        "cruises": [
            {
                "cruise_id": 5,
                "cruise_name": "Brisbane to Hobart",
                "board_datetime": "08-Jul-2025 09:00",
                "cabin_no": "4002",
                "cabin_class": "Suite"
            }
        ]
    },
    {
        "_id": 20,
        "passenger_name": "Tina White",
        "passenger_dob": "09-Jul-1992",
        "passenger_contact": "+10412000020",
        "guardian_name": "-",
        "address": {
            "street": "99 Broadway Ave",
            "town": "Vancouver",
            "postcode": "V5K0A1",
            "country": "Canada"
        },
        "no_of_cruises": 1,
        "cruises": [
            {
                "cruise_id": 6,
                "cruise_name": "Australian Circumnavigation",
                "board_datetime": "18-Sep-2025 08:45",
                "cabin_no": "111",
                "cabin_class": "Ocean View"
            }
        ]
    },
    {
        "_id": 500,
        "passenger_name": "Dominik Kohl",
        "passenger_dob": "09-Sep-1978",
        "passenger_contact": "+61493336312",
        "guardian_name": "-",
        "address": {
            "street": "23 Banksia Avenue",
            "town": "Melbourne",
            "postcode": "3000",
            "country": "Australia"
        },
        "no_of_cruises": 0,
        "cruises": [
            {
                "cruise_id": 0,
                "cruise_name": "-",
                "board_datetime": "-",
                "cabin_no": "-",
                "cabin_class": "-"
            }
        ]
    },
    {
        "_id": 505,
        "passenger_name": "Stella Kohl",
        "passenger_dob": "09-May-2010",
        "passenger_contact": "-",
        "guardian_name": "Dominik Kohl",
        "address": {
            "street": "23 Banksia Avenue",
            "town": "Melbourne",
            "postcode": "3000",
            "country": "Australia"
        },
        "no_of_cruises": 0,
        "cruises": [
            {
                "cruise_id": 0,
                "cruise_name": "-",
                "board_datetime": "-",
                "cabin_no": "-",
                "cabin_class": "-"
            }
        ]
    },
    {
        "_id": 510,
        "passenger_name": "Poppy Kohl",
        "passenger_dob": "20-Sep-2022",
        "passenger_contact": "-",
        "guardian_name": "Dominik Kohl",
        "address": {
            "street": "23 Banksia Avenue",
            "town": "Melbourne",
            "postcode": "3000",
            "country": "Australia"
        },
        "no_of_cruises": 0,
        "cruises": [
            {
                "cruise_id": 0,
                "cruise_name": "-",
                "board_datetime": "-",
                "cabin_no": "-",
                "cabin_class": "-"
            }
        ]
    }
]);

// List all documents you added
db.passengers.find().toArray();


// (c)
// PLEASE PLACE REQUIRED MONGODB COMMAND/S FOR THIS PART HERE
// ENSURE that your query is formatted and has a semicolon
// (;) at the end of this answer

db.passengers.find(
    {
        "address.country": { "$in": ["Australia", "New Zealand"] },
        "no_of_cruises": { "$gt": 2 }
    },
    { "_id": 1, "passenger_name": 1, "passenger_contact": 1, "address": 1 }
);

// (d)
// PLEASE PLACE REQUIRED MONGODB COMMAND/S FOR THIS PART HERE
// ENSURE that your statement is formatted and has a semicolon
// (;) at the end of each MongoDB statement


// (i) Add new passenger and first booking
db.passengers.insertOne({
    "_id": 1000,
    "passenger_name": "Kiera Meier",
    "passenger_dob": "18-May-1995",
    "passenger_contact": "+64146786364",
    "guardian_name": "-",
    "address": {
        "street": "10 Queen Ave",
        "town": "Auckland",
        "postcode": "1010",
        "country": "New Zealand"
    },
    "no_of_cruise": 1,
    "cruises": [
        {
            "cruise_id": 9,
            "cruise_name": "Queensland Islands",
            "board_datetime": "06-Jul-2025 21:00",
            "cabin_no": "2022",
            "cabin_class": "Balcony"
        }
    ]
});

// Illustrate/confirm changes made
db.passengers.find(
    { "_id": 1000 }
);


// (ii) Add second booking
db.passengers.updateOne(
    { "_id": 1000 },
    {
        "$inc": { "no_of_cruise": 1 },
        "$push":
        {
            "cruises":
            {
                "cruise_id": 10,
                "cruise_name": "New Zealand Christmas Sail",
                "board_datetime": "20-Dec-2025 08:00",
                "cabin_no": "4004",
                "cabin_class": "Suite"
            }
        }
    },
);

// Illustrate/confirm changes made
db.passengers.find(
    { "_id": 1000 },
    { "_id": 1, "passenger_name": 1, "no_of_cruise": 1, "cruises": 1 }
);


/* (iii) Write a reflection of the difference
between inserting the passenger and booking data
into the Oracle versus MongoDB.

<<write your reflection here>>
The process of inserting the passenger and booking data into Oracle 
requires more careful management. In this case, the passenger can 
store various details such as address, cruise, manifest, and cabin. 
When inserting the passenger, it is significant to ensure the foreign
keys and data types are handled correctly. Additionally, the passenger 
details should be drawn from the existing data in their respective table.
Any inconsistencies in the data may lead to immediate errors. When adding 
new passengers or booking data, complex joins will be required to maintain
the relationships between tables. Although handling data insertion into
Oracle may pose challenges; however, the Oracle that enforces strict schema 
rules will allow the relational database to be more consistent and scalable.

In contrast, the process of inserting the passenger and booking data
into MongoDB can be much simpler than in Oracle. This is because MongoDB
allows a schema-less approach, and complex nested joins to maintain foreign
key constraints will not be required. This makes inserting or updating
data into the collection more straightforward. For example, MongoDB allows
non-existent data to be inserted or updated into the collection without
resulting in errors. In this case, MongoDB only has a collection for 
passengers, but other details like address, cruise, cabin, and country,
which are not in the collections in MongoBD, can still be inserted as part 
of the passenger details. However, this flexibility in MongoDB may lead to
data inconsistencies, as mismatched data types inserted into the collection
will still be accepted without errors. Thus, this violates the data 
integrity of a database.
*/