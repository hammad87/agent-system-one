#!/usr/bin/env python3
"""
memory-search.py — Semantic vector search + bidirectional links + knowledge graph
Agent System One

Usage:
  python scripts/memory-search.py "query"              # semantic search
  python scripts/memory-search.py "query" --top 10    # more results
  python scripts/memory-search.py --update-backlinks  # rebuild bidirectional links in all notes
  python scripts/memory-search.py --export-graph      # export knowledge-graph.json
  python scripts/memory-search.py --rebuild-index     # force re-embed all files (clear cache)

Embedding backends (auto-detected, best first):
  1. sentence-transformers  →  pip install sentence-transformers
  2. scikit-learn TF-IDF    →  pip install scikit-learn numpy  (fallback)

Memory layout (all flat — Obsidian-style vault):
  .github/memory/            ← primary vault
    log.md                   ← session log
    index.md                 ← hub / table of contents
    user-profile.md          ← user identity, preferences, patterns
    [topic].md               ← one note per topic, linked via [[wikilinks]]
    .vectors.json            ← embedding cache (gitignored)
    knowledge-graph.json     ← auto-generated from [[links]] (gitignored)
  chats/                     ← chat session archives (YYYY-MM-DD - Title.md)
"""

import os
import sys
import re
import json
import argparse
import hashlib
from pathlib import Path

# ─── Paths ────────────────────────────────────────────────────────────────────
REPO_ROOT   = Path(__file__).resolve().parent.parent
MEMORY_DIR  = REPO_ROOT / ".github" / "memory"
CHATS_DIR   = REPO_ROOT / "chats"
VECTORS_CACHE = MEMORY_DIR / ".vectors.json"

WIKILINK_RE  = re.compile(r'\[\[([^\]\|]+)(?:\|[^\]]+)?\]\]')  # [[Note]] or [[Note|alias]]
BACKLINK_HDR = "## Backlinks"
BACKLINK_SEP = "\n\n---\n"


# ─── Embedding backend ────────────────────────────────────────────────────────

def _try_sentence_transformers():
    try:
        from sentence_transformers import SentenceTransformer
        import numpy as np
        model = SentenceTransformer("all-MiniLM-L6-v2")
        def embed(texts):
            return model.encode(texts, convert_to_numpy=True, show_progress_bar=False)
        return embed, "sentence-transformers:all-MiniLM-L6-v2"
    except ImportError:
        return None, None


def _try_tfidf():
    try:
        from sklearn.feature_extraction.text import TfidfVectorizer
        from sklearn.metrics.pairwise import cosine_similarity as sk_cos
        import numpy as np
        return "tfidf", None
    except ImportError:
        return None, None


def get_backend():
    embed, name = _try_sentence_transformers()
    if embed:
        return embed, name
    backend, _ = _try_tfidf()
    if backend:
        return None, "tfidf"
    print("[ERROR] No embedding backend available.", file=sys.stderr)
    print("  Install one:  pip install sentence-transformers", file=sys.stderr)
    print("  Or fallback:  pip install scikit-learn numpy", file=sys.stderr)
    sys.exit(1)


# ─── File collection ──────────────────────────────────────────────────────────

def collect_files(include_chats: bool = True):
    files = []
    if MEMORY_DIR.exists():
        for f in sorted(MEMORY_DIR.glob("*.md")):
            if not f.name.startswith("."):
                files.append(f)
    if include_chats and CHATS_DIR.exists():
        for f in sorted(CHATS_DIR.glob("*.md")):
            files.append(f)
    return files


# ─── Chunking ─────────────────────────────────────────────────────────────────

def chunk_file(path: Path):
    """Split a file into section chunks (split on ## headings)."""
    try:
        text = path.read_text(encoding="utf-8", errors="ignore")
    except Exception:
        return []
    # Remove backlinks section — not useful for search
    text = re.sub(r'\n---\n## Backlinks\n.*', '', text, flags=re.DOTALL)
    sections = re.split(r'\n(?=## )', text)
    chunks = []
    for s in sections:
        s = s.strip()
        if len(s) < 20:
            continue
        chunks.append({
            "file": str(path.relative_to(REPO_ROOT)),
            "text": s[:2000],
        })
    if not chunks:
        chunks.append({"file": str(path.relative_to(REPO_ROOT)), "text": text[:2000]})
    return chunks


