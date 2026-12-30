# Modeling Categorical Outcomes — CourseKata Draft Notebooks

This repository contains **draft R/Jupyter notebooks ready for review** for introductory statistics and data science, using CourseKata's modeling approach. They assume familiarity with basic group models and prediction error, but no prior knowledge of machine learning. The underlying idea is that models predict outcomes and predictions can be evaluated by examining error (**DATA = MODEL + ERROR**).

Parts 1–5 focus on **binary outcomes**, using whether a college student passed a course (coded 0/1) as a recurring example. Parts 6–7 extend the modeling approach to **outcomes with more than two categories**, culminating in the connection between categorical variation, Gini impurity, and squared prediction error. Students learn to model predicted probabilities, compare models, and investigate how well predictions generalize to new observations.

## For reviewers

We welcome feedback on the notebooks, especially:

- Does the modeling storyline hold together across the sequence?
- Is the level of difficulty appropriate for introductory statistics and data science students?
- Do the figures and interactives help students understand how the models work?
- Which notebooks or sections would you include, skip, or use as optional supplements in your course?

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
| **[Optional Part 5b: Predicting from Similar Students — K-Nearest Neighbors](Binary%20Outcomes%20Part%205b%20v1.ipynb)** | Constructing local groups, using standardized distances with multiple predictors, exploring model flexibility and overfitting, and comparing probability models on common test data (may be skipped or assigned after Part 7). | [Open in Playground](https://play.ckbeta.org/lab/index.html?from=https%3A%2F%2Fraw.githubusercontent.com%2Fjimstigler%2Fcategorical-outcome-notebooks%2Fmain%2FBinary%2520Outcomes%2520Part%25205b%2520v1.ipynb) |
| **[Part 6: Modeling Outcomes With More Than Two Categories](Categorical%20Outcomes%20Part%206%20v1.ipynb)** | Predicting several category probabilities, indicator variables, multicategory squared prediction error and Brier score, the empty model, and bagged probability trees and random forests. | [Open in Playground](https://play.ckbeta.org/lab/index.html?from=https%3A%2F%2Fraw.githubusercontent.com%2Fjimstigler%2Fcategorical-outcome-notebooks%2Fmain%2FCategorical%2520Outcomes%2520Part%25206%2520v1.ipynb) |
| **[Part 7: Gini Impurity and Decision Trees](Categorical%20Outcomes%20Part%207%20v1.ipynb)** | Categorical variation, the equivalence of Gini and Brier within fitted groups, weighted Gini for choosing splits, and a final random forest modeling challenge. | [Open in Playground](https://play.ckbeta.org/lab/index.html?from=https%3A%2F%2Fraw.githubusercontent.com%2Fjimstigler%2Fcategorical-outcome-notebooks%2Fmain%2FCategorical%2520Outcomes%2520Part%25207%2520v1.ipynb) |

Throughout, students revisit sum of squared errors (SSE), mean squared error/Brier score, and proportional reduction in error (PRE). The sequence emphasizes the difference between fitting models and evaluating how they predict new cases.

## Choosing a path through the notebooks

The notebooks are designed as modules that instructors can select for their courses. Each notebook has its own setup and loads its own copy of `college_success`; students should not need objects or model fits saved in another notebook. Conceptual prerequisites still matter: Parts 3–5 build on group models and prediction error, Parts 4b–5 build on the ideas of trees and generalization, and Part 7 builds on multicategory probability predictions and Brier scores from Part 6. Brief recaps should let instructors omit a notebook when the necessary ideas have been covered elsewhere. Optional algorithm explorations should not be prerequisites for the numbered sequence. Part 5b (K-nearest neighbors) is a stand-alone supplement; Parts 6 and 7 do not depend on it.

## Dataset

The [`college_success` dataset](data/college_success.csv) contains data on 400 simulated college students and was created to support these notebooks.

| Variable | Description |
| --- | --- |
| `student_id` | Unique student identifier |
| `section` | Course section: standard or support |
| `study_hours` | Number of hours spent studying |
| `prior_gpa` | Prior grade point average (GPA) |
| `homework_rate` | Proportion of homework completed |
| `study_strategy` | Study strategy: solo, study group, or tutoring |
| `pass_fail` | Course outcome: pass or fail |
| `passed` | Binary course outcome: 1 = passed, 0 = failed |
| `grade_outcome` | Three-category course outcome: Fail, Pass (not A), or A |

All notebooks load the same dataset directly from GitHub. To load it in R:

```r
college_success <- read.csv("https://raw.githubusercontent.com/jimstigler/categorical-outcome-notebooks/main/data/college_success.csv")
```

## Using the notebooks

These are **instructional drafts, not a tested software release**. They use R in a Jupyter/CourseKata environment and may depend on CourseKata-specific packages, the GitHub-hosted dataset and figures, and browser-based interactive figures. An internet connection is generally needed to access those resources. Optional Part 5b also requires the `kknn` R package for its K-nearest-neighbor models.

Static figures are maintained in [`figures/`](figures/), together with SVG source files where available. The notebooks reference their PNGs directly from GitHub.

## Explore the interactives

These can be opened directly in a browser without running a notebook:

| Interactive | Notebook |
| --- | --- |
| [Predictor space and decision trees](https://coursekata.github.io/teaching-apps/predictor-space-and-decision-tree.html) | Part 5 |
| [KNN with one predictor](https://coursekata.github.io/teaching-apps/knn-neighbors-demo.html?predictors=1) | Part 5b |
| [KNN with two predictors](https://coursekata.github.io/teaching-apps/knn-neighbors-demo.html?predictors=2) | Part 5b |
| [KNN model flexibility and prediction error](https://coursekata.github.io/teaching-apps/knn-overfitting-demo.html) | Part 5b |
| [How ranger searches for the best split](https://coursekata.github.io/teaching-apps/gini-split-demo.html?predictor=study_hours) | Part 7 |

The source files are maintained in [CourseKata's teaching-apps repository](https://github.com/coursekata/teaching-apps). For the predictor-space and decision-tree interactive, [add `?export=1`](https://coursekata.github.io/teaching-apps/predictor-space-and-decision-tree.html?export=1) to enable SVG/PNG export buttons in a regular browser.

The notebooks are revised and ready for review; a final clean execution of the entire series is still pending.

For future notebook development, see the [CourseKata Notebook Authoring Guide](NOTEBOOK_AUTHORING_GUIDE.md).
