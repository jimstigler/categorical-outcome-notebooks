# CourseKata Notebook Authoring Guide

A living working reference for anyone (including an AI collaborator) developing or revising CourseKata R/Jupyter notebooks. These conventions were developed with Jim Stigler while creating the categorical-outcomes and machine-learning notebook series, and refined after reviewing all 27 pairs of the CourseKata [Overview Notebooks](https://github.com/coursekata/teaching-materials/tree/main/By%20Type%20%28ABCD%29/Overview%20Notebooks) (Chapters 2–12). Consult the current notebook files, shared stylesheet, and relevant notebook type as well as this guide; more recent instructional decisions take precedence over older examples.

The guide describes our preferred approach, not a requirement to turn every notebook into the same lesson. Use the categorical-outcomes series and Overview Notebooks as models for the craft of notebook design, not as content that every new notebook must repeat. Establish the notebook's purpose and intended classroom use before choosing its format. A self-contained supplemental modeling lesson and a textbook-aligned, instructor-led Overview lesson share a pedagogy but need not have identical structure or deliverables.

## 1. The instructional approach

### Start with a problem that calls for a model

- The central organizing idea is **DATA = MODEL + ERROR**. A model makes predictions; residuals quantify the discrepancy between the data and those predictions; measures of error help us compare models. A model is a rule or function for generating predictions, not the predictions themselves. Preserve this distinction across graphs, equations, code, and prose.
- Begin with a concrete question about the real world. What are we trying to predict, what information do we have, and what remains unknown? Make clear the unit of observation and what the variables represent. When appropriate, begin even earlier with the variation in the world, how it is measured, and how cases are sampled. Ask students to identify rows, variables, values, units, and variable types; consider whether numerical coding actually represents a quantitative variable. Tidy data and exploratory visualization are parts of the modeling approach, not preliminaries to rush past.
- Start with students' existing understanding. Introduce the empty model (a constant prediction based on the data used to fit it) when it provides a meaningful baseline. Then ask what information could help make better predictions.
- Make the data-to-model step explicit: we use observed data to create a model, and then use the model to predict new observations. Don't conflate an observed proportion with a model's predicted probability, even when the numbers are identical.
- Introduce a new representation, algorithm, or statistic as a solution to a problem students have already encountered. Explain why they would want it; don't introduce terminology or parameters for their own sake.
- Keep connecting new ideas to old ones. For example, a decision tree and a nearest-neighbor model both create groups from which to make predictions, but they create the groups differently. Students should learn what changes and what stays the same.
- Distinguish the process of fitting a model from evaluating its predictions. Return repeatedly to the question of how well a model predicts new observations, not just how well it describes the data used to construct it.
- The deeper purpose is understanding the **data generating process (DGP)**, not just summarizing a sample. Distinguish a sample, a population, and the processes generating the variation and observations; distinguish a model fitted to sample data from a hypothesized model of the DGP. Explaining variation in the predictive/statistical sense does not establish causation. When teaching inference, use chance-generated patterns and simulated sampling distributions to connect the observed sample statistic back to possible DGPs.

### Teach concepts, not every detail of the software

Our audience is beginning statistics/data science students. Don't assume a course in programming, calculus, machine learning, or mathematical statistics unless the project explicitly calls for one.

A useful instructional sequence is:

1. Pose a question or have students make a prediction.
2. Examine a distribution, display, or concrete example.
3. Reason through a small worked example by hand or with familiar R expressions.
4. Let a standard R function do the work on the data.
5. Examine and interpret its output in context.
6. Use discussion, guided practice, or a visual experiment to extend the idea.
7. Connect back to the larger modeling question.

This is a flexible sequence, not a formula for every subsection. Avoid excessive repetition of basic calculations once students understand the mechanism. When an algorithm requires loops, complicated indexing, or a great deal of technical code, an interactive demonstration often teaches its statistical behavior better than asking students to read or reproduce that code.

### Connect representations and give students something to do

- Move among a verbal hypothesis or word equation (e.g., `time = bucket + other stuff`), a graph showing the observations, an R formula, GLM notation, the fitted parameter estimates, and predictions/residuals in context. Ask students to explain what the same quantity means or where it appears in each representation. Distinguish a word equation specifying a relationship from a directional hypothesis, and sample estimates from DGP parameters.
- Make students' thinking visible before supplying an explanation or running an answer-revealing cell: predict which graph matches a dataset, draw the model line or a few residuals, label $b_0$ and $b_1$, use a highlighter to show an area, compare possible explanations, vote, or describe a result in their own words. Revisit the prediction after seeing the result.
- Start with a handful of cases (or class-generated data) when the important operation can be seen or physically enacted. Then use R to scale it up to a larger dataset. Inference lessons similarly work well when students see one shuffle/resample and one statistic, repeat it a few times, then use `do()` to generate a sampling distribution and interpret the distribution's shape, center, spread, and relevant regions.
- Give learners an opportunity to transfer a technique or idea to a different variable, new dataset, model, or DGP. The Overview lessons commonly finish with "Practice What You Learned" or a final application/discussion. A short synthesis is helpful, but transfer and explanation are better than a rote end-of-lesson recap.

Don't tell students that something is "interesting," "obvious," or "easy." Let the examples and questions elicit their observations. Prefer direct, conversational explanations with precise language and a clear reason for each instructional step.

## 2. Structure, pacing, and modularity

### Notebook structure

- Use a Markdown H1 for the notebook title. An optional short subtitle can pose the central question; for chapter-aligned Overview Notebooks use the established H2 `## Chapter 5.1-5.4 Overview Notebook` format.
- Place a runnable setup cell immediately after the title, followed, when useful, by a teacher note about objectives, prerequisites, and optional material. A brief instructor-only configuration note may precede setup when the instructor must configure a classroom activity before distribution.
- Use numbered H2 section headings, e.g., `## 3 Evaluating Prediction Error`; use numbered H3 subsections, e.g., `### 3.1 Calculate the Brier score`. Keep heading numbering and subsequent references consistent after adding, deleting, or moving sections.
- Organize sections around substantive student questions or actions, not merely around R functions. Give students a short explanation before a code cell, then ask them to examine an output or do something meaningful with it.
- Keep paragraphs and code cells short enough to read without losing the thread. Break long teacher notes into paragraphs where the reasoning changes.
- End a substantial notebook with a short "Looking Back" section, "Practice What You Learned," or a final application/discussion that consolidates the central ideas. Avoid introducing unrelated new technical content at the end.

### Make notebooks selectable by instructors

Each notebook should be executable from a fresh R kernel, with its own setup, data, and any model objects it needs. It should not require a data frame, object, or code cell from an earlier notebook to be present in memory.

Conceptual prerequisites may be legitimate, but recap the particular idea or example needed to understand the current notebook. Don't send students back to a previous notebook to retrieve a number when it can easily be calculated or displayed here. Tag genuinely optional sections and supplements explicitly; later core notebooks should not depend on an optional one.

Prefer a coherent shorter notebook over a comprehensive tour of every method. Ask whether each parameter, calculation, and exercise serves the learning goal. When a student could benefit from exploring a phenomenon without learning the underlying code, consider an interactive instead.

### Overview Notebook profile: textbook-aligned classroom lessons

All 27 Overview lessons in the reference collection have a student notebook and a `COMPLETE` counterpart. They are intended to be used in active classes, often with the instructor projecting and running R code while students work on the activity, in pairs or on paper, or run their own notebooks. This existing collection is a useful reference, not a requirement to publish paired editions of new notebooks. When developing this type of notebook:

- Align the title, section goals, content, vocabulary, and prerequisite recap with the specified chapter range of the CourseKata text. Treat the notebook as an active lesson that helps students construct the central ideas, not a condensed copy of the textbook or an uninterrupted expository lecture.
- Follow the existing project-specific versioned filename pattern. When maintaining an existing Overview pair, preserve its naming convention, e.g., `OverviewJNB-5.1-5.4-v7.ipynb` and `OverviewJNB-5.1-5.4-v7-COMPLETE.ipynb`, and keep activities, section numbers, datasets, code prompts, figures, and layout synchronized. Do not silently change an existing filename or break the chapter index.
- **Default for new notebooks (Overview and supplemental):** develop a single teacher-ready notebook containing the student-facing lesson, purposeful activities, working example code, teacher notes, and completed numerical tables or sample answers where appropriate. Include a `Section Goals`/overview note near the beginning of an Overview lesson describing what students should understand, not only what functions they will use. Retain the intended order of reveal so an instructor can pause before showing an answer. Keep teacher notes and solution cells clearly identifiable and easy to remove or adapt.
- **Student editions are optional, not a default deliverable.** Teachers are best positioned to decide which teacher notes, answer cells, and pieces of code to remove to suit their students, classroom, and desired level of scaffolding. Hold off on producing separate student editions unless specifically requested or there is a clear agreed reason. If creating or maintaining one, retain the student-facing activities and intentionally incomplete exercises, distinguish cells to run from those to complete, and keep the student and teacher versions aligned.
- Companion printable guided-notes worksheets are an established part of the Overview collection: each of the 27 COMPLETE versions links to one, and many teachers value them. Keep an open mind about whether a separate worksheet would help with a particular lesson; it is neither mandatory nor something to eliminate. When a worksheet is requested or appropriate, plan it alongside the notebook and provide space for reasoning, code, annotations, predictions, and substantive calculations. Keep worksheet numbering, wording, figures, and tables aligned with the notebook, including after revisions. Preserve and link existing worksheets; do not claim a new worksheet exists until it has been created and linked. In-notebook guided-note activities remain useful whether or not there is a printable companion.
- Use numbered H3 activity prompts (e.g., `### 4.2 Predict what the model will do`) when they help students and instructors locate the matching worksheet item. A table of contents with working anchors and back-to-top links is useful for a long or reference-oriented notebook, but is optional; only three of the reviewed Overview lessons use a TOC.
- Make classroom participation purposeful. A short collection activity, paper data-frame manipulation, a vote, physical shuffle, paper sampling distribution, or paired discussion may communicate an idea better than additional prose or code. Include an existing/example dataset or alternative route when the class cannot collect data. State required materials, time, grouping, preparation, and what an instructor should project or reveal at the appropriate point. Offer accessible alternatives to activities that may be impractical for some students or classrooms.
- A small setup confirmation is a useful option: all current Overview notebooks end their setup cell with a notebook-specific mystery emoji. Preserve that existing practice when revising those notebooks; use it elsewhere only when it serves the intended classroom experience, not as a requirement for every project.

## 3. Discussion questions, guided notes, and teacher notes

Use the three established callout types in Markdown cells. The shared CourseKata stylesheet supplies their appearance. Do not reinvent the colors or add local box styling.

### Discussion questions

Use these to make students reason with and about data: predict an outcome, explain a mechanism, interpret a result, compare models, connect representations, or generalize to a new case. Put a prediction question **before** an answer-revealing code cell or interactive where possible. Put interpretation questions immediately after the relevant output.

```html
<div class="discussion-question">

### Discussion Questions:

- Why would a model that uses this predictor give these students different predictions?
- How could we tell if those predictions are better?

</div>
```

For one question, use "Discussion Question:" rather than "Discussion Questions:". Use the exact variable names in questions, with backticks, when referring to code. A numbered single-question heading can incorporate the prompt itself. Keep multi-question lists focused. A "Key Discussion Question" can mark an important conceptual synthesis; avoid turning every question into a test with a single predetermined wording.

### Guided notes

Use a guided note only when filling something in, sketching, calculating, or changing an input actually helps students construct understanding. A table that merely asks them to copy values already printed by R is usually unnecessary. If students should record several values as they explore something and then compare the results, a table can be useful.

```html
<div class="guided-notes">

### Guided Note: Predict the change in error

Fill in the missing values and explain the pattern you observe.

</div>
```

Use a blank student table and matching filled teacher table when there is a substantive exercise with numerical answers. In the default teacher-ready notebook, the blank prompt can be followed by a completed answer table in a teacher note. If a separate student edition is made, omit the teacher's answer table. If a guided note introduces a table, keep them together or in consecutive guided-note cells, as appropriate for the rendering. Guided notes can also ask students to annotate a graph, match a definition to a representation, write or adapt a short code fragment, or explain an expression in their own words. Transcribing a meaningful formula or assembling a personal reference for future use is different from copying a table of already-printed results without reasoning.

### Teacher notes

Put a teacher note directly after the questions or activity it supports. It should address the actual discussion questions, identify the reasoning to look for, give answers where appropriate, and clarify misconceptions or technical caveats. It can also tell the instructor what *not* to emphasize. Don't use a teacher note just to restate the student text. In a teacher-ready classroom Overview notebook, include "Sample Responses" for open-ended questions (not necessarily the only correct responses), likely misconceptions, useful follow-up questions, and how to elicit the reasoning. Give practical instructions for running activities, revealing results, preparing handouts, and adapting the lesson to different classroom modes. For stochastic or class-generated examples, distinguish illustrative answers from quantities that will vary.

```html
<div class="teacher-note">

**Teacher Note:** The two models use the same training data. The difference in
test error reflects differences in their predictions for the test students.

</div>
```

When a teacher note is just the filled-in answer table for a guided note, use the pink teacher-note wrapper without an extra "Teacher Note" heading; the visual distinction is enough. Use blank lines around Markdown inside HTML wrappers so Markdown and math render correctly. Check the result in the actual CourseKata Playground renderer.

## 4. Shared styling and tables

The authoritative shared stylesheet is:
[ck_jupyter_styles_v2.css](https://github.com/jimstigler/jupyter/blob/master/ck_jupyter_styles_v2.css).

- Discussion questions use a pale lavender background and a solid purple border.
- Teacher notes use a pale pink background and a dashed pink border.
- Guided notes use a pale green/teal background and a solid muted teal border.
- Inline code inside each callout has a slightly darker shade of that callout's background instead of the default grey. Alternating table rows within a callout likewise use the callout color and an even lighter tint, not white and grey.
- Preserve the shared font size, line spacing, borders, and headings. For a systematic style change, update the shared CSS rather than adding inconsistent inline overrides across notebooks; first consider the impact on other notebooks using it.

### Hand-authored HTML tables

Prefer our consistent HTML table format for small instructional tables, examples, and answer sheets rather than Markdown pipe tables. R output tables are fine when students are examining actual data or results.

For most instructional tables, use a full-width table with collapsed black 1px borders, left margin zero, 18px font size, bold centered headings, and appropriate column widths. This matches the predominant Overview format as well as the ML series. For a reference table with longer descriptions/code, a 15–16px font or left-aligned text may be appropriate if legible; preserve intentional existing layouts. Provide sufficient row height or whitespace for student-written answers, code, sketches, or explanations in printable worksheets. Center numeric cells; left-align longer labels if it improves reading. Use comfortable cell padding (the recent examples use 6px). Use semantic `thead` and `tbody` so the shared CSS can style alternating rows. Avoid inline grey/white row backgrounds inside callouts. Make sure the Jupyter cell hover toolbar does not obscure a header.

Example, adapted from the model-comparison guided notes:

```html
<div class="guided-notes">

<table border="1" style="font-size: 18px; margin-left: 0;
                         margin-top: 10px; border-collapse: collapse; width: 100%">
  <thead>
    <tr>
      <td style="border: 1px solid black; font-weight: bold; text-align: center; width:50%">Model</td>
      <td style="border: 1px solid black; font-weight: bold; text-align: center; width:25%">Test Brier</td>
      <td style="border: 1px solid black; font-weight: bold; text-align: center; width:25%">Test PRE</td>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td style="border: 1px solid black; text-align: center; padding: 6px"><code>tree_model</code></td>
      <td style="border: 1px solid black; text-align: center; padding: 6px">&nbsp;</td>
      <td style="border: 1px solid black; text-align: center; padding: 6px">&nbsp;</td>
    </tr>
  </tbody>
</table>

</div>
```

Use `<code>variable_name</code>` for code within HTML table cells, `&nbsp;` for blanks, `<sup>2</sup>` for a superscript in a header, and `colspan`/ `rowspan` for spanners when they clarify related columns. A paired answer table should retain identical column labels, widths, and formatting but use the `teacher-note` wrapper and filled values. Highlight cells only when the highlight has a specific instructional purpose (e.g., the observed category's indicator of 1).

## 5. Language, notation, and numbers

- Use the precise name and case of a variable or function, e.g., `passed`, `study_hours`, `kknn()`, `ranger()`. Use ordinary words when talking about the concept rather than its code.
- Use natural titles and approachable explanations; capitalize title words as appropriate, but in prose write "k-nearest neighbors (KNN)," "random forest," and "decision tree."
- Make an explicit distinction among observed data, model predictions, and residuals. In the categorical series, an observed `passed` value is 0 or 1; the predicted value is a probability. Don't refer to all three as "scores."
- Use notation students have already learned. Show formulas with notebook Markdown math, e.g., `$\hat{Y}_i$`, `$b_0$`, or a clearly readable display equation. Define symbols in words and connect a formula to an actual calculation. In GLM/inference lessons follow the textbook convention: $Y_i$ is the observation, $\hat{Y}_i$ the fitted prediction, $e_i$ the residual, Roman $b_0,b_1$ are sample parameter estimates, Greek $\beta_0,\beta_1$ are unknown DGP parameters. For a two-group or regression model, connect the meaning of the intercept and slope to the coding or measurement of $X$. Use notation appropriate to the type of model rather than forcing GLM notation onto every algorithm.
- Generally display probabilities and proportions to **two decimal places** (e.g., .65) and error/model-comparison measures such as Brier and PRE to **three decimal places** when useful. Keep a consistent number of places within a comparison table. For the illustrative steps, choose numbers that are easy to reason with; don't invent or change actual data values.
- Retain full precision for computations and model fitting. If a deliberately rounded probability is used for a manual worked example, label it as rounded and use exactly those values in the corresponding calculation, code, answers, and discussion. Software output using full precision may differ slightly.
- A model cutoff can be displayed to two decimals to improve readability, but keep the actual cutoff and correct inequality in the model and calculations. Explain displayed rounding if it could confuse students.
- Prefer questions like "What do you notice?", "Why might that happen?", and "How could you tell?" to lengthy explanations that give the answer away before students explore.

## 6. R code and notebook setup

### Use the CourseKata environment

Use R in Jupyter/CourseKata Playground, not Python for student analysis unless the project explicitly has a different goal. Retain the appropriate R kernel metadata and CourseKata publishing metadata from a working current notebook. The recent Playground notebooks use the `xr` R kernel; some older ones use `ir`. Match the intended environment rather than blindly replacing metadata.

A typical setup cell (replace the dataset URL and add only the packages needed):

```r
# run this to set up the notebook
suppressMessages(library(coursekata))

# set styles
css_url <- "https://raw.githubusercontent.com/jimstigler/jupyter/master/ck_jupyter_styles_v2.css"
css <- suppressWarnings(readLines(css_url, encoding = "UTF-8"))
IRdisplay::display_html(paste(css, collapse = "\n"))

# read in the dataset
college_success <- read.csv("https://raw.githubusercontent.com/jimstigler/categorical-outcome-notebooks/main/data/college_success.csv")
```

The current CSS file already includes a `<style>` wrapper. If using a different stylesheet containing bare CSS, wrap it in `<style>...</style>` once. The reviewed Overview notebooks mostly use an older setup that wraps this file in another `<style>` element (26 of the 27 student editions); one omits the stylesheet load. Do not copy those setup patterns uncritically. Use the current setup shown here when creating or maintaining a notebook, and verify its rendering. A version query parameter (or, for troubleshooting, a time-based one) can force a refreshed version when styles change; check that the URL still loads.

- Load `coursekata` first and avoid redundant library calls for packages already available through it (e.g., `dplyr`). Add packages such as `ranger`, `rsample`, or `kknn` only where used. Verify that the CourseKata Playground has the needed packages installed before introducing a dependency; browser download size matters.
- Use established package functions students can use outside these notebooks, rather than custom functions duplicating them. For an essential CourseKata helper still being developed, source the maintained version from [coursekata/beta-functions](https://github.com/coursekata/beta-functions), document why, and verify the actual function behavior. Prefer `gf_model()` once it supports the needed model; only use a beta helper when necessary.
- Put dependencies, styles, data loading, helper sourcing, and necessary factor-level ordering together in setup (or a clearly indicated introductory data cell if the lesson requires it). Never depend on an object left over from a different notebook.
- Use readable snake_case object names and `<-` for assignment for new objects; preserve established names such as `FEV` and `sdob1` when they are already used in the textbook or dataset. Use short comments that explain the purpose of code, not every syntax detail. Keep one meaningful modeling or calculation step per code cell where possible.
- Favor CourseKata's familiar formula syntax, `tally()`, `favstats()`, `mutate()`, `filter()`, `select()`, `gf_*`, and `%>%` where they support the goal. Prefer `gf_props()` for distributions of categorical proportions and `gf_jitter()` for binary observed outcomes when it helps show individual students.
- Choose axes, units, legend labels, factor order, and plot labels deliberately. Use "Proportion of students" for observed proportions and "Predicted probability of passing" for predictions, rather than calling observed data predictions.
- Save a meaningful intermediate result in an object if students need to inspect, reuse, or reason about it. Don't rename an object purely to make the next calculation look different, or add an unnecessary assignment when calling a familiar model component directly is clearer.
- Introduce arguments only when they matter for the current lesson. Explain the ones students change. Use appropriate defaults when safe; explicitly set important nondefault behavior and random seeds.
- When a particular set of random results must match a figure, comparison, or teacher answer, put a reproducible `set.seed()` immediately before the relevant random operation, or a model's own `seed` argument near the other fitting arguments. Do not reset a seed before every run of an activity intended to show real variation across repeated draws/shuffles; allow students to rerun and observe different outcomes. Use setup seeds for fixed example data where appropriate. Keep the training/test split, seeds, comparison conditions, and displayed answer values synchronized. Don't claim all environments produce identical results if package versions or tie-breaking may vary.
- In Overview activities, teach code incrementally: run one familiar command, predict what a small edit will do, then have students modify it or write a similar command on their own. Label cells clearly (e.g., `# run this code`, `# modify this code`, `# write code here`). An intentionally unfinished exercise cell is appropriate when the teacher-ready notebook supplies a working example or solution where needed. For unfamiliar functions, connect what the code does to the data or graph (including when assignment changes an object without printing anything). Use canonical CourseKata functions such as `lm()`, `gf_model()`, `predict()`, `resid()`, `supernova()`, `gf_resid()`, `gf_squaresid()` (or the supported equivalent), `b1()`, `shuffle()`, `resample()`, and `do()` where appropriate to the lesson and installed package version.
- When a calculation matters, use a simple expression students can understand (e.g., `mean(test_data$residual^2)`). Teach vector operations when they advance the learning goal. Hide technical infrastructure in a maintained, inspectable helper or interactive rather than presenting long loops just to produce a graph.

## 7. Figures and interactive demonstrations

### Use pictures to carry the ideas

A visual is most valuable if it lets students see the mechanism behind a model, not just its final answer. Use actual data when studying a specific dataset. A simplified or hypothetical dataset is useful for a worked example if clearly labeled as such. Reuse diagrams and components when a later section extends an earlier one: e.g., use the same student, tree, bootstrap, split, or probability-prediction motifs when moving from bagging to random forests.

- Keep layouts compact; an interactive in the notebook should ideally fit without vertical scrolling at typical desktop notebook widths. Align corresponding elements, panels, charts, prediction cards, and labels at top and bottom. Use readable text, restrained whitespace, and a single horizontal centered legend when practical.
- Use consistent colors to connect the same observations, groups, predictions, or error measures across representations. Preserve meaningful color choices already approved for a project rather than imposing a new palette. Use light tints for backgrounds and higher-contrast text, outlines, highlighted observations, or active elements. Make the key distinctions obvious on different displays; do not rely entirely on color.
- Use a continuous probability gradient for probability-valued regions where appropriate, including the empty model's actual prediction. In tree diagrams, de-emphasize already-split/internal nodes in light grey so current terminal nodes stand out. Match the region colors to tree nodes and label actual cutoff values on the axes.
- Label colors and units unambiguously (e.g., `passed=0`, `passed=1` instead of a count-like legend). Distinguish predicted probabilities from observed categories with different encodings if both appear. Add a legend or caption that actually helps interpretation; don't bury the plot in labels.
- For student prediction diagrams, be explicit which points belong to the reference/training data and which represent new students. A distinctive diamond has worked well for an unknown outcome. Jitter must not alter the underlying data or distance computations.
- Choose axes that represent the calculation. For standardized Euclidean distances, show both axes in SD units with equal physical lengths for a unit on either axis (a neighborhood then appears circular); retain the original units where students enter or read actual values.

- Printed or annotatable figures are valuable in their own right. In Overview lessons, plan graphs that students can draw on (model predictions, residual segments and squares, axes, coefficient labels, sampling-distribution tails); show aligned figures using the same data and scales when comparing models. Preserve deliberate unfinished or unlabeled elements in student prompts, and provide a correct completed example/reference in the teacher materials where useful.

### Design of interactives

Start with the one phenomenon students should discover. Expose only controls that help them see it; do not offer every option just because it is technically possible.

- Give a meaningful initial state, a convenient Reset or useful shortcut buttons, and immediate visual feedback. For an algorithm search demonstration, it may be useful to start at the first candidate and reveal the search one step at a time, with previous/next and show-all controls. For exploring model complexity, a complete error curve with a movable current-value marker can be better.
- Connect representations dynamically: if a tree splits, change the scatterplot and node colors together; if `k` changes, update both a probability map and training/test error; if a cutoff changes, update the group membership and error. Make meaningful numerical quantities visible without requiring students to infer them from tiny marks.
- Use a small number of well-labeled controls and concise run instructions in the notebook. Write a short teacher note about what students should notice and why.
- Host standalone HTML in [coursekata/teaching-apps](https://github.com/coursekata/teaching-apps), using descriptive filenames ending in `.html`. Include user/embedding instructions in an HTML comment at the top. Use self-contained HTML/CSS/JavaScript where feasible, scope styles/scripts to the app, and support coexistence of multiple instances in notebook output. Avoid unnecessary large dependencies.
- Where different notebook instances need different controls, make the app configurable with URL parameters for standalone use and explicit root attributes for inline use. A URL query used to fetch the HTML does **not** become the executing inline app's page URL. Configure the HTML string explicitly before displaying it when necessary.
- Use the same data, sample membership, rules, and computations as the notebook; verify edge cases. If a standalone app uses an illustrative split, say so, and use the notebook's actual split when embedded. Document numerical differences (e.g., ties resolved differently by software). Do not pretend a nice illustration is an exact fitted model.
- Test on a regular browser, at a notebook-sized width, and inside the intended Playground notebook. Check keyboard-accessible controls, labels, and reset/shortcut behavior. If the Playground cannot be tested, report that limitation without claiming that the embedding was verified.

Both inline HTML and a hosted iframe are established in CourseKata. Choose based on the intended app and environment. An iframe can be particularly appropriate for an existing hosted app with its own controls, URL parameters, or isolated state (the stopwatch and shuffle demos in the Overview collection use this pattern). Use a sensible width and height and verify permissions and behavior in the target notebook renderer. For a data-collection app, explicitly check whether data are stored, where, and by whom; use a non-identifying demonstration mode when possible. Avoid putting personal identifiers in public URLs or data tables.

Typical inline embedding cell:

```r
# Run this cell to explore the model
app_url <- "https://coursekata.github.io/teaching-apps/gini-split-demo.html"
app_html <- paste(readLines(app_url, encoding = "UTF-8"), collapse = "\n")
IRdisplay::display_html(app_html)
```

After editing an interactive, verify the committed source and the GitHub Pages deployment separately (deployment and cached content can lag). When testing a fresh revision or embedding it, a version parameter such as `?v=<short-commit-sha>` can help avoid stale cached copies. Keep stable URLs for shared resources and update the notebook version parameter when appropriate.

## 8. Data, assets, and repository organization

- Keep one canonical CSV for each shared dataset wherever possible. Use a simulated dataset when that serves the instructional purpose and identify it as simulated. Document variables and coding in the README. Reuse a dataset across related lessons so students can concentrate on the new modeling ideas; introduce a fresh dataset when it motivates an important new question, makes a comparison clearer, or provides transfer practice (as in the Overview sequence). Credit original studies/data sources, explain any subsetting/simulation, and distinguish class-collected observations from illustrative or previously collected data.
- If extending a dataset, preserve existing observations, row identifiers, data values, and relationships used by previous notebooks unless a change is explicitly requested. Verify them against the prior file, and update dependent examples and interactive embedded data if needed. Remove unused variables or obsolete helper files only after checking dependencies.
- Host **new** shared files and images in the project repository instead of maintaining duplicate copies on AWS or Drive when practical. Existing approved CourseKata textbook assets (including S3 images), Google Docs printable activity/worksheet links, and Google Sheets used for live data collection serve different purposes; preserve working URLs unless migration is justified and approved. For class-generated data use a clearly documented, appropriately restricted collection method, non-identifying class/session codes, and only the fields needed; don't assume a publicly downloadable sheet is suitable for identifiable student records. Put data in `data/` and editable figure source (e.g., SVG) and rendered PNGs in `figures/`, with descriptive filenames. Retain editable source and regenerate the corresponding PNG when a figure changes.
- Refer to resources in notebook cells with direct raw GitHub URLs, not GitHub file-view (`/blob/main/`) URLs. For example:

```html
<img src="https://raw.githubusercontent.com/jimstigler/categorical-outcome-notebooks/main/figures/knn-group-model-comparison.png"
     alt="Comparison of an empty model, a decision tree, and KNN"
     style="width: 100%; max-width: 1000px;">
```

Use meaningful alternative text, sensible width, and consistent sizing. Hosted HTML interactives are normally served through GitHub Pages instead. Maintain an internet-free alternative if required for a particular classroom use; a network error is not necessarily an error in the R code.

- Keep the project README concise and useful to instructors and reviewers: purpose, audience, notebook sequence, conceptual dependencies/optional modules, short dataset description and variable list, how to run, and direct links to important interactives. Provide an "Open in Playground" link for each notebook. The link format is `https://play.ckbeta.org/lab/index.html?from=` followed by the URL-encoded raw GitHub notebook URL (the raw filename's encoded spaces must be encoded again in the query). Preserve and verify file/launch links when renaming.
- A repo can contain drafts ready for review without being a tested software release. Distinguish editorial review, source validation, successful runtime execution, and full end-to-end verification.

## 9. Statistical checks: examples from the categorical/ML series

These are project-specific guardrails that illustrate our general rule: the software details must be correct even if the explanation to students is simple.

- The empty model for numeric 0/1 data predicts the training-data mean; a group model predicts the mean of the outcome within the fitted group. In probability models, retain the distinction between the event and its probability.
- For a single binary indicator, the Brier score used here is the mean of the squared residuals. For a multicategory probability vector, calculate one indicator residual per category, sum the squared residuals **within each observation**, then average across observations (the unscaled multicategory convention). Include the categories that did not occur. Do not silently divide by the number of categories or treat the squared residual for only the actual category as the same score.
- PRE compares the model's error with the appropriate empty model error. A test PRE uses an empty model fitted on training data and evaluated on the same test observations. Use equivalent error definitions and sample membership for model comparisons. Comparing training and held-out errors can be pedagogically informative (how much worse does the model predict new data?); it is not by itself evidence that one model generalizes better than another.
- OOB predictions in a bagged model average the predictions for a given observation from only the trees for which that observation was out of bag. Calculate residuals from that observation-level averaged prediction, not by summing errors over all tree-observation pairs. Predictions for genuinely new data average predictions across the available fitted trees, not from an "average tree."
- For categorical node predictions equal to the observed within-node proportions, Gini impurity equals the within-node unscaled multicategory Brier score. A tree's overall training Gini is the sample-size-weighted average of the terminal-node impurities; use it to explain the reduction in squared error and the split criterion. Distinguish node impurity/splitting from evaluating held-out probability predictions. Avoid implying that all split rules or software implementations are identical.
- Check the actual installed package defaults and output conventions before teaching them. In this series the legacy multicategory `ranger` OOB error convention differs from the full-vector Brier used in the notebooks; `supertree()` was extended to report the course's full-vector Brier/PRE. Explain the difference in a teacher note instead of forcing students to memorize package idiosyncrasies. Reverify if the package changes.
- An individual, non-bootstrapped tree can be inspected to understand its group predictions and training SSE. For a forest, focus on the ensemble's prediction mechanism and error rather than displaying arbitrary individual bagged trees. Keep the true numeric split inequality (e.g., `<=` vs `<`) and stopping criterion correct.
- KNN standardizes predictors by default in `kknn()`; teach why combining different units requires a comparable distance scale, rather than make beginners explore arbitrary unstandardized distances. Use an equal-weight kernel for the group-mean examples. Demonstrate group construction, overfitting, and the all-neighbors empty model. Don't ask students to implement a nearest-neighbor search or loop through every `k` when a purpose-built interactive conveys the idea.

For Overview/inference lessons, apply the same discipline: distinguish a distribution of observations from a sampling distribution of estimates; specify the DGP used to generate that distribution, what a shuffle or resample changes and preserves, and which statistic is calculated. A shuffling activity approximates an appropriate null reference distribution under its assumptions; bootstrapping resamples cases with replacement to approximate sampling variation. A p-value is conditional on the null model and the procedure, not the probability that the null is true. A frequentist confidence interval is a range of plausible parameter values in the sense of its construction/assumptions; the nominal confidence level refers to the long-run coverage of the procedure, not the probability of a fixed unknown parameter being inside a particular calculated interval. Do not conflate a percentile bootstrap interval with other interval methods without checking the conditions and exact calculation.

For other notebook projects, apply the same principle: verify the exact statistic, its denominator, the data and fitted quantities used, and how it relates to the modeling ideas students already know. Put necessary technical nuance in teacher notes rather than quietly oversimplifying.

## 10. Workflow for developing and revising notebooks

1. **Read the latest source first.** Fetch the current GitHub notebook(s), shared styles, data, and relevant existing figures/functions. A local or earlier conversation copy may be stale.
2. **Plan the storyline before coding.** Identify the audience, desired understanding, prerequisites, model comparison or question, example data, visual representations, and the intended final activity. For a large new topic, agree on the outline with the author before building.
3. **Use the current style and assets.** Match the working notebook template, reuse existing diagrams/components, and follow the classroom's established visual conventions.
4. **Draft a complete, coherent notebook.** Do not leave accidental placeholder results, missing cells, undefined objects, fictitious data values, or unresolved references. Deliberate student exercises and instructor configuration fields clearly marked as such are exceptions; supply working solutions in the teacher-ready notebook where appropriate. Use clear, purposeful exercises; add teacher notes alongside them in the instructor material.
5. **Respond to feedback with targeted revisions.** Keep the author's wording when supplied, and preserve approved content, figures, order, code, and styling unless the change necessitates a related update. Check for downstream effects (e.g., renumbered sections, table answers, altered cutoffs, seeds, or dataset variables). Do not overhaul already approved material just because another design is possible. Be explicit about any substantive decisions made without guidance.
6. **Check the actual result.** Validate the notebook JSON/nbformat and R kernel metadata; preserve cell identifiers and unrelated metadata where possible. Run the setup and supplied runnable cells in a clean kernel in the target environment when available; test the completed path in the teacher-ready notebook. Deliberate exercise blanks may require filling them before downstream cells run; test that the intended student workflow succeeds once the exercises are completed. Check all data loads, helpers, packages, seeds, plots, answer tables, and numeric results. Don't leave stale outputs that conflict with code. Verify math, HTML callouts/tables, image links, and interactive rendering.
7. **Commit and verify.** Use the latest file revision (avoid overwriting intervening user edits). Make a focused GitHub commit with a meaningful message; follow the repository's established branch/review workflow. Fetch the committed file and verify that the intended changes are present. For app changes, also check the deployed version. Do not claim a commit, merge, or successful execution unless it actually occurred.
8. **Report succinctly.** Summarize what changed, give direct links to the relevant files/apps when useful, and state any unresolved issues or limitations (e.g., package not installed locally or Playground execution not tested). Keep the README and resources in sync with the final sequence.

### Final review checklist

- [ ] Does the notebook answer a meaningful question and make the data → model → prediction → error relationship visible?
- [ ] Is each new concept motivated, connected to prior ideas, and appropriate for the students?
- [ ] Can students run this notebook independently of other notebooks' saved objects?
- [ ] Are setup, required packages, data, and shared CSS correct for the intended environment?
- [ ] Are the code, variables, numerical examples, graphics, and written explanations consistent?
- [ ] Do the discussion questions require thinking, and do teacher notes help an instructor guide that thinking?
- [ ] Do guided notes involve worthwhile reasoning or exploration rather than copying?
- [ ] Where appropriate, have we connected word equations, code, notation, graphs, model estimates and interpretations, and made the distinction between sample and DGP clear?
- [ ] For classroom Overview lessons, are activities feasible and instructor directions and sample responses available? Are teacher notes and solutions easy for an instructor to remove or adapt? If separate student editions or printable worksheets exist, are they synchronized? Are intentional exercise blanks distinct from accidental omissions?
- [ ] Are tables, callouts, math, code, and figures in our established style?
- [ ] Are interactive controls useful, plots and cards aligned, colors legible, and the rendered layout compact?
- [ ] Are training/test/OOB quantities and model comparisons defined accurately?
- [ ] Are the latest resources and notebook links on GitHub, and have the committed files been verified?
- [ ] Have we distinguished what was tested from what still needs classroom or runtime review?

## Reference examples

The [categorical-outcome-notebooks repository](https://github.com/jimstigler/categorical-outcome-notebooks) illustrates these conventions. Useful starting points:

- [Part 1: Modeling Binary Outcomes](Binary%20Outcomes%20Part%201%20v5.ipynb) — motivating models from data and connecting means, proportions, and probabilities.
- [Part 4b: Bagging](Binary%20Outcomes%20Part%204b%20v7.ipynb) — visual continuity and genuinely held-out predictions.
- [Part 5: Multiple Predictors and Random Forests](Binary%20Outcomes%20Part%205%20v7.ipynb) — worked examples, linked predictor-space/tree visualization, and model comparisons.
- [Part 5b: K-Nearest Neighbors](Binary%20Outcomes%20Part%205b%20v1.ipynb) — useful interactives in place of complex programming, standardized distance, and comparing models.
- [Part 6: Modeling Outcomes With More Than Two Categories](Categorical%20Outcomes%20Part%206%20v1.ipynb) — consistent student and teacher tables and a gradual transition from one residual to multiple residuals.
- [Part 7: Gini Impurity and Decision Trees](Categorical%20Outcomes%20Part%207%20v1.ipynb) — motivating an algorithm through a visual and a worked model comparison rather than overwhelming students with implementation code.

### Classroom Overview examples (Chapters 2–12)

The [Overview Notebook collection](https://github.com/coursekata/teaching-materials/tree/main/By%20Type%20%28ABCD%29/Overview%20Notebooks) is the primary reference for textbook-aligned, instructor-led lessons. The December 2026 review examined notebook source for all 27 student/COMPLETE pairs (54 files), rather than running every lesson. Particularly helpful examples:

- [2.8–2.11: Working with Data Frames (COMPLETE)](https://github.com/coursekata/teaching-materials/blob/main/By%20Type%20%28ABCD%29/Overview%20Notebooks/OverviewJNB-2.8-2.11-v4-COMPLETE.ipynb) — physical data-frame transformations, code-to-meaning reference table, prediction before execution, and navigation for a longer lesson.
- [3.10–3.13: Samples, Populations, and the DGP (COMPLETE)](https://github.com/coursekata/teaching-materials/blob/main/By%20Type%20%28ABCD%29/Overview%20Notebooks/OverviewJNB-3.10-3.13-v6-COMPLETE.ipynb) — class voting, sample-to-population reasoning, then simulated samples from known DGPs.
- [5.1–5.4: The Mean as a Model (COMPLETE)](https://github.com/coursekata/teaching-materials/blob/main/By%20Type%20%28ABCD%29/Overview%20Notebooks/OverviewJNB-5.1-5.4-v7-COMPLETE.ipynb) — motivate the need for a model from very little data; develop DATA = MODEL + ERROR through prediction, diagrams, and residual tables.
- [6.1–6.3: Quantifying Total Error (COMPLETE)](https://github.com/coursekata/teaching-materials/blob/main/By%20Type%20%28ABCD%29/Overview%20Notebooks/OverviewJNB-6.1-6.3-v8-COMPLETE.ipynb) — connect stopwatch data, residuals, sums of squares, and variance; teacher preparation and classroom alternatives.
- [7.9–7.10: Partitioning Variation (COMPLETE)](https://github.com/coursekata/teaching-materials/blob/main/By%20Type%20%28ABCD%29/Overview%20Notebooks/OverviewJNB-7.9-7.10-v4-COMPLETE.ipynb) — compare two classes with similar model estimates but different total variation; motivate PRE and link SST, SSM and SSE.
- [9.5–9.7: Quantifying Error from Regression Models (COMPLETE)](https://github.com/coursekata/teaching-materials/blob/main/By%20Type%20%28ABCD%29/Overview%20Notebooks/OverviewJNB-9.5-9.7-v3-COMPLETE.ipynb) — graph annotations, hand-calculated predictions/residuals, R functions, and ANOVA/model comparison.
- [10.1–10.4: Sampling Distributions of b1 (COMPLETE)](https://github.com/coursekata/teaching-materials/blob/main/By%20Type%20%28ABCD%29/Overview%20Notebooks/OverviewJNB-10.1-10.4-v4-COMPLETE.ipynb) and [12.1–12.5: Confidence Intervals (COMPLETE)](https://github.com/coursekata/teaching-materials/blob/main/By%20Type%20%28ABCD%29/Overview%20Notebooks/OverviewJNB-12.1-12.5-v2-COMPLETE.ipynb) — scaffold inference from concrete examples and one simulated draw to a distribution; use diagrams, discussion, teacher facilitation, and hands-on activities. Verify statistical explanations and current software behavior rather than copying an older example uncritically.

This guide should evolve as we develop new notebooks. When we establish a new generally useful convention, update the guide rather than rely on recollection of a long conversation.
