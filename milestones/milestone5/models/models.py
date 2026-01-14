# models.py
#
# This file is where you define your ORM models. Models represent tables in the database,
# and each instance of a model corresponds to a row in that table.
#
# Models should inherit from the `Base` class, which provides methods for interacting with the database,
# such as saving records, querying, and deleting.
#
# In this file, you will:
#   - Define your own models, from your database schema in this project, by subclassing the `Base` class.
#   - Use `Column` objects to define columns and their types (e.g., `Integer`, `String`).
#   - Add attributes to each model class to represent columns in the corresponding database table.
#   - Define additional methods in the models as necessary for specific functionality (e.g., custom queries,
#     business logic, etc.).
#
#
# Students should implement their own models, specifying the columns using `Column` and selecting the appropriate
# `types` for each column, such as `Integer`, `String`, `Boolean`, etc.

from orm.columns import Column
from orm.datatypes import Integer, String, Boolean, Date, Float, Blob
from orm.base import Base


class User(Base):
    #User model representing the User entity

    id = Column(Integer, primary_key=True)
    session_data = Column(String())
    access_level = Column(String(length=20), default='Guest')

    def __init__(self, **kwargs):
        super().__init__(**kwargs)
        self.id = kwargs.get('id')
        self.session_data = kwargs.get('session_data')
        self.access_level = kwargs.get('access_level', 'Guest')
        self.foreign_keys = []

    def foreign_key(self, key, on_delete, on_update):
        self.foreign_keys.append(Column(Integer, foreign_key=key, on_delete=on_delete, on_update=on_update))

    @classmethod
    def descriptor(cls):
        return cls.__name__.lower()


class Registered_User(Base):
    #Registered_User model representing the Registered_User entity

    user_id = Column(Integer, primary_key=True)
    email = Column(String(length=255))
    password_hash = Column(String(length=255))
    first_name = Column(String(length=100))
    last_name = Column(String(length=100))
    registration_date = Column(Date(type='DATETIME'))
    last_login = Column(Date(type='DATETIME'))
    is_active = Column(Boolean)

    def __init__(self, **kwargs):
        super().__init__(**kwargs)
        self.user_id = kwargs.get('user_id')
        self.email = kwargs.get('email')
        self.password_hash = kwargs.get('password_hash')
        self.first_name = kwargs.get('first_name')
        self.last_name = kwargs.get('last_name')
        self.registration_date = kwargs.get('registration_date')
        self.last_login = kwargs.get('last_login')
        self.is_active = kwargs.get('is_active')
        self.foreign_keys = []

    def foreign_key(self, key, on_delete, on_update):
        self.foreign_keys.append(Column(Integer, foreign_key=key, on_delete=on_delete, on_update=on_update))

    @classmethod
    def descriptor(cls):
        return cls.__name__.lower()


class Account(Base):
    #Account model representing the Account entity

    account_id = Column(Integer, primary_key=True)
    user_id = Column(Integer, nullable=False)
    is_validated = Column(Boolean, default=False)
    created_at = Column(Date(type='DATETIME'), nullable=False)

    def __init__(self, **kwargs):
        super().__init__(**kwargs)
        self.account_id = kwargs.get('account_id')
        self.user_id = kwargs.get('user_id')
        self.is_validated = kwargs.get('is_validated', False)
        self.created_at = kwargs.get('created_at')
        self.foreign_keys = []

    def foreign_key(self, key, on_delete, on_update):
        self.foreign_keys.append(Column(Integer, foreign_key=key, on_delete=on_delete, on_update=on_update))

    @classmethod
    def descriptor(cls):
        return cls.__name__.lower()


class Location(Base):
    #Location model representing the Location entity

    location_id = Column(Integer, primary_key=True)
    city = Column(String(length=50))
    state_province = Column(String(length=50))
    country = Column(String(length=50))
    latitude = Column(Float(type='DECIMAL(10,8)'))
    longitude = Column(Float(type='DECIMAL(10,8)'))

    def __init__(self, **kwargs):
        super().__init__(**kwargs)
        self.location_id = kwargs.get('location_id')
        self.city = kwargs.get('city')
        self.state_province = kwargs.get('state_province')
        self.country = kwargs.get('country')
        self.latitude = kwargs.get('latitude')
        self.longitude = kwargs.get('longitude')
        self.foreign_keys = []

    def foreign_key(self, key, on_delete, on_update):
        self.foreign_keys.append(Column(Integer, foreign_key=key, on_delete=on_delete, on_update=on_update))

    @classmethod
    def descriptor(cls):
        return cls.__name__.lower()


