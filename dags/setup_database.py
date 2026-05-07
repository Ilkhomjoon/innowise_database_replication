from airflow import DAG
from airflow.providers.postgres.operators.postgres import PostgresOperator
from datetime import datetime

default_args = {
    'owner': 'data_engineer',
    'start_date': datetime(2023, 1, 1),
    'retries': 0
}

with DAG(
    dag_id='setup_pagila_database',
    default_args=default_args,
    schedule_interval='@once',
    catchup=False,
    tags=['setup', 'pagila'],
    description='Automates the setup of Pagila DB',
    template_searchpath=['/opt/airflow/sql_scripts'] 
) as dag:

    create_pagila_schema = PostgresOperator(
        task_id='create_pagila_schema',
        postgres_conn_id='postgres_source',
        sql='pagila-schema.sql' 
    )

    insert_pagila_data = PostgresOperator(
        task_id='insert_pagila_data',
        postgres_conn_id='postgres_source',
        sql='pagila-insert-data.sql' 
    )

    create_pagila_schema >> insert_pagila_data