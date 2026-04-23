// T6-pat-mongo.mongodb.js
// Implements MongoDB operations using generated JSON documents
// Includes collection creation, document insertion, querying, and updates
// Demonstrates working with nested structures and modifying documents in a NoSQL environment

// Use (connect to) your database
// with your authcate username

use("raam0001");

// (b)

// Drop collection

db.driverinfo.drop();

// Create collection and insert documents

db.driverinfo.insertMany([
  {
    "_id": 2003,
    "name": "Louis Dubois",
    "licence_num": "45112B654321",
    "no_of_trips": 1,
    "suspended": "N",
    "trips_info": [
      {
        "trip_id": 16,
        "veh_vin": "JRYTJ0DV5N2KJW395",
        "pick-up": {
          "location_id": 105,
          "location_name": "South Paris Arena",
          "intended_datetime": "08/03/2024 11:00",
          "actual_datetime": "08/03/2024 11:00"
        },
        "drop off": {
          "location_id": 106,
          "location_name": "La Beaujoire Stadium",
          "intended_datetime": "08/03/2024 12:30",
          "actual_datetime": "08/03/2024 12:30"
        }
      }
    ]
  },
  {
    "_id": 2004,
    "name": "Antoine Lefevre",
    "licence_num": "670495098765",
    "no_of_trips": 2,
    "suspended": "N",
    "trips_info": [
      {
        "trip_id": 14,
        "veh_vin": "D6XOV0D9I6SRMKOC3",
        "pick-up": {
          "location_id": 101,
          "location_name": "Bordeaux Stadium",
          "intended_datetime": "08/01/2024 14:00",
          "actual_datetime": "08/01/2024 14:00"
        },
        "drop off": {
          "location_id": 102,
          "location_name": "Bercy Arena",
          "intended_datetime": "08/01/2024 15:15",
          "actual_datetime": "08/01/2024 15:15"
        }
      },
      {
        "trip_id": 20,
        "veh_vin": "EXQJ14HDW0H3KGTXA",
        "pick-up": {
          "location_id": 113,
          "location_name": "Olympic and Paralympic village",
          "intended_datetime": "08/07/2024 15:00",
          "actual_datetime": "08/07/2024 15:00"
        },
        "drop off": {
          "location_id": 114,
          "location_name": "Champions Park",
          "intended_datetime": "08/07/2024 16:00",
          "actual_datetime": "08/07/2024 16:00"
        }
      }
    ]
  },
  {
    "_id": 2005,
    "name": "Sophie Bernard",
    "licence_num": "89122a345678",
    "no_of_trips": 1,
    "suspended": "N",
    "trips_info": [
      {
        "trip_id": 15,
        "veh_vin": "A9CNVQI7X5RQQIFIS",
        "pick-up": {
          "location_id": 103,
          "location_name": "Champ de Mars Arena",
          "intended_datetime": "08/02/2024 13:00",
          "actual_datetime": "08/02/2024 13:00"
        },
        "drop off": {
          "location_id": 104,
          "location_name": "Eiffel Tower Stadium",
          "intended_datetime": "08/02/2024 14:30",
          "actual_datetime": "08/02/2024 14:30"
        }
      }
    ]
  },
  {
    "_id": 2006,
    "name": "Arman ",
    "licence_num": "23072b567890",
    "no_of_trips": 1,
    "suspended": "N",
    "trips_info": [
      {
        "trip_id": 18,
        "veh_vin": "VVTDLTDAGQ1U9TKGT",
        "pick-up": {
          "location_id": 109,
          "location_name": "Paris La Defense Arena",
          "intended_datetime": "08/05/2024 10:00",
          "actual_datetime": "08/05/2024 10:00"
        },
        "drop off": {
          "location_id": 110,
          "location_name": "Pierre Mauroy Stadium",
          "intended_datetime": "08/05/2024 11:00",
          "actual_datetime": "08/05/2024 11:00"
        }
      }
    ]
  },
  {
    "_id": 2007,
    "name": "Jean Moreau",
    "licence_num": "560903234567",
    "no_of_trips": 1,
    "suspended": "N",
    "trips_info": [
      {
        "trip_id": 17,
        "veh_vin": "YV1L0ILFG8HTC83ZO",
        "pick-up": {
          "location_id": 107,
          "location_name": "North Paris Arena",
          "intended_datetime": "08/04/2024 09:00",
          "actual_datetime": "08/04/2024 09:00"
        },
        "drop off": {
          "location_id": 108,
          "location_name": "Parc des Princes",
          "intended_datetime": "08/04/2024 10:45",
          "actual_datetime": "08/04/2024 10:45"
        }
      }
    ]
  },
  {
    "_id": 2008,
    "name": "Isabelle Fournier",
    "licence_num": "780350987654",
    "no_of_trips": 1,
    "suspended": "N",
    "trips_info": [
      {
        "trip_id": 19,
        "veh_vin": "417PRPH4RDJDBYO97",
        "pick-up": {
          "location_id": 111,
          "location_name": "Porte de La Chapelle Arena",
          "intended_datetime": "08/06/2024 12:30",
          "actual_datetime": "08/06/2024 12:30"
        },
        "drop off": {
          "location_id": 112,
          "location_name": "Roland Garros Stadium",
          "intended_datetime": "08/06/2024 14:00",
          "actual_datetime": "08/06/2024 14:00"
        }
      }
    ]
  },
  {
    "_id": 2014,
    "name": "Claire Robert",
    "licence_num": "55052a543210",
    "no_of_trips": 1,
    "suspended": "N",
    "trips_info": [
      {
        "trip_id": 100,
        "veh_vin": "1C4SDHCT9FC614231",
        "pick-up": {
          "location_id": 113,
          "location_name": "Olympic and Paralympic village",
          "intended_datetime": "07/30/2024 12:30",
          "actual_datetime": "07/30/2024 12:30"
        },
        "drop off": {
          "location_id": 111,
          "location_name": "Porte de La Chapelle Arena",
          "intended_datetime": "07/30/2024 14:00",
          "actual_datetime": "07/30/2024 14:15"
        }
      }
    ]
  }
]);

// List all documents you added

db.driverinfo.find()

// (c)

db.driverinfo.find(
  {
    "trips_info.drop off.location_name": {
      $in: ["Champions Park", "Porte de La Chapelle Arena"]
    }
  },
  { name: 1, licence_num: 1, _id: 0 }
);

// (d)

// Show document before the new trip is added and the driver is suspended

db.driverinfo.find(
  { "_id": 2004 },
  { name: 1, licence_num: 1, suspended: 1, trips_info: 1, _id: 1 }
);

// Add new trip and set the driver to suspended

db.driverinfo.updateOne(
  { "_id": 2004 },
  {
    $push: {
      "trips_info": {
        "trip_id": 21,
        "veh_vin": "EXQJ14HDW0H3KGTXA",
        "pick-up": {
          "location_id": 117,
          "location_name": "Tuileries Garden",
          "intended_datetime": "10/08/2024 10:00",
          "actual_datetime": "10/08/2024 10:00"
        },
        "drop off": {
          "location_id": 118,
          "location_name": "Sainte-Chapelle",
          "intended_datetime": "10/08/2024 10:30",
          "actual_datetime": "10/08/2024 10:30"
        }
      }
    },
    $set: { "suspended": "Y" }
  }
);

// Illustrate/confirm changes made

db.driverinfo.find(
  { "_id": 2004 },
  { name: 1, licence_num: 1, suspended: 1, trips_info: 1, _id: 1 }
);