# Pick a guide in the requested language

**Public parks** · [Watch the animated Workbench lesson](https://originchaindb.com/university/#3605) · [Market Store](https://originchaindb.com/university/animated/market-store/index.html#pick-a-guide-in-the-requested-language)

**Can a visitor read the original Spanish guide?** A multilingual park app can retrieve an approved translation when one is available. Visitors get the words the park actually published.

Picture three language tabs on a leaflet. Use the visitor's chosen tab before looking for details inside the text.

## Get the project

Use Python 3.12. The included sample is fictional. You can start with the offline preview without credentials.

```sh
git clone https://github.com/originchaindb/example-pick-a-guide-in-the-requested-language.git
cd example-pick-a-guide-in-the-requested-language
python3 -m venv .venv
source .venv/bin/activate
python run.py --check
```

On Windows activate the environment with `.venv\Scripts\Activate.ps1`. The preview uses SQLite in memory. For the actual OriginChainDB exercise, continue below.

## Sample data

The editable input is [sample.json](sample.json). Each row has a unique `id`.

| id | lang | body |
| --- | --- | --- |
| A | en | lake opens at eight |
| B | es | lago abre a las ocho |
| C | fr | lac ouvre a huit |

## Connect OriginChainDB

1. Create or choose a **development** database in [OriginChainDB](https://originchaindb.com/). Open **Connect** and copy its complete HTTPS database URL. Use a database access token that can create, insert into and read the sample table. Leave production data out of the exercise.
2. In a Bash or Zsh terminal, install the [Python SDK](https://github.com/originchaindb/originchaindb-python) and set the connection for this session. Paste the token at the hidden prompt. Keep it out of files and source control.

```sh
python -m pip install -r requirements.txt
export OC_URL='https://replace-with-the-database-address-from-Connect'
printf 'Database token > '
read -rs OC_TOKEN
echo
export OC_TOKEN
python run.py --live --load --check
```

3. The first load creates `unishop.parkguide` and inserts the sample. Rerun with `python run.py --live --check` to read it without loading again. If a load fails partway, inspect that table first and start the exercise in a fresh sandbox. The script never drops an existing table.
4. To follow along in Workbench instead, open SQL and run [workbench.sql](workbench.sql) one statement at a time. Skip CREATE and INSERT if the sample already exists.

## Read the results

### 1. Inspect the data

```sql
SELECT id, lang
FROM unishop.parkguide
ORDER BY id;
```

Read the short language codes. E S identifies the Spanish edition. Each edition has its own source label.

### 2. Answer the question

```sql
SELECT id, body
FROM unishop.parkguide
WHERE lang = 'es';
```

Select that code. Page B gives the original Spanish wording. Our project returns the quote with its label, preserving the translation.

```json
[
  {
    "id": "B",
    "body": "lago abre a las ocho"
  }
]
```

[expected.json](expected.json) contains both results captured on OriginChainDB. The check compares row values and counts without requiring a particular display order.

## Take it further

Inspect how this project handles evidence before presenting an answer. The demonstration uses only the records in your practice table.

After the connected sample run, leave the environment variables set and run `python explore.py`.

## Try a change

Try requesting a language that is missing. Offer a choice of available editions instead of silently switching.

Edit a local copy of `sample.json` and run `python run.py`. Leave off `--check` when you change the input. For a new connected run, use a fresh development database. Clear the terminal variables when you finish with `unset OC_TOKEN OC_URL`.
