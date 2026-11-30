# AI-log

28 November 2026

# Instructions

Remember to use this to log your project process every time you use AI. Each time you add a row, commit it, with relevant notes about updating the log. This allows me to be able to see how you worked through problems if using LLMs.

\---

# How I used AI in this project

Rather than deploying AI as an autonomous, 'agentic' coder to generate black-box scripts, this repository uses a strict human-in-the-loop verification protocol. I designed the statistical architecture and wrote the R implementation directly, using AI selectively for syntax debugging, conceptual stress-testing of hypothesis framing, and independent reproduction of every reported result. Every line of code was verified and fully understood before use, every recoding rule was my own, and justifications for each recoding choice will be written after consulting with relevant faculty.



Furthermore, no AI-assisted snippet or initial draft was or will be treated as final output. The codebase design and codebase was shaped through direct consultation with Mount Allison University Faculty and Professors. Code will also undergo multiple rounds of manual review, iterative evaluation, and polishing—ensuring the final scripts reflect rigorous human judgment rather than first-pass generation.



**What AI was used for:**



1\. Planning and organizing: structuring the study into stages, and keeping the plan and to-do lists current as the design changed.

2\. Data background: what each data source can and can't do (PUMF vs RTRA).

3\. Variable inventory: a Python script that read the PUMF metadata (names, labels, questions only, no data) into a spreadsheet I reviewed by hand.

4\. Concept and syntax explanations: single lines of R syntax (e.g. `car::recode`), .Rmd vs .md, git commands.

5\. Literature Search: Background research into past Canadian health studies, paired with independent evaluation of citations and literature contents.

6\. Debugging: finding why the RTRA SAS jobs failed, and fixing path and merge errors.

7\. Reviewing my work: checking my recodes, my repo against the assignment brief, and an independent check that RTRA and PUMF outputs match.

8\. Analysis code snippets (from Nov 28): kept only once I could explain every line, with my own comments justifying each choice.

9\. Documentation drafts: first drafts of the data dictionary and README sections, which I audited and edited.

10\. Independent code review: a separate AI reviewer re-ran the analysis to check every reported number.







Entries before 2026-11-08 were back-filled on 2026-11-08 from the dated chat history of my Claude project. Entries after that were added from the same dated history on 2026-11-28.

\---

# AI Log

