# Indiana University Bloomington Dissertation Template

This is a LaTeX template for PhD dissertations at Indiana University Bloomington. It follows the Graduate School's [doctoral dissertation guide](https://graduate.indiana.edu/academic-requirements/thesis-dissertation/doctoral-guide/sections.html), but it is not an official Graduate School template. Check the current guide before you submit.

## Getting started

1. Get a copy of this repository, or upload it to Overleaf as a new project.
2. Open `dissertation.tex` and fill in your title, name, dates, majors, and committee.
3. In the same file, choose which optional pages to include.
4. Write your text in `FrontMatter/`, `Chapters/`, and `BackMatter/`, and put your sources in `references.bib`.
5. Build the PDF.

### Building on your computer

You need a full installation of [TeX Live](https://tug.org/texlive/), MacTeX, or MiKTeX. From the project folder, run:

```sh
latexmk dissertation.tex
```

This runs XeLaTeX and Biber as many times as needed. MiKTeX users also need Perl for `latexmk`.

### Building on Overleaf

Set the compiler to **XeLaTeX** and the main document to `dissertation.tex` in the project settings.

## Settings in `dissertation.tex`

### Optional pages

The title page, acceptance page, abstract, table of contents, and CV are required. The copyright page, dedication, acknowledgments, and preface are optional. To leave one out, put a `%` in front of its line:

```latex
\documentclass[
  11pt,
  copyright,
  % dedication,
  acknowledgments,
  % preface,
]{iuphd}
```

This example includes a copyright page and acknowledgments, but no dedication or preface. The order of the pages and the page numbers are set for you.

### Majors

Give one `\major` for a single major, or two for a double major. The first argument is the kind of unit: `Department`, `School`, `College`, or `Program`. The second is its name.

| In `dissertation.tex` | On the title page |
| --- | --- |
| `\major{Department}{Biology}` | in the Department of Biology |
| `\major{Department}{Biology}`<br>`\major{Department}{Chemistry}` | in the Departments of Biology and Chemistry |
| `\major{Department}{Biology}`<br>`\major{Program}{Neuroscience}` | in the Department of Biology and the Program of Neuroscience |
| `\major[in]{Program}{Neuroscience}` | in the Program in Neuroscience |

If your title page needs different wording, write it yourself with `\affiliations`. It replaces the text from `\major`. "in the" is added before it and a comma after it:

```latex
\affiliations{Cognitive Science Program \\ and the Department of Biology}
```

The Graduate School's guide does not say how to word a double major, so confirm the line with your department or the Graduate School.

### Committee

Add one `\committeemember` line for each member, with the chair first. Include each member's degree, such as `Ph.D.`

### Dates

- `\date` is the month and year in which you meet all the requirements. This may be later than your defense.
- `\copyrightyear` is the year in which the degree is awarded.
- `\defensedate` is the full date of your defense.

## Files

| File or folder | Contents |
| --- | --- |
| `dissertation.tex` | Your details, the optional pages, and the list of chapters |
| `FrontMatter/` | Dedication, acknowledgments, preface, and abstract |
| `Chapters/` | One folder for each chapter |
| `BackMatter/` | Appendix and CV |
| `references.bib` | Your sources |
| `preamble.tex` | Packages, fonts, and citation style |
| `iuphd.cls` | Page layout. You should not need to change it. |

To add a chapter, create its folder in `Chapters/` and add an `\input` line to `dissertation.tex`. Every path starts from the project folder, including the paths of images:

```latex
\includegraphics[width=\linewidth]{Chapters/Ch2_Examples/images/example.png}
```

## Writing

`Chapters/Ch2_Examples/` shows how to format headings, quotations, footnotes, figures, tables, sideways tables, and equations. Delete it when you no longer need it, along with its `\input` line and the references to it in Chapter 1.

| To get | Write |
| --- | --- |
| (Knuth, 1984) | `\parencite{knuth1984}` |
| Knuth (1984) | `\textcite{knuth1984}` |
| Figure 2.1 | `Figure~\ref{fig:example}` |
| Table 2.1 | `Table~\ref{tab:example}` |

Citations use APA style. To use another style, change `style=apa` in `preamble.tex`.

## Before you submit

- The abstract has 350 words or fewer.
- The CV has no home address, phone number, or page numbers, and it lists your Ph.D. in the same month as the title page.
- No placeholder text is left. Search for "Your", "Month", and "Write your".
- Nothing extends past the one-inch margins. Search `dissertation.log` for "Overfull".

## License

The template is available under the [MIT License](LICENSE).
