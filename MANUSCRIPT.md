Title: NetShinyNMA: An Interactive R Shiny Application for Frequentist Network Meta-Analysis

Abstract:

Background: Network meta-analysis (NMA) allows simultaneous comparison of multiple treatments, but conducting these analyses often requires specialized statistical software and programming knowledge. This presents a hurdle for researchers wanting to apply NMA methods rigorously, including essential checks for consistency and bias.

Methods: We created NetShinyNMA, a web application built with R (v4.4.0) and the Shiny framework (v1.8.1.1), using bs4Dash (v2.3.2) for the interface. The application primarily utilizes the netmeta package (v[e.g., 2.8-1]) for frequentist NMA calculations (fixed and random effects models). It accepts arm-level or contrast-level data for binary outcomes (RR/OR) via CSV upload. visNetwork and igraph are used for network visualization.

Results/Functionality: NetShinyNMA provides an interactive platform to perform NMA. Key outputs include network plots (interactive and static), forest plots comparing treatments, league tables of relative effects, treatment rankings based on P-scores, net heat plots for visualizing inconsistency, net splitting analysis plots, comparison-adjusted funnel plots, and leave-one-out sensitivity analyses. The tool also supports meta-regression if covariate data is provided. Results and plots are downloadable.

Conclusions: NetShinyNMA offers a graphical workflow for conducting frequentist network meta-analyses in R. By integrating the core analytical and visualization capabilities of the netmeta package into an accessible interface, it aims to lower the technical barrier for researchers performing NMA.

Keywords:
Network meta-analysis, NMA, netmeta, Shiny, R, interactive visualization, frequentist, relative effects, treatment ranking, inconsistency (Adjust as needed)

Introduction:
When multiple treatments are available for a condition, researchers often want to know how they compare, even if not all treatments have been directly compared in head-to-head trials. Network meta-analysis (NMA) provides the statistical methods to synthesize both direct and indirect evidence from a network of studies, allowing for simultaneous comparison of all included interventions (Salanti, 2012; Dias et al., 2013). This makes NMA a powerful tool in evidence-based medicine and health technology assessment.

However, performing an NMA involves more than just pooling treatment effects. It requires careful handling of the network structure, choosing appropriate statistical models (fixed vs. random effects, consistency models), assessing heterogeneity within the network, evaluating the crucial assumption of consistency between direct and indirect evidence (often termed coherence), investigating potential publication bias, and ranking treatments based on their relative effectiveness (Lumley, 2002; Chaimani et al., 2013).

The R package netmeta (Rücker et al., 2015; Balduzzi et al., 2023) is a comprehensive tool for conducting frequentist NMA. It offers functions for data preparation, model fitting, inconsistency checking, and various visualizations. Still, using netmeta effectively typically requires writing R code, which can be challenging for those less familiar with programming. Generating and customizing the array of plots needed for a full NMA report also demands coding effort.

To make frequentist NMA more accessible, we developed NetShinyNMA. This application, built using R (R Core Team, 2024) and the Shiny framework (Chang et al., 2024), provides a graphical user interface for many key features of the netmeta package. It allows users to upload data (either arm-level or contrast-level for binary outcomes), select analysis options, visualize the network structure, perform the NMA, examine relative effects and rankings, check for inconsistency, assess publication bias, and conduct meta-regression, all through an interactive dashboard without needing to write R code directly. Explanatory text and sample data formats are included to guide users.

Methods:

Implementation:
The application is built using the R language (version 4.4.0) and the Shiny web framework (version 1.8.1.1). The dashboard interface is created using the bs4Dash package (version 2.3.2; Granjon, 2023). Core functionalities rely heavily on the netmeta package (v[e.g., 2.8-1]; Balduzzi et al., 2023).

Data Input and Preparation: The application accepts user data via CSV upload (readr::read_csv). It supports two formats for binary outcome data (analyzed as Risk Ratios or Odds Ratios, selected by the user):

Arm-level: Requires columns study, treatment, event, n. Optional covariate and year. The netmeta::pairwise function is used internally to convert this into contrast-level data (TE, seTE).

Contrast-level: Requires columns studlab, treat1, treat2, TE, seTE. Optional covariate and year. An option exists to log-transform the input TE if it represents RR or OR rather than log(RR) or log(OR).
Data previews are provided using DT. Sample CSV files are available for download.

Core Network Meta-Analysis: Frequentist NMA is performed using netmeta::netmeta. Users can select fixed-effect (common=TRUE) or random-effects (random=TRUE) models and the desired confidence level. The estimation method for between-study variance in random-effects models isn't explicitly selectable in the UI provided but likely defaults to the netmeta standard (often REML or Paule-Mandel depending on context).

Network Visualization: Interactive network graphs are generated using visNetwork. Static network graphs are created using igraph (Csardi & Nepusz, 2006) via netmeta::netgraph, with UI options to customize layout algorithm (FR, KK, Tree, Random, Circle), vertex size/color, label size, and edge color/width.

Results Presentation:

Forest Plot: Generated using netmeta:::forest.netmeta (note the use of an internal function) comparing treatments relative to a reference (often the network reference determined by netmeta), with extensive UI customization options.

League Table: Relative effects (e.g., RR or OR) for all pairwise comparisons are presented in a table generated by netmeta::netleague.

Treatment Ranking: P-scores (ranking probabilities) are calculated using netmeta::netrank and displayed in a table.

Text Summaries: Detailed output from summary(netmeta_object) and specific components (heterogeneity stats, confidence intervals) are displayed.

Inconsistency Assessment: Design-based decomposition of Cochran's Q to assess inconsistency between direct and indirect evidence is performed using netmeta::decomp.design. Net heat plots (netmeta::netheat) provide a visual summary of inconsistency contributions. Node-splitting analysis (netmeta::netsplit) is used to compare direct and indirect estimates for specific comparisons, visualized with a forest plot.

