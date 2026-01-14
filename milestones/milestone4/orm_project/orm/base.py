# base.py
#
# This file defines the `Base` class, which serves as the foundation for all ORM models.
# The `Base` class provides essential methods for interacting with the database, such as:
#   - `save()`: Insert or update the current model instance in the database.
#   - `_insert()`: Insert the current instance into the database (private method).
#   - `_update()`: Update the current instance in the database (private method).
#   - `get()`: Retrieve a record by its ID.
#   - `delete()`: Delete a record by its ID.
#   - `all()`: Retrieve all records of the model from the database.
#   - `query()`: Query records based on filter conditions.
#   - `create_schema()`: Generate the schema (sql code) for the model in the database.
#   - `create()`: Uses the generated schema from the previous function to create a table in the database based on the model's schema.
#   - `join()`: Join multiple models together for data retrieval.
#   - `where()`: Add WHERE conditions to queries.
#   - `having()`: Add HAVING conditions to queries.
#   - `group_by()`: Add GROUP BY clauses to queries.
#
# Connection management is critical. Every method interacting with the database must:
#   - Open a new connection and cursor at the start of the operation.
#   - Close the cursor and connection after the operation is complete,
#     whether the operation is successful or not, to avoid memory leaks.
#   - Transactions must be committed on success, and rolled back on failure.
#
# Students should implement proper connection management in each method, including:
#   - Using `try`, `except`, and `finally` to ensure the connection and cursor are always closed.
#   - Handling potential exceptions during database operations and performing rollbacks if needed.
#
# The `Base` class is meant to be subclassed, and any model that extends `Base` will automatically
# inherit the methods for database interaction.


from .dbconnectors import MySQL
from .columns import Column


