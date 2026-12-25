# Which conditions shorten tablet dissolution time?

Does the difference between two effervescent tablets depend on water temperature?

**Product B at room temperature had the shortest estimated time, 50.53 seconds.** Both subsequent runs, 44.72 and 53.99 seconds, fell within the approximate 95% prediction interval of 33.88–67.18 seconds. The advantage for product B shrank from 37.15 seconds in cold water to 17.46 at room temperature.

![Both products dissolved sooner at room temperature. The gap between them narrowed by 19.69 seconds.](figure.svg)

| Model at confirmation settings | Predicted seconds | 95% prediction interval |
|---|---:|---:|
| Temperature, product and interaction | 50.53 | 33.88–67.18 |
| Also retain water source and tablet form | 50.04 | 34.10–65.97 |

## Why the uncertainty is conditional

The experiment crossed two water sources, temperatures, products and tablet forms in 16 unique runs. There was one observation per combination. The four observations underlying each plotted point vary on two other factors. They cannot estimate pure error at an identical setting.

The primary analysis reconstructs the team's reduced model. The design uses ±1 coding with orthogonal columns. The fitted coefficients are the response cross-products divided by 16. Residual variance comes from the sum of squared responses less the explained sum of squares divided by the residual degrees of freedom. For a new observation the prediction variance is that variance estimate times (1 + p/16), where p counts fitted coefficients including the intercept.

Pooling omitted terms into error assumes their effects are negligible. Intervals ignore model selection and assume independent errors with constant variance and approximate normality. The alternative fit keeps water source and form at the whole-tablet confirmation setting. Two checks give limited evidence about calibration. The response measures physical dissolution time only.

## Reproduce

Run `Rscript --vanilla run.R` followed by `Rscript --vanilla tests.R` from the repository root. Tested with R 4.5.3. Only standard R packages are used. The local renv lockfile records the environment. The build runs offline and regenerates the chart and numerical report.

[summary.R](summary.R) contains fitted orthogonal coefficients, a response sum of squares and the two confirmation times reported separately. For an authorized copy of the cleaned CSV use `Rscript --vanilla prepare.R INPUT.csv check.R`. The script checks every treatment combination, coding, positive times and design orthogonality. It expects liquid_type, liquid_temp, tablet_brand, tablet_size and time_sec. The source workbook had one worksheet. No workbook is required for the public analysis.

## Source and contribution

This AI-assisted model reconstruction draws on a team experiment from Penn State STAT 470W. My documented work includes data cleaning. Experimental work and the original report were collaborative. Product labels are shortened for the analysis. The run dates are unverified. No photographs, raw workbook, report or individual run table are included.