|Date|Stage|Tool|What I asked|What I did with it|
|-|-|-|-|-|
|2026-10-08|Planning|Claude (Opus 5.5)|Help organize my project idea into stages and a working plan|Organizing ideas of potential datasets, study questions, statistical methods. Also started to define rules for use of AI, primarily for helping to organize study design|
|2026-10-12|Planning|Claude (Opus 5.5)|Brainstorm subquestions and identify trends of what each CCHS dataset was measuring, started with ideas of a trend analysis around Agency/Wellbeing|Used it to organize ideas for the project, log potential datasets and helping to narrow down what my study question might be|
|2026-10-14|Planning|Claude (Opus 5.5)|Create a planning document for the study design I had in mind. Help to lay out stages for the analysis, for example an audit of which variables each study contained, the staging of the analysis.|Used that document as a first draft that would be continually refined as the study design changed|
|2026-10-28|Planning|Claude (Opus 5.5)|Help in researching the limitations of each datasource, integrating feedback from advisors into the project design|Learned the limitations of RTRA data (lack of microdata), decided to build on PUMF data as the primary data set for analysis|
|2026-10-28|Data Access|Claude (Opus 5.5)|Integrate feedback and information learned after meeting Data Access librarian into the study design|Changed the design, focused on RTRA as a tables/descriptive statistics only validation, PUMF for correlations|
|2026-11-01|Variable Selection|Claude (Opus 5.5)|Write a short python script to read the PUMF metadata files, organize the variable names, labels, questions all into an Excel inventory. Then flag matches of variables/study questions that fell into a list of categories I provided. This list was: Age groups/descriptive baseline features of the sample, mental health variables, protective factors (Such as: family, social engagement, community involvement, sense of community, social supports, physical activity), anti-social behaviours.|Used this to begin a manual review of which variables were stable enough to use in a time series analysis. Helped speed up the opening stages and inventory of variables before I did a manual review of the flagged variables|
|2026-11-02|Variable Selection|Claude (Opus 5.5)|Asked to recompute, values, and do an additional sweep for variables of interest. After a conversation with an advisor the research question was narrowed down to mental health and protective factors so AI was used to further refine and analyze the list it had previously provided. Within this narrowed down list, it was prompted to place additional emphasis on evaluating the stability of variables across studies.|This narrowing of valid variables helped inform the next stages of variable selection|
|2026-11-02|Variable Selection|Claude (Opus 5.5)|Summarize variable options in a word document overview to discuss with advisors.|Summarized the narrowed down selection of variables, which was used as a baseline for discussion and the final selection of variables.|
|2026-11-05|Planning|Claude (Opus 5.5)|Check the final variable list and assist in refining the title/question wording|Settled the final question myself. Finalized the goals of this project|
|2026-11-05|Concept Explanation|Claude (Opus 5.5)|Asked it to help explain .rmd and .md files, how to link files in markdown documents, and explain how I can update my github repo from terminal commands|Helped explain concepts, was helpful.|
|2026-11-06|RTRA Application|Claude (Opus 5.5)|Review the SAS script that was coded with help from the RTRA SAS Assistant website|It identified that I had failed to include survey weights as a selected variable, so I redid the SAS assistant scripts|
|2026-11-08|Data Audit|Claude (Opus 5.5)|Asked it to create a task list for answering Data Audit form, find direct links to statcan licensing pages, explanation of the licensing regulations|Gave the background info needed to answer fully the Data audit template. All of it was written and validated by myself, AI was only used in the researching/task list planning.|
|2026-11-09|Analysis Planning|Claude (Opus 5.5)|Asked whether to add more variables or use partial/part correlations|Kept the final variable list and added unique variance per predictor to the plan. Dominance analysis was later cut (Nov 27)|
|2026-11-17|RTRA Application|Claude (Opus 5.5)|Asked why all three RTRA SAS jobs failed with no output|Through the chat and discourse I logically reasoned what the error was. AI did not provide the answer, but helped me through the process of reasoning what it actually was. I fixed the SAS scripts through the SAS assistant, submitted to Dr. Stregger and received all output by Nov 23|
|2026-11-17|Recoding|Claude (Opus 5.5)|Asked to help find the original Data dictionaries for CCHS 2002, CCHS 2012, and MHACS 2022|Returned the links of each, and then I manually saved screenshots in a Word doc then wrote all the recoding logic myself|
|2026-11-17|Concept Explanation|Claude (Opus 5.5)|Asked for the syntax of one `car::recode` line|Used the format as an example; wrote every recode line myself|
|2026-11-25|Recoding|Claude (Opus 5.5)|Asked it to review my recode script and my missing-value decisions|Confirmed correct for all 3 years. I ran raw vs recoded `table()` checks for every variable myself|
|2026-11-26|RTRA Cleaning|Claude (Opus 5.5)|Asked it to explain the formatting of RTRA outputs and jointly assist in write a script to tidy output tables (After having manually written all of  the PUMF cleaning files)|Assisted in writing `RTRA\\\_cleaning.R` by making an example format that I referenced while building the cleaning document manually with targeted questions. The AI version was committed by mistake and removed (commit 2f28c14). After this I narrowed AI use to instructions and narrow scripts only.|
|2026-11-26|Repository|Claude (Opus 5.5)|Asked for a review of my repo against the Part 3 brief|Got a gap list (absolute paths, full PUMFs and RTRA files outside the repo). I made each fix myself|
|2026-11-27|Verification|Claude (Opus 5.5)|Asked for an independent check of the RTRA and PUMF clean files (formats, coding direction, % match)|2002 matched within 0.02 points. It flagged 2012 education, 2022 sex vs gender and the 2022 education labels. Compared AI output with my previously written (paper copy) recoding logic and debugged.|
|2026-11-27|Code Fixes / Git|Claude (Opus 5.5)|Asked for instructions for relative paths, ending every recode with `else = NA`, shared age labels, and git commands in PowerShell|Made each change myself and checked the clean files didn't change (`all.equal()` returned TRUE)|
|2026-11-27|Analysis Planning|Claude (Opus 5.5)|Asked it to assist in plan the analysis from my ADA and DATA-3101 course materials and to push back on scope|Suggested cutting mediation and dominance analysis, chose 3 age groups and survey weights; the plan was written into my Outline doc. This plan was later amended after viewing the H1 and H2 results.|
|2026-11-27|Literature|Claude (Opus 5.5)|Asked for a background literature search on Canadian/BC studies on youth mental health trends, protective factors and PUMF vs full-file estimates|Used it to tighten the hypothesis wording. Citations will be checked and added over the winter break|
|2026-11-27|Documentation|Claude (Opus 5.5)|Asked it to draft `DATA\\\_DICTIONARY.md` from my clean files|Chose not to submit it on Nov 27 before verifying very variable manually. Audited every recode rule against `PUMF\\\_cleaning.R` before committing it on Nov 28|
|2026-11-28|Analysis Code|Claude (Opus 5.5)|Asked for lab-style coding instructions, then specific snippets for Task 1, H1 (per-year models and z tests), G1, H2 and the RTRA check|Kept a snippet of AI written code only once I could explain every line, and ensuring that it did not introduce additional concepts that I had never been taught in either ADA or DATA-3101. I then worked through provided code, adding my own comments justifying each choice, and checked key values myself (e.g. Bonferroni critical z = 2.39)|
|2026-11-28|Code Review|Claude (Opus 5.5), Agensi Truth-First skill|Asked for an independent review of `SRMH\\\_Analysis.R` and its reported numbers. Using a skill that I found online and thought to be the best fit given the specific problem type (evaluation of psychological hypothesis testing logic and data analysis)|All reported numbers were reproduced. It flagged comment fixes, too-narrow SEs and question wording to confirm, which I opened as GitHub issues|
|2026-11-28|Documentation|Claude (Opus 5.5)|Asked for an identification of areas within my previously written README.md that were in need of work, assistance formatting the .md file for file paths and tables.|AI helped with the requested steps, left the ethics section to be manually written, and I ended up redoing the primary question section as it was outdated and the AI agent did not flag this error.|
|2026-11-29|Hypothesis Design|Claude (Opus 5.5)|Asked it to reason through H3 with me before coding (which years, whether to include sex, how to test buffering vs mediation)|Settled on H3a (year x belonging, all youth), H3b (same model for young women vs young men, compared with my H1 z test) and H3c (Sobel). I chose the final version|
|2026-11-29|Literature|Claude (Opus 5.5)|Asked for a novelty map: which of my findings have already been published, and which may be new|Used it to hedge my wording on the belonging slope growing between years. Citations still to be checked over the winter break|
|2026-11-30|Analysis Code|Claude (Opus 5.5)|Asked it to check my H3 code and the G4/G4b/G4c numbers, then for instructions for Task 6 (unique R² per predictor)|Asked that Task 6 use only the style from my ADA labs (per-year models and anova(), no loops), and wrote it myself. Unique R² for belonging .016/.026/.054 matched its independent check|
|2026-11-30|Code Review|Claude (Opus 5.5)|Asked for a full re-run of `SRMH\\\_Analysis.R` and a review of my comments|The script ran clean and all CSVs/graphs matched. It flagged 9 comment fixes which I addressed.|



