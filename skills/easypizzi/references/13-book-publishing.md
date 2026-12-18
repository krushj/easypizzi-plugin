# Book gate, Book Spec and optional publishing formats

Applies to every book request: "write a book", "start a novel", "write chapter 3", anything that makes book text. The default workflow is platform-neutral: create and approve a clean manuscript first. Kindle, KDP, paperback, EPUB, hardcover or another platform is addressed only when the user explicitly requests that target.

## Rule 1 - ask what kind of book first; never start drafting on a bare request
"Write a book" means start the Book Gate. The FIRST question, every time, is: **what kind of book do you want to write?** (fiction or nonfiction; genre or subject; adult, YA or children's; text-only or with images; standalone or series; target reader.) Offer examples as options, but never assume. Do not write chapters, an outline or a long premise until the Book Spec and Book Pattern are confirmed. If the user says "just start", still ask the kind of book and confirm the minimum (length, POV/voice, language, images yes/no and intended audience). Ask about a publishing platform or edition only if the user has requested one; otherwise leave it open. Write the first chapter only, and stop for feedback.

## Rule 2 - research platform rules only when the user requests a platform
Publishing rules change. Never rely on platform requirements from memory. Do not search KDP, Kindle, EPUB, paperback or another platform's rules for an ordinary book-writing request. When the user explicitly asks for a platform-specific version, search that platform's official documentation at that point, record the date and URLs in the Book Spec, and mark any unavailable or unverified figures clearly. Platform-specific research must not silently change the manuscript unless the user approves the change.

## Two phases (the manuscript is Markdown first)
**Phase 1 - write and approve in Markdown.** All drafting, feedback and revision happens in plain `.md` files until the user explicitly approves the whole manuscript. Do not build platform-specific files in this phase. Markdown is the single source of truth.
**Phase 2 - build requested formats.** Only after the user says the manuscript is approved, and only if the user has named a target platform or format, research its current official requirements and produce the requested files from the approved Markdown. If the user wants changes after Phase 2 starts, change the Markdown first, then rebuild; never edit output files by hand as the master.

Files (keep inside the book's topic/project folder): `book-spec.md`, `book-pattern.md`, `image-log.md` (if images), `story-bible.md` or `book-state.md`, and `manuscript/` with one file per chapter (`00-front-matter.md`, `01-<chapter-slug>.md`, ..., `99-back-matter.md`) plus `manuscript/images/`. Put platform-specific deliverables in `exports/` only after approval.

Markdown conventions: YAML metadata at the top of the front matter (title, subtitle, author, language, series); `#` chapter heading, `##` and `###` for sections; scene break as a line with `* * *`; no manual page numbers, no blank-line or tab layout, no page breaks (print layout belongs to Phase 2); images as `![alt text](images/fig-03.png "Caption")`; footnotes with `[^1]`; unresolved items as `[TODO: ...]`; creator slots as `[YOU: ...]`.

## The Book Gate (the creator stays in the loop at every stage)
At each gate: show a short result, list the exact decisions needed, offer a default for each, then STOP and wait for approval. Never advance on silence. The user may say "skip this gate"; record the skip.

**Phase 1**
- **G0 Intake** - ask the kind of book first (Rule 1), then the Book Spec (checklist below), the Book Pattern (page and title pattern, below) and the image question (below). Output: `book-spec.md` and `book-pattern.md`, confirmed.
- **G1 Research and Category Standards** - market and category research, the Category Standards Brief (below), subject research for nonfiction (claim log, `03`). Add a live platform-rules check only when the user has requested a target platform or edition. Present findings and risks; the user confirms the standards and direction.
- **G2 Concept** - 2-3 distinct premises or propositions with trade-offs; the user picks or redirects.
- **G3 Structure** - outline, chapter list with titles in the confirmed title pattern and target word counts; for fiction also the Story Bible. Approve before any chapter.
- **G4 Chapter brief** - per chapter: purpose, key beats/claims, sources, length, image slots. Approve first.
- **G5 Chapter draft (Markdown)** - write one chapter, hand it over with 2-3 questions (voice, pace, anything to change; co-writing per `14`). Revise until approved. Update the Story Bible or Book State. Then back to G4 for the next chapter.
- **G6 Revision (Markdown)** - structural, then scene/section, then line edit (`12`, `14`). Continuity and fact pass.
- **G7 Manuscript approval** - give a complete-manuscript status (word count, chapters, open `[TODO]`/`[YOU]` items, image slots filled, disclosure decision). Ask: "Approve the manuscript and move to Phase 2?" Phase 2 starts only on an explicit yes.

**Phase 2**
- **G8 Build the requested format** - only for the platform or edition the user named, from the approved Markdown and the confirmed requirements. Use real tools to build if the environment has them; say plainly if it does not and give the user exact steps. Run the requested format checklist.
- **G9 Proof and handover** - hand over the requested files and the relevant platform's preview/proof checklist. Do not mention Kindle Previewer, KDP print previewer or another platform-specific tool unless that platform was requested. State which tools you cannot run.

## Book Pattern (ask, then confirm in `book-pattern.md`)
Offer the category's usual pattern from the Category Standards Brief as the default, with alternatives. Confirm each item:
**Titles**
- Book title, subtitle, series name and numbering.
- Chapter title pattern: "Chapter 1: Title", number only, title only, number plus epigraph, or parts containing chapters. Same pattern everywhere.
- Heading levels allowed (chapter, section, subsection), capitalization style, and whether sections are numbered (for example 2.1).
- Table of contents: chapters only or with sections.
**Pages (print)**
- Where a chapter starts (new page; right-hand page or any page), opening treatment (drop cap, ornament, small caps first line), first paragraph indent rule.
- Paragraph style (first-line indent or spaced), scene-break mark, running heads (book title / chapter title / author), page-number position, front matter numbering (roman) vs body (arabic), blank pages, widow/orphan rules.
- Nonfiction elements: summaries, key takeaways, exercises, callout boxes, sidebars, pull quotes, footnotes vs endnotes, glossary, index, resources.
- Rough page planning: estimate pages from word count, trim size and font (state it is an estimate); set the gutter for the final page count.
**Digital/reflowable format (only if requested)**
- No fixed pages: chapter breaks from headings, linked TOC, simple styled callouts, no page-number references, reader controls font and size. Confirm the target platform's current rules before building.
**Alignment and typography:** from the Book Spec and the requested output format, if any.

## Images between the text
Always ask: "Will the book include images between the text?" If no, record it. If yes, ask and confirm before outlining, because it changes the pattern, page count, cost and file type:
1. **Kind:** photos, diagrams/charts, illustrations, maps, icons, children's picture-book art.
2. **How many and where:** per chapter or section, inline in the text, own page, full-page; see Book Pattern items below.
3. **Colour or black-and-white** interior when a print platform is selected; verify that platform's current pricing and page limits.
4. **Source and rights:** the user's own, commissioned, licensed stock, public domain, or AI-generated. Record licence and credit for each in `image-log.md`. Check the named platform's current disclosure requirements when a platform is requested.
5. **Specs:** verify resolution, margins, bleed, file size and inline/floating behavior against the requested platform; do not assume Kindle or print rules for a platform-neutral manuscript.
6. **Layout type:** decide reflowable versus fixed layout only when a digital platform is selected. Heavily illustrated books may need a fixed-layout workflow; verify the named platform's current rules and explain the trade-offs.

If yes, add an **Image Pattern** to `book-pattern.md`: placement rule (after the paragraph that refers to it, or own page), width (full text width or a fraction), caption position and style, numbering ("Figure 2.1" or none), accessible alt text for every image, a list of figures or not, and how images behave in each requested output.
In Phase 1 Markdown, mark each image slot with `![PLACEHOLDER fig-03: description of what goes here](images/TODO-fig-03.png "Caption text")` and list all slots in `image-log.md` with status (needed / supplied / licensed). Do not claim an image exists that the user has not supplied. Writing captions and alt text is part of the manuscript; producing or sourcing the image files is the user's job unless they ask for prompts or briefs.

## Category Standards Brief (how books in this category are normally written)
Every book is written to the conventions of its category, not generic "book" rules. At G1, research the chosen category/genre and produce a short brief. Base it on real evidence, not memory: current bestsellers and well-reviewed comparable titles in the relevant market or category (look at their listings, sample pages, tables of contents, reviews and page counts when available), plus reputable craft/industry sources. Add platform-specific market research only when the user requests a platform. Name the comparable titles you actually examined (3-5 minimum) and say what you could not check.

The brief covers:
1. **Length:** typical word-count range, chapter count and chapter length, and the resulting page count at the Book Spec trim size.
2. **Structure:** standard shape for the category. Fiction: act/beat structure expected by readers of the genre, subplot and ending conventions (for example the promised ending in romance, fair-play clues in mystery, rules and costs of magic in fantasy). Nonfiction: standard architecture (problem, framework, case studies, exercises, summaries), how chapters open and close, whether it has parts, appendices, resources.
3. **Voice and craft norms:** usual POV and tense, reading level, tone, dialogue vs exposition balance, use of examples, stories and data.
4. **Reader expectations and tropes:** what readers of this category expect and what they punish; where fresh angles are welcome.
5. **Front and back matter:** what comparable titles include (title page, copyright, dedication, TOC, foreword, author note, about the author, also-by, newsletter or review call to action, notes/references, index, glossary).
6. **Packaging norms:** title and subtitle conventions, series naming, cover conventions, description structure and reader expectations. Add price band, trim size or edition mix only when a market or platform has been selected.
7. **Standards and legal basics:** citation style and fact-checking expectations for nonfiction; sensitivity, permissions and content-guideline limits for the category.
8. **Deviations:** list anywhere the user's idea breaks a convention and whether that is a strength or a risk.

Present the brief at G1. The user confirms the standards to follow and any deliberate deviations; record them in the Book Spec. Every later gate (outline, chapter briefs, drafts, revision) is checked against this brief, and the final review reports compliance and deviations.

Starting hypotheses only, to verify against the comparable titles (do not state them as facts): commercial genre fiction often sits roughly 70,000-100,000 words (romance and cozy mystery often shorter, epic fantasy longer); most practical nonfiction roughly 40,000-70,000 words. Treat these as prompts for the research, not rules.

## Book Spec checklist (confirm with the user; keep in `book-spec.md` beside the manuscript)
1. **Kind of book and intended use:** (first question) kind/genre/reader, purpose, audience and language. Record a platform or edition only when the user requests one.
2. **Target format, if any:** Kindle, EPUB, paperback, hardcover, audiobook or another target; platform-specific research is conditional, not assumed.
3. **Print interior, if requested:** black-and-white or colour; white or cream paper; estimated page count (set margins for the FINAL count).
4. **Bleed:** only if images/colour run to the page edge.
5. **Text alignment and typography:** print body justified or left-aligned; hyphenation; first-line indent vs spaced paragraphs; font family and size; line spacing; chapter opening style; scene-break mark. Ask, give a recommendation per edition.
6. **Digital layout, if requested:** reflowable or fixed layout according to the named platform's current rules; otherwise leave open.
7. **Length:** target word count, chapter count and chapter length.
8. **Voice and structure:** POV, tense, language and spelling (US/UK/other), series or standalone.
9. **Front and back matter:** title page, copyright page, dedication, TOC, author note, about the author, also-by, reader call to action.
10. **Identifiers and listing, if publication is requested:** ISBN plan, categories, keywords, series info, pricing and royalty choices for the named platform.
11. **Authorship split and disclosure** (see below and `14-human-writing.md`): how much the user writes themselves (A write / B rewrite drafts / C light edit), who writes the final text, and any disclosure requirements of the named platform.
12. **Cover:** who makes it, and whether any AI-generated image is used.
13. **Category standards:** the confirmed Category Standards Brief (length, structure, voice, front/back matter, deviations).

## Platform-specific reference (use only after an explicit platform request; re-verify)
Sources: KDP Paperback Submission Guidelines (official) and third-party 2026 summaries; the KDP Kindle Publishing Guidelines PDF is revised several times a year.

**Paperback**
- Bleed 0.125 in on all sides if used; cover content you want to keep at least 0.25 in from the cover edge.
- Inside (gutter) margin minimums by page count: 24-150 pages 0.375 in; 151-300 pages 0.5 in; 301-500 pages 0.625 in; 501-700 pages 0.75 in; 701-828 pages 0.875 in.
- Outside, top, bottom: at least 0.25 in without bleed, 0.375 in with bleed.
- Commonly used trim sizes: 5 x 8, 5.25 x 8, 5.5 x 8.5, 6 x 9 (also larger sizes). Page-count limits differ by paper (third-party summaries: white 24-828, cream 24-776). Confirm the current list and limits.
- Interior upload: PDF, fonts embedded, images about 300 dpi; mirror margins (inside larger than outside).
- Cover is a full wrap with spine; spine width depends on page count and paper; use KDP's cover calculator.

**Kindle eBook**
- Upload formats reported by current guides: DOCX, EPUB, KPF (from Kindle Create); MOBI is no longer accepted for new reflowable books. Confirm.
- Text books use reflowable layout. Every eBook needs a logical, linked table of contents; use real Heading 1 styles for chapters, not bold text.
- Guidelines call for default body text so readers control font and size: do not force fixed font sizes, forced justification or fixed margins on body text; use relative units; paragraph indent no more than 4em.
- No headers, footers, page numbers, text boxes, floating images or multi-column layout in a reflowable file; images inline.
- Test in Kindle Previewer before upload.

## Platform-specific alignment guidance (recommendation; use only after an explicit request)
- **Paperback:** body text is usually justified with hyphenation on, first-line indents, no blank line between paragraphs (fiction); nonfiction often left-aligned or justified with spaced paragraphs. Mirror margins. Running heads and page numbers outside front matter.
- **Kindle:** leave body alignment to the reader's default; left-aligned source is safest; avoid justification overrides and manual spacing. Headings and chapter breaks from styles.

## One master manuscript, requested outputs
Write one clean master with semantic styles (title, Heading 1 chapter, Heading 2 section, body, block quote, scene break). Never use spaces, tabs or blank lines for layout. From it produce only the output formats the user requests. List what differs between the master and each output: page numbers, headers, TOC links, hyperlinks, images, front/back matter, "see page X" references (avoid them).

## Platform disclosure (be honest with the user)
For a KDP-specific request, current guides summarising KDP's content guidelines say: AI-generated text, images (including cover and interior art) and translations must be disclosed in the KDP publishing flow; AI-assisted work (brainstorming, outlining, grammar checks, editing the author's own writing) does not. Text that an AI generated and the author then edited still counts as AI-generated in those summaries. Verify the exact wording on the official KDP content-guidelines page before using it. For any other platform, check that platform's official policy instead.
- If the user requests KDP or another platform with an AI-content disclosure question, verify the current official wording and tell the user once, plainly, how generated text or images may need to be disclosed. The user must answer accurately.
- Never help hide, evade or misstate AI use, and never promise that text is undetectable or will be approved.
- If the user writes the words and uses Claude for outlines, feedback and edits, say that is on the assisted side, but the user decides and is responsible.
- Remind the user they are responsible for rights, accuracy and the named platform's content guidelines.

## Format checklist (Phase 2, G8-G9)
Use the checklist for the explicitly requested output only: Book Spec and final page/format requirements, styles and headings, images, front/back matter, metadata, cover requirements, accessibility, validation and preview/proof steps. Verify platform-specific requirements live before building. Name the relevant previewer or validation tool only for the requested platform, and state plainly which tools you cannot run.
