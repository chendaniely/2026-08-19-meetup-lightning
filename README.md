# R-Ladies + PyLadies Vancouver: Quarto lightning demo

2026-08-19

Uses quarto to create html and pdf reports from a qmd source document.
PDFs are created with traditional LaTeX and more modern Typst.

Each document has code, figures, tables, inline and numbered equations,
cross-references, and citations from `references.bib`.


| source | engine | tables |
| --- | --- | --- |
| `demo-r.qmd` | knitr (R) | gt |
| `demo-python.qmd` | jupyter (Python) | Great Tables |
| `demo-notebook.ipynb` | jupyter | pandas |
| `demo-polyglot.qmd` | `{knitr}` + `{reticulate}` (R, Python, SQL) | `{knitr}` |

`demo-polyglot.qmd` passes objects between R and Python (`r.x` / `py$x`)
and queries one SQLite database three ways: raw SQL chunks, `dplyr`/`dbplyr`,
and Python's `sqlite3`.

The `Makefile` has a list of what all the targets are running if you want to see the individual commands.

```sh
make install   # uv sync + R packages (rmarkdown, ggplot2, gt, reticulate, DBI, ...)
make all       # html + latex pdf + typst pdf
make clean
```

Or one document at a time:

```sh
quarto render demo-r.qmd --to typst
```

PDF fidelity varies by route (LaTeX vs Typst, especially for HTML-first tables).

## Slides!

You can render to revealjs to make revealjs slides!

```sh
quarto render demo-r.qmd --to revealjs
```

This by default, since slides and html docs both share the `.html` extension this will overwrite your html doc file.
