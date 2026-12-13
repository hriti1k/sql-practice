import sqlite3
from pathlib import Path
with sqlite3.connect(":memory:") as db:
    db.executescript(Path(__file__).with_name("practice.sql").read_text(encoding="utf-8"))
    rows = db.execute("SELECT d.name, COUNT(s.id), AVG(s.marks) FROM departments d LEFT JOIN students s ON d.id=s.department_id GROUP BY d.id ORDER BY d.name").fetchall()
    assert rows == [("CSE", 2, 85.0), ("ECE", 1, 70.0)]
    print(*rows, sep="\n")
