# University of Southampton ECS MSc Dissertation Typst Template

> [!NOTE]
> This is an unofficial template. It is not affiliated with or approved by either the University of Southampton or the School of Electronics and Computer Science (ECS). Check your programme's current requirements and regulations before submitting.

This template provides a good starting point, but is not fixed and can be customised according to the needs of the dissertation.

<p align="center">
  <img src="images/page-1.png" width="33%">
  <img src="images/page-2.png" width="33%">
  <img src="images/page-3.png" width="33%">
</p>

Example uses Typst built-ins and [`callisto`](https://typst.app/universe/package/callisto) for embedding Jupyter notebooks (downloaded automatically on first compile).

## Usage

1. [Fork this repository](https://github.com/szymonmasternak/soton-msc-ecs/fork) to your own GitHub account.
2. Clone your fork and compile:

```sh
git clone https://github.com/<your-username>/soton-msc-ecs.git
cd soton-msc-ecs
typst compile main.typ
```

Or use `typst watch main.typ` to recompile on every save.

Forks of public repositories are public. To keep your dissertation private, create a new private repository and use GitHub's [Import repository](https://github.com/new/import) with this repository's URL instead.

To use it in the Typst web app, upload the files from this repository into a new project.

Write your dissertation in `main.typ`. The settings at the top fill in the front page  and `lib.typ` holds all the styling:

```typ
#import "lib.typ": thesis, statement-of-originality

#show: thesis.with(
  title: [Dissertation Title],
  author: [Author Name],
  date: [Month Year],
  supervisor: [Supervisor Name],
  degree: [Master of Science in Programme Name],
  logo: image("assets/logo.svg"), // remove this line for no logo
)

#statement-of-originality(
  sources: [I have acknowledged all sources, and identified any content taken from elsewhere.],
  resources: [I have not used any resources produced by anyone else.],
  genuine: [The material in the report is genuine, and I have included all my data/code/designs.],
  submitted: [I have not submitted any part of this work for another assessment.],
  ethics: [My work did not involve human participants, their cells or data, or animals.],
)
```

### Automatic PDF builds

A GitHub Actions workflow (`.github/workflows/build.yml`) compiles `main.typ` on every push, pull request, and manual run. Every push to `master` updates a single release, **main.pdf**, on the repository's **Releases** page, so the latest PDF is always in the same place. Builds from other branches and pull requests can be downloaded from the run's **Artifacts** on the Actions tab.

### Statement of Originality

The template includes the standard ECS Statement of Originality page, remade in Typst so it matches the original form. The text in each of the five boxes can be changed through the arguments of `statement-of-originality` as shown in the example above.

## Structure

| File | Purpose |
| --- | --- |
| `main.typ` | Example dissertation: edit this |
| `lib.typ` | All styling of the template |
| `refs.bib` | Example references |
| `assets/logo.svg` | University of Southampton crest for the front page |
| `assets/example.ipynb` | Example notebook, embedded with callisto |

## Logo

The front page uses the University of Southampton logo in `assets/logo.svg`. To use a different logo, replace the file or change the `logo:` path in `main.typ`. You can remove the line for no logo.

## Contributing

Happy to accept any contributions! Feel free to open an issue or a pull request with bug fixes, improvements or suggestions.

## License

Licensed under the [MIT License](LICENSE). The University of Southampton logo and the wording of the ECS Statement of Originality are not covered by this license and remain the property of the University of Southampton.
