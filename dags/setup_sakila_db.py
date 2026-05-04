from airflow import DAG
from airflow.providers.postgres.operators.postgres import PostgresOperator
from datetime import datetime

default_args = {
    'owner': 'data_engineer',
    'start_date': datetime(2026, 5, 4),
    'retries': 0
}

with DAG(
    dag_id='setup_sakila_database',
    default_args=default_args,
    schedule_interval='@once',
    catchup=False,
    tags=['setup', 'pagila'],
    description='Automates the setup of Pagila DB',
    template_searchpath=['/opt/airflow/sql_scripts'] 
) as dag:

    create_sakila_schema = PostgresOperator(
        task_id='create_sakila_schema',
        postgres_conn_id='sakila_source',
        sql='sakila-schema.sql' 
    )

    insert_sakila_data = PostgresOperator(
        task_id='insert_sakila_data',
        postgres_conn_id='sakila_source',
        sql='sakila-insert-data.sql' 
    )

    create_sakila_schema >> insert_sakila_data