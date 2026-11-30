#!/usr/bin/env python3
"""Read-only local catalog membership check; not an acceptance or novelty verdict."""
import gzip,json,sys
from pathlib import Path
root=Path(__file__).resolve().parents[1]
index={}
for name in ['catalog.json','extra.json']:
 for p in json.loads((root/'data'/name).read_text())['problems']:
  index.setdefault(p['id'],[]).append(name)
for r in json.loads((root/'data/extra2.json').read_text())['rows']:
 index.setdefault(r[0],[]).append('extra2.json')
with gzip.open(root/'data/extra3.json.gz','rt') as f:
 for r in json.load(f)['rows']:
  index.setdefault('mo-'+str(r[0]),[]).append('extra3.json.gz')
print(json.dumps([{'id':p,'registered_locally':p in index,'catalogs':index.get(p,[]),
 'next':'Check fresh upstream catalog, all-state PRs/issues, source and literature before proof work' if p in index else 'Do not submit: absent from local catalog'} for p in sys.argv[1:]],indent=2))
