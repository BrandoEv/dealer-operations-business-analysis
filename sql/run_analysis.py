from pathlib import Path
import sqlite3, csv
root = Path(__file__).resolve().parents[1]
with sqlite3.connect(':memory:') as db:
    db.execute('CREATE TABLE transfers (request_id TEXT PRIMARY KEY, account_type TEXT, intake_channel TEXT, readiness_business_days INTEGER, rework_flag INTEGER, exception_reason TEXT, final_status TEXT)')
    with (root/'data/transfer_requests.csv').open(newline='') as f:
        db.executemany('INSERT INTO transfers VALUES (?,?,?,?,?,?,?)', list(csv.reader(f))[1:])
    for query in (root/'sql/analysis.sql').read_text().split(';'):
        if not query.strip(): continue
        result=db.execute(query)
        print(' | '.join(c[0] for c in result.description))
        for row in result: print(' | '.join(map(str,row)))
        print()
