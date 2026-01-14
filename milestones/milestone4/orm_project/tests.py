# test.py
#
# This file is meant for testing the functionality of the models you define in models.py.
# Use it as a sandbox to manually verify that your model classes and their methods work correctly.
#
# Suggested tests include:
#   - Creating, updating, and deleting records
#   - Querying and retrieving data
#   - Retrieving data using filters such as having and where
#   - Applying group_by and order_by for data retrieved
#   - Testing relationships between models (e.g., foreign keys, joins)
#   - OPTIONAL AND EXTRA CREDIT ONLY: test your migrations properly
#
# Guidelines:
#   - Import your model classes from models.py
#   - Use the database connector provided (e.g., from db.py) to connect to your test database
#   - Clean up test data between runs if needed
#
# NOTE: This is not a formal unit test file. You are encouraged to add and run meaningful tests
# here as you build your ORM functionality.

from models.models import *


# Testing Creating and Updating Records
print("\nTesting Location Model")
# Create
loc_sf = Location(city="San Francisco", state_province="CA", country="USA", latitude=37.7749, longitude=-12.4194)
loc_sf.save()
print(f"Created Location: {loc_sf.city}, {loc_sf.state_province}")

# Create another for updates
loc_ny = Location(city="New York", state_province="NY", country="USA")
loc_ny.save()

# Update
loc_ny.city = "Brooklyn"
loc_ny.save()
print(f"Updated Location: {loc_ny.city}")

print("\nTesting Person Model")
# Create Person 1
alice = Person(first_name="Alice", last_name="Smith", gender="Female", birth_date="1985-04-12")
alice.save()
print(f"Created Person: {alice.first_name} {alice.last_name} (ID: {alice.person_id})")

# Create Person 2
bob = Person(first_name="Bob", last_name="Jones", gender="Male", birth_date="1982-11-05")
bob.save()
print(f"Created Person: {bob.first_name} {bob.last_name} (ID: {bob.person_id})")

# Retrieve (Get)
fetched_alice = Person.get(Person.table_descriptor(), alice.person_id)
if fetched_alice:
    print(f"Retrieved Person: {fetched_alice.first_name}")

# Filter (All)
all_people = Person.all()
print(f"Total People in DB: {len(all_people)}")

# Testing User and Registered User
print("\nTesting User & Registered_User Relationship")

# Create Base User
base_user = User(access_level="Admin", session_data="xyz_token_123")
base_user.save()
print(f"Created Base User ID: {base_user.id}")

# Create Registered User (linked by ID)
reg_user = Registered_User(user_id=base_user.id, email="alice@example.com", first_name="Alice", last_name="Smith", is_active=True)
reg_user.save()
print(f"Created Registered_User: {reg_user.email}")

# Testing Life_Event
print("\nTesting Life Event One-to-Many")

# Create a Life Event for Alice at the SF Location
event_birth = Life_Event(person_id=alice.person_id, location_id=loc_sf.location_id, event_type="Birth", event_date="1985-04-12", event_description="Born at SF General Hospital", verification_status="Unverified")
event_birth.save()
print(f"Created Life_Event: {event_birth.event_type} for Person ID {event_birth.person_id}")

# Create another event
event_grad = Life_Event(person_id=alice.person_id, location_id=loc_sf.location_id, event_type="Graduation", event_date="2007-05-20", event_description="High School Graduation")
event_grad.save()

# Test Join: Get all Life_Events for Alice
print(f"Joining Person (Alice) with Life_Event")
try:
    join_params = [(Life_Event, f"Person.person_id = Life_Event.person_id", "INNER")]
    
    # Call join on the Person
    results = Person.join(join_params)
    
    found_events = False
    for row in results:
        # Check if this row belongs to Alice (ID matches) and has event data
        if row.get('person_id') == alice.person_id and row.get('event_type'):
            print(f"Found Event through Join: {row['event_type']} - {row['event_description']}")
            found_events = True
            
    if not found_events:
        print("Join executed, but no matching events found for Alice in the result set.")

except Exception as e:
    print(f"Join test failed: {e}")


# Testing Relationship 
print("\nTesting Relationship Model")

