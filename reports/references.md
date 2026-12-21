# References

## Empirical foundation

**Tullis, T., & Wood, L. (2004).** How many users are enough for a card-sorting study? Presentation at the Usability Professionals' Association 2004 Conference, Minneapolis, MN.
- No paper published; not publicly available; not peer-reviewed. (Venue confirmed by Thomas & Johnson, 2013, and Tankala & Sherwin, 2024.)
- The single empirical source behind the 15–30 recommendation. One dataset (168 Fidelity Investments employees sorting an internal IA taxonomy). Found r ≈ 0.90 at N=15, r ≈ 0.93 at N=20, r ≈ 0.95 at N=30.
- ~282 Google Scholar citations.
- https://www.researchgate.net/publication/254164354_How_Many_Users_Are_Enough_for_a_Card-Sorting_Study

---

## Practitioner propagation

**Nielsen, J. (2004, July 18).** Card sorting: How many users to test. *Nielsen Norman Group*.
- Reread Tullis & Wood's correlation curve and recommended 15 users (30 for large, well-funded projects). No new data collected. Caveats in the article: it rests on one study ("it's always better to have data from multiple companies"), and his team has had good results with as few as 12 users.
- The live NN/g page dates the article 18 July 2004; the original Alertbox URL is dated 20040719.
- https://www.nngroup.com/articles/card-sorting-how-many-users-to-test/

**Spencer, D., & Warfel, T. (2004, April 7).** Card sorting: A definitive guide. *Boxes and Arrows*.
- Recommends 7–10 participants for individual sorts, or 5 groups of 3 (15 people) for group sorts, from expert opinion alone; no empirical basis. Published around the same time as Tullis & Wood.
- ~327 Google Scholar citations — more cited than Tullis & Wood.
- https://boxesandarrows.com/card-sorting-a-definitive-guide/

**Tankala, S., & Sherwin, K. (2024, February 2; updated June 6, 2024).** Card sorting: Uncover users' mental models. *Nielsen Norman Group*.
- Recommends ≥15 participants for qualitative sorts and ≥30–50 for quantitative sorts. Cites Tullis & Wood (2004) and Lantz et al. (2019).
- https://www.nngroup.com/articles/card-sorting-definition/

---

## Textbooks

**Courage, C., & Baxter, K. (2005).** *Understanding Your Users: A Practical Guide to User Requirements Methods, Tools, and Techniques* (1st ed.). Morgan Kaufmann.
- Recommends 10–15 participants.

**Spencer, D. (2009).** *Card Sorting: Designing Usable Categories*. Rosenfeld Media.
- Dedicated book-length treatment; high practitioner credibility.
- https://rosenfeldmedia.com/books/card-sorting/

**Baxter, K., Courage, C., & Caine, K. (2015).** *Understanding Your Users: A Practical Guide to User Research Methods* (2nd ed.). Elsevier/Morgan Kaufmann.
- Recommends 10–15 participants; cites studies showing correlations stabilise at 20–30.
- https://www.oreilly.com/library/view/understanding-your-users/9780128002322/

**Hudson, W. (2014).** Card sorting. In M. Soegaard & R. F. Dam (Eds.), *The Encyclopedia of Human-Computer Interaction* (2nd ed.). Interaction Design Foundation.
- Recommends 15–30; explicitly cites Nielsen (2004) and Tullis & Wood (2004) as the basis.
- https://www.interaction-design.org/literature/book/the-encyclopedia-of-human-computer-interaction-2nd-ed/card-sorting

---

## Subsequent empirical work

**Wood, J. R., & Wood, L. E. (2008).** Card sorting: Current practices and beyond. *Journal of Usability Studies*, *4*(1), 1–6. (Journal since renamed *Journal of User Experience*.)
- Short invited editorial, not an empirical study. Bibliographic details verified; the quote and the 25–30 figure below could not be re-checked against the full text.
- Recommends 25–30 participants. Explicitly states that card sorting practice "has been driven mostly by opinion and anecdotal experience, with little influence from systematic research."
- https://uxpajournal.org/card-sorting-current-practices-and-beyond/

**Lantz, E., Keeley, J. W., Roberts, M. C., Medina-Mora, M. E., Sharan, P., & Reed, G. M. (2019).** Card sorting data collection methodology: How many participants is most efficient? *Journal of Classification*, *36*(3), 649–658.
- Finds 10–15 participants optimal. Peer-reviewed; based on two existing datasets. First published journal-level replication.
- https://doi.org/10.1007/s00357-018-9292-8

