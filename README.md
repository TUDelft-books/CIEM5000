# Book

[![call-deploy-book](https://github.com/CIEM5000-2025/book/actions/workflows/call-deploy-book.yml/badge.svg)](https://github.com/CIEM5000-2025/book/actions/workflows/call-deploy-book.yml)

This book contains the course files for the part of matrix method for statics in CIEM5000.

Install the requirements from the repository root with `python -m pip install -r requirements.txt`.
This installs `book/matrixmethod_solution` as an editable package, so notebooks using
the same Python environment can import it with `import matrixmethod_solution as mm`.

Run `bash jupytext.sh` to generate or update notebooks from their Markdown sources.
Generated notebooks are ignored by Git; the book builds from the Markdown files.
Add new notebook Markdown files to the list in that script. The Sphinx autobuild
prebuild script also runs it automatically.