# ─── Embedding cache ──────────────────────────────────────────────────────────

def load_cache():
    if VECTORS_CACHE.exists():
        try:
            return json.loads(VECTORS_CACHE.read_text(encoding="utf-8"))
        except Exception:
            return {}
    return {}


def save_cache(cache: dict):
    MEMORY_DIR.mkdir(parents=True, exist_ok=True)
    VECTORS_CACHE.write_text(json.dumps(cache), encoding="utf-8")


# ─── Search ───────────────────────────────────────────────────────────────────

def search(query: str, top_n: int = 5, rebuild: bool = False):
    import numpy as np

    files  = collect_files()
    chunks = []
    for f in files:
        chunks.extend(chunk_file(f))
    if not chunks:
        print("No memory files found.", file=sys.stderr)
        return []

    texts = [c["text"] for c in chunks]
    embed, backend = get_backend()

    if backend == "tfidf":
        from sklearn.feature_extraction.text import TfidfVectorizer
        from sklearn.metrics.pairwise import cosine_similarity as sk_cos
        vec = TfidfVectorizer(stop_words="english", max_features=10000)
        matrix = vec.fit_transform(texts + [query])
        sims   = sk_cos(matrix[-1], matrix[:-1])[0]
    else:
        # sentence-transformers with cache
        cache   = {} if rebuild else load_cache()
        vectors = []
        changed = False
        for chunk in chunks:
            key = hashlib.md5((chunk["file"] + chunk["text"]).encode()).hexdigest()
            if key in cache:
                vectors.append(cache[key])
            else:
                vec = embed([chunk["text"]])[0].tolist()
                cache[key] = vec
                vectors.append(vec)
                changed = True
        if changed:
            save_cache(cache)

        mat = np.array(vectors, dtype=float)
        q   = embed([query])[0].astype(float)
        # cosine similarity
        norms = np.linalg.norm(mat, axis=1, keepdims=True)
        norms[norms == 0] = 1
        mat = mat / norms
        q_n = np.linalg.norm(q) or 1
        sims = mat @ (q / q_n)

    top_idx = np.argsort(sims)[::-1][:top_n]
    results = []
    for i in top_idx:
        score = float(sims[i])
        if score < 0.04:
            continue
        results.append({
            "score":  score,
            "file":   chunks[i]["file"],
            "excerpt": chunks[i]["text"][:300].replace("\n", " "),
        })
    return results


# ─── Wikilink parsing ─────────────────────────────────────────────────────────

def read_forward_links(path: Path):
    try:
        text = path.read_text(encoding="utf-8", errors="ignore")
    except Exception:
        return set()
    # Strip backlinks section before parsing forward links
    text = re.sub(r'\n---\n## Backlinks\n.*', '', text, flags=re.DOTALL)
    return {m.strip() for m in WIKILINK_RE.findall(text)}


# ─── Bidirectional links ──────────────────────────────────────────────────────

