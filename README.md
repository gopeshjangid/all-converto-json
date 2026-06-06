# all-converto-json 🚀

A highly optimized document conversion engine designed to transform PDFs, Office files, and images directly into structured, production-ready JSON payloads. Perfect for LLM ingestion, database storage, and structured software pipelines.

## Features

- **Direct JSON Pipelines:** Seamlessly extracts unstructured document text and formats it into clean JSON objects.
- **Multi-Format Parsing:** Leverages a robust underlying engine to read PDFs, DOCX, XLSX, PPTX, and HTML.
- **Easy Integration:** Ready for backend APIs, data engineering tasks, or retrieval-augmented generation (RAG) applications.

## Quick Start

```python
from all_converto_json import AllConvertoJson

converter = AllConvertoJson()
json_output = converter.convert_to_json("my_document.pdf")
print(json_output)
```

## Local PDF-to-Markdown Test

```bash
make pdf-md
```

This creates a repo-local `.venv-local`, uses `.uv-cache`, installs only the PDF dependencies, and writes Markdown output to `.verification/output.md`.

## Pending Work

Markdown-to-JSON conversion is planned but not finalized yet. The current local workflow is focused on validating reliable PDF-to-Markdown extraction first.

If the local environment is missing dependencies, run:

```bash
make install
```

Use a PDF from Downloads:

```bash
make pdf-md FILE="exam.pdf"
```

Use any full path and output path:

```bash
make pdf-md PDF="/path/to/file.pdf" OUT=".verification/file.md"
```

## Credits and Acknowledgments

`all-converto-json` is built on top of the excellent text-extraction foundations engineered in the open-source [Microsoft MarkItDown](https://github.com/microsoft/markitdown) project. This project extends that work by adding custom JSON structuring workflows under the terms of the MIT License.