class Person(Base):
    #Person model representing the Person entity

    person_id = Column(Integer, primary_key=True)
    first_name = Column(String(length=100))
    last_name = Column(String(length=100))
    birth_date = Column(Date())
    death_date = Column(Date())
    gender = Column(String(length=20))

    def __init__(self, **kwargs):
        super().__init__(**kwargs)
        self.person_id = kwargs.get('person_id')
        self.first_name = kwargs.get('first_name')
        self.last_name = kwargs.get('last_name')
        self.birth_date = kwargs.get('birth_date')
        self.death_date = kwargs.get('death_date')
        self.gender = kwargs.get('gender')
        self.foreign_keys = []

    def foreign_key(self, key, on_delete, on_update):
        self.foreign_keys.append(Column(Integer, foreign_key=key, on_delete=on_delete, on_update=on_update))

    @classmethod
    def descriptor(cls):
        return cls.__name__.lower()


class Source_Citation(Base):
    #Source_Citation model representing the Source_Citation entity

    citation_id = Column(Integer, primary_key=True)
    source_title = Column(String(length=255))
    source_type = Column(String(length=50))
    publication_date = Column(Date())
    reliability_rating = Column(String(length=20))

    def __init__(self, **kwargs):
        super().__init__(**kwargs)
        self.citation_id = kwargs.get('citation_id')
        self.source_title = kwargs.get('source_title')
        self.source_type = kwargs.get('source_type')
        self.publication_date = kwargs.get('publication_date')
        self.reliability_rating = kwargs.get('reliability_rating')
        self.foreign_keys = []

    def foreign_key(self, key, on_delete, on_update):
        self.foreign_keys.append(Column(Integer, foreign_key=key, on_delete=on_delete, on_update=on_update))

    @classmethod
    def descriptor(cls):
        return cls.__name__.lower()


class Census_Record(Base):
    #Census_Record model representing the Census_Record entity

    census_id = Column(Integer, primary_key=True)
    person_id = Column(Integer, nullable=False)
    location_id = Column(Integer)
    source_citation_id = Column(Integer)
    census_year = Column(Integer)
    household_member = Column(String(length=100))
    age_listed = Column(Integer)
    occupation_listed = Column(String(length=100))
    birthplace_listed = Column(String(length=100))
    family_number = Column(String(length=50))

    def __init__(self, **kwargs):
        super().__init__(**kwargs)
        self.census_id = kwargs.get('census_id')
        self.person_id = kwargs.get('person_id')
        self.location_id = kwargs.get('location_id')
        self.source_citation_id = kwargs.get('source_citation_id')
        self.census_year = kwargs.get('census_year')
        self.household_member = kwargs.get('household_member')
        self.age_listed = kwargs.get('age_listed')
        self.occupation_listed = kwargs.get('occupation_listed')
        self.birthplace_listed = kwargs.get('birthplace_listed')
        self.family_number = kwargs.get('family_number')
        self.foreign_keys = []

    def foreign_key(self, key, on_delete, on_update):
        self.foreign_keys.append(Column(Integer, foreign_key=key, on_delete=on_delete, on_update=on_update))

    @classmethod
    def descriptor(cls):
        return cls.__name__.lower()


class Contact_Info(Base):
    #Contact_Info model representing the Contact_Info entity

    contact_id = Column(Integer, primary_key=True)
    person_id = Column(Integer, nullable=False)
    contact_type = Column(String(length=50))
    is_primary = Column(Boolean, default=False)
    is_current = Column(Boolean, default=True)
    privacy_level = Column(String(length=20))

    def __init__(self, **kwargs):
        super().__init__(**kwargs)
        self.contact_id = kwargs.get('contact_id')
        self.person_id = kwargs.get('person_id')
        self.contact_type = kwargs.get('contact_type')
        self.is_primary = kwargs.get('is_primary', False)
        self.is_current = kwargs.get('is_current', True)
        self.privacy_level = kwargs.get('privacy_level')
        self.foreign_keys = []

    def foreign_key(self, key, on_delete, on_update):
        self.foreign_keys.append(Column(Integer, foreign_key=key, on_delete=on_delete, on_update=on_update))

    @classmethod
    def descriptor(cls):
        return cls.__name__.lower()


