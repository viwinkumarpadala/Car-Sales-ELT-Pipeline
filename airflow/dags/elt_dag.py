import subprocess
from datetime import datetime,timedelta
from airflow import DAG
from airflow.operators.python import PythonOperator
from airflow.operators.docker import DockerOperator
from docker.types import Mount

default_args = {
    'owner': 'airflow',
    'depends_on_past': False,
    'email_on_failure': False,
    'email_on_retry': False,
}

def run_elt():
    script_path = "/opt/airflow/elt_script/elt_script.py"
    result = subprocess.run(["python", script_path],
                            capture_output=True, text=True)
    if result.returncode != 0:
        raise Exception(f"Error: {result.stderr}")
    print(result.stdout)

dag = DAG (
    'elt_workflow_with_dbt',
    default_args=default_args,
    description='ELT workflow with dbt',
    start_date=datetime(2025, 1, 1) - timedelta(days=1),
    catchup=False,
)

task1 = PythonOperator(
    task_id='run_elt',
    python_callable=run_elt,
    dag=dag,
)

task2 = DockerOperator(
    task_id='dbt_run',
    image='ghcr.io/dbt-labs/dbt-postgres:1.4.7',
    command=[
        "run",
        "--profiles-dir", "/root",
        "--project-dir", "/dbt",
        "--full-refresh"
    ],
    auto_remove=True,
    docker_url="unix://var/run/docker.sock",
    network_mode="bridge",
    mounts=[
        Mount(source='C:/Users/Viwin/OneDrive/Desktop/Data_Engineering_Projects/Car_Sales_Analysis/Custom_Postgres',
              target='/dbt', type='bind'),
        Mount(source='C:/Users/Viwin/.dbt',
              target='/root', type='bind'),
    ],
    dag=dag
)

task1 >> task2
