# Modeling Categorical Outcomes — CourseKata Draft Notebooks

This repository contains **work-in-progress R/Jupyter notebooks** for introductory statistics and data science, using CourseKata's modeling approach. The underlying idea is that models predict outcomes and predictions can be evaluated by examining error (**DATA = MODEL + ERROR**).

The current sequence focuses on **binary outcomes**, using whether a college student passed a course (coded 0/1) as a recurring example. Students learn to model predicted probabilities, compare models, and investigate how well predictions generalize to new observations.

## Notebook sequence

1. **[Part 1: Modeling Binary Outcomes](Binary%20Outcomes%20Part%201%20v5.ipynb)** — Empty models for 0/1 data, proportions as predictions, probability, and error.
2. **[Part 2: Logistic Regression](Binary%20Outcomes%20Part%202%20v6.ipynb)** — Modeling how the probability of passing changes with a quantitative predictor; interactive visualization and model comparisons.
3. **[Part 3: Decision Trees](Binary%20Outcomes%20Part%203%20v5.ipynb)** — Creating prediction functions from rules, building trees, and assessing prediction error.
4. **[Part 4a: Training and Test Error](Binary%20Outcomes%20Part%204a%20v7.ipynb)** — Tree complexity, overfitting, and evaluating predictions on data not used to fit a model.
5. **[Part 4b: Bagging](Binary%20Outcomes%20Part%204b%20v7.ipynb)** — Bootstrap samples, combining predictions from multiple trees, and out-of-bag assessment.
6. **[Part 5: Multiple Predictors and Random Forests](Binary%20Outcomes%20Part%205%20v7.ipynb)** — Trees and bagging with more than one predictor, random predictor selection, and random forests.

Throughout, students revisit sum of squared errors (SSE), mean squared error/Brier score, and proportional reduction in error (PRE). The sequence emphasizes the difference between fitting models and evaluating how they predict new cases.

## Using the notebooks

These are **instructional drafts, not a tested software release**. They use R in a Jupyter/CourseKata environment and may depend on CourseKata-specific packages, hosted datasets, and browser-based interactive figures. An internet connection is generally needed to access those resources.

The predictor-space and decision-tree interactive featured in Part 5 is maintained separately in [CourseKata's teaching-apps repository](https://github.com/coursekata/teaching-apps/blob/main/predictor-space-and-decision-tree.html). To enable SVG/PNG export buttons in a regular browser, open [the interactive with `?export=1`](https://coursekata.github.io/teaching-apps/predictor-space-and-decision-tree.html?export=1). Export buttons are hidden by default in student-facing views.

The notebooks are under active review for instructional clarity, mathematical consistency, and execution. Material on outcomes with more than two categories is planned for a separate subsequent chapter.