class DNA_Analysis(Base):
    #DNA_Analysis model representing the DNA_Analysis entity

    DNA_id = Column(Integer, primary_key=True)
    person_id = Column(Integer, nullable=False)
    test_company = Column(String(length=100))
    test_type = Column(String(length=50))
    test_date = Column(Date())

    def __init__(self, **kwargs):
        super().__init__(**kwargs)
        self.DNA_id = kwargs.get('DNA_id')
        self.person_id = kwargs.get('person_id')
        self.test_company = kwargs.get('test_company')
        self.test_type = kwargs.get('test_type')
        self.test_date = kwargs.get('test_date')
        self.foreign_keys = []

    def foreign_key(self, key, on_delete, on_update):
        self.foreign_keys.append(Column(Integer, foreign_key=key, on_delete=on_delete, on_update=on_update))

    @classmethod
    def descriptor(cls):
        return cls.__name__.lower()


class Document_Archive(Base):
    #Document_Archive model representing the Document_Archive entity

    document_id = Column(Integer, primary_key=True)
    source_citation_id = Column(Integer)
    file_name = Column(String(length=255))
    file_type = Column(String(length=50))
    file_size = Column(Integer(type='BIGINT'))
    storage_location = Column(String(length=255))
    upload_date = Column(Date())
    access_level = Column(String(length=20))

    def __init__(self, **kwargs):
        super().__init__(**kwargs)
        self.document_id = kwargs.get('document_id')
        self.source_citation_id = kwargs.get('source_citation_id')
        self.file_name = kwargs.get('file_name')
        self.file_type = kwargs.get('file_type')
        self.file_size = kwargs.get('file_size')
        self.storage_location = kwargs.get('storage_location')
        self.upload_date = kwargs.get('upload_date')
        self.access_level = kwargs.get('access_level')
        self.foreign_keys = []

    def foreign_key(self, key, on_delete, on_update):
        self.foreign_keys.append(Column(Integer, foreign_key=key, on_delete=on_delete, on_update=on_update))

    @classmethod
    def descriptor(cls):
        return cls.__name__.lower()


class Documented_Person(Base):
    #Documented_Person model representing the Documented_Person entity

    document_person_id = Column(Integer, primary_key=True)
    document_id = Column(Integer, nullable=False)
    person_id = Column(Integer, nullable=False)

    def __init__(self, **kwargs):
        super().__init__(**kwargs)
        self.document_person_id = kwargs.get('document_person_id')
        self.document_id = kwargs.get('document_id')
        self.person_id = kwargs.get('person_id')
        self.foreign_keys = []

    def foreign_key(self, key, on_delete, on_update):
        self.foreign_keys.append(Column(Integer, foreign_key=key, on_delete=on_delete, on_update=on_update))

    @classmethod
    def descriptor(cls):
        return cls.__name__.lower()


class Duplicate_Person_Candidates(Base):
    #Duplicate_Person_Candidates model representing the Duplicate_Person_Candidates entity

    person1_id = Column(Integer, primary_key=True)
    person2_id = Column(Integer, primary_key=True)
    same_gender = Column(Boolean, nullable=False, default=False)
    shared_docs = Column(Boolean, nullable=False, default=False)
    last_refreshed = Column(Date(type='DATETIME'), nullable=False)

    def __init__(self, **kwargs):
        super().__init__(**kwargs)
        self.person1_id = kwargs.get('person1_id')
        self.person2_id = kwargs.get('person2_id')
        self.same_gender = kwargs.get('same_gender', False)
        self.shared_docs = kwargs.get('shared_docs', False)
        self.last_refreshed = kwargs.get('last_refreshed')
        self.foreign_keys = []

    def foreign_key(self, key, on_delete, on_update):
        self.foreign_keys.append(Column(Integer, foreign_key=key, on_delete=on_delete, on_update=on_update))

    @classmethod
    def descriptor(cls):
        return cls.__name__.lower()