class Base:
    def __init__(self, **kwargs):
        """Initialize model instance with attributes."""
        self._db = MySQL() # instance of MySQL connector
        for key, value in kwargs.items():
            setattr(self, key, value)


    def save(self):
        """Insert or update the record in the database.

        TODO:
            - If the model instance has an `id`, call `_update()` to update the existing record.
            - Otherwise, call `_insert()` to insert the new record.
            - Ensure connection and cursor management is handled properly (open and close as needed).
        """
        pk = self.primary_key()
        pk_value = self.__dict__.get(pk, None)
        if pk_value is None:
            self._insert()
        else:
            self._update()

    def _insert(self):
        """Insert the current instance into the database.

        TODO:
            - Open a new connection and cursor.
            - Construct the `INSERT` SQL query to add the model instance.
            - Ensure the connection and cursor are properly closed after the operation, even if an error occurs.
            - Commit the transaction if successful; rollback if there's an error.
        """
        # INSERT INTO table (attr1, attr2, attr3) VALUES (%s, %s, %s)
        pk = self.primary_key()
        columns = self.columns()
        table = self.table_descriptor()
        # we are getting all the attributes names but not the pk name
        attributes = [attr for attr, column in columns.items() if not column.is_primary_key()]
        values = [self.__dict__.get(attr, None) for attr in attributes]
        placeholders = ', '.join(['%s'] * len(attributes))
        attr_separated_by_comma = ', '.join(attributes)
        sql = f"INSERT INTO {table} ({attr_separated_by_comma}) VALUES ({placeholders})"
        conn, cursor = MySQL.instance()
        try:
            cursor.execute(sql, values)
            self.__dict__[pk] = cursor.lastrowid
            conn.commit()

        except Exception as err:
            conn.rollback()
            print("An error has occurred", err.args[1])
        
        finally:
            # we need to close all the connections independently of
            # what happens, otherwise, we'll face memory leaks
            cursor.close()
            conn.close()



    def _update(self):
        """Update the current instance in the database.

        TODO:
            - Open a new connection and cursor.
            - Construct the `UPDATE` SQL query to modify the existing record.
            - Ensure the connection and cursor are properly closed after the operation, even if an error occurs.
            - Commit the transaction if successful; rollback if there's an error.
        """
        # UPDATE table SET (attr1=%s, attr2=%s) WHERRE pk = pk_value
        pk = self.primary_key()
        columns = self.columns()
        table = self.table_descriptor()
        pk_value = self.__dict__.get(pk, None)
        attributes = [attr for attr, column in columns.items() if not column.is_primary_key()]
        values = [self.__dict__.get(attr, None) for attr, column in columns.items() if not column.is_primary_key()]
        values.append(pk_value)
        placeholders = [f"{attr}=%s" for attr in attributes]
        placeholders_separated = ', '.join(placeholders)
        sql = f"UPDATE {table} SET {placeholders_separated} WHERE {pk} = %s"
        conn, cursor = MySQL.instance()
        try:
            cursor.execute(sql, values)
            conn.commit()

        except Exception as err:
            conn.rollback()
            print("An error has occurred", err.args[1])
        
        finally:
            # we need to close all the connections independently of
            # what happens, otherwise, we'll face memory leaks
            cursor.close()
            conn.close()

        

    @classmethod
    def get(cls, table, id):
        """Retrieve a record from the database by its ID.

        TODO:
            - Open a connection and cursor.
            - Construct the `SELECT` SQL query to fetch the record by its primary key (`id`).
            - Ensure the connection and cursor are properly closed after the operation.
            - Handle potential exceptions using `try`, `except`, and `finally` blocks.
        """
        # SELECT * FROM table WHERE pk = id
        pk = cls.primary_key()
        sql = f"SELECT * FROM {table} WHERE {pk} = %s"
        values = (id, )
        conn, cursor = MySQL.instance()
        try:
            cursor.execute(sql, values)
            result = cursor.fetchone()
            conn.commit()
            if result is None:
                return None
            return cls(**result)
        except Exception as err:
            conn.rollback()
            print("An error has occurred", err.args[1])

        finally:
            # we need to close all the connections independently of
            # what happens, otherwise, we'll face memory leaks
            cursor.close()
            conn.close()
        


    @classmethod
    def delete(cls, id):
        """Delete a record from the database by its ID.

        TODO:
            - Open a connection and cursor.
            - Construct the `DELETE` SQL query to remove the record by its primary key (`id`).
            - Ensure the connection and cursor are properly closed after the operation.
            - Commit the transaction if successful; rollback if there's an error.
        """
        # DELETE FROM table WHERE pk = id
        pk = cls.primary_key()
        table = cls.table_descriptor()
        sql = f"DELETE FROM {table} WHERE {pk} = %s"
        values = (id, )
        conn, cursor = MySQL.instance()
        try:
            cursor.execute(sql, values)
            conn.commit()
        except Exception as err:
            conn.rollback()
            print("An error has occurred", err.args[1])

        finally:
            # we need to close all the connections independently of
            # what happens, otherwise, we'll face memory leaks
            cursor.close()
            conn.close()

    @classmethod
    def all(cls):
        """Retrieve all records of this model from the database.

        TODO:
            - Open a connection and cursor.
            - Construct the `SELECT` SQL query to fetch all records.
            - Ensure the connection and cursor are properly closed after the operation.
            - Return the results as instances of the model.
        """
        table = cls.table_descriptor()
        sql = f"SELECT * FROM {table}"
        conn, cursor = MySQL.instance()
        try:
            cursor.execute(sql)
            results = cursor.fetchall()
            results_list = []
            conn.commit()
            for result in results:
                results_list.append(cls(**result))
            return results_list

        except Exception as err:
            conn.rollback()
            print("An error has occurred", err.args[1])
        
        finally:
            # we need to close all the connections independently of
            # what happens, otherwise, we'll face memory leaks
            cursor.close()
            conn.close()

        

    @classmethod
    def query(cls, **filters):
        """Query records based on filters.

        TODO:
            - Open a connection and cursor.
            - Construct the `SELECT` SQL query using the provided filters as conditions.
            - Ensure the connection and cursor are properly closed after the operation.
            - Return the results as instances of the model.
        """
        # SELECT * FROM table WHERE attr1 = %s AND attr2 = %s
        table = cls.table_descriptor()
        if filters:
            conditions = [f"{attr} = %s" for attr in filters.keys()]
            where_clause = ' AND '.join(conditions)
            sql = f"SELECT * FROM {table} WHERE {where_clause}"
            values = tuple(filters.values())
        else:
            sql = f"SELECT * FROM {table}"
            values = ()

        conn, cursor = MySQL.instance()
        try:
            cursor.execute(sql, values)
            results = cursor.fetchall()
            results_list = []
            conn.commit()
            for result in results:
                results_list.append(cls(**result))
            return results_list

        except Exception as err:
            conn.rollback()
            print("An error has occurred", err.args[1])

        finally:
            # we need to close all the connections independently of
            # what happens, otherwise, we'll face memory leaks
            cursor.close()
            conn.close()

    @classmethod
    def create(cls):
        """Create a table for an existing schema.

        TODO:
            - Open a connection and cursor.
            - Construct the `CREATE TABLE` SQL query using the provided schema.
            - Ensure the connection and cursor are properly closed after the operation.
            - Commit the transaction if successful; rollback if there's an error.
        """
        table = cls.table_descriptor()
        columns = cls.columns()

        column_defs = []
        for attr, column in columns.items():
            col_def = f"{attr} {column.type.type}"

            if column.auto_increment:
                col_def += " AUTO_INCREMENT"

            if column.primary_key:
                col_def += " PRIMARY KEY"

            if not column.nullable and not column.primary_key:
                col_def += " NOT NULL"

            if column.unique:
                col_def += " UNIQUE"

            if column.default is not None and column.default is not True and not column.primary_key:
                if isinstance(column.default, str):
                    escaped_default = column.default.replace("'", "''")
                    col_def += f" DEFAULT '{escaped_default}'"
                elif isinstance(column.default, bool):
                    col_def += f" DEFAULT {1 if column.default else 0}"
                elif isinstance(column.default, (int, float)):
                    col_def += f" DEFAULT {column.default}"

            column_defs.append(col_def)

        columns_sql = ', '.join(column_defs)

        sql = f"CREATE TABLE IF NOT EXISTS {table} ({columns_sql})"

        conn, cursor = MySQL.instance()
        try:
            cursor.execute(sql)
            conn.commit()

        except Exception as err:
            conn.rollback()
            print("An error has occurred", err.args[1])

        finally:
            # we need to close all the connections independently of
            # what happens, otherwise, we'll face memory leaks
            cursor.close()
            conn.close()

    @classmethod
    def create_schema(cls):
        """Generate the schema for the model in the database.

        TODO:
            - Open a connection and cursor.
            - Construct the `CREATE SCHEMA` SQL query using the provided descriptor.
            - Ensure the connection and cursor are properly closed after the operation.
            - Commit the transaction if successful; rollback if there's an error.
        """
        # CREATE SCHEMA IF NOT EXISTS schema_name
        schema_name = cls.table_descriptor()
        sql = f"CREATE SCHEMA IF NOT EXISTS {schema_name}"
        conn, cursor = MySQL.instance()
        try:
            cursor.execute(sql)
            conn.commit()

        except Exception as err:
            conn.rollback()
            print("An error has occurred", err.args[1])

        finally:
            # we need to close all the connections independently of
            # what happens, otherwise, we'll face memory leaks
            cursor.close()
            conn.close()

    @classmethod
    def join(cls, models):
        """Join multiple models to organize your data.

        TODO:
            - Open a connection and cursor.
            - Construct the appropriate `JOIN` SQL query to combine data from multiple models.
            - Ensure the connection and cursor are properly closed after the operation.
            - Return the joined results.
        """
        # SELECT * FROM table1 INNER JOIN table2 ON condition1 LEFT JOIN table3 ON condition2
        base_table = cls.table_descriptor()
        sql = f"SELECT * FROM {base_table}"

        for model_info in models:
            if isinstance(model_info, tuple):
                if len(model_info) == 3:
                    model_class, join_condition, join_type = model_info
                    join_type = join_type.upper()
                elif len(model_info) == 2:
                    model_class, join_condition = model_info
                    join_type = "INNER"
                else:
                    continue

                join_table = model_class.table_descriptor()
                sql += f" {join_type} JOIN {join_table} ON {join_condition}"

        conn, cursor = MySQL.instance()
        try:
            cursor.execute(sql)
            results = cursor.fetchall()
            conn.commit()
            return results

        except Exception as err:
            conn.rollback()
            print("An error has occurred", err.args[1])

        finally:
            # we need to close all the connections independently of
            # what happens, otherwise, we'll face memory leaks
            cursor.close()
            conn.close()

    @classmethod
    def where(cls, **conditions):
        """Add WHERE conditions to a query.

        TODO:
            - This method should help in adding WHERE conditions to any SELECT query.
            - Build the WHERE clause dynamically based on the given conditions (e.g., `WHERE column = value`).
            - Return the generated WHERE condition string.
        """
        # WHERE attr1 = %s AND attr2 = %s
        if not conditions:
            return ("", ())

        condition_list = []
        values = []
        for attr, value in conditions.items():
            if value is None:
                condition_list.append(f"{attr} IS NULL")
            else:
                condition_list.append(f"{attr} = %s")
                values.append(value)

        where_clause = ' AND '.join(condition_list)
        return (f"WHERE {where_clause}", tuple(values))

    @classmethod
    def having(cls, **conditions):
        """Add HAVING conditions to a query.

        TODO:
            - This method should help in adding HAVING conditions to a query.
            - Construct the HAVING clause dynamically (useful when performing aggregate functions).
            - Return the generated HAVING condition string.
        """
        # HAVING aggregate_func(column) operator value
        if not conditions:
            return ("", ())

        condition_list = []
        values = []
        for attr, value in conditions.items():
            if value is None:
                condition_list.append(f"{attr} IS NULL")
            else:
                condition_list.append(f"{attr} = %s")
                values.append(value)

        having_clause = ' AND '.join(condition_list)
        return (f"HAVING {having_clause}", tuple(values))

    @classmethod
    def group_by(cls, *columns):
        """Add GROUP BY clauses to a query.

        TODO:
            - This method should help in adding GROUP BY clauses to any SELECT query.
            - Construct the GROUP BY clause dynamically based on the provided columns (e.g., `GROUP BY column1, column2`).
            - Return the generated GROUP BY condition string.
        """
        # GROUP BY column1, column2, column3
        if not columns:
            return ""

        columns_list = ', '.join(columns)
        return f"GROUP BY {columns_list}"

    @classmethod
    def columns(cls):
        # hasmap (key, value) (customer_id, Column(...))
        return {attr: column for attr, column in cls.__dict__.items() if isinstance(column, Column)}
    
    @classmethod
    def primary_key(cls):
        columns = cls.columns()
        for attr, column in columns.items():
            if column.is_primary_key():
                return attr
        return 'id'
    
    @classmethod
    def table_descriptor(cls):
        return cls.__name__