Publication Bias Assessment: Comparison-adjusted funnel plots are generated using netmeta::funnel (with method.bias="Egger" likely implied or selectable) to visually inspect for small-study effects across the network.

Sensitivity Analysis: Leave-one-out analysis, removing one study at a time and recalculating network estimates, is performed using netmeta:::leave1out (internal function) and presented in a table.

Meta-Regression: If a covariate column is provided in the input data and the user enables the option, network meta-regression is performed using netmeta::netmetareg. Results are displayed as text summaries, and residual plots are generated.

Other Features: Includes plots of treatment frequency, cumulative meta-analysis (though implementation in the NMA context needs clarification from the code), descriptive statistics, and extensive plot/table download capabilities. Asynchronous processing (promises, future) is set up to handle potentially long computations.

Operation:
Users need R (>= 4.0.0) with the required packages installed for local use, or can access a hosted version via a web browser. The typical workflow involves:

Instructions & Examples: Review the "Instructions" tab for data requirements and the "Example CSV Files" tab to see formatting and download samples.

Data Upload: Go to "Data Upload", select the CSV file, specify the data format (arm/contrast) and outcome measure (RR/OR). Preview the data.

Network Visualization: Navigate to "Network Plot" to see the structure of comparisons. View the interactive plot and the customizable static plot. Select a focus treatment if desired.

Analysis Setup: Go to "Analysis", choose the model (fixed/random), confidence level, and optionally enable meta-regression, selecting covariates if available.

Main Results: Examine the primary NMA results, forest plot, league table, and treatment rankings under the "Results" tab. Customize and download plots/tables as needed.

Inconsistency Checks: Go to the "Inconsistency" tab to view the results of the design decomposition test. Examine the Net Heat Plot and Net Splitting plot under the "Results" tab.

Diagnostics & Bias: Review the comparison-adjusted funnel plot under "Results". Check leave-one-out analysis results. Use the "Diagnostics" tab for design decomposition details.

Meta-Regression Results: If run, view the meta-regression summary and residual plot under the "Results" tab.

Download Outputs: Use the various download buttons distributed across the tabs to save plots (PNG) and tables (CSV/TXT).

Use Cases:
(This section replaces the 'Results' section as per F1000 guidelines for tool descriptions without novel data analysis)
NetShinyNMA is designed for researchers comparing multiple treatments for a specific condition based on binary outcome data (e.g., event occurrence, response rates) reported as RR or OR.

Imagine a user has collected contrast-level data comparing three drugs (A, B, C) for treating a condition, including study labels, effect estimates (log RR), standard errors, and average patient age as a covariate.

The user uploads their CSV file on the "Data Upload" tab, selecting "Contrast-level" format and "Risk Ratio" measure.

They view the "Network Plot" tab, confirming that all three drugs are connected directly or indirectly [Reference to Figure 1: Network Graph].

On the "Analysis" tab, they select "Random-effects" model and 95% confidence level. They also check "Run Meta-regression" and select the 'age' covariate.

Under the "Results" tab, they examine the "Forest Plot" showing RR estimates for B vs A and C vs A [Reference to Figure 2: NMA Forest Plot]. They check the "League Table" for all pairwise comparisons and the "Treatment Ranking" for P-scores.

They review the "Net Heat Plot" and "Net Splitting" plot for signs of major inconsistency.

They examine the "Comparison-Adjusted Funnel Plot" for potential publication bias.

Finally, they view the "Meta-regression" results to see if patient age significantly influences the relative treatment effects.

This workflow allows a researcher to conduct a standard frequentist NMA, including essential checks for consistency, bias, and the influence of covariates, using an interactive interface.

Discussion:
Network meta-analysis offers valuable insights by comparing multiple treatments simultaneously, but its implementation can be complex. NetShinyNMA aims to lower the barrier to entry by providing an interactive Shiny application that wraps the core functionalities of the well-established netmeta R package. It guides users through the process of analyzing binary outcome data (RR/OR) from either arm-level or contrast-level formats, performing the NMA, visualizing the network and results, assessing inconsistency and publication bias, and conducting sensitivity analyses and meta-regression.

The primary advantage of NetShinyNMA is its graphical user interface, which allows researchers less comfortable with R coding to perform sophisticated frequentist NMA. The integration of various outputs – network graphs, forest plots, league tables, rankings, heat maps, split plots, funnel plots – into a single dashboard facilitates a comprehensive exploration of the data and model results. The inclusion of meta-regression adds value for investigating sources of heterogeneity. The ability to download plots and results aids in reporting.

Key limitations include the restriction to frequentist NMA (no Bayesian methods are implemented) and binary outcomes (RR/OR only). The application relies heavily on the netmeta package, inheriting its specific methods and defaults (e.g., for inconsistency checks, ranking metrics). While it handles basic meta-regression, more complex models (e.g., interactions) are not supported through the UI. The use of internal netmeta functions (like forest.netmeta, leave1out) might pose a risk if future netmeta updates change these unexported functions. Performance with very large networks could also be a consideration.

Future development could focus on incorporating support for other outcome types (e.g., continuous, rates), adding options for different inconsistency assessment methods, expanding meta-regression capabilities, potentially integrating Bayesian NMA approaches (e.g., via packages like gemtc or multinma), and enhancing reporting features.

Data and Software Availability:

Underlying data:
No new data were generated or analysed in support of this research. The software includes sample datasets (arm-level and contrast-level) for demonstration purposes, which can be downloaded by the user from the "Example CSV Files" tab. The application is designed to analyze user-provided data in the specified CSV format.
