"""
รันคำสั่ง SQL กับคลังข้อมูล แล้วพิมพ์ผลเป็นตาราง

    python scripts/query.py "SELECT * FROM main_warehouse.dim_product LIMIT 5"
    python scripts/query.py queries/q1_revenue_by_category_month.sql
"""
import sys
from pathlib import Path

try:
    import duckdb
except ModuleNotFoundError:
    ROOT = Path(__file__).resolve().parent.parent
    venv_python = ROOT / ".venv" / ("Scripts/python.exe" if sys.platform == "win32" else "bin/python")
    if venv_python.exists():
        import os

        os.execv(str(venv_python), [str(venv_python), str(Path(__file__).resolve()), *sys.argv[1:]])
    sys.exit("ไม่พบ duckdb กรุณาเปิด .venv แล้วรัน: pip install -r requirements.txt")

# ให้พิมพ์ภาษาไทยได้บน Windows ทุกรุ่น
if hasattr(sys.stdout, "reconfigure"):
    sys.stdout.reconfigure(encoding="utf-8")

ROOT = Path(__file__).resolve().parent.parent
DB_PATH = ROOT / "northwind_dw.duckdb"


def main() -> None:
    if len(sys.argv) != 2:
        sys.exit(__doc__)

    arg = sys.argv[1]
    sql_path = Path(arg)
    try:
        sql = sql_path.read_text(encoding="utf-8") if sql_path.suffix.lower() == ".sql" else arg
    except (OSError, UnicodeDecodeError) as exc:
        sys.exit(f"อ่านไฟล์ SQL ไม่สำเร็จ: {exc}")
    if not DB_PATH.exists():
        sys.exit(f"ไม่พบฐานข้อมูล: {DB_PATH}")

    # read_only=True: เปิดอ่านอย่างเดียว จึงไม่ไปล็อกไฟล์ขณะที่โปรแกรมอื่นใช้งานอยู่
    con = duckdb.connect(str(DB_PATH), read_only=True)
    try:
        result = con.execute(sql)
        if result.description is None:
            sys.exit("คำสั่งนี้ไม่ได้ส่งคืนตารางข้อมูล")
        columns = [d[0] for d in result.description]
        rows = result.fetchall()
    except duckdb.Error as exc:
        sys.exit(f"รัน SQL ไม่สำเร็จ: {exc}")
    finally:
        con.close()

    cells = [[("" if v is None else str(v)) for v in row] for row in rows]
    widths = [max([len(c)] + [len(r[i]) for r in cells]) for i, c in enumerate(columns)]
    print("  ".join(c.ljust(w) for c, w in zip(columns, widths)))
    print("  ".join("-" * w for w in widths))
    for r in cells:
        print("  ".join(v.ljust(w) for v, w in zip(r, widths)))
    print(f"({len(rows)} แถว)")


if __name__ == "__main__":
    main()