class Education_History(Base):
    #Education_History model representing the Education_History entity

    education_id = Column(Integer, primary_key=True)
    person_id = Column(Integer, nullable=False)
    location_id = Column(Integer)
    institution_name = Column(String(length=100))
    degree_type = Column(String(length=50))
    start_date = Column(Date())
    end_date = Column(Date())
    graduation_status = Column(String(length=20))

    def __init__(self, **kwargs):
        super().__init__(**kwargs)
        self.education_id = kwargs.get('education_id')
        self.person_id = kwargs.get('person_id')
        self.location_id = kwargs.get('location_id')
        self.institution_name = kwargs.get('institution_name')
        self.degree_type = kwargs.get('degree_type')
        self.start_date = kwargs.get('start_date')
        self.end_date = kwargs.get('end_date')
        self.graduation_status = kwargs.get('graduation_status')
        self.foreign_keys = []

    def foreign_key(self, key, on_delete, on_update):
        self.foreign_keys.append(Column(Integer, foreign_key=key, on_delete=on_delete, on_update=on_update))

    @classmethod
    def descriptor(cls):
        return cls.__name__.lower()


class Ethnicity_Region(Base):
    #Ethnicity_Region model representing the Ethnicity_Region entity

    region_id = Column(Integer, primary_key=True)
    region_name = Column(String(length=45))

    def __init__(self, **kwargs):
        super().__init__(**kwargs)
        self.region_id = kwargs.get('region_id')
        self.region_name = kwargs.get('region_name')
        self.foreign_keys = []

    def foreign_key(self, key, on_delete, on_update):
        self.foreign_keys.append(Column(Integer, foreign_key=key, on_delete=on_delete, on_update=on_update))

    @classmethod
    def descriptor(cls):
        return cls.__name__.lower()


class Ethnicity(Base):
    #Ethnicity model representing the Ethnicity entity

    ethnicity_id = Column(Integer, primary_key=True)
    DNA_id = Column(Integer, nullable=False)
    ethnicity_region = Column(Integer, nullable=False)
    percentage = Column(Float(type='DECIMAL(5,2)'))

    def __init__(self, **kwargs):
        super().__init__(**kwargs)
        self.ethnicity_id = kwargs.get('ethnicity_id')
        self.DNA_id = kwargs.get('DNA_id')
        self.ethnicity_region = kwargs.get('ethnicity_region')
        self.percentage = kwargs.get('percentage')
        self.foreign_keys = []

    def foreign_key(self, key, on_delete, on_update):
        self.foreign_keys.append(Column(Integer, foreign_key=key, on_delete=on_delete, on_update=on_update))

    @classmethod
    def descriptor(cls):
        return cls.__name__.lower()


# This class is our family_tree entity class
class Family_Tree(Base):

    tree_id = Column(Integer, primary_key=True)
    tree_name = Column(String(length=100), nullable=False)
    owner_id = Column(Integer, nullable=False)
    creation_date = Column(Date(), nullable=False)
    privacy_level = Column(String(length=20))

    def __init__(self, **kwargs):
        super().__init__(**kwargs)
        self.tree_id = kwargs.get('tree_id')
        self.tree_name = kwargs.get('tree_name')
        self.owner_id = kwargs.get('owner_id')
        self.creation_date = kwargs.get('creation_date')
        self.privacy_level = kwargs.get('privacy_level')
        self.foreign_keys = []

    def foreign_key(self, key, on_delete, on_update):
        self.foreign_keys.append(Column(Integer, foreign_key=key, on_delete=on_delete, on_update=on_update))

    @classmethod
    def descriptor(cls):
        return cls.__name__.lower()


