# Converted PDFs (`converted-pdfs/`)

**Rule**: Agents MUST NEVER read raw `.pdf` files directly.
Whenever a PDF needs to be read or analyzed:
1. Convert the PDF into Markdown using [`pdf2md-skill`](https://github.com/yuhaoliu7456/pdf2md-skill).
2. Save the converted Markdown file (and any extracted assets) in this directory (`converted-pdfs/<pdf-basename>.md`).
3. Read and reference the converted Markdown file from here.
