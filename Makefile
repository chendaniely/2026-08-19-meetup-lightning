.PHONY: commands install all html pdf typst clean

commands:  ## Show this list of targets
	@grep -E '^[a-zA-Z_-]+:.*## ' $(MAKEFILE_LIST) \
		| awk 'BEGIN {FS = ":.*## "}; {printf "  %-10s %s\n", $$1, $$2}'

install:  ## Install the Python packages into .venv and any missing R packages
	uv sync
	Rscript -e 'missing <- setdiff(c("rmarkdown", "ggplot2", "gt", "reticulate", "DBI", "RSQLite", "dplyr", "dbplyr"), rownames(installed.packages())); if (length(missing)) install.packages(missing, repos = "https://cloud.r-project.org") else message("R packages already installed")'

all: html pdf typst  ## Render every document to every format

html:  ## Render to HTML
	uv run quarto render demo-r.qmd --to html
	uv run quarto render demo-python.qmd --to html
	uv run quarto render demo-notebook.ipynb --to html
	uv run quarto render demo-polyglot.qmd --to html

pdf:  ## Render to PDF through LaTeX
	uv run quarto render demo-r.qmd --to pdf
	uv run quarto render demo-python.qmd --to pdf
	uv run quarto render demo-notebook.ipynb --to pdf
	uv run quarto render demo-polyglot.qmd --to pdf

typst:  ## Render to PDF through Typst
	uv run quarto render demo-r.qmd --to typst
	uv run quarto render demo-python.qmd --to typst
	uv run quarto render demo-notebook.ipynb --to typst
	uv run quarto render demo-polyglot.qmd --to typst

clean:  ## Delete rendered output
	rm -f demo-*.html demo-*.pdf penguins.sqlite
	rm -rf demo-*_files .quarto .jupyter_cache *.quarto_ipynb
