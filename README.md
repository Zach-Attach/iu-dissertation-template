# Indiana University Bloomington Dissertation Template

A LaTeX template for PhD dissertations in any field at Indiana University Bloomington. It follows the Graduate School's rules for [sections](https://graduate.indiana.edu/academic-requirements/thesis-dissertation/doctoral-guide/sections.html) and [formatting](https://graduate.indiana.edu/academic-requirements/thesis-dissertation/doctoral-guide/formatting.html), but it is not an official template, so check the current rules before you submit. See [dissertation.pdf](dissertation.pdf) for what it produces.

## Getting started

1. Download this repository, or upload it to Overleaf as a new project.
2. Fill in your details in `dissertation.tex`, and delete the lines of any optional pages you don't want.
3. Replace the placeholder text in `FrontMatter/`, `Chapters/`, and `BackMatter/`, and put your sources in `references.bib`.
4. Build the PDF:
   - **On Overleaf:** in the project settings, set the compiler to **XeLaTeX** and the main document to `dissertation.tex`.
   - **On your computer:** install [TeX Live](https://tug.org/texlive/), MacTeX, or MiKTeX (which also needs Perl), then run `latexmk` in the project folder.

## What is set for you

- The order and layout of the title page, acceptance page, and other front matter
- Page numbers: none on the title page and CV, ii, iii, iv in the front matter, and 1, 2, 3 from Chapter 1
- One-inch margins, double spacing, and single-spaced long quotations
- 11 or 12 point Times New Roman, or a close match if your computer does not have it, and 10 point footnotes
- A table of contents that includes the bibliography and lists the CV last, without a page number

You should not need to change `iuphd.cls`, which contains these rules.

## Common tasks

- **Add a chapter:** create a file in `Chapters/` and add an `\input` line for it in `dissertation.tex`.
- **Change the citation style:** replace `apa` in `dissertation.tex`. Ask your department which style to use.
- **List your tables or figures:** remove the first `%` from `\listoftables` or `\listoffigures` in `dissertation.tex`.
- **List a double major:** write the wording yourself, for example `\department{Departments of Biology \\ and Chemistry}`. Confirm it with your department or the Graduate School.
- **Widen the left margin:** a bindery other than ProQuest may need this. For another half inch, add these lines before `\begin{document}`:

  ```latex
  \addtolength\oddsidemargin{0.5in}
  \addtolength\textwidth{-0.5in}
  ```

## Before you submit

- The abstract has 350 words or fewer. If the dissertation is not in English, it still needs an English abstract.
- Each committee member's name is followed by their degree.
- The CV has no home address or phone number, and it lists your Ph.D. in the same month as the title page.
- Text in tables, figures, and captions is easy to read, and images are sharp when printed.
- The IU seal and logo do not appear anywhere.
- No placeholder text is left. Search for "Your", "Month", "Title", and "Write your".
- Nothing extends past the margins. Search `dissertation.log` for "Overfull", and check your figures and tables.

## License

[MIT](LICENSE)