# Create a relationship between Alice and Bob
rel = Relationship(person1_id=alice.person_id, person2_id=bob.person_id, relationship_type="Spouse", start_date="2010-06-15", verification_status=False)
rel.save()
print(f"Created Relationship: Person {rel.person1_id} is {rel.relationship_type} of Person {rel.person2_id}")


# Testing Delete
print("\nTesting Delete Operations")

# Create a temporary person to delete
temp_person = Person(first_name="Temp", last_name="User")
temp_person.save()
temp_id = temp_person.person_id
print(f"Created Temp Person ID: {temp_id}")

# Delete
Person.delete(temp_id)
print(f"Deleted Temp Person ID: {temp_id}")

# Verify Deletion
deleted_person = Person.get(Person.table_descriptor(), temp_id)
if deleted_person is None:
    print("Verification Successful: Person not found.")
else:
    print("Verification Failed: Person still exists.")

# Testing WHERE
print("\nTesting WHERE Filtering")

# Use the query method with filters
female_people = Person.query(gender="Female")
print(f"Found {len(female_people)} female person")
for person in female_people:
    print(f"  - {person.first_name} {person.last_name}")

# Query for male people
male_people = Person.query(gender="Male")
print(f"Found {len(male_people)} male person")
for person in male_people:
    print(f"  - {person.first_name} {person.last_name}")

# Use where() 
where_clause, where_values = Person.where(gender="Male", first_name="Bob")
print(f"Generated WHERE clause: {where_clause} with values: {where_values}")

# Query with multiple filters
print("\nTesting Query with Multiple Filters")
people_named_alice = Person.query(first_name="Alice", gender="Female")
print(f"Found {len(people_named_alice)} person named Alice who are Female")

# Testing Querying 
print("\nTesting Query with Different Event Types")

# Create some additional life events for testing
event_marriage = Life_Event(person_id=bob.person_id, location_id=loc_ny.location_id, event_type="Marriage", event_date="2010-06-15", event_description="Married to Alice")
event_marriage.save()

event_birth_bob = Life_Event(person_id=bob.person_id, location_id=loc_ny.location_id, event_type="Birth", event_date="1982-11-05", event_description="Born in New York")
event_birth_bob.save()

# Query for specific event types
birth_events = Life_Event.query(event_type="Birth")
print(f"Found {len(birth_events)} Birth event:")
for event in birth_events:
    print(f"  - Person ID {event.person_id}: {event.event_description}")

marriage_events = Life_Event.query(event_type="Marriage")
print(f"Found {len(marriage_events)} Marriage event:")
for event in marriage_events:
    print(f"  - Person ID {event.person_id}: {event.event_description}")

# Query events at a specific location
sf_events = Life_Event.query(location_id=loc_sf.location_id)
print(f"Found {len(sf_events)} event in San Francisco")

# Testing GROUP BY and HAVING (using helper methods)
print("\nTesting GROUP BY and HAVING Clause Methods")

# Demonstrate the group_by() method
group_by_clause = Life_Event.group_by('person_id')
print(f"Generated GROUP BY clause: {group_by_clause}")

# Demonstrate the having() method
having_clause, having_values = Life_Event.having(person_id=alice.person_id)
print(f"Generated HAVING clause: {having_clause}")

# Testing Foreign Key Relationships
print("\nTesting Foreign Key Relationships")

# Test the relationship between Census_Record and Person
census = Census_Record(person_id=alice.person_id, location_id=loc_sf.location_id, census_year=1990, household_member="Daughter", age_listed=5, birthplace_listed="San Francisco, CA")
census.save()
print(f"Created Census Record for Person ID {census.person_id} in year {census.census_year}")

# Verify the foreign key relationship
try:
    join_params = [(Person, "Census_Record.person_id = Person.person_id", "INNER")]

    results = Census_Record.join(join_params)

    print("Census records with person details (through FK relationship):")
    for row in results:
        if row.get('census_year') == 1990:
            print(f"  - {row['first_name']} {row['last_name']} was age {row['age_listed']} in {row['census_year']} census")

except Exception as e:
    print(f"Foreign key relationship test failed: {e}")
