# How many participants does a card sort need? A review of the evidence

*Literature review, December 2026. Every citation below was checked against Crossref metadata or the publisher's own page (see [Verification notes](#verification-notes)).*

## Short answer

Sample-size practice in card sorting is overwhelmingly norms-based. The common numbers (15, 20–30, 30–50) trace back to one source: a single-dataset resampling study by Tullis and Wood, presented at the 2004 Usability Professionals' Association (UPA) conference and never published as a peer-reviewed paper. Nielsen (2004) read "15 users" off their curve, and textbooks, vendor guides and practitioner articles have repeated those numbers since.

A small empirical literature does exist. Since 2019, about five peer-reviewed or proceedings papers have re-run the Tullis and Wood design on new datasets (Lantz et al., 2019; Pechlevanoudis et al., 2023; Dougalis & Katsanos, 2025, 2026; Kuric et al., 2026). Every one of them uses the same paradigm: take one large convenience sample, subsample participants, and correlate each subsample's similarity matrix with the full-sample matrix. Their recommendations disagree (from 8–12 for closed sorts to 25–35 for card subsets, and up to ~80 for strict agreement), and each recommendation depends on the dataset it came from.

I found **no study that derives card sort sample size from an explicit data-generating process**, whether a power, precision or design analysis. The closest principled approaches are in adjacent fields: precision-based margins of error for single card placements (Sauro, 2012), sample-size tables derived from cultural consensus theory (Weller, 2007), and resampling studies of sorting and projective-mapping stability in sensory science (Vidal et al., 2014) and sociological methods (Harloff et al., 2013). That gap is what this repository addresses.

## 1. The origin of the norms

| Source | What it is | Data | Claim |
|---|---|---|---|
| **Tullis & Wood (2004)** | UPA 2004 conference presentation, Minneapolis. No peer-reviewed paper exists. | One open card sort, 168 Fidelity Investments employees | Subsamples of 20–30 correlate ≈.93–.95 with the full sample. Concludes it "may not be cost effective" to go beyond 20–30 (as quoted by Thomas & Johnson, 2013). |
| **Nielsen (2004)** | Alertbox column, Nielsen Norman Group | Reuses Tullis & Wood's curve; no new data | r ≈ .75 at 5 users, .90 at 15, .95 at 30, .98 at 60. Recommends 15 users, or 30 for large, well-funded projects. Notes it is "always better to have data from multiple companies." |
| **Spencer & Warfel (2004)** | *Boxes and Arrows* practitioner guide | None (expert opinion) | Individual sorts: "seven to ten"; group sorts: "five groups of three participants" (15 people). |

The "r = .90 is good enough" threshold, used by almost every later study and by `simulation_card_sort.qmd`, comes from Nielsen's reading of this one curve and is not derived from any loss function or decision analysis.

## 2. How the norms spread

These sources add no data. They pass on, and sometimes reinterpret, the numbers in Section 1.

- **Textbooks.** Courage & Baxter (2005) and Baxter, Courage & Caine (2015) each have a card sorting chapter; Spencer (2009) is a book-length treatment. Hudson (2014) recommends 15–30 and names Nielsen (2004) and Tullis & Wood (2004) as the basis.
- **Practitioner journals.** Wood & Wood (2008), a six-page invited editorial in *Journal of Usability Studies*, reviews current practice. Righi et al. (2013), a UXPA workshop's "best practices" paper, sets no minimum N. It says larger online samples give "a measure of statistical validity not provided by small 'n' research", and its one citation on sample size is Tullis & Wood (2004).
- **Bodies of knowledge.** The UXPA *Usability Body of Knowledge* card sorting entry quotes Tullis & Wood's 20–30 and then concludes that "no clear evidence exists on an appropriate number of participants to use."
- **Nielsen Norman Group, updated.** Tankala & Sherwin (2024) recommend at least 15 participants for qualitative sorts and 30–50 for quantitative sorts, citing Tullis & Wood (2004) and Lantz et al. (2019).
- **Vendors.** Optimal Workshop recommends 15–30 participants for exploratory sorts and 30–50 or more for quantitative sorts, with no citations.

## 2b. What practitioner guidance says card sorts are for, and how many people it recommends

