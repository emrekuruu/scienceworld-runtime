# ScienceWorld runtime

Shared Linux AMD64 and ARM64 base for [ScienceWorld Harbor](https://huggingface.co/datasets/emrekuruu/scienceworld-harbor). Includes Python 3.11, Temurin JRE 11, ScienceWorld 1.2.3 and Py4J 0.10.9.9. Episode selection, simulator wrapper and scoring stay in the dataset.

Build and check locally:

```sh
docker build -t scienceworld-runtime .
docker run --rm --network none -i scienceworld-runtime python - < smoke.py
```

CI tests both native architectures before publishing a combined manifest at `ghcr.io/emrekuruu/scienceworld-runtime:<git-commit>`. Use the combined digest in task builds.
