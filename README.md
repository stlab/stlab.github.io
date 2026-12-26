# stlab.cc

Source for [stlab.cc](https://stlab.cc): the STLab blog, release notes, and static pages, built
with Jekyll and the [Adobe Hyde theme](https://github.com/adobe/hyde-theme).

The STLab API reference is built with Doxygen from the
[stlab repository](https://github.com/stlab/stlab) and published by that repository's GitHub
Pages project site at [stlab.cc/stlab/](https://stlab.cc/stlab/). Links to the old `/doxygen/`
location are redirected there by [`404.html`](404.html).

Pull requests for typos, examples, and other improvements are welcome. For library issues, use
the [stlab repository](https://github.com/stlab/stlab).

## Build

**Prerequisites:** Ruby ([`.ruby-version`](.ruby-version)) and Bundler, or
[Docker](tools/docker-tools/README.md).

```bash
./tools/docs/build-site.sh
```

Output is written to `_site/`. Options:

- `--refresh-releases` — update `_data/releases.json`, `contributors.json`, and `tags.json`
  from the GitHub API for `stlab/stlab` before building

Set `GITHUB_TOKEN` to authenticate GitHub API requests and avoid the lower unauthenticated rate
limit. Failed requests stop the build and leave the existing data files unchanged.

Run the refresh regression checks with Bash and Python 3:

```bash
python3 tools/docs/test-about.py
```

## Preview

```bash
bundle exec jekyll serve
```

Live preview with browser-sync (maintainers): `./tools/docs/start.sh`. See
[`tools/docker-tools/README.md`](tools/docker-tools/README.md).

## Deployment

[`.github/workflows/pages.yml`](.github/workflows/pages.yml) refreshes the release data, builds
the site, and deploys it to GitHub Pages on pushes to `master`, daily (to pick up new
`stlab/stlab` releases), and on manual workflow dispatch.

## Maintainer scripts

| Script | Purpose |
|--------|---------|
| [`tools/docs/build-site.sh`](tools/docs/build-site.sh) | Build the site into `_site/` |
| [`tools/docs/start.sh`](tools/docs/start.sh) | Build, then Jekyll watch + browser-sync |
| [`tools/docs/update.sh`](tools/docs/update.sh) | `bundle install` (`--lock` refreshes `Gemfile.lock`) |
| [`about.sh`](about.sh) | Refresh `_data/` from the GitHub API |

## History

The site lived in this repository until 2022, then moved into the `docs/` directory of
[stlab/stlab](https://github.com/stlab/stlab), and moved back here when the API reference was
separated into the stlab project site.
