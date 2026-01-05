from airflow import DAG
from cosmos import DbtTaskGroup, ProjectConfig, ProfileConfig
from datetime import datetime

PROJECT_PATH = "/usr/local/airflow/include/ecommerce_dbt"
PROFILES_PATH = f"{PROJECT_PATH}/profiles.yml"

with DAG(
    dag_id="dbt_ecommerce",
    start_date=datetime(2026, 1, 1),
    schedule="@daily",
    catchup=False,
    tags=["dbt", "ecommerce", "analytics"],
):

    dbt_run = DbtTaskGroup(
        group_id="dbt_run",
        project_config=ProjectConfig(
            dbt_project_path=PROJECT_PATH,
        ),
        profile_config=ProfileConfig(
            profile_name="ecommerce_dbt",
            target_name="dev",
            profiles_yml_filepath=PROFILES_PATH,
        ),
        operator_args={
            "dbt_command": "run",
        },
    )

    dbt_test = DbtTaskGroup(
        group_id="dbt_test",
        project_config=ProjectConfig(
            dbt_project_path=PROJECT_PATH,
        ),
        profile_config=ProfileConfig(
            profile_name="ecommerce_dbt",
            target_name="dev",
            profiles_yml_filepath=PROFILES_PATH,
        ),
        operator_args={
            "dbt_command": "test",
        },
    )

    dbt_snapshot = DbtTaskGroup(
        group_id="dbt_snapshot",
        project_config=ProjectConfig(
            dbt_project_path=PROJECT_PATH,
        ),
        profile_config=ProfileConfig(
            profile_name="ecommerce_dbt",
            target_name="dev",
            profiles_yml_filepath=PROFILES_PATH,
        ),
        operator_args={
            "dbt_command": "snapshot",
            "select": "snapshot:*",
        },
    )

    dbt_run >> dbt_test >> dbt_snapshot
