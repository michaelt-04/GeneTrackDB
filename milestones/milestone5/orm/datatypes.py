# datatypes.py
#
# This file defines the data types used in the ORM framework. Each class represents
# a specific column type that can be used in the database schema. These types
# are then used by the ORM's base class to define columns in database tables.
#
# The `Column` class in the ORM will reference these data types to configure the
# column's behavior, such as validating values, determining the SQL representation,
# and enforcing constraints.
#
# For example,
#   - The `Integer` class represents an INTEGER column type in SQL.
#   - The `String` class represents a TEXT column type with an optional length constraint.
#   - The `Boolean` class represents a BOOLEAN column type.
#
# Students should implement the missing methods for each type (e.g., `get_sql`, `validate`)
# to ensure proper integration with the ORM and the generation of valid SQL queries.
#
# Example usage in the ORM base class:
#
#   class User:
#       id = Column(Integer, primary_key=True)   # An INTEGER primary key column
#       name = Column(String(255), nullable=False)  # A TEXT column with a length of 255, not nullable
#       is_active = Column(Boolean, default=True)  # A BOOLEAN column with a default value of True
#       created_at = Column(Date)  # A DATE column
#
#   This would represent a "User" table with columns: "id", "name", "is_active", and "created_at".
#   The ORM will use the data types (Integer, String, Boolean, Date) to validate values and generate
#   SQL queries when interacting with the database.

from datetime import datetime, date

class Integer:
    def __init__(self, type="INTEGER", length=None):
        self.type = type
        self.length = length

    def validate(self, value):
        # Validates if the value is an integer AND fits within the SQL type's range.
        if value is None:
            return True 
        
        if not isinstance(value, int):
            raise ValueError(f"Invalid value for Integer: {value}")

        if self.type.upper() == "TINYINT":
            if not (-128 <= value <= 127):
                raise ValueError(f"Value {value} is out of range for TINYINT (-128 to 127)")
       
        elif self.type.upper() == "SMALLINT":
            if not (-32768 <= value <= 32767):
                raise ValueError(f"Value {value} is out of range for SMALLINT")

        elif self.type.upper() in ("INTEGER", "INT"):
            if not (-2147483648 <= value <= 2147483647):
                raise ValueError(f"Value {value} is out of range for INTEGER")

        return True

    def to_sql(self):
        return self.type


class String:
    def __init__(self, type='TEXT', length=None):
        self.type = type
        self.length = length

    def validate_length(self, value):
        # Validates if the value is a string and checks its length.
        if value is None:
            return True
            
        if not isinstance(value, str):
            raise ValueError(f"Invalid value for String: {value}")
            
        if self.length is not None and len(value) > self.length:
            raise ValueError(f"String length {len(value)} exceeds maximum allowed length {self.length}")
        
        return True

    def to_sql(self):
        """
        Returns the SQL representation.
        Handles cases like:
         - String(length=255) -> VARCHAR(255)
         - String(type='CHAR', length=2) -> CHAR(2)
         - String() -> TEXT
        """
        if self.length:
            sql_type = "VARCHAR" if self.type == "TEXT" else self.type
            return f"{sql_type}({self.length})"
            
        return self.type


class Float:
    def __init__(self, type='FLOAT'):
        self.type = type

    def validate(self, value):
        #Validates if the value is a float or integer (which can be cast to float).
        if value is None:
            return True
        if not isinstance(value, (float, int)):
            raise ValueError(f"Invalid value for Float: {value}")
        return True

    def to_sql(self):
        return self.type


class Boolean:
    def __init__(self):
        self.type = "BOOLEAN"

    def validate(self, value):
        #Validates if the value is a boolean or 0/1.
        if value is None:
            return True
        if not isinstance(value, bool) and value not in (0, 1):
            raise ValueError(f"Invalid value for Boolean: {value}")
        return True

    def to_sql(self):
        return self.type


class Date:
    def __init__(self, type='DATE'):
        self.type = type

    def validate(self, value):
        #Validates if the value is a valid date string (YYYY-MM-DD) or a date object.
        if value is None:
            return True 
            
        if isinstance(value, (date, datetime)):
            return True
            
        if isinstance(value, str):
            try:
                datetime.strptime(value, '%Y-%m-%d')
                return True
            except ValueError:
                raise ValueError(f"Invalid date format. Expected YYYY-MM-DD, got: {value}")
        
        raise ValueError(f"Invalid value for Date: {value}")

    def to_sql(self):    
        return self.type


class Blob:
    def __init__(self):
        self.type = "BLOB"

    def validate(self, value):
        # Validates if the value is binary data (bytes).
        
        if value is None:
            return True
        
        # In Python, binary data is handled as 'bytes' or 'bytearray'
        if not isinstance(value, (bytes, bytearray)):
            raise ValueError(f"Invalid value for Blob. Expected bytes, got: {type(value)}")
        
        return True

    def to_sql(self):
        return self.type