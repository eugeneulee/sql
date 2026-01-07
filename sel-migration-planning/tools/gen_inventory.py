#!/usr/bin/env python3
import argparse
import csv
import os
import re
from pathlib import Path
from typing import Dict, List, Tuple, Set


FEATURE_SCENARIO_RE = re.compile(r"^\s*Scenario:\s*", re.IGNORECASE)
FEATURE_OUTLINE_RE = re.compile(r"^\s*Scenario\s+Outline:\s*", re.IGNORECASE)
FEATURE_EXAMPLES_RE = re.compile(r"^\s*Examples\s*:\s*", re.IGNORECASE)
TAG_LINE_RE = re.compile(r"^\s*@(?P<tag>[A-Za-z0-9_\-]+)")

TEST_TITLE_RE = re.compile(r"test\.(?:skip|only)?\s*\(\s*([\"'])(?P<title>.*?)(?<!\\)\1", re.DOTALL)
INLINE_TAG_RE = re.compile(r"@(?P<tag>[A-Za-z0-9_\-]+)")


def should_exclude_tag(tag: str) -> bool:
    # Exclude US/DE ticket tags explicitly
    upper = tag.upper()
    return upper.startswith("US") or upper.startswith("DE")


def parse_feature_file(file_path: Path) -> Dict:
    """
    Parse a Gherkin .feature file to count raw and expanded scenarios and aggregate tags.
    Expanded scenario count accounts for Scenario Outlines by summing the number of data rows
    across their Examples tables. If no Examples rows are found, treat as 1.
    """
    raw_scenarios = 0
    expanded_scenarios = 0
    has_outline = False
    outlines_examples_rows_total = 0
    tags: Set[str] = set()

    try:
        content = file_path.read_text(encoding="utf-8", errors="ignore").splitlines()
    except Exception:
        # Fallback if encoding issues
        content = file_path.read_bytes().decode("latin-1", errors="ignore").splitlines()

    i = 0
    n = len(content)
    while i < n:
        line = content[i]

        # Collect any tag tokens on tag lines
        if line.lstrip().startswith("@"):
            for token in line.strip().split():
                if token.startswith("@"):
                    tag = token[1:]
                    if not should_exclude_tag(tag):
                        tags.add(tag)

        # Scenario (non-outline)
        if FEATURE_SCENARIO_RE.match(line) and not FEATURE_OUTLINE_RE.match(line):
            raw_scenarios += 1
            expanded_scenarios += 1
            i += 1
            continue

        # Scenario Outline
        if FEATURE_OUTLINE_RE.match(line):
            raw_scenarios += 1
            has_outline = True
            examples_rows_for_outline = 0
            i += 1
            # Consume until next Scenario/Outline or EOF
            while i < n and not FEATURE_SCENARIO_RE.match(content[i]) and not FEATURE_OUTLINE_RE.match(content[i]):
                # Tag lines can appear here too
                if content[i].lstrip().startswith("@"):
                    for token in content[i].strip().split():
                        if token.startswith("@"):
                            tag = token[1:]
                            if not should_exclude_tag(tag):
                                tags.add(tag)

                if FEATURE_EXAMPLES_RE.match(content[i]):
                    i += 1
                    # Skip blank lines
                    while i < n and content[i].strip() == "":
                        i += 1
                    # Expect a header row beginning with |
                    # Count contiguous '|' rows as table; first row is header
                    header_seen = False
                    data_rows = 0
                    while i < n and content[i].lstrip().startswith("|"):
                        if not header_seen:
                            header_seen = True
                        else:
                            data_rows += 1
                        i += 1
                    examples_rows_for_outline += max(1, data_rows) if header_seen else 1
                    # Do not continue without incrementing i further here because loop progresses
                    continue
                i += 1
            outlines_examples_rows_total += examples_rows_for_outline
            expanded_scenarios += (examples_rows_for_outline if examples_rows_for_outline > 0 else 1)
            continue

        i += 1

    rel_path = str(file_path)
    # Derive module category from path segments after 'features'
    parts = file_path.parts
    try:
        feat_idx = parts.index('features')
        category = "/".join(parts[feat_idx + 1:feat_idx + 3])  # e.g., frontEnd/tradeMatrix
    except ValueError:
        category = ""

    return {
        "file_path": rel_path,
        "category": category,
        "raw_scenarios": raw_scenarios,
        "expanded_scenarios": expanded_scenarios,
        "has_outline": has_outline,
        "outline_example_rows": outlines_examples_rows_total,
        "tags": sorted(tags),
    }