def update_backlinks():
    """
    Scan all .github/memory/*.md files.
    Parse [[wikilinks]], compute reverse edges, rewrite ## Backlinks sections.
    """
    files = [f for f in MEMORY_DIR.glob("*.md") if not f.name.startswith(".")]
    if not files:
        print("[WARN] No memory files found.")
        return {}

    # Build stem lookup: lowercase stem/name → Path
    stem_map = {}
    for f in files:
        stem_map[f.stem.lower()] = f
        stem_map[f.name.lower()] = f

    # Forward links: stem → set of target stems
    forward = {}
    for f in files:
        stem   = f.stem
        links  = read_forward_links(f)
        targets = set()
        for lk in links:
            key = lk.lower().replace(".md", "")
            if key in stem_map:
                targets.add(stem_map[key].stem)
        forward[stem] = targets

    # Invert: stem → set of stems that link TO it (backlinks)
    backlinks = {f.stem: set() for f in files}
    for src, targets in forward.items():
        for tgt in targets:
            if tgt in backlinks:
                backlinks[tgt].add(src)

    # Rewrite each file's ## Backlinks section
    updated = 0
    for f in files:
        stem = f.stem
        bl   = sorted(backlinks.get(stem, set()))
        try:
            text = f.read_text(encoding="utf-8", errors="ignore")
        except Exception:
            continue

        # Strip existing backlinks section
        text = re.sub(r'\n\n---\n## Backlinks\n.*', '', text, flags=re.DOTALL).rstrip()

        if bl:
            text += BACKLINK_SEP + BACKLINK_HDR + "\n"
            text += "\n".join(f"- [[{b}]]" for b in bl)

        f.write_text(text + "\n", encoding="utf-8")
        updated += 1

    print(f"[OK] Backlinks updated in {updated} files.")
    for stem, bl in sorted(backlinks.items()):
        if bl:
            print(f"     {stem}  ←  {', '.join(sorted(bl))}")
    return backlinks


# ─── Knowledge graph export ───────────────────────────────────────────────────

def export_graph():
    """
    Parse all [[wikilinks]] and export a knowledge-graph.json.
    Nodes = memory files. Edges = wikilinks between them.
    Auto-generates from bidirectional links — no manual KG maintenance needed.
    """
    files = [f for f in MEMORY_DIR.glob("*.md") if not f.name.startswith(".")]
    stems = {f.stem for f in files}

    graph = {
        "generated": str(Path(__file__).stat().st_mtime),
        "nodes": [],
        "edges": [],
    }

    for f in sorted(files):
        graph["nodes"].append({
            "id":    f.stem,
            "file":  f.name,
            "label": f.stem.replace("-", " ").replace("_", " ").title(),
        })

    seen_edges = set()
    for f in sorted(files):
        for target in sorted(read_forward_links(f)):
            tgt_stem = target.replace(".md", "")
            if tgt_stem in stems:
                edge_key = tuple(sorted([f.stem, tgt_stem]))
                if edge_key not in seen_edges:
                    graph["edges"].append({"source": f.stem, "target": tgt_stem})
                    seen_edges.add(edge_key)

    out = MEMORY_DIR / "knowledge-graph.json"
    out.write_text(json.dumps(graph, indent=2, ensure_ascii=False), encoding="utf-8")
    print(f"[OK] Knowledge graph → {out}")
    print(f"     Nodes: {len(graph['nodes'])} | Edges: {len(graph['edges'])}")
    return graph


# ─── CLI ──────────────────────────────────────────────────────────────────────

def main():
    parser = argparse.ArgumentParser(
        description="Memory Search — Agent System One",
        formatter_class=argparse.RawDescriptionHelpFormatter,
        epilog=__doc__,
    )
    parser.add_argument("query",             nargs="?",          help="Search query text")
    parser.add_argument("--top",             type=int, default=5, help="Max results (default: 5)")
    parser.add_argument("--update-backlinks", action="store_true", help="Rebuild bidirectional link sections")
    parser.add_argument("--export-graph",    action="store_true", help="Export knowledge-graph.json")
    parser.add_argument("--rebuild-index",   action="store_true", help="Clear cache and re-embed all files")
    args = parser.parse_args()

    ran_something = False

    if args.update_backlinks:
        update_backlinks()
        ran_something = True

    if args.export_graph:
        export_graph()
        ran_something = True

    if args.query:
        results = search(args.query, top_n=args.top, rebuild=args.rebuild_index)
        if not results:
            print(f'No results found for: "{args.query}"')
        else:
            print(f'\n\U0001f50d Results for: "{args.query}"\n')
            for i, r in enumerate(results, 1):
                print(f"{'─'*60}")
                print(f"[{i}]  score={r['score']:.3f}  |  {r['file']}")
                print(f"     {r['excerpt'][:220]}...")
                print()
        ran_something = True

    if not ran_something:
        parser.print_help()


if __name__ == "__main__":
    main()
