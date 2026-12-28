# Contributing

This blog is mainly for my own use, but if you spot a mistake or something I should change, I welcome those contributions via pull requests. 🫂

## Prerequisites

- [Hugo](https://gohugo.io/installation/) (extended edition)
- [Node.js](https://nodejs.org/) / `npx` (runs `markdownlint-cli2` for Markdown linting)

Clone the repository with its theme submodule:

```bash
git clone --recursive https://github.com/aminelch/aminelch.github.io.git
cd aminelch.github.io
```

## Local Development

Start the local Hugo server:

```bash
make serve
```

## Linting & Checks

Before opening a pull request, run the linters locally:

```bash
make lint-md      # Lint Markdown files in content/
make lint-md-fix  # Auto-fix Markdown formatting in content/
```

This check also runs automatically in CI on every pull request and push to `main`.