def walk_feature_dir(root: Path) -> List[Dict]:
    results: List[Dict] = []
    for path in root.rglob("*.feature"):
        results.append(parse_feature_file(path))
    return results


def parse_ts_spec(file_path: Path) -> Dict:
    try:
        text = file_path.read_text(encoding="utf-8", errors="ignore")
    except Exception:
        text = file_path.read_bytes().decode("latin-1", errors="ignore")
    tests = 0
    tags: Set[str] = set()
    for m in TEST_TITLE_RE.finditer(text):
        title = m.group("title")
        tests += 1
        for tm in INLINE_TAG_RE.finditer(title):
            t = tm.group("tag")
            if not should_exclude_tag(t):
                tags.add(t)

    rel_path = str(file_path)
    # Category from src/test/<persona>/<...>.spec.ts
    parts = file_path.parts
    category = ""
    try:
        idx = parts.index("test")
        if idx + 1 < len(parts):
            category = parts[idx + 1]
    except ValueError:
        pass

    return {
        "file_path": rel_path,
        "category": category,
        "tests": tests,
        "tags": sorted(tags),
    }


def walk_ts_tests(root: Path) -> List[Dict]:
    results: List[Dict] = []
    for path in root.rglob("*.spec.ts"):
        results.append(parse_ts_spec(path))
    return results


def walk_unit_tests_2gp(root: Path) -> List[Dict]:
    # Collect JS/TS/TSX tests across webapp folders
    results: List[Dict] = []
    exts = {".test.js", ".spec.js", ".test.jsx", ".spec.jsx", ".test.ts", ".spec.ts", ".test.tsx", ".spec.tsx"}
    for path in root.rglob("*"):
        if not path.is_file():
            continue
        name = path.name
        for ext in exts:
            if name.endswith(ext):
                rel = str(path)
                # Category approximation: segment after 'webapp'
                parts = path.parts
                category = ""
                if "webapp" in parts:
                    widx = parts.index("webapp")
                    if widx + 1 < len(parts):
                        category = parts[widx + 1]
                results.append({
                    "file_path": rel,
                    "category": category,
                })
                break
    return results


def write_csv(path: Path, rows: List[Dict], fieldnames: List[str]):
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("w", newline="", encoding="utf-8") as f:
        writer = csv.DictWriter(f, fieldnames=fieldnames)
        writer.writeheader()
        for r in rows:
            row = r.copy()
            for k, v in list(row.items()):
                if isinstance(v, (list, set)):
                    row[k] = ",".join(v)
            writer.writerow(row)


def main():
    ap = argparse.ArgumentParser(description="Generate inventories for selenium3, portal-tests, and 2gP unit tests")
    ap.add_argument("--s3-features", required=True, help="Path to selenium3 features root")
    ap.add_argument("--pt-tests", required=True, help="Path to portal-tests src/test root")
    ap.add_argument("--twogp-root", required=True, help="Path to 2gP root directory")
    ap.add_argument("--out-dir", required=True, help="Directory to write CSV outputs")
    args = ap.parse_args()

    s3_root = Path(args.s3_features)
    pt_root = Path(args.pt_tests)
    twogp_root = Path(args.twogp_root)
    out_dir = Path(args.out_dir)

    s3_rows = walk_feature_dir(s3_root)
    pt_rows = walk_ts_tests(pt_root)
    unit_rows = walk_unit_tests_2gp(twogp_root)

    write_csv(out_dir / "selenium3_inventory.csv", s3_rows,
              ["file_path", "category", "raw_scenarios", "expanded_scenarios", "has_outline", "outline_example_rows", "tags"])
    write_csv(out_dir / "portal_tests_inventory.csv", pt_rows,
              ["file_path", "category", "tests", "tags"])
    write_csv(out_dir / "2gp_unit_inventory.csv", unit_rows,
              ["file_path", "category"])

    # Also write simple aggregates per category
    agg: Dict[str, Dict[str, int]] = {}
    for r in s3_rows:
        cat = r.get("category") or "_uncategorized"
        agg.setdefault(cat, {"raw": 0, "expanded": 0, "files": 0})
        agg[cat]["raw"] += int(r.get("raw_scenarios", 0) or 0)
        agg[cat]["expanded"] += int(r.get("expanded_scenarios", 0) or 0)
        agg[cat]["files"] += 1
    with (out_dir / "selenium3_category_summary.csv").open("w", newline="", encoding="utf-8") as f:
        w = csv.writer(f)
        w.writerow(["category", "files", "raw_scenarios", "expanded_scenarios"])
        for cat, stats in sorted(agg.items()):
            w.writerow([cat, stats["files"], stats["raw"], stats["expanded"]])


if __name__ == "__main__":
    main()


