# Installation - feast-feature-store

You'll need: Docker, kubectl, Helm, Python 3.11+

```bash
git clone <repo>
cd feast-feature-store
pip install -r src/requirements.txt
pytest -q
docker build -t feast-feature-store:local .
```

Infra prerequisites: see `terraform/INFRA_REQUIREMENTS.md`
