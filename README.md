# Indiana University Bloomington Dissertation Template

A LaTeX template for PhD dissertations at Indiana University Bloomington. It follows the Graduate School's [doctoral dissertation guide](https://graduate.indiana.edu/academic-requirements/thesis-dissertation/doctoral-guide/sections.html), but it is not an official template, so check the current guide before you submit. See [dissertation.pdf](dissertation.pdf) for what it produces.

## Getting started

1. Download this repository, or upload it to Overleaf as a new project.
2. Fill in your details in `dissertation.tex`, and delete the lines of any optional pages you don't want.
3. Replace the placeholder text in `FrontMatter/`, `Chapters/`, and `BackMatter/`.
4. Build the PDF:
   - **On Overleaf:** in the project settings, set the compiler to **XeLaTeX** and the main document to `dissertation.tex`.
   - **On your computer:** install [TeX Live](https://tug.org/texlive/), MacTeX, or MiKTeX (which also needs Perl), then run `latexmk` in the project folder.

## Files

| File or folder | Contents |
| --- | --- |
| `dissertation.tex` | Your details, citation style, packages, and the order of pages and chapters |
| `FrontMatter/` | Dedication, acknowledgments, preface, and abstract |
| `Chapters/` | One file for each chapter |
| `Figures/` | Images |
| `BackMatter/` | Appendix and CV |
| `references.bib` | Your sources |
| `iuphd.cls` | Page layout. You should not need to change it. |

## Common tasks

- **Add a chapter:** create a file in `Chapters/` and add an `\input` line for it in `dissertation.tex`.
- **Format text, citations, figures, tables, or equations:** copy from `Chapters/examples.tex`. Delete that file, its `\input` line, and the references to it in `Chapters/introduction.tex` when you are done.
- **List a double major:** write the wording yourself, for example `\department{Departments of Biology \\ and Chemistry}`. Confirm it with your department or the Graduate School.

## Before you submit

- The abstract has 350 words or fewer.
- The CV has no home address, phone number, or page numbers, and it lists your Ph.D. in the same month as the title page.
- No placeholder text is left. Search for "Your", "Month", and "Write your".
- Nothing extends past the one-inch margins. Search `dissertation.log` for "Overfull".

## License

[MIT](LICENSE)
