# UChicago STAT 32960

Course materials for STAT 32960.

## Structure

- `lectures/`: LaTeX source fragments, one per lecture
- `notes/`: Master LaTeX source and compiled course notes
- `code/`: Examples, demonstrations, and assignments
- `figures/`: Figures used in lectures and notes
- `papers/`: Reference papers
- `references.bib`: Shared bibliography for notes, slides, and syllabus

## Building the notes

From the repository root, run:

```sh
latexmk -cd -pdf notes/stat_32960.tex
```

The master file includes every lecture from `lectures/` in numerical order.
The VS Code workspace is configured to rebuild the master notes whenever a
LaTeX source file is saved.

## Citing sources

Add each source once to [references.bib](references.bib). Use the entry key
in any lecture, slide, or syllabus. For example,

```tex
\textcite{jolliffe2002pca} discusses the power method.
For the cost of Krylov methods, see \parencite[Eq.~(3.3)]{halko2011randomness}.
```

Each document lists only the works it cites. Lecture fragments inherit the
setup from the master notes. Build with `latexmk -cd -pdf` as above so that
latexmk runs Biber and resolves paths relative to the main TeX file.

For a new standalone document, add the following to the preamble, adjusting
the path to the repository root (e.g. `../../references.bib` for a slide
deck two directories deep).

```tex
\usepackage[backend=biber,style=authoryear,maxcitenames=2,useprefix=true]{biblatex}
\addbibresource{../references.bib}
```

Put `\printbibliography[title={References}]` before `\end{document}`.
For Beamer, use the references frame in [intro.tex](slides/01-introduction/intro.tex).

## Course website

Open [docs/index.html](docs/index.html) locally to preview the site.
Edit the schedule and class details there. Check the PDF page links
when the pagination of the notes changes.

The VS Code LaTeX Workshop recipe runs `sh sync-site.sh` after a successful
build. Run the same command from the repository root after building outside
VS Code. It copies selected files to `docs/assets/`.
For new materials, add the source paths to the script and link them in the HTML.

Commit the updated `docs/` folder and push to `main`. In GitHub Settings →
Pages, select **Deploy from a branch**, choose **main** and **/docs**, and save.
