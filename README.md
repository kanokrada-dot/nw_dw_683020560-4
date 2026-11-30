# **command lines**

-Create python env with the name .venv
`python -m venv .venv`

```python
#run these every time for CODESPACE
python -m venv .venv #create python env.
source .venv/bin/activate #activate python env
pip install -r requirements.txt
python scripts/data_extract.py

print("Hello World")