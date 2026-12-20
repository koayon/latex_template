# On Reviewing Prose

**Giving and Getting Useful Feedback on Empirical Papers**

When I talk to researchers who have worked in a lot of different
research labs, I often ask them what the biggest differences between the
labs are. The most common reply is that at **top labs, each paper is
presented to, discussed with and reviewed by labmates often during the
research process**. Whereas, at less successful labs, labmates only see
a paper once it's on arxiv. This answer surprised me because this
problem[^1] has **a very simple fix**: if we want to be in a
high-performing research environment, a useful step is to discuss each
other's work and suggest improvements[^2].

Like almost all other areas of human endeavor, one of the best ways to
improve is via deliberate practice, and one of the cornerstones of
[deliberate practice is fast and reliable
feedback](https://fs.blog/deliberate-practice-guide/#:~:text=Deliberate%20practice%20involves%20constant%20feedback%20and%20measurement&text=Practicing%20something%20without%20knowing%20whether,weak%20areas%20of%20a%20skill).
**Thoughtful feedback is a superpower for doing better work**: for
getting ideas, for code reviews and for paper feedback. The higher
quality feedback that you can get from your colleagues, the better
quality your papers will turn out. Similarly, being a person who gives
great feedback can dramatically improve your colleagues' papers and give
you lots of future opportunities with them.

This doc comes in two halves:

-   The first half covers how to elicit feedback from others on your
    papers to improve your own papers.

-   The second half covers how to give useful feedback to others to
    improve their papers[^3]. We'll distinguish between ***structural
    reviews*** that can come earlier in the writing process and
    ***polishing reviews*** for refining a paper that is almost ready
    for publication.

Overall, the aim is to help drive towards a culture of teams [regularly
sharing
feedback](https://lookingglassworld.substack.com/p/collaborating-and-knowing)
and mutually improving their research outputs[^4]. Both halves of the
doc fit together: when you're eliciting feedback, preparing your draft
so that the reader can easily follow the guidance of the second half
will improve the quality of the feedback that you receive.

I like to think of my papers as products - so like startups will
[beta-test](https://www.amazon.co.uk/Continuous-Discovery-Habits-Discover-Products/dp/1736633309)
with users before launch, I ask "**beta-readers**" to look at my writing
before publication. This doc follows lessons from combining research and
software experience for how to get and leverage useful feedback[^5].

# Writers Seeking Reviews

## Before You Ask For Reviews

You should treat other people's time as very valuable; you can only get
your beta-readers' first reactions once[^6]. So you want to make sure
that you've self-reviewed to cover the basics before you share the paper
with others. In your self-review try to make sure you've answered the
following questions:

-   Is the core thesis **clear**?

    -   Will every reader come away with the core idea[^7]?

-   Is the argument for the thesis **sound**?

    -   Are all the claims well supported?

-   Is the argument as **easy to grok** as possible for the readers?

    -   This includes structure and figures as the low hanging fruit[^8]

As much as possible, use the reviewing guidance
[below](#reviewing-papers) for your self-review so that
the advice from your reviewers can be differentiated from what you
already knew that you should be fixing. I'd also recommend using
software and AI tools[^9] to help you with editing[^10] where useful.

## Preparing for Reviews

As with [writing](writing_slow_process.md), seeking reviews
early is underrated. When you're in the early stages of a project,
consider asking for a review of the outline and the core claims of the
paper from collaborators, your senior author or other trusted
colleagues. Sharing core charts and figures with people early can also
be useful in seeing how excited[^11] other researchers feel about the
contributions of the paper.

When you have a complete draft and you want to share that for feedback,
take some time to think about what information you could provide to a
beta-reader who doesn't have the context. You want to guide beta-readers
towards giving the most valuable feedback[^12] possible. The helper
[here](../helpers/pre_writing.md)
could be valuable to share with your beta-reader and you can also share
with them:

-   Are you looking for a structural review or a polished review? (see
    [below](#structural-reviews))

-   When would feedback be most useful?

-   Are there any sections that you particularly want feedback on?

    -   These could be sections that are critical/cruxy or sections that
        you're not as happy with yet.

    -   What concerns do you have about the paper that you were hoping
        that they could give pointers on?

-   Is there any expertise that you were hoping that this person would
    bring to the review?

    -   E.g. Does it interact with one of their personal research
        interests?

I would recommend against giving much more context than this. I would
also recommend asking a few people to come into the paper cold because
this is the most realistic setting[^13] to your actual readers.

# Reviewing Papers

We now move to advice on how to be a great reviewer[^14] to help your
colleagues' papers reach their potential. Note that you can also use
this advice when you're self-reviewing[^15] your own papers to improve
them before you share with beta-readers.

**Focus on thesis, structure and contributions first and the details
afterwards**. If you're suggesting a larger change to the paper
structure then comments on the details might be irrelevant[^16]!
Similarly if you think an argument is fallacious then typos are less
important for now. Relatedly, it's very difficult to evaluate the
soundness of the argument if you're not yet clear what thesis statement
is being argued for[^17]!

## Reviewing Pyramid

![Reviewing pyramid](../assets/reviewing_pyramid.png)

I recommend reviewers focus on each layer of the pyramid in ascending
order e.g. focusing on the thesis statement and contributions before you
move to addressing beauty.

Starting at the bottom of the pyramid saves both you and the author's
time by avoiding work that might later be wasted and focusing on the
most high leverage points at each stage. Once the bottom issues have
been worked out, you can start moving further up the pyramid to get the
paper from okay to great! 📈

I think of there being two types of reviews depending on how mature the
paper draft is. **Structural Reviews** focus on the bottom of the
reviewing pyramid, **polishing reviews** can move towards the top. You
should only do Polishing Reviews once you're confident in the structure
and you've had positive Structural Reviews. Polishing a paper before
fixing the structure is like painting a house built on sand.

## Structural Reviews

The first reviews that you get in the paper writing process should be
mainly about **structure.** Here we want to address high-leverage
issues, the flow of the ideas, any obvious gaps in the structure and any
mistakes in (or objections to) the argument.

For *Structural Reviews*, prioritise candid, high-leverage, inspiring
feedback. The most important thing for the authors to know is if there's
a structural error in their reasoning or a problem with the flow of the
paper that makes it harder to see the key ideas/contributions. If there
are points you get lost or confused or where you think they need
additional arguments/experiments for some claims, you should raise that.

We're going to zoom in on two components of the structural review: the
*contributions* and *story* as seen through the abstract, title and
figures; and evaluating empirical claims for *soundness*. (The other
layer of the pyramid is "Clear Structure" which is covered
[here](https://github.com/koayon/latex_template)).

### Abstracts, Titles and Figures

[Most of your readers will only read the title/abstract/main
figure](parts_of_paper.md)
of your paper before moving on; and the readers who are considering
reading the whole paper will often use the title and abstract as a
filter to decide how much they want to read. Hence these sections are
especially high leverage and improvements to them will pay more
dividends than edits to the rest of the paper. See more on abstracts
[here](abstract.md).
As a reviewer, confirm that both the abstract and introduction tell the
story of:

-   *Context* - situating us

-   *Problem* - what is being solved and why it matters

-   *Solution* - key idea that solves the problem

-   *Evidence* - concrete results that demonstrate that the solution
    actually solves the problem

-   *Implications* - what solving this problem means for other
    researchers, especially those outside your specific sub-field.

These are the sections where your core claims should be clearly
introduced and the evidence for them outlined.

### Evaluating Empirical Claims

When reviewing, one of the most high-leverage things that you can do is
to point out if each claim is appropriately supported by evidence (i.e.
**soundness** in the reviewing pyramid). Every claim made in a paper
must have support of one of three types:

1.  **Empirical support** - experimental data provided or some data
    analysis completed and returned in a chart or table

2.  **Theoretical support** - a proof or logical argument for the claim,
    typically given as a mathematical proof or deductive logical
    syllogism

3.  **Literature support** - citing relevant and trustworthy literature
    that (in your opinion, correctly) details the claim that you're
    wanting to make AND the argument for it (whether the argument is
    empirical or theoretical)

When you are faced with an empirical claim[^18] you should ask yourself
two questions:

-   *First*, what ***kind*** of claim is being made?

    -   Frequency, Association or Causal?

-   *Second*, is that claim ***valid***?

    -   Does it have Construct, External, Statistical and Internal
        Validity as appropriate?

Sean Trott's advice for evaluating empirical claims[^19]
[here](https://seantrott.substack.com/p/evaluating-empirical-claims-practical)
is a great guide to answering these questions. He helpfully
distinguishes between the three main types of empirical claim and the
four validities that are relevant for evaluating them with worked
examples.

Different claims need different kinds of evidence. The three main kinds
of empirical claim are:

1.  **Frequency Claims** - a claim about the rate or degree of something

2.  **Association Claims** - a claim about the direction and strength of
    association between two or more variables

3.  **Causal Claims** - a claim that one or more variables is somehow
    causally responsible for changing some other variable

In MechInterp, we're most interested in establishing Causal Claims so
the types of validity that are particularly important are Construct
Validity and Internal Validity (again, check [Sean's
post](https://seantrott.substack.com/p/evaluating-empirical-claims-practical)
for a detailed description of what these mean and how to evaluate them).
Alongside this, we would also like to have External Validity - since
this is difficult in toy models where causal-mechanistic claims are
easiest to make precise, it's recommended to also have a generalised
version of the hypothesis that you test on frontier models that can be
paired with your toy model analysis.

## Polishing Reviews

For papers just about to be released the reviews are mainly about
**polish**. Hopefully the core argument is there and we need to optimise
clarity as well as defensibility against skeptical readers. We're moving
our way up to the top of the [reviewing
pyramid](#reviewing-pyramid) now.

For *Polishing Reviews*, prioritise candid, concrete, specific and
critical feedback. Ideally you've received a paper which is mostly good
and the author is asking you to help make it better. Read the paper
aloud and if there are any sentences which feel either wrong, confusing,
not well supported or read awkwardly identify these. Place additional
emphasis on the Title, Abstract, Visuals and Intro.

After looking at the big picture, other good things to check are:

-   **Clarity of writing** - mention where you had to read a
    sentence/section a few times to understand what was being said or if
    there was any ambiguity

-   **References** - papers/ideas they should be citing

-   **Notation** - simplifying and unifying notation across the paper
    and across your field often pays dividends in people understanding
    the work. If the notation feels complex it's usually a sign that
    the underlying ideas are confused.

-   **Use of colour** - figures, colour and boxes break up the text[^20]
    which makes it much easier for people to read.

## Three Types of Useful Feedback

There are really three types of useful feedback:

1.  **Deep suggestions** - suggestions that in order to resolve the
    author needs to do some more work.

    a.  Examples include "this argument has the objection X which you
        don't address" or "in order to be more convinced of this
        thesis I would like to see experiment/ablation Y" etc.

2.  **Writing suggestions** - feedback provides some purely writing
    improvement (rather than a deep suggestion that requires experiments
    or other thinking).

    a.  That might be suggesting a rephrasing, suggesting a citation,
        detailing exactly why the section felt confusing etc. Suggesting
        a reordering of the ideas either within a section or within a
        paragraph is also typically a high leverage suggestion here.

    b.  Clarifications are also useful here if there is something that
        isn't clear e.g. "by this sentence do you mean X or Y?"

    c.  A surprisingly useful question to ask people is "[What are you
        trying to say
        here?](https://thezvi.substack.com/i/178809890/just-say-the-thing)"
        Very often authors get in their heads about writing and simply
        nudging them to say what they actually mean is highly valuable.

3.  **Raw reaction feedback** - feedback that is purely descriptive of
    your emotions reading the doc.

    a.  E.g. "I found this section
        surprising/interesting/boring/confusing etc".

All three of these types of feedback are useful. *Deep suggestions* and
*Writing suggestions* are valuable because they directly allow the
writer to make the piece much better and to clarify their thinking.
These are highly **concrete**.

*Raw reaction feedback* is also incredibly useful. Sometimes a reader
will know there's an issue but not know exactly how to fix it at that
moment. If you notice an emotional reaction to a sentence but you can't
quite identify how to give a constructive suggestion, leaving a raw
reaction lets the writer know to focus in on that part and they can do
the cognitive work of solving the problem that you've identified. It's
better to be **candid** and give your reaction even if you don't yet
have a complete solution.

Similarly, if a paragraph is unclear at first and takes you a few
minutes to understand, we want to know your initial raw reaction (that
it was confusing) rather than your later reaction after understanding
it. In general, any sentence that you need to read twice can be flagged
to the authors as they are interested in maximising the clarity of their
paper for future readers (some of whom may bounce off rather than
re-reading if they don't understand a section).

# Meta 🪆

Ideally in reviewing papers we're helping the authors produce much
better work. A
[culture](https://lookingglassworld.substack.com/p/the-sceniography-an-underrated-book)
of feedback is the difference between great papers that have lots of
impact and mediocre ones. Every review you give or receive puts you one
step toward building that culture.

This doc is also amenable to review! If you have any feedback, please
open an issue or a pull request on the
[template repo](https://github.com/koayon/latex_template). Feel free
to follow the above review guidelines for giving me feedback on this! 😉

## Additional Resources

-   [How to review a paper - Nathan
    Lambert](https://natolambert.com/guides/how-to-review-a-paper)

-   [LaTeX Template for Empirical ML Papers - Kola
    Ayonrinde](https://github.com/koayon/latex_template)

-   [Brief Notes on Scientific
    Critique](https://www.cremieux.xyz/p/brief-notes-on-scientific-critique?utm_source=profile&utm_medium=reader2)

[^1]: To be transparent, I haven't
    fully established causality here yet but the mechanism for
    discussions helping is quite clear.

[^2]: Your friends and colleagues
    likely have really great ideas for your paper that they can cheaply
    give to you if you ask! Reviewing for each other is then one of the
    most positive-sum trades that you can make.

[^3]: Also note that much of the advice
    here can also be used when you're writing a paper. You are your own
    first reviewer after all!\
    In this way you could aim for a workflow of:\
    1. Write a section/paper\
    2. Self-review with the process as described here. And then edit
    accordingly\
    3. Ask others to review by eliciting feedback as described below.
    Then improve to address their feedback.

[^4]: Some related and complementary
    ideas appear in the PRs doc (below), much of the advice there
    applies equally to reviewing scientific prose.\
    <https://tinyurl.com/PRsAdvice>

[^5]: Why should you want to get
    feedback on your paper?\
    The aim of your external writing is generally to change others'
    beliefs and hence to change their actions. Whatever impact you have
    in mind, your theory of change goes through others reading what you
    write. However it's not always obvious from your own vantage point
    whether your ideas are clear to your target readers. It's similarly
    not obvious which parts will resonate with others and which parts
    readers might highlight as requiring additional evidence. Collecting
    feedback before publication helps you to fix these issues and hence
    scale the impact of your research.\
    This is like a startup getting feedback from customers to improve
    their product. The person who built the product isn't necessarily a
    representative member of the target market and they're more
    knowledgeable about the product than anyone else. So external
    feedback allows you to see what is clear to others.\
    Many times working on software products, I would put an app before
    users and find that they had absolutely no idea how to use it
    because the UX that was clear to the designers was very non-obvious
    to the customers.

[^6]: Incidentally, a reason why LLMs
    are good for reviewing papers is that (as long as you're not using
    the memory feature) you actually can get their "first reaction"
    multiple times! So I would recommend using this a lot when you've
    updated the paper!

[^7]: I sometimes explicitly ask people
    for their one-line understanding of the paper: this asks for a
    condensed summary of the key point of the paper to confirm if the
    emphasis of the paper matches the my intentions. If this doesn't
    match what I was trying to communicate then that's a signal to edit
    the paper to guide readers towards the most important takeaways.

[^8]: Focusing on formatting, style,
    clarity of exposition etc are also valuable but they don't
    necessarily need to be perfect before you get your first review

[^9]: I recommend splitting up your
    paper into sections and asking an LLM about each section, focusing
    on any problems that you normally see in your writing or something
    that you intuitively feel is off about the paper.\
    For structural issues, it's worth putting the whole pdf in and
    asking an LLM about it (they'll miss some things but they often
    catch super useful points of improvement).\
    I love Hemingway a non-AI tool that helps you understand how your
    sentence lengths vary - lots of long sentences in a row are
    generally a sign that you could massively simplify your writing.\
    Similarly spelling/grammar checking goes a long way to make the
    reading process smoother for readers and also to ensure that the
    comments that you get back are substantive rather than
    spelling/grammar mistakes that you could have fixed by yourself.\
    I'm always on the lookout for interesting ways to use LLMs so let
    me know if there's a workflow that you're getting a lot
    of value from!

[^10]: I would recommend against using
    AI for the first draft because Writing is Thinking (see below) and
    if you don't go through the process of writing then you'll likely
    leave a lot of value on the table.\
    But AI tools can really help a lot with editing!\
    <https://tinyurl.com/WritingFastAndSlow>

[^11]: If they don't seem as excited
    as you were expecting then it's worth digging into why not. Perhaps
    the result is less applicable, novel, surprising or impactful than
    you'd thought. In this case you can consider whether to pivot to
    another project that might be higher impact.

[^12]: In the ideal case, a beta-reader
    can identify the core points of constructive criticism that you
    would have otherwise gotten from peer reviewers at a
    conference/journal. Fixing these issues ahead of time will ensure
    that you have a much stronger paper!

[^13]: What you want to avoid is people
    finding your paper clear but only because of the whiteboard talk
    that you gave them before they started reading which most readers
    won't have! You'd rather find out what is unclear so that you can
    fix this for all readers in the text itself.

[^14]: If you're reviewing a paper that
    a colleague has sent you then, I'd probably recommend not using AI
    tools except for looking up references/examples or grammar etc. Most
    of the advantage in getting you to read it is hearing your personal
    genuine candid reactions. This is super valuable. (If the authors
    wanted an AI review, they would have just asked for that
    themselves!)\
    If you find yourself using an AI because you didn't understand a
    relevant concept then that's super useful feedback for the authors
    that they should be explaining the concept more clearly within the
    paper (at least insofar as you're part of the target audience).

[^15]: Additionally using the reviewing
    framework below to guide LLMs can enable you to get much better
    automated feedback as well

[^16]: The same applies for when
    you're writing papers too: Making the writing beautiful while the
    arguments aren't sound or the thesis isn't clear is premature
    because you'll probably have to re-write those sections anyway.

[^17]: Or worse still you might spend
    weeks refining the proof which argues for a conclusion that is not
    actually on the critical path for the paper

[^18]: If you see complicated
    statistics as a reviewer, this should normally be an amber flag -
    typically if experiments are set up correctly, ML authors should be
    able to use very basic statistics and large sample sizes to observe
    reasonable effect sizes without statistical gymnastics. The mean and
    error bars of the main metric are normally sufficient. I'd recommend
    asking the authors whether simpler statistics might suffice, if they
    are using the optimal metrics and if they expect there to be large
    impacts of the paper even if the effect sizes are small. You should
    also be extra careful on statistical validity in these cases.

[^19]: This is one of my all-time
    favourite posts that I refer to constantly!

[^20]: I recommend aiming for having at
    least one non-textual component for every two pages, ideally more
    where possible
