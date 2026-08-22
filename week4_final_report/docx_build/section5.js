const H = require("./build_doc.js");
const { Paragraph, heading1, heading2, body, bullet } = H;

const section5 = [
  heading1("6. Discussion"),

  heading2("6.1 Synthesizing the Four Phases"),
  body(
    "Read together rather than as separate deliverables, the four weeks of this project tell a single, mutually reinforcing story. Week 1's cleaning decisions were not neutral technical housekeeping — they shaped everything downstream. The choice to encode Cabin's missingness as a HasCabin indicator rather than discarding the column, for instance, turned out to matter: Week 2's charts showed HasCabin tracking survival almost as closely as Fare, and Week 3's logistic regression confirmed it as a statistically significant predictor (odds ratio 2.05, p = 0.032) in its own right. A cleaning decision made in Week 1 for data-completeness reasons ended up carrying real predictive signal three weeks later — a good illustration of why cleaning choices deserve the same scrutiny as modeling choices."
  ),
  body(
    "Similarly, Week 2's visual discovery that family size related to survival non-linearly (peaking at a family size of 4) was not something Week 3's linear-style hypothesis tests or the logistic regression's main-effects specification could fully capture on their own — it took the chart to surface the pattern, and it remains a candidate for a more sophisticated model term (e.g. a quadratic or categorical family-size feature) rather than the continuous linear term used here. This is a clear example of visualization and formal modeling complementing rather than substituting for each other."
  ),

  heading2("6.2 Statistical Significance vs. Practical Significance"),
  body(
    "A recurring theme across Week 3's hypothesis tests was the gap between statistical and practical significance. The Age-Fare correlation (r = 0.179) was statistically significant purely because of the large sample size (891 rows), even though the relationship itself is weak enough to have no real practical modeling consequence. Conversely, the Age-by-survival t-test was not statistically significant overall (p = 0.082), yet Age still earned a place in the final predictive model — because its effect concentrates in a specific sub-group (young children) rather than showing up as a uniform shift in the overall mean. This project's approach — treating statistical tests as one input alongside visual and predictive evidence, rather than as an automatic accept/reject gate — produced a more complete and more honest picture than any single method would have alone."
  ),

  heading2("6.3 Patterns Observed and Their Implications"),
  body(
    "While the Titanic dataset describes a specific historical event rather than an ongoing business process, the patterns it reveals map onto themes that generalize well beyond this one disaster, and are worth stating explicitly:"
  ),
  bullet("Access and outcome are strongly linked when resources are scarce. Passengers with greater purchasing power (1st class, higher fare, a recorded cabin) survived at far higher rates — a pattern that echoes in any domain where a limited resource (lifeboats, hospital beds, emergency response capacity) must be allocated under time pressure, and where existing structural advantage compounds during a crisis rather than being neutralized by it."),
  bullet("A stated protocol (\"women and children first\") is visible and quantifiable in outcome data, not just historical record. The magnitude of the sex-based survival gap (94% reduction in odds for men, holding other factors constant) shows how a social protocol translates into a measurable, statistically robust pattern — relevant to any organization auditing whether its stated policies actually show up in its outcome data."),
  bullet("Group size interacts with outcomes in non-obvious ways. The family-size \"sweet spot\" suggests that neither pure individualism nor large-group coordination were optimal in this crisis — a small, coordinated group did best. This has a loose but genuine analogy in operational contexts like emergency evacuation planning or incident response team sizing, where both under- and over-staffing a response unit can degrade outcomes."),
  bullet("Missing data can itself be a meaningful signal, not just a gap to fill. HasCabin's predictive power came directly from the pattern of who had a recorded cabin, not from any actual cabin value — a reminder that in real-world datasets (customer records, medical charts, incident logs), the presence or absence of a data point is sometimes as informative as the data point itself."),
];

module.exports = { section5 };