# This class is our historical_record entity class
class Historical_Record(Base):

    record_id = Column(Integer, primary_key=True)
    person_id = Column(Integer, nullable=False)
    source_citation_id = Column(Integer)
    record_type = Column(String(length=50))
    record_date = Column(Date())
    record_content = Column(String())
    readability_score = Column(Integer)

    def __init__(self, **kwargs):
        super().__init__(**kwargs)
        self.record_id = kwargs.get('record_id')
        self.person_id = kwargs.get('person_id')
        self.source_citation_id = kwargs.get('source_citation_id')
        self.record_type = kwargs.get('record_type')
        self.record_date = kwargs.get('record_date')
        self.record_content = kwargs.get('record_content')
        self.readability_score = kwargs.get('readability_score')
        self.foreign_keys = []

    def foreign_key(self, key, on_delete, on_update):
        self.foreign_keys.append(Column(Integer, foreign_key=key, on_delete=on_delete, on_update=on_update))

    @classmethod
    def descriptor(cls):
        return cls.__name__.lower()


# This class is our life_event entity class
class Life_Event(Base):

    event_id = Column(Integer, primary_key=True)
    person_id = Column(Integer, nullable=False)
    location_id = Column(Integer)
    event_type = Column(String(length=50))
    event_date = Column(Date())
    event_description = Column(String())
    verification_status = Column(String(length=20))

    def __init__(self, **kwargs):
        super().__init__(**kwargs)
        self.event_id = kwargs.get('event_id')
        self.person_id = kwargs.get('person_id')
        self.location_id = kwargs.get('location_id')
        self.event_type = kwargs.get('event_type')
        self.event_date = kwargs.get('event_date')
        self.event_description = kwargs.get('event_description')
        self.verification_status = kwargs.get('verification_status')
        self.foreign_keys = []

    def foreign_key(self, key, on_delete, on_update):
        self.foreign_keys.append(Column(Integer, foreign_key=key, on_delete=on_delete, on_update=on_update))

    @classmethod
    def descriptor(cls):
        return cls.__name__.lower()


# This class is our medical_history entity class
class Medical_History(Base):

    medical_id = Column(Integer, primary_key=True)
    person_id = Column(Integer, nullable=False)
    condition_name = Column(String(length=100))
    diagnosis_date = Column(Date())
    severity_level = Column(String(length=20))
    hereditary_indicator = Column(Boolean)
    privacy_level = Column(String(length=20))

    def __init__(self, **kwargs):
        super().__init__(**kwargs)
        self.medical_id = kwargs.get('medical_id')
        self.person_id = kwargs.get('person_id')
        self.condition_name = kwargs.get('condition_name')
        self.diagnosis_date = kwargs.get('diagnosis_date')
        self.severity_level = kwargs.get('severity_level')
        self.hereditary_indicator = kwargs.get('hereditary_indicator')
        self.privacy_level = kwargs.get('privacy_level')
        self.foreign_keys = []

    def foreign_key(self, key, on_delete, on_update):
        self.foreign_keys.append(Column(Integer, foreign_key=key, on_delete=on_delete, on_update=on_update))

    @classmethod
    def descriptor(cls):
        return cls.__name__.lower()


# This class is our migration_path entity class
class Migration_Path(Base):

    migration_id = Column(Integer, primary_key=True)
    person_id = Column(Integer, nullable=False)
    from_location_id = Column(Integer)
    to_location_id = Column(Integer)
    previous_migration_id = Column(Integer)
    migration_date = Column(Date())
    migration_reason = Column(String())

    def __init__(self, **kwargs):
        super().__init__(**kwargs)
        self.migration_id = kwargs.get('migration_id')
        self.person_id = kwargs.get('person_id')
        self.from_location_id = kwargs.get('from_location_id')
        self.to_location_id = kwargs.get('to_location_id')
        self.previous_migration_id = kwargs.get('previous_migration_id')
        self.migration_date = kwargs.get('migration_date')
        self.migration_reason = kwargs.get('migration_reason')
        self.foreign_keys = []

    def foreign_key(self, key, on_delete, on_update):
        self.foreign_keys.append(Column(Integer, foreign_key=key, on_delete=on_delete, on_update=on_update))

    @classmethod
    def descriptor(cls):
        return cls.__name__.lower()


