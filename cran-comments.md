## Resubmission of an archived package

nomisr was archived on 2025-07-31 for a policy violation: checks failed
when the Nomis API could not be reached. This release fixes that and
changes the maintainer.

## Maintainer change

The maintainer changes from Evan Odell (evanodell91@gmail.com) to Charles
Coverdale. Evan Odell confirmed his agreement by email to
CRAN-submissions@r-project.org on 2026-12-17. He remains listed as an author.

## Changes

* All requests to the API now go through a single helper with a timeout,
  and a failed connection or HTTP error stops with an informative message.
* Every example that calls the API is inside `\donttest{}` and wrapped in
  `try()`, so a failed request cannot stop `R CMD check --run-donttest`.
* All tests that need the API use `skip_on_cran()` and
  `skip_if_offline()`. The one vignette chunk that called the API is no
  longer evaluated, so the vignette builds without network access.

## Test environments

* Local macOS, R 4.5.2: `R CMD check --as-cran --run-donttest`, once
  online and once with all connections to the API refused through a dead
  proxy. Both runs give 0 errors and 0 warnings.

## R CMD check results

0 errors | 0 warnings | 1 note

* The incoming feasibility note: new maintainer, and the package was
  archived on CRAN. The URL check from this machine also reports 403 for
  the three ORCID links in the author list, which orcid.org returns to
  automated requests; the iDs are valid.

The local check also notes example timings above 5 seconds, which apply
only under `--run-donttest` because every example calling the API is inside
`\donttest{}`, and that it could not verify the current time.

## Downstream dependencies

None on CRAN.
