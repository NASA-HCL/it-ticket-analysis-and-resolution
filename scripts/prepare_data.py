"""Rebuild the selected local history, held-out inputs and reference labels."""
import argparse
import csv
import hashlib
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def read_rows(path):
    with path.open(encoding="utf-8-sig", newline="") as file:
        yield from csv.DictReader(file)


def write_rows(path, rows):
    path.parent.mkdir(parents=True, exist_ok=True)
    temp = path.with_suffix(".tmp")
    with temp.open("w", encoding="utf-8-sig", newline="") as file:
        writer = csv.DictWriter(file, fieldnames=list(rows[0]))
        writer.writeheader()
        writer.writerows(rows)
    temp.replace(path)


def prepare(source):
    manifest = list(read_rows(ROOT / "data/sample_manifest.csv"))
    wanted = {item["text_sha256"] for item in manifest}
    selected = {}
    count = 0
    for row in read_rows(source):
        if row["language"].strip().lower() != "en" or row["queue"].strip() != "IT Support":
            continue
        count += 1
        digest = hashlib.sha256((row["subject"] + "\0" + row["body"]).encode()).hexdigest()
        if digest in wanted:
            if digest in selected and row != selected[digest]:
                raise ValueError("Ambiguous records share one selected title and description.")
            selected[digest] = row
    if len(selected) != len(manifest):
        raise ValueError(f"Located {len(selected)} of {len(manifest)} selected records. Check the source version.")
    history, inputs, labels = [], [], []
    for item in manifest:
        row = selected[item["text_sha256"]]
        case_id = item["case_id"]
        if item["split"] == "history":
            history.append({"case_id": case_id, **row})
        else:
            inputs.append({"case_id": case_id, "subject": row["subject"], "body": row["body"]})
            labels.append({"case_id": case_id, "source_type": row["type"], "source_priority": row["priority"]})
    write_rows(ROOT / "data/local/historical_review_sample.csv", history)
    write_rows(ROOT / "evaluation/local/test_ticket_inputs.csv", inputs)
    write_rows(ROOT / "evaluation/local/source_labels.csv", labels)
    print(f"{count} English IT Support rows; {len(history)} history cases; {len(inputs)} held-out inputs.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path, help="Supplied rawdataset.csv or its English IT Support subset")
    prepare(parser.parse_args().source)
