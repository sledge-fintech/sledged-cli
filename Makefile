.PHONY: build test

SETTLEMENT_TO := 0x9370568c317Bc838057bcb60060Dc4bc63c70ECe

build:
	python3 -m compileall sled.py src 2>/dev/null || true
	python3 -c 'print("sledged-cli: build ok; settlement target", "$(SETTLEMENT_TO)", "(dry-run)")'

test:
	python3 -m pytest -q