# This class is our military_service entity class
class Military_Service(Base):

    service_id = Column(Integer, primary_key=True)
    person_id = Column(Integer, nullable=False)
    service_branch = Column(String(length=50))
    enlistment_date = Column(Date())
    discharge_date = Column(Date())
    service_number = Column(String(length=50))
    rank_achieved = Column(String(length=50))
    unit_assignment = Column(String(length=100))

    def __init__(self, **kwargs):
        super().__init__(**kwargs)
        self.service_id = kwargs.get('service_id')
        self.person_id = kwargs.get('person_id')
        self.service_branch = kwargs.get('service_branch')
        self.enlistment_date = kwargs.get('enlistment_date')
        self.discharge_date = kwargs.get('discharge_date')
        self.service_number = kwargs.get('service_number')
        self.rank_achieved = kwargs.get('rank_achieved')
        self.unit_assignment = kwargs.get('unit_assignment')
        self.foreign_keys = []

    def foreign_key(self, key, on_delete, on_update):
        self.foreign_keys.append(Column(Integer, foreign_key=key, on_delete=on_delete, on_update=on_update))

    @classmethod
    def descriptor(cls):
        return cls.__name__.lower()


# This class is our occupation_history entity class
class Occupation_History(Base):

    occupation_id = Column(Integer, primary_key=True)
    person_id = Column(Integer, nullable=False)
    location_id = Column(Integer)
    job_title = Column(String(length=100))
    employer_name = Column(String(length=100))
    employment_type = Column(String(length=50))
    start_date = Column(Date())
    end_date = Column(Date())

    def __init__(self, **kwargs):
        super().__init__(**kwargs)
        self.occupation_id = kwargs.get('occupation_id')
        self.person_id = kwargs.get('person_id')
        self.location_id = kwargs.get('location_id')
        self.job_title = kwargs.get('job_title')
        self.employer_name = kwargs.get('employer_name')
        self.employment_type = kwargs.get('employment_type')
        self.start_date = kwargs.get('start_date')
        self.end_date = kwargs.get('end_date')
        self.foreign_keys = []

    def foreign_key(self, key, on_delete, on_update):
        self.foreign_keys.append(Column(Integer, foreign_key=key, on_delete=on_delete, on_update=on_update))

    @classmethod
    def descriptor(cls):
        return cls.__name__.lower()


# This class is our role entity class
class Role(Base):

    role_id = Column(Integer, primary_key=True)
    role_name = Column(String(length=50), nullable=False)
    role_type = Column(String(length=50))

    def __init__(self, **kwargs):
        super().__init__(**kwargs)
        self.role_id = kwargs.get('role_id')
        self.role_name = kwargs.get('role_name')
        self.role_type = kwargs.get('role_type')
        self.foreign_keys = []

    def foreign_key(self, key, on_delete, on_update):
        self.foreign_keys.append(Column(Integer, foreign_key=key, on_delete=on_delete, on_update=on_update))

    @classmethod
    def descriptor(cls):
        return cls.__name__.lower()


# This class is our permission entity class
class Permission(Base):

    permission_id = Column(Integer, primary_key=True)
    role_id = Column(Integer, nullable=False)
    permission_name = Column(String(length=45), nullable=False)
    permision_description = Column(String(length=100))

    def __init__(self, **kwargs):
        super().__init__(**kwargs)
        self.permission_id = kwargs.get('permission_id')
        self.role_id = kwargs.get('role_id')
        self.permission_name = kwargs.get('permission_name')
        self.permision_description = kwargs.get('permision_description')
        self.foreign_keys = []

    def foreign_key(self, key, on_delete, on_update):
        self.foreign_keys.append(Column(Integer, foreign_key=key, on_delete=on_delete, on_update=on_update))

    @classmethod
    def descriptor(cls):
        return cls.__name__.lower()


# This class is our person_dupes entity class
class Person_Dupes(Base):

    person1_id = Column(Integer, primary_key=True)
    person2_id = Column(Integer, primary_key=True)
    same_gender = Column(Boolean, nullable=False, default=False)
    shared_docs = Column(Boolean, nullable=False, default=False)
    last_refreshed = Column(Date(type='DATETIME'), nullable=False)

    def __init__(self, **kwargs):
        super().__init__(**kwargs)
        self.person1_id = kwargs.get('person1_id')
        self.person2_id = kwargs.get('person2_id')
        self.same_gender = kwargs.get('same_gender', False)
        self.shared_docs = kwargs.get('shared_docs', False)
        self.last_refreshed = kwargs.get('last_refreshed')
        self.foreign_keys = []

    def foreign_key(self, key, on_delete, on_update):
        self.foreign_keys.append(Column(Integer, foreign_key=key, on_delete=on_delete, on_update=on_update))

    @classmethod
    def descriptor(cls):
        return cls.__name__.lower()