**Katsanos, C., Tselios, N., Avouris, N., Demetriadis, S., Stamelos, I., & Angelis, L. (2019).** Cross-study reliability of the open card sorting method. *Extended Abstracts of CHI 2019*.
- Six open card sorts (140 participants) across two domains (travel, e-shop). Cross-study Mantel r = .609–.894 (travel) and .751–.930 (e-shop); Spearman r was lower, .419–.851. The authors read this as support for cross-study reliability; the spread shows that replicability varies with domain.
- https://doi.org/10.1145/3290607.3312999

**Pechlevanoudis, C., Zilidis, G., & Katsanos, C. (2023).** How many participants do you need for an open card sort? A case study of e-commerce websites. In *Human-Computer Interaction – INTERACT 2023* (pp. 80–89). Springer.
- 203–210 participants sorting two real-world e-commerce sites. Recommends 15–20 participants. Re-runs the Tullis & Wood resampling approach on new open-sort datasets.
- https://doi.org/10.1007/978-3-031-42293-5_7
- Raw data repository: https://github.com/pexlechris/optimal_number_of_participants_in_a_cardsorting

**Dougalis, T., & Katsanos, C. (2025).** How many participants do you need for closed card sorting? A case study of an e-commerce website. In *Proceedings of the 3rd International Conference of the ACM Greek SIGCHI Chapter (CHIGreece 2025)* (pp. 227–232). ACM.
- 191 participants, 45 cards, 7 categories; closed card sorting specifically; 100 random subsamples at each n from 1 to 191. Finds 8–12 participants sufficient — roughly half the open-sort recommendation, attributed to reduced variability from predefined categories.
- Raw data repository (2 datasets: Skroutz e-commerce 191p/45 cards/7 cats; Tourismos travel 185p/38 cards/8 cats): https://github.com/theodougalis/Minimum-number-of-participants-for-collecting-reliable-data-from-closed-card-sorting-experiments
- Empirical PA from raw data: Skroutz median PA=0.655 (α median≈0.096 at C=7); Tourismos median PA=0.731 (α median≈0.057 at C=8). Both datasets span PA≈0.23–1.00, confirming substantial within-study heterogeneity in card agreement.
- https://doi.org/10.1145/3749012.3749050

**Dougalis, T., & Katsanos, C. (2026).** Determining the optimal sample size for closed card sorting: A cost-benefit analysis of a travel and tourism case study. In F. F.-H. Nah & K. L. Siau (Eds.), *HCI in Business, Government and Organizations (HCII 2026)*, LNCS 16730 (pp. 294–306). Springer.
- Travel dataset, 185 participants; 100 subsamples per n; Mantel test and element-centric clustering similarity. Recommends 8–12.
- https://doi.org/10.1007/978-3-032-30047-8_19

**Kuric, E., Demcak, P., & Krajcovic, M. (2026).** Card sorting with fewer cards and the same mental models? A reexamination of an established practice. *International Journal of Human–Computer Interaction*, *42*(16), 13422–13446.
- Recommends 25 (r ≥ .90) to 35 (r ≥ .95) participants for 60% card subsets; ~80–90 for strict agreement with full-set sorting; proposes N = 15 − 90 log(|S|/|C|).
- Critiques the evidentiary basis for card-count guidance: calls Tullis & Wood (2005), a UPA poster on sorting "lots of cards" (Montreal), "a sole poster presented at the Annual Meeting of the Usability Professionals Association", not publicly available and not peer reviewed. **Note:** this quote is about the 2005 card-count poster, not the 2004 sample-size presentation; do not cite it as a critique of Tullis & Wood (2004).
- https://doi.org/10.1080/10447318.2025.2603633
- Preprint: https://arxiv.org/abs/2509.03232

---

## Simulation methods

**Morris, T. P., White, I. R., & Crowther, M. J. (2019).** Using simulation studies to evaluate statistical methods. *Statistics in Medicine*, *38*(11), 2074–2102.
- https://doi.org/10.1002/sim.8086

**Siepe, B. S., Bartoš, F., Morris, T. P., Boulesteix, A.-L., Heck, D. W., & Pawel, S. (2024).** Simulation studies for methodological research in psychology: A standardized template for planning, preregistration, and reporting. *Psychological Methods*.
- https://doi.org/10.1037/met0000695

---

## Vendor documentation

**Optimal Workshop.** How many participants you need for reliable results.
- Recommends 30–50 participants based on internal observation; no external citations.
- https://support.optimalworkshop.com/en/articles/9679633-how-many-participants-you-need-for-reliable-results

**Optimal Workshop.** How to interpret your card sort results, Part 2: Closed card sorts and next steps.
- Reports per-card placement counts used here to estimate empirical PA values and calibrate the Dirichlet α parameter.
- https://www.optimalworkshop.com/blog/how-to-interpret-your-card-sort-results-part-2-closed-card-sorts-and-next-steps
