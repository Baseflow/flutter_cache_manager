# Contributing to the Flutter Cache Manager package

## What you will need

- A Linux, Mac OS X, or Windows machine (note: to run and compile iOS specific parts you'll need access to a Mac OS X machine);
- git (used for source version control, installation instruction can be found [here](https://git-scm.com/));
- The Flutter SDK (installation instructions can be found [here](https://flutter.io/get-started/install/));
- A personal GitHub account (if you don't have one, you can sign-up for free [here](https://github.com/))

## Setting up your development environment

- Fork `https://github.com/Baseflow/flutter_cache_manager` into your own GitHub account. If you already have a fork and moving to a new computer, make sure you update you fork.
- If you haven't configured your machine with an SSH key that's known to github, then
follow [GitHub's directions](https://help.github.com/articles/generating-ssh-keys/)
to generate an SSH key.
- Clone your forked repo on your local development machine: `git clone git@github.com:<your_name_here>/flutter_cache_manager.git`
- Change into the `flutter_cache_manager` directory: `cd flutter_cache_manager`
- Add an upstream to the original repo, so that fetch from the main repository and not your clone: `git remote add upstream git@github.com:Baseflow/flutter_cache_manager.git`

## Running the example project

- Change into the example directory for the package you are working on, e.g. `cd flutter_cache_manager/example`
- Run the App: `flutter run`

## Contribute

We really appreciate contributions via GitHub pull requests. To contribute take the following steps:

- Make sure you are up to date with the latest code on main:
  - `git fetch upstream`
  - `git checkout upstream/main -b <name_of_your_branch>`
- Apply your changes
- Verify your changes and fix potential warnings/ errors (run from the package you changed):
  - Check formatting: `dart format .`
  - Run static analyses: `flutter analyze`
  - Run unit-tests: `flutter test`
- Commit your changes: `git commit -am "<your informative commit message>"`
- Push changes to your fork: `git push origin <name_of_your_branch>`

Send us your pull request:

- Go to `https://github.com/Baseflow/flutter_cache_manager` and click the "Compare & pull request" button.

 Please make sure you solved all warnings and errors reported by the static code analyses and that you fill in the full pull request template. Failing to do so will result in us asking you to fix it.

## Pull request scope and versioning

Each pull request should follow these conventions:

- **One package per PR** — keep changes confined to a single package directory (`flutter_cache_manager/`, `flutter_cache_manager_firebase/`). If your change touches both, see [Changes that span more than one package](#changes-that-span-more-than-one-package).
- **Bump the version and add a dated CHANGELOG entry** — bump that package's `version:` in `pubspec.yaml` following [semver](https://dart.dev/tools/pub/versioning), and add a matching `## [x.y.z] - YYYY-MM-DD` section to its `CHANGELOG.md`, dated the day you open the pull request. Docs-only and CI-only pull requests skip this step. Entries should follow the style conventions also used by Flutter which can be found in their [CHANGELOG style guide](https://github.com/flutter/flutter/blob/master/docs/ecosystem/contributing/README.md#changelog-style).

## Changes that span more than one package

Open one pull request per package. Each package has its own version and is released on its own, so maintainers need to merge and publish them one at a time. Skip any package your change does not touch.

1. `flutter_cache_manager`. The Firebase package depends on it, so it is merged and published first.
2. `flutter_cache_manager_firebase`. If it uses something new from `flutter_cache_manager`, raise its `flutter_cache_manager` constraint to the version that added it. Check new major versions in particular: `^3.4.2` does not allow `4.0.0`.

You can open the second pull request as a draft while you wait. If it uses an unpublished API, it fails CI until the `flutter_cache_manager` version it needs is on pub.dev. Describe the whole change in the first pull request and link the other to it.