# This class is our photo_collection entity class
class Photo_Collection(Base):

    photo_id = Column(Integer, primary_key=True)
    contributor_id = Column(Integer, nullable=False)
    location_id = Column(Integer)
    file_name = Column(String(length=255))
    caption = Column(String())
    photo_date = Column(Date())
    upload_date = Column(Date())
    is_featured = Column(Boolean, default=False)

    def __init__(self, **kwargs):
        super().__init__(**kwargs)
        self.photo_id = kwargs.get('photo_id')
        self.contributor_id = kwargs.get('contributor_id')
        self.location_id = kwargs.get('location_id')
        self.file_name = kwargs.get('file_name')
        self.caption = kwargs.get('caption')
        self.photo_date = kwargs.get('photo_date')
        self.upload_date = kwargs.get('upload_date')
        self.is_featured = kwargs.get('is_featured', False)
        self.foreign_keys = []

    def foreign_key(self, key, on_delete, on_update):
        self.foreign_keys.append(Column(Integer, foreign_key=key, on_delete=on_delete, on_update=on_update))

    @classmethod
    def descriptor(cls):
        return cls.__name__.lower()


# This class is our privacy_flags entity class
class Privacy_Flags(Base):

    document_id = Column(Integer, primary_key=True)
    person_id = Column(Integer, primary_key=True)
    doc_access_level = Column(String(length=20), nullable=False)
    med_privacy_level = Column(String(length=20), nullable=False)
    severity = Column(Integer(type='TINYINT'), nullable=False)
    detected_at = Column(Date(type='DATETIME'), nullable=False)

    def __init__(self, **kwargs):
        super().__init__(**kwargs)
        self.document_id = kwargs.get('document_id')
        self.person_id = kwargs.get('person_id')
        self.doc_access_level = kwargs.get('doc_access_level')
        self.med_privacy_level = kwargs.get('med_privacy_level')
        self.severity = kwargs.get('severity')
        self.detected_at = kwargs.get('detected_at')
        self.foreign_keys = []

    def foreign_key(self, key, on_delete, on_update):
        self.foreign_keys.append(Column(Integer, foreign_key=key, on_delete=on_delete, on_update=on_update))

    @classmethod
    def descriptor(cls):
        return cls.__name__.lower()


# This class is our relationship entity class
class Relationship(Base):

    relationship_id = Column(Integer, primary_key=True)
    person1_id = Column(Integer, nullable=False)
    person2_id = Column(Integer, nullable=False)
    relationship_type = Column(String(length=50))
    start_date = Column(Date())
    end_date = Column(Date())
    created_by = Column(Integer)
    verification_status = Column(Boolean)

    def __init__(self, **kwargs):
        super().__init__(**kwargs)
        self.relationship_id = kwargs.get('relationship_id')
        self.person1_id = kwargs.get('person1_id')
        self.person2_id = kwargs.get('person2_id')
        self.relationship_type = kwargs.get('relationship_type')
        self.start_date = kwargs.get('start_date')
        self.end_date = kwargs.get('end_date')
        self.created_by = kwargs.get('created_by')
        self.verification_status = kwargs.get('verification_status')
        self.foreign_keys = []

    def foreign_key(self, key, on_delete, on_update):
        self.foreign_keys.append(Column(Integer, foreign_key=key, on_delete=on_delete, on_update=on_update))

    @classmethod
    def descriptor(cls):
        return cls.__name__.lower()


# This class is our research_log entity class
class Research_Log(Base):

    log_id = Column(Integer, primary_key=True)
    researcher_id = Column(Integer, nullable=False)
    research_date = Column(Date())
    time_spent_minutes = Column(Integer)
    research_objective = Column(String())
    findings_summary = Column(String())

    def __init__(self, **kwargs):
        super().__init__(**kwargs)
        self.log_id = kwargs.get('log_id')
        self.researcher_id = kwargs.get('researcher_id')
        self.research_date = kwargs.get('research_date')
        self.time_spent_minutes = kwargs.get('time_spent_minutes')
        self.research_objective = kwargs.get('research_objective')
        self.findings_summary = kwargs.get('findings_summary')
        self.foreign_keys = []

    def foreign_key(self, key, on_delete, on_update):
        self.foreign_keys.append(Column(Integer, foreign_key=key, on_delete=on_delete, on_update=on_update))

    @classmethod
    def descriptor(cls):
        return cls.__name__.lower()


