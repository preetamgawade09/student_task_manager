import mysql.connector

# Database connection details

def get_database_connection():
    connection = mysql.connector.connect(
        host = "gateway01.ap-southeast-1.prod.aws.tidbcloud.com",
        user = "3CqNHkXsuC9mmLe.root",
        password = "5yE8sGhO2L4e9D3q",
        database = "student_task_manager",
        port = "4000"
    )
    return connection