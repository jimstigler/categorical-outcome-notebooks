# Modeling Categorical Outcomes — CourseKata Draft Notebooks

This repository contains **work-in-progress R/Jupyter notebooks** for introductory statistics and data science, using CourseKata's modeling approach. The underlying idea is that models predict outcomes and predictions can be evaluated by examining error (**DATA = MODEL + ERROR**).

Parts 1–5 focus on **binary outcomes**, using whether a college student passed a course (coded 0/1) as a recurring example. Parts 6–7 extend the modeling approach to **outcomes with more than two categories**, culminating in the connection between categorical variation, Gini impurity, and squared prediction error. Students learn to model predicted probabilities, compare models, and investigate how well predictions generalize to new observations.

## Notebook sequence

Click a notebook title to view its source on GitHub, or select **Open in Playground** to open the latest version directly in the CourseKata Playground. To open it in a new tab, Command-click (Mac) or Ctrl-click (Windows/Linux) the link.

| Notebook | What it covers | CourseKata Playground |
| --- | --- | --- |
| **[Part 1: Modeling Binary Outcomes](Binary%20Outcomes%20Part%201%20v5.ipynb)** | Empty models for 0/1 data, proportions as predictions, probability, and error. | [Open in Playground](https://play.ckbeta.org/lab/index.html?from=https%3A%2F%2Fraw.githubusercontent.com%2Fjimstigler%2Fcategorical-outcome-notebooks%2Fmain%2FBinary%2520Outcomes%2520Part%25201%2520v5.ipynb) |
| **[Part 2: Logistic Regression](Binary%20Outcomes%20Part%202%20v6.ipynb)** | Modeling how the probability of passing changes with a quantitative predictor; interactive visualization and model comparisons. | [Open in Playground](https://play.ckbeta.org/lab/index.html?from=https%3A%2F%2Fraw.githubusercontent.com%2Fjimstigler%2Fcategorical-outcome-notebooks%2Fmain%2FBinary%2520Outcomes%2520Part%25202%2520v6.ipynb) |
| **[Part 3: Decision Trees](Binary%20Outcomes%20Part%203%20v5.ipynb)** | Creating prediction functions from rules, building trees, and assessing prediction error. | [Open in Playground](https://play.ckbeta.org/lab/index.html?from=https%3A%2F%2Fraw.githubusercontent.com%2Fjimstigler%2Fcategorical-outcome-notebooks%2Fmain%2FBinary%2520Outcomes%2520Part%25203%2520v5.ipynb) |
| **[Part 4a: Training and Test Error](Binary%20Outcomes%20Part%204a%20v7.ipynb)** | Tree complexity, overfitting, and evaluating predictions on data not used to fit a model. | [Open in Playground](https://play.ckbeta.org/lab/index.html?from=https%3A%2F%2Fraw.githubusercontent.com%2Fjimstigler%2Fcategorical-outcome-notebooks%2Fmain%2FBinary%2520Outcomes%2520Part%25204a%2520v7.ipynb) |
| **[Part 4b: Bagging](Binary%20Outcomes%20Part%204b%20v7.ipynb)** | Bootstrap samples, combining predictions from multiple trees, and out-of-bag assessment. | [Open in Playground](https://play.ckbeta.org/lab/index.html?from=https%3A%2F%2Fraw.githubusercontent.com%2Fjimstigler%2Fcategorical-outcome-notebooks%2Fmain%2FBinary%2520Outcomes%2520Part%25204b%2520v7.ipynb) |
| **[Part 5: Multiple Predictors and Random Forests](Binary%20Outcomes%20Part%205%20v7.ipynb)** | Trees and bagging with more than one predictor, random predictor selection, and random forests. | [Open in Playground](https://play.ckbeta.org/lab/index.html?from=https%3A%2F%2Fraw.githubusercontent.com%2Fjimstigler%2Fcategorical-outcome-notebooks%2Fmain%2FBinary%2520Outcomes%2520Part%25205%2520v7.ipynb) |
| **[Optional Part 5b: Predicting from Similar Students — K-Nearest Neighbors](Binary%20Outcomes%20Part%205b%20v1.ipynb)** | Constructing local groups, using standardized distances with multiple predictors, exploring model flexibility, and comparing probability models on common test data (first draft; may be skipped or assigned after Part 7). | [Open in Playground](https://play.ckbeta.org/lab/index.html?from=https%3A%2F%2Fraw.githubusercontent.com%2Fjimstigler%2Fcategorical-outcome-notebooks%2Fmain%2FBinary%2520Outcomes%2520Part%25205b%2520v1.ipynb) |
| **[Part 6: Modeling Outcomes With More Than Two Categories](Categorical%20Outcomes%20Part%206%20v1.ipynb)** | Predicting several category probabilities, indicator variables, multicategory squared prediction error and Brier score, the empty model, and bagged probability trees and random forests. | [Open in Playground](https://play.ckbeta.org/lab/index.html?from=https%3A%2F%2Fraw.githubusercontent.com%2Fjimstigler%2Fcategorical-outcome-notebooks%2Fmain%2FCategorical%2520Outcomes%2520Part%25206%2520v1.ipynb) |
| **[Part 7: Gini Impurity and Decision Trees](Categorical%20Outcomes%20Part%207%20v1.ipynb)** | Categorical variation, the equivalence of Gini and Brier within fitted groups, weighted Gini for choosing splits, and a final random forest modeling challenge. | [Open in Playground](https://play.ckbeta.org/lab/index.html?from=https%3A%2F%2Fraw.githubusercontent.com%2Fjimstigler%2Fcategorical-outcome-notebooks%2Fmain%2FCategorical%2520Outcomes%2520Part%25207%2520v1.ipynb) |

Throughout, students revisit sum of squared errors (SSE), mean squared error/Brier score, and proportional reduction in error (PRE). The sequence emphasizes the difference between fitting models and evaluating how they predict new cases.

## Choosing a path through the notebooks

The notebooks are designed as modules that instructors can select for their courses. Each notebook has its own setup and loads its own copy of `college_success`; students should not need objects or model fits saved in another notebook. Conceptual prerequisites still matter: Parts 3–5 build on group models and prediction error, Parts 4b–5 build on the ideas of trees and generalization, and Part 7 builds on multicategory probability predictions and Brier scores from Part 6. Brief recaps should let instructors omit a notebook when the necessary ideas have been covered elsewhere. Optional algorithm explorations should not be prerequisites for the numbered sequence. Part 5b (K-nearest neighbors) is a stand-alone supplement; Parts 6 and 7 do not depend on it.

## Dataset

The canonical simulated teaching dataset is [`data/college_success.csv`](data/college_success.csv). To load it directly in R:

```r
college_success <- read.csv("https://raw.githubusercontent.com/jimstigler/categorical-outcome-notebooks/main/data/college_success.csv")
```

All notebooks load this same CSV directly from GitHub. It preserves the 400 students from the published Google Sheet formerly used by Parts 1–5. On December 21, 2026, we appended one new categorical variable, `grade_outcome`, for studying outcomes with more than two categories. We then removed two unused legacy outcome variables, `final_score` and `course_outcome`, to avoid conflicting interpretations. The canonical dataset now contains nine variables: `student_id`, `section`, `study_hours`, `prior_gpa`, `homework_rate`, `pass_fail`, `passed`, `study_strategy`, and `grade_outcome`.

| Grade outcome | Count | Proportion |
| --- | ---: | ---: |
| Fail | 141 | 0.3525 |
| Pass (not A) | 179 | 0.4475 |
| A | 80 | 0.2000 |

The new outcome is a simulated grade category, not a recoding of the removed legacy outcome variables. All students with `passed = 0` are assigned Fail. Among the students with `passed = 1`, the 80 highest simulated scores are assigned A and the others Pass (not A). The score is 0.65 times standardized study hours + 0.60 times standardized prior GPA + 0.40 times standardized homework rate + independent standard normal noise (Python `random.Random(32).gauss(0, 1)` in original row order; predictors standardized among passing students using population standard deviations). These choices create a relationship with the predictors without determining the grade exactly. Thus combining A and Pass (not A) always recovers the original binary `passed` outcome. For grade prediction use predictors known before the outcome, not `passed` or `pass_fail`.

The original CSV was downloaded directly from the [published Google Sheet](https://docs.google.com/spreadsheets/d/e/2PACX-1vRF5lUbdrXBy82I2CvcbStMsF_0UkSehi1So65H-GE_haljGVcoADd_PiOdMfh9zBEkywChzRgolj3P/pub?output=csv). All 3,200 values of the eight retained original variables, the 400 new grade values, and the original row order were verified unchanged during cleanup. The eight shared columns and row order were verified again against the published Sheet when the notebook data sources were consolidated. The earlier 11-column dataset remains available in the Git history.

## Using the notebooks

These are **instructional drafts, not a tested software release**. They use R in a Jupyter/CourseKata environment and may depend on CourseKata-specific packages, the GitHub-hosted dataset and figures, and browser-based interactive figures. An internet connection is generally needed to access those resources.

Static figures are maintained in [`figures/`](figures/), together with SVG source files where available. The notebooks reference their PNGs directly from GitHub.

The predictor-space and decision-tree interactive featured in Part 5 is maintained separately in [CourseKata's teaching-apps repository](https://github.com/coursekata/teaching-apps/blob/main/predictor-space-and-decision-tree.html). To enable SVG/PNG export buttons in a regular browser, open [the interactive with `?export=1`](https://coursekata.github.io/teaching-apps/predictor-space-and-decision-tree.html?export=1). Export buttons are hidden by default in student-facing views.

The editorial revisions to Parts 1–7 are complete; Part 5b is a new first draft. A final clean execution of the entire series is still pending. Part 6 introduces multicategory model predictions and error. Part 7 develops the connection between squared prediction error and Gini impurity for tree splitting, including the [Gini split interactive](https://github.com/coursekata/teaching-apps/blob/main/gini-split-demo.html).