# This class is our research_note entity class
class Research_Note(Base):

    note_id = Column(Integer, primary_key=True)
    researcher_id = Column(Integer, nullable=False)
    research_topic = Column(String(length=255))
    note_content = Column(String())
    research_status = Column(String(length=20))
    creation_timestamp = Column(Date(type='DATETIME'))

    def __init__(self, **kwargs):
        super().__init__(**kwargs)
        self.note_id = kwargs.get('note_id')
        self.researcher_id = kwargs.get('researcher_id')
        self.research_topic = kwargs.get('research_topic')
        self.note_content = kwargs.get('note_content')
        self.research_status = kwargs.get('research_status')
        self.creation_timestamp = kwargs.get('creation_timestamp')
        self.foreign_keys = []

    def foreign_key(self, key, on_delete, on_update):
        self.foreign_keys.append(Column(Integer, foreign_key=key, on_delete=on_delete, on_update=on_update))

    @classmethod
    def descriptor(cls):
        return cls.__name__.lower()


# This class is our story_archive entity class
class Story_Archive(Base):

    story_id = Column(Integer, primary_key=True)
    storyteller_id = Column(Integer, nullable=False)
    story_title = Column(String(length=255))
    story_content = Column(String())
    recording_date = Column(Date())
    verification_status = Column(String(length=20))
    language = Column(String(length=50))

    def __init__(self, **kwargs):
        super().__init__(**kwargs)
        self.story_id = kwargs.get('story_id')
        self.storyteller_id = kwargs.get('storyteller_id')
        self.story_title = kwargs.get('story_title')
        self.story_content = kwargs.get('story_content')
        self.recording_date = kwargs.get('recording_date')
        self.verification_status = kwargs.get('verification_status')
        self.language = kwargs.get('language')
        self.foreign_keys = []

    def foreign_key(self, key, on_delete, on_update):
        self.foreign_keys.append(Column(Integer, foreign_key=key, on_delete=on_delete, on_update=on_update))

    @classmethod
    def descriptor(cls):
        return cls.__name__.lower()


# This class is our treemembership entity class
class TreeMembership(Base):

    membership_id = Column(Integer, primary_key=True)
    person_id = Column(Integer, nullable=False)
    tree_id = Column(Integer, nullable=False)
    added_by = Column(Integer)
    added_date = Column(Date())

    def __init__(self, **kwargs):
        super().__init__(**kwargs)
        self.membership_id = kwargs.get('membership_id')
        self.person_id = kwargs.get('person_id')
        self.tree_id = kwargs.get('tree_id')
        self.added_by = kwargs.get('added_by')
        self.added_date = kwargs.get('added_date')
        self.foreign_keys = []

    def foreign_key(self, key, on_delete, on_update):
        self.foreign_keys.append(Column(Integer, foreign_key=key, on_delete=on_delete, on_update=on_update))

    @classmethod
    def descriptor(cls):
        return cls.__name__.lower()


# This class is our userrole entity class
class UserRole(Base):

    userrole_id = Column(Integer, primary_key=True)
    user_id = Column(Integer, nullable=False)
    role_id = Column(Integer, nullable=False)
    assigned_date = Column(Date())
    expires_date = Column(Date())

    def __init__(self, **kwargs):
        super().__init__(**kwargs)
        self.userrole_id = kwargs.get('userrole_id')
        self.user_id = kwargs.get('user_id')
        self.role_id = kwargs.get('role_id')
        self.assigned_date = kwargs.get('assigned_date')
        self.expires_date = kwargs.get('expires_date')
        self.foreign_keys = []

    def foreign_key(self, key, on_delete, on_update):
        self.foreign_keys.append(Column(Integer, foreign_key=key, on_delete=on_delete, on_update=on_update))

    @classmethod
    def descriptor(cls):
        return cls.__name__.lower()