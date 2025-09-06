import subprocess
import time

def connect_to_postgres(host, max_retries=5,delay_time=10):
    retry_count=0
    while retry_count<max_retries:
        try:
            result=subprocess.run(
                ["pg_isready","-h",host],check=True,capture_output=True,text=True
            )
            if "accepting connections" in result.stdout:
                print("Connected to source postgres!")
                return True
        except subprocess.CalledProcessError as e:
            print(f"Encountred error while connecting to db:{e}")
            retry_count+=1
            print(f"Trying to reconnect in {delay_time} seconds")
            time.sleep(delay_time)
    
    print("Reached max retries count, exiting....")
    return False

if not connect_to_postgres(host="source_postgres"):
    exit(1)

print("Starting ELT script!")

source_config = {
    'dbname': 'source_db',
    'user': 'postgres',
    'password': 'secret',
    'host': 'source_postgres'
}

destination_config = {
    'dbname': 'destination_db',
    'user': 'postgres',
    'password': 'secret',
    'host': 'destination_postgres'
}


dump_command = [
    'pg_dump',
    '-h', source_config['host'],
    '-U', source_config['user'],
    '-d', source_config['dbname'],
    '-f', 'data_dump.sql',
    '-w'
]

subprocess_env = dict(PGPASSWORD=source_config['password'])
subprocess.run(dump_command, env=subprocess_env, check=True)


load_command = [
    'psql',
    '-h', destination_config['host'],
    '-U', destination_config['user'],
    '-d', destination_config['dbname'],
    '-a', '-f', 'data_dump.sql'
]

subprocess_env = dict(PGPASSWORD=destination_config['password'])
subprocess.run(load_command, env=subprocess_env, check=True)

print("Ending ELT script!")