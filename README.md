# **Command Lines**

- Create python env. with the name: .venv
python -m venv .venv

python
# Run these every time for CODESPACES
python -m venv .venv # create python env.
source .venv/bin/activate #activate python env
pip install -r requirements.txt #
python scripts/data_extract.py
print('Hello World')

## dbt models

The dbt project is in the repository root. Activate the virtual environment
and install the dependencies before running dbt:

```bash
source .venv/bin/activate
pip install -r requirements.txt
python scripts/load_raw.py
dbt debug
dbt run
dbt test
```
