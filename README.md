# How close was our tablet dissolution prediction?

**Product B at room temperature had the shortest fitted time, 50.53 seconds.** Our two confirmation runs took 44.72 and 53.99 seconds. Both fell inside the model’s 95% prediction interval of 33.88–67.18 seconds.

The part I’d emphasize is the product comparison. Product B dissolved 37.15 seconds faster than A in cold water and 17.46 seconds faster at room temperature. The advantage narrowed by 19.69 seconds.

![Both products dissolved sooner at room temperature. The gap between them narrowed by 19.69 seconds.](figure.svg)

## How much does the model choice matter?

| Model at confirmation settings | Predicted seconds | 95% prediction interval |
|---|---:|---:|
| Temperature, product and interaction | 50.53 | 33.88–67.18 |
| Also retain water source and tablet form | 50.04 | 34.10–65.97 |

I started with our team’s temperature-by-product model, then kept water source and tablet form in a second fit. At the whole-tablet confirmation setting, the prediction moved by less than half a second. Two runs are a useful check, though too few to judge whether a 95% interval achieves its target coverage.

## Why the intervals need an assumption

The experiment crossed two levels each of water source, temperature, product and tablet form. All 16 combinations appeared once. The four runs behind each point in the chart differ on the other two factors. There is no direct estimate of repeatability at an identical setting.

I reconstructed the fit using orthogonal ±1 coding. Each coefficient is the cross-product of its column with the response divided by 16. With `p` fitted coefficients including the intercept, the residual mean square is the unexplained sum of squares divided by `16 − p`. The prediction variance for one new run is `MSE × (1 + p/16)`.

This approach treats omitted effects as negligible and pools them into residual error. The intervals assume independent errors with constant variance and approximate normality, conditional on the chosen model.

## Reproduce

Tested offline with R 4.5.3 and standard R packages. The renv lockfile records the environment. Run both commands from the repository root to regenerate the chart and report and run the tests.

```sh
Rscript --vanilla run.R
Rscript --vanilla tests.R
```

[summary.R](summary.R) contains fitted orthogonal coefficients, a response sum of squares and the two confirmation times reported separately. For an authorized copy of the cleaned CSV use `Rscript --vanilla prepare.R INPUT.csv check.R`. The script checks every treatment combination, coding, positive times and design orthogonality. It expects liquid_type, liquid_temp, tablet_brand, tablet_size and time_sec. The source workbook had one worksheet. No workbook is required for the public analysis.

## My role

I worked on data cleaning for this Penn State STAT 470W team experiment. We shared the experimental work and report. For the portfolio I reconstructed the model and compared the two fits with AI assistance. The product labels are abbreviated and the experiment dates are unverified.
