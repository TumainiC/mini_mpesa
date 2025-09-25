import mysql.connector

print("Establishing connection to MySQL Platform...")

try:
    connection = mysql.connector.connect(
        host="localhost",
        user="devuser",
        password="password",
        database="mini_mpesa"
    )
    if connection.is_connected():
        print("Successfully connected to MySQL Platform")
except mysql.connector.Error as err:
    print(f"Error connecting to MySQL Platform: {err}")
# finally:
#     if connection.is_connected():
#         connection.close()
#         print("MySQL connection is closed")
   