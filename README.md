# UChicago STAT 32960

Course materials for STAT 32960.

## Structure

- `lectures/`: LaTeX source fragments, one per lecture
- `notes/`: Master LaTeX source and compiled course notes
- `code/`: Examples, demonstrations, and assignments
- `figures/`: Figures used in lectures and notes
- `papers/`: Reference papers

## Building the notes

From the repository root, run:

```sh
latexmk -cd -pdf notes/stat_32960.tex
```

The master file includes every lecture from `lectures/` in numerical order.
The VS Code workspace is configured to rebuild the master notes whenever a
LaTeX source file is saved.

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