Checked December 2026 against the live pages, or the publisher's page for books. Purposes use the six-way split from the project's DGP work:

- **A. Discover structure:** which cards go together, and how many groups.
- **B. Placement / validation:** where cards go in given categories.
- **C. Diagnose problem cards or labels.**
- **D. Compare candidate schemes.**
- **E. Compare user segments.**
- **F. Harvest terminology.**

Uses that need no inference from the data (stakeholder buy-in, workshops, "internal politics") are noted separately.

| Source | Purposes described | N recommended | Basis given |
|---|---|---|---|
| Nielsen (2004), NN/g | A | 15; 30 for large projects | Tullis & Wood (2004) curve |
| Tankala & Sherwin (2024), NN/g | A; B ("sometimes used for validation"); C (cards "hard to place", unclear labels) | ≥15 qualitative; ≥30–50 quantitative | Tullis & Wood (2004); Lantz et al. (2019) |
| Optimal Workshop help centre (2026) | A; quantitative confidence in groupings; E ("compare audience segments") | 15–30 exploratory; 30–50+ quantitative; "enough participants in each segment" | None cited |
| Maze, card sorting guide (n.d.) | A; B (assess an IA, where users expect content); F (labelling ideas) | 15–30 qualitative; 30+ quantitative | Maze blog; no study named |
| Lyssna, card sorting guide (2023) | A; B ("validating existing structures"); C/F (label clarity); stakeholder consensus | 15–30; minimum 15 | "Jakob Nielsen recommends a minimum of 15" |
| User Interviews, UX Research Field Guide (2025) | A; B (closed sorts validate categories, place new content); F (terms people use) | ≥15, up to 30 for high-stakes work | NN/g; Tullis & Wood (2004) |
| UserTesting Knowledge Base (2026) | A; B (evaluate IA); F (terminology, labels) | 30–50; "30/30 rule": ~30 participants per group and 30 cards | Internal sample-size article |
| Anderson (2023), dscout People Nerds | A; C (cards left in "unknown" piles); E (novice vs. experienced shoppers); F (missing or misunderstood terms) | 10–15 open; ~30–50 closed or hybrid | None cited |
| Interaction Design Foundation topic page (2026) | A; B and D ("validate existing IAs or test proposed structures"); prioritising content; internal politics | "3 to 5 participants" per session | None cited |
| Hudson (2014), *Encyclopedia of HCI*, ch. 22 | A; B and D (compare sorts with an existing or proposed "reference sort"); F (vocabulary, terminology checks at scale) | 15–30 | Nielsen (2004); Tullis & Wood (2004) |
| UXPA *Usability Body of Knowledge* | A; C (usability issues "due to problems with grouping or group labels"); E ("how different groups … view the same subject matter"); ranking items | 20–30 (Tullis & Wood; Weller, 1998); 15 (Nielsen); ≥10 (Kaufman); as few as 5 (Paul) | Concludes "no clear evidence exists" |
| Spencer & Warfel (2004), *Boxes and Arrows* | A; B (closed sorts for adding content to an existing structure); C (content not understood, cards that fit several places); E (how user groups' needs differ); F (what to call groups); workshops | 7–10 individual; 5 groups of 3 | Expert opinion |
| Spencer (2009), *Card Sorting* (Rosenfeld Media FAQ excerpt) | A; B (closed sort shows "where they think content goes", not whether people can find it) | No number: "Statistical significance is really not important … involve enough people so that you see enough similarities and differences" | — |
| Mathis (2011), *Designed for Use*, ch. 8 | A | 15 | "Jakob Nielsen recommends fifteen" |
| Babich (2020), Shopify Partners blog | A; B (closed sorts evaluate an existing product); hybrid fills gaps | 15; 5 groups of 3 for group sorts | NN/g |
| Sauro (2012), MeasuringU | A | Precision-based: ±27% at n = 10, ~±7% at ~193 | Binomial margin of error |

**What this shows**

1. **Every purpose appears in the practitioner literature.** Structure discovery and placement/validation are universal. Diagnosing problem cards (C), comparing user groups (E) and harvesting terminology (F) each appear in several sources. Comparing candidate schemes (D) appears in a few (IxDF, Hudson's "reference sort").
2. **The recommended N almost never depends on the purpose.** The only distinction most sources draw is "qualitative vs. quantitative". Only two attach a number to a specific purpose:
   - Optimal Workshop: "enough participants in each segment" for E, with no number given.
   - UserTesting: "30 per group".
   
   No source gives different numbers for diagnosis, comparing schemes or terminology.
3. **Every number traces back to Tullis & Wood or Nielsen, or to nothing.** The exceptions are Sauro's precision argument and Spencer's explicit refusal to give a number. The newer "30–50 for quantitative" band cites Tullis & Wood and Lantz et al. at most, and neither source derives it.
4. **Even the one dataset behind the numbers fits only purpose A.** The Tullis & Wood resampling analysis correlates the whole co-assignment matrix. It says nothing about placing individual cards (B), flagging problem cards (C), detecting a difference between schemes (D) or segments (E), or the chance of seeing a given label (F). Yet guides apply the same 15–30 to all of these.

### References for this section

Anderson, N. (2023, June 12). *How to conduct an effective card sort: A comprehensive guide*. dscout People Nerds. https://dscout.com/people-nerds/card-sorting

Babich, N. (2020, July 9). *Card sorting: Learn more about your users and create better products*. Shopify Partners. https://www.shopify.com/partners/blog/card-sorting

Hudson, W. (n.d.). Card sorting. In M. Soegaard & R. F. Dam (Eds.), *The encyclopedia of human-computer interaction* (2nd ed., ch. 22). Interaction Design Foundation. https://ixdf.org/encyclopedia/card_sorting.html

Interaction Design Foundation. (2026). *What is card sorting?* https://ixdf.org/literature/topics/card-sorting

Lyssna. (2023, August 28). *Card sorting guide*. https://www.lyssna.com/guides/card-sorting

Mathis, L. (2011). *Designed for use: Create usable interfaces for applications and the web*. Pragmatic Bookshelf. (Ch. 8, "Card sorting: Participants".) https://www.oreilly.com/library/view/designed-for-use/9781941222980/f_0077.html

Maze. (n.d.). *Card sorting: How to uncover mental models & inform UX decisions*. https://maze.co/guides/ux-research/card-sorting/

Optimal Workshop. (2026, October 27). *How many participants you need for reliable results*. https://support.optimalworkshop.com/en/articles/9679633-how-many-participants-you-need-for-reliable-results

Rosenfeld Media. (n.d.). *Card sorting: Frequently asked questions* [Excerpt from Spencer, 2009]. https://rosenfeldmedia.com/card-sorting-frequently-asked-questions/

User Interviews. (2025, November 1). *Card sorting*. In *UX research field guide*. https://userinterviews.com/ux-research-field-guide-chapter/card-sorting

UserTesting. (2026, August 18). *Best practices for card sorting and tree testing*. https://help.usertesting.com/hc/en-us/articles/11880307135773

(Nielsen, 2004; Tankala & Sherwin, 2024; Spencer & Warfel, 2004; Spencer, 2009; Sauro, 2012; UXPA BoK; Tullis & Wood, 2004; Lantz et al., 2019 are in the main reference list below.)

## 3. Empirical sample-size studies (resampling paradigm)

All of these follow the Tullis and Wood design: one large sample is treated as the "population", subsamples of size *n* are drawn, and agreement with the full-sample result is plotted against *n*.

| Study | Venue | Sort type | Data | Agreement metric | Recommendation |
|---|---|---|---|---|---|
| Lantz et al. (2019) | *Journal of Classification* (peer-reviewed) | Card sorting vs. pairwise similarity ratings | Two earlier studies that used the same stimuli | Recovery of the similarity matrix | ≈10–15 participants; little gain beyond that |
| Pechlevanoudis, Zilidis & Katsanos (2023) | INTERACT 2023, LNCS | Open | Two e-commerce sites, N = 203 and 210 | Correlation with full sample | 15–20 for general-public websites |
| Dougalis & Katsanos (2025) | CHIGreece 2025, ACM | Closed | E-commerce site, N = 191, 45 cards, 7 categories; 100 subsamples per *n* from 1 to 191 | Two methods correlating subsample with full-sample data | 8–12 |
| Dougalis & Katsanos (2026) | HCII 2026, LNCS | Closed | Travel site, N = 185; 100 subsamples per *n* | Mantel test, element-centric clustering similarity | 8–12, on cost-benefit grounds |
| Kuric, Demcak & Krajcovic (2026) | *International Journal of Human–Computer Interaction* | Open, full set vs. 60% card subsets | E-commerce and banking card sets | Correlation with full-set result; bootstrap; Weibull fit | 25 (r ≥ .90) to 35 (r ≥ .95) for subsets. Within-condition values range from 5 to 31 depending on set and threshold. ~80–90 for strict agreement with full-set sorting. Proposes N = 15 − 90 log(\|S\|/\|C\|). |

Related evidence on reliability (no sample-size recommendation):

- **Katsanos et al. (2019)**, CHI Extended Abstracts. Six open sorts (140 participants) across two domains. Cross-study Mantel r ranged from .609 to .894 (travel) and .751 to .930 (e-shop); Spearman r was lower, .419 to .851. The authors read this as support for cross-study reliability, but the spread shows that replicability depends on the domain.
- **Harloff, Stringer & Perry (2013)**, *Bulletin of Sociological Methodology*. Convergence of cluster solutions as N grows, across six free-partition sorting datasets (kinship terms, colour plates, drugs, website items, social groups, prenatal tests). Convergence depends on the number of clusters, the clustering method and the domain. This is the only study I found that compares convergence across many datasets, and it reports no single number.

### What the resampling studies have in common

These points are also the motivation for `code/simulation_resampling_critique.qmd`:

1. **The estimand is agreement with the full sample, not with the population.** The full sample is itself an estimate, so agreement approaches 1 as *n* approaches N_full by construction, and the curve's shape depends on N_full.
2. **One dataset per curve.** Each recommendation is bound to one card set, one category scheme, one participant pool and one agreement level. The spread of recommendations (8–12 for closed sorts, 15–20 for open sorts, 25–35 for card subsets) is consistent with N* depending strongly on how much participants agree, which no study manipulates.
3. **The thresholds are conventions.** r = .90 or .95 comes from Nielsen (2004) and is not justified by the decisions the card sort is meant to inform, such as which navigation scheme to ship.
4. **No generative model.** None of these studies specifies how individual sorts arise, so none can say how the answer would change for a different number of cards, number of categories, level of agreement or kind of participant heterogeneity.

## 4. Principled approaches in adjacent fields

- **Precision for single placements (UX).** Sauro (2012) treats the share of participants who put a card in a category as a binomial proportion and works backwards from a margin of error: about ±27% at n = 10, about ±7% at ≈193, and ±3% at 1,064. This is the only explicitly statistical sample-size argument I found in the UX literature. It covers one card-category cell, not the recovered structure.
- **Cultural consensus theory (anthropology).** Romney, Weller & Batchelder (1986) model informants' answers as a function of their "competence" against a shared answer key; Weller (2007) turns this into sample-size tables. At an average competence of .50, about 23 informants classify 95% of items correctly (with .99 confidence), and validity .95 needs n ≈ 28. At competence .70, about 9–10 are enough. For planning, Weller suggests assuming competence ≈ .50, which gives a minimum of roughly 30 per group. This is the nearest existing example of model-based sample-size planning for agreement data, and it maps naturally onto closed card sorts.
- **Sensory science.** Free sorting and projective mapping of food products are widely used, and that literature has its own resampling studies of panel size:
  - Vidal et al. (2014) ran resampling across 21 consumer studies and found that stability depends on how different the samples are and how many there are. For widely different samples they give 50 consumers as "a safe recommendation."
  - Blancher et al. (2012) propose a method for assessing the stability of a sorting map.
  - Dacleu Ndengue et al. (2016) report that 10–12 subjects were enough for a stable napping map.
  - Valentin et al. (2012) review these rapid methods and report the panel sizes used in practice (20–50), without a recommendation.
- **Usability testing (analogous argument).** Schmettow (2012) argues that heterogeneity between participants makes "magic numbers" for usability tests unreliable, so studies need many more participants than usually assumed. The same logic applies to card sorting: a single recommended N hides heterogeneity in agreement.
- **Sorting-task design (psychology and marketing).** Blanchard & Banerji (2016, *Behavior Research Methods*) give evidence-based recommendations for free-sorting design from over 1,000 online participants in a fractional factorial design. They cover the number of objects, instructions and task requirements, but not the number of sorters. Foundational methods for sorting data are Rosenberg & Kim (1975), Burton (1975) and Coxon (1999). Blanchard, Aloise & DeSarbo (2017) is a recent model for summarising sorting data.

## 5. The gap this repository fills

There is no published study that:

- specifies a data-generating model for individual card sorts,
- treats sample size as a design analysis, finding the N at which a stated estimand is recovered with a stated probability, or
- shows how N* varies with number of cards, number of categories, agreement and between- or within-person heterogeneity.

The resampling literature gives single-dataset point estimates. Cultural consensus theory and Sauro's precision argument show that model-based planning is possible, but neither has been applied to recovering card sort structure. The simulation studies in this repository, the original Dirichlet DGP and the latent-space DGP being developed on a separate branch, would be the first to do so.

**Where the prior work appeared** (useful for choosing a venue): the core literature sits in HCI proceedings (CHI EA, INTERACT, HCII, CHIGreece), *International Journal of Human–Computer Interaction*, *Journal of Usability Studies* / *Journal of User Experience*, and *Journal of Classification*. Methods for sorting tasks appear in *Behavior Research Methods*, *Multivariate Behavioral Research* and *Food Quality and Preference*.

## Corrections to `references.md`

These were found while checking citations and are not applied here, to avoid editing files that another branch may change:

- **Kuric et al. "sole poster" quote.** In Kuric et al., the sentence calling the evidence "a sole poster presented at the Annual Meeting of the Usability Professionals Association" cites **Tullis & Wood (2005)**, "How can you do a card-sorting study with lots of cards?" (UPA 2005, Montreal). That poster is about *card counts*, not the 2004 sample-size study. Using the quote as a critique of Tullis & Wood (2004) misattributes it.
- **Kuric et al. volume and pages.** The published version is *IJHCI*, **42**(16), 13422–13446 (2026), not 42(1).
- **Dougalis & Katsanos (2025).** Published in *Proceedings of the 3rd International Conference of the ACM Greek SIGCHI Chapter* (CHIGreece 2025), pp. 227–232. A second paper on the travel dataset (Dougalis & Katsanos, 2026, HCII) should be added.
- **Katsanos et al. (2019).** The r = .609–.930 range is the Mantel range. Spearman correlations went as low as .419.
- **Spencer & Warfel (2004).** Their numbers are 7–10 for individual sorts, or 5 groups of 3 (15 people) for group sorts, rather than a flat ~15.
- **Wood & Wood (2008).** The quoted sentence and the 25–30 recommendation could not be re-checked because the full text was unreachable. Bibliographic details are confirmed: *Journal of Usability Studies*, 4(1), 1–6.
- **Nielsen (2004).** The live NN/g page dates the article 18 July 2004; the original Alertbox URL is dated 20040719.

## Verification notes

- **Method.** Web searches (UX/HCI, classification, psychology methods, sensory science, anthropology), followed by Crossref lookups for every DOI and, where available, the publisher's page, abstract or full text. Searched December 2026.
- **Verified via Crossref** (authors, title, venue, volume, pages): all entries with a DOI below.
- **Verified via the publisher's or author's page** (no DOI): Nielsen (2004), Spencer & Warfel (2004), Sauro (2012), Tankala & Sherwin (2024), Optimal Workshop, the UXPA Body of Knowledge, and the CHIGreece 2025 abstract page.
- **Tullis & Wood (2004).** No copy is publicly available. The venue (UPA 2004, Minneapolis) is confirmed by Thomas & Johnson (2013) and Tankala & Sherwin (2024); the data and results are described by Nielsen (2004).
- **Not re-checked against full text:**
  - the specific N recommendations attributed to Courage & Baxter (2005), Baxter et al. (2015) and Spencer (2009) in `references.md`;
  - the Lantz et al. (2019) methods beyond the abstract;
  - the Blancher et al. (2012) findings beyond the title.
- **Searched for and not found:** any card-sort study that uses a generative model, power analysis or Bayesian design analysis to choose N.

## References

Baxter, K., Courage, C., & Caine, K. (2015). Card sorting. In *Understanding your users* (2nd ed., pp. 302–337). Morgan Kaufmann. https://doi.org/10.1016/B978-0-12-800232-2.00011-0

Blanchard, S. J., Aloise, D., & DeSarbo, W. S. (2017). Extracting summary piles from sorting task data. *Journal of Marketing Research, 54*(3), 398–414. https://doi.org/10.1509/jmr.15.0388

Blanchard, S. J., & Banerji, I. (2016). Evidence-based recommendations for designing free-sorting experiments. *Behavior Research Methods, 48*(4), 1318–1336. https://doi.org/10.3758/s13428-015-0644-6

Blancher, G., Clavier, B., Egoroff, C., Duineveld, K., & Parcon, J. (2012). A method to investigate the stability of a sorting map. *Food Quality and Preference, 23*(1), 36–43. https://doi.org/10.1016/j.foodqual.2011.06.010

Burton, M. L. (1975). Dissimilarity measures for unconstrained sorting data. *Multivariate Behavioral Research, 10*(4), 409–423. https://doi.org/10.1207/s15327906mbr1004_2

Courage, C., & Baxter, K. (2005). Card sorting. In *Understanding your users* (pp. 414–456). Morgan Kaufmann. https://doi.org/10.1016/B978-155860935-8/50040-3

Coxon, A. P. M. (1999). *Sorting data: Collection and analysis*. SAGE. https://doi.org/10.4135/9781412985871

Dacleu Ndengue, J., Juganaru-Mathieu, M., & Faucheu, J. (2016). Computing ideal number of test subjects: Sensorial map parametrization. In *Proceedings of the 8th International Joint Conference on Knowledge Discovery, Knowledge Engineering and Knowledge Management (KDIR)* (pp. 437–442). SciTePress. https://doi.org/10.5220/0006086404370442

Dougalis, T., & Katsanos, C. (2025). How many participants do you need for closed card sorting? A case study of an e-commerce website. In *Proceedings of the 3rd International Conference of the ACM Greek SIGCHI Chapter* (pp. 227–232). ACM. https://doi.org/10.1145/3749012.3749050

Dougalis, T., & Katsanos, C. (2026). Determining the optimal sample size for closed card sorting: A cost-benefit analysis of a travel and tourism case study. In F. F.-H. Nah & K. L. Siau (Eds.), *HCI in Business, Government and Organizations (HCII 2026)*, LNCS 16730 (pp. 294–306). Springer. https://doi.org/10.1007/978-3-032-30047-8_19

Harloff, J., Stringer, A., & Perry, J. (2013). Sample size requirements for stable clustering of free partition sorting data. *Bulletin of Sociological Methodology, 117*(1), 93–105. https://doi.org/10.1177/0759106312465553

Hudson, W. (2014). Card sorting. In M. Soegaard & R. F. Dam (Eds.), *The encyclopedia of human-computer interaction* (2nd ed.). Interaction Design Foundation. https://www.interaction-design.org/literature/book/the-encyclopedia-of-human-computer-interaction-2nd-ed/card-sorting

Katsanos, C., Tselios, N., Avouris, N., Demetriadis, S., Stamelos, I., & Angelis, L. (2019). Cross-study reliability of the open card sorting method. In *Extended Abstracts of the 2019 CHI Conference on Human Factors in Computing Systems* (pp. 1–6). ACM. https://doi.org/10.1145/3290607.3312999

Kuric, E., Demcak, P., & Krajcovic, M. (2025). *Card sorting simulator: Augmenting design of logical information architectures with large language models* [Preprint]. arXiv. https://arxiv.org/abs/2505.09478

Kuric, E., Demcak, P., & Krajcovic, M. (2026). Card sorting with fewer cards and the same mental models? A reexamination of an established practice. *International Journal of Human–Computer Interaction, 42*(16), 13422–13446. https://doi.org/10.1080/10447318.2025.2603633

Lantz, E., Keeley, J. W., Roberts, M. C., Medina-Mora, M. E., Sharan, P., & Reed, G. M. (2019). Card sorting data collection methodology: How many participants is most efficient? *Journal of Classification, 36*(3), 649–658. https://doi.org/10.1007/s00357-018-9292-8

Nielsen, J. (2004, July 18). *Card sorting: How many users to test*. Nielsen Norman Group. https://www.nngroup.com/articles/card-sorting-how-many-users-to-test/

Optimal Workshop. (n.d.). *How many participants you need for reliable results*. https://support.optimalworkshop.com/en/articles/9679633-how-many-participants-you-need-for-reliable-results

Pechlevanoudis, C., Zilidis, G., & Katsanos, C. (2023). How many participants do you need for an open card sort? A case study of e-commerce websites. In *Human-Computer Interaction – INTERACT 2023*, LNCS (pp. 80–89). Springer. https://doi.org/10.1007/978-3-031-42293-5_7

Righi, C., James, J., Beasley, M., Day, D. L., Fox, J. E., Gieber, J., Howe, C., & Ruby, L. (2013). Card sort analysis best practices. *Journal of Usability Studies, 8*(3), 69–89. https://uxpajournal.org/wp-content/uploads/sites/7/pdf/JUS_Righi_May_2013.pdf

Romney, A. K., Weller, S. C., & Batchelder, W. H. (1986). Culture as consensus: A theory of culture and informant accuracy. *American Anthropologist, 88*(2), 313–338. https://doi.org/10.1525/aa.1986.88.2.02a00020

Rosenberg, S., & Kim, M. P. (1975). The method of sorting as a data-gathering procedure in multivariate research. *Multivariate Behavioral Research, 10*(4), 489–502. https://doi.org/10.1207/s15327906mbr1004_7

Sauro, J. (2012, April 3). *10 things to know about card sorting*. MeasuringU. https://measuringu.com/card-sorting/

Schmettow, M. (2012). Sample size in usability studies. *Communications of the ACM, 55*(4), 64–70. https://doi.org/10.1145/2133806.2133824

Spencer, D. (2009). *Card sorting: Designing usable categories*. Rosenfeld Media.

Spencer, D., & Warfel, T. (2004, April 7). Card sorting: A definitive guide. *Boxes and Arrows*. https://boxesandarrows.com/card-sorting-a-definitive-guide/

Tankala, S., & Sherwin, K. (2024, February 2). *Card sorting: Uncover users' mental models*. Nielsen Norman Group. https://www.nngroup.com/articles/card-sorting-definition/

Thomas, R. L., & Johnson, I. (2013). Merging methodologies: Combining individual and group card sorting. In *Design, User Experience, and Usability*, LNCS (pp. 417–426). Springer. https://doi.org/10.1007/978-3-642-39229-0_45

Tullis, T., & Wood, L. (2004). *How many users are enough for a card-sorting study?* Presentation at the Usability Professionals' Association 2004 Conference, Minneapolis, MN. [Not publicly available; not peer-reviewed.]

Tullis, T., & Wood, L. (2005). *How can you do a card-sorting study with lots of cards?* Poster at the Usability Professionals' Association 2005 Conference, Montreal, Canada. [Cited via Kuric et al., 2026.]

UXPA. (n.d.). Card sorting. In *Usability Body of Knowledge*. https://www.usabilitybok.org/print/card-sorting

Valentin, D., Chollet, S., Lelièvre, M., & Abdi, H. (2012). Quick and dirty but still pretty good: A review of new descriptive methods in food science. *International Journal of Food Science & Technology, 47*(8), 1563–1578. https://doi.org/10.1111/j.1365-2621.2012.03022.x

Vidal, L., Cadena, R. S., Antúnez, L., Giménez, A., Varela, P., & Ares, G. (2014). Stability of sample configurations from projective mapping: How many consumers are necessary? *Food Quality and Preference, 34*, 79–87. https://doi.org/10.1016/j.foodqual.2013.12.006

Weller, S. C. (2007). Cultural consensus theory: Applications and frequently asked questions. *Field Methods, 19*(4), 339–368. https://doi.org/10.1177/1525822X07303502

Wood, J. R., & Wood, L. E. (2008). Card sorting: Current practices and beyond. *Journal of Usability Studies, 4*(1), 1–6.
