# Build with uv (fast, modern)
build:
	uv build

# Build with standard Python tools (no uv required)
build-py:
	python -m build

install:
	uv pip install --editable .

clean:
	rmdir /S /Q dist
	rmdir /S /Q build
	del /Q *.egg-info

publish:
	python -c "import os;t=os.getenv('PYPI_TOKEN');__import__('subprocess').run(f'python -m twine upload dist/* -u __token__ -p {t}',shell=True)"

upload: publish
