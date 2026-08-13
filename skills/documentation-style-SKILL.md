# Documentation & Writing Style (Fatima's Edition)

**Purpose:** Enforce consistent, professional, human-sounding prose across all written deliverables: technical docs, reports, README files, email copy, and project specifications. This style prioritizes clarity, warmth, and accessibility over corporate formality or academic jargon.

---

## Core Principles

### 1. Human-Sounding Prose, Not Robotic Templates
- **Write like you're talking to a real person.** Use active voice, conversational transitions, and genuine examples instead of buzzwords and corporate-speak.
- **Avoid robot templates:** No "In this section, we will explore...", "The following outlines...", or "As previously mentioned..." Use natural connectors instead.
- **Robotic ❌:** In this document, we shall outline the architectural components that constitute the foundational infrastructure of the system. The subsequent sections will provide comprehensive details regarding the aforementioned components.
- **Human ✅:** Here's how the system is built. Each section covers one piece. Start with whatever matters most to you.

### 2. Navy Blue Color Scheme (for any UI/styled deliverable)
- **Default color:** Navy blue (`#001F3F`, `#003366`, or `#0033CC` depending on contrast needs).
- **Use navy for:** Links and call-to-action buttons. Headers and section titles. Highlights and accents.
- **Pair with:** Light grays (#F5F5F5, #FAFAFA), white backgrounds, and dark text (#333333 or #1C1C1C) for readability.
- **Avoid:** Bright primary blues, greens, reds, or corporate gradient patterns.
- **Example:** A README header in navy, links in navy, call-to-action button in navy with white text.

### 3. No Dashes in Prose Text
- **Replace em-dashes and en-dashes with alternatives:**
  - Instead of `This is important — pay attention`, write: `This is important. Pay attention.` or `This is important, so pay attention.`
  - Instead of `We built three things — models, APIs, and docs`, write: `We built three things: models, APIs, and docs.`
- **When to use dashes:** File paths: `src/models/complaint.py` (hyphens in names). URLs and slugs: `example.com/complaint-api` (hyphens are fine in URLs). Hyphenated words: `state-of-the-art`, `end-to-end`, `real-time` (compound adjectives). NOT in flowing prose.
- **Robotic ❌:** The system has three layers—data, logic, and presentation.
- **Clear ✅:** The system has three layers: data, logic, and presentation.

### 4. Full Stops on All Bullet Points
- **Every bullet point must end with a period or other terminal punctuation (`.`, `?`, `!`), even single-word items.**
- **Consistency rule:** If one bullet in a list ends with a period, all must.
- **❌ Inconsistent:**
  - Complaint API for tenant submissions
  - Dashboard for administrators
  - Report generation
- **✅ Consistent:**
  - Complaint API for tenant submissions.
  - Dashboard for administrators.
  - Report generation.
- **Multi-sentence bullets:** End each sentence within the bullet with a period.
  - Complaint API for tenant submissions. Supports batching and filtering.
  - Dashboard for administrators. Shows real-time complaint status.

### 5. Clickable Hyperlinks with Context
- **Always provide context before or within the link.** Don't use bare URLs or generic link text like "click here" or "link."
- **Link placement:** Hyperlink should be the most relevant noun or phrase, not the entire sentence.
- **❌ Poor:** For more info, click here. See our documentation at https://docs.example.com/api
- **✅ Good:** For more info, see the [API documentation](https://docs.example.com/api). Check out our [complaint endpoint spec](https://docs.example.com/api#complaints).
- **Link text should be meaningful:** The reader should know what they're clicking on without reading the surrounding text.
  - ✅ Learn more about [async/await patterns in FastAPI](link).
  - ❌ Learn more [here](link).

### 6. Headings and Structure
- **Use semantic heading hierarchy (H1 → H2 → H3).**
  - H1: Document or section title (one per document or major section).
  - H2: Major subsections.
  - H3: Details under subsections. Don't go deeper than H3 without clear reason.
- **Heading style:** Title case, no trailing punctuation.
  - ✅ Building the Complaint API
  - ✅ How to Write Tests
  - ❌ Building the complaint API (wrong case)
  - ❌ Building the Complaint API. (trailing period)

### 7. Lists and Formatting
- **Unordered lists:** Use for non-sequential items (features, examples, requirements).
- **Ordered lists:** Use for steps, workflows, or things with sequence.
- **Nested lists:** Use sparingly. Keep nesting to two levels max for readability.
- **List punctuation:** As noted above, all items end with a period.
  - Tenant can submit complaints.
  - Admin can view dashboard.
  - System sends notifications.

### 8. Code Blocks and Syntax
- **Inline code:** Use backticks for short code, variable names, or file paths: `complaint_id`, `src/models/`, `select()`.
- **Code blocks:** Use triple backticks with language identifier.
- **Don't over-explain code.** Code should be self-documenting. Add comments only for *why*, not *what*.

### 9. Tone: Warm, Respectful, Direct
- **Be direct.** Don't hedge or use filler words.
  - ❌ "It might be possible to consider implementing this feature in the future."
  - ✅ "We can add this feature when demand shows up."
- **Be warm.** Use second-person ("you") or inclusive language ("we").
  - ❌ "Developers must ensure proper error handling."
  - ✅ "Make sure to handle errors gracefully."
- **Be respectful.** Assume the reader is smart. Don't over-explain basics unless the audience is explicitly beginner-level.
  - ❌ "The database is a place where data is stored. SQL is used to query it."
  - ✅ "Query the database using SQL to fetch complaint records."

### 10. Images and Diagrams
- **Use images sparingly.** Text is more portable and accessible than screenshots.
- **If using screenshots:** Add a caption describing what the user is seeing.
- **For diagrams:** Use ASCII art, Mermaid, or vector graphics. Include a text description above or below.
- **Captions format:** ![Architecture diagram](image.png) **Figure 1.** The system has three layers: tenant app, API server, and database.

### 11. Examples and Real Scenarios
- **Use concrete, real-world examples instead of abstract ones.**
  - ❌ "A user might submit a request with parameters."
  - ✅ "A tenant submits a complaint: `POST /complaints { "title": "Leak", "location": "3B" }`."
- **Show input and output.** Especially for APIs, show a real request and response.

---

## Formatting Guidelines

### Tables
- Use tables for comparisons, reference data, or structured information.
- **Keep tables scannable:** not too many columns, not too many rows.

### Callouts and Emphasis
- **Bold:** Use for key terms, names, or important actions. `**Click here to download.**`
- **Italics:** Use sparingly, for emphasis or technical terms. `*Important note:*` or `This is a *breaking change*.`
- **Blockquote/Callout:** Use for warnings, tips, or important notes.

### Numbers and Units
- **Spell out numbers one through nine; use digits for 10 and above.**
  - ✅ "We built three models."
  - ✅ "The system handles 1000+ requests per second."
- **Include units:** "100 requests/minute", "2 GB of memory", "5 days".

---

## Document Structure (Common Types)

### README
1. Title and one-liner description.
2. Quick start or demo (if applicable).
3. Features list.
4. Installation/setup.
5. Usage examples.
6. API reference (if backend).
7. Contributing (if open-source).
8. License.

### Technical Report
1. Executive summary (one to two paragraphs, non-technical).
2. Introduction (context and problem statement).
3. Methods/approach (what you did).
4. Results (what you found).
5. Conclusion (implications and next steps).
6. Appendices (detailed data, code, references).

### API Documentation
1. Overview (what this API does).
2. Authentication (how to authenticate).
3. Endpoints (one section per endpoint or resource).
   - Method and path.
   - Description.
   - Request parameters/body.
   - Response example.
   - Error codes.
4. Rate limits and quotas.
5. Examples (end-to-end workflows).

---

## Red Flags (Agent Checklist)

If you spot any of these, pause and reconsider:

- [ ] Text contains em-dashes or en-dashes (replace with period, comma, or colon).
- [ ] Bullet points don't all end with periods.
- [ ] Links are bare URLs or generic ("click here").
- [ ] Text sounds robotic or uses buzzwords ("The following section outlines...", "In conclusion...").
- [ ] Headers are inconsistent in capitalization or punctuation.
- [ ] Code blocks are over-commented or explain *what* instead of *why*.
- [ ] Using colors other than navy blue for primary elements or CTAs.
- [ ] Headings go deeper than H3 without clear reason.
- [ ] Numbers under 10 are written as digits instead of spelled out.
- [ ] Inconsistent list formatting (some bullets have periods, some don't).

---

## Examples

### ❌ Poor: Robotic, Dashed, Inconsistent Lists
The following document outlines the architectural components — data layer, API layer, and presentation layer. Each layer is responsible for specific tasks as outlined below.

- Data storage and querying
- API endpoints and business logic
- User interface (web and mobile)

The system has been designed to handle scale — thousands of concurrent users. For more information, see the documentation here.

### ✅ Good: Human, Clear Structure, Consistent
Our system has three layers: data storage, API, and user interface. Each handles a specific job.

- Data layer stores and retrieves complaint records.
- API layer runs business logic and exposes endpoints.
- UI layer lets tenants and admins interact with the system.

The system is built to handle thousands of concurrent users. For detailed specs, see the [complete architecture guide](link).

### ❌ Poor: Dashes, Bare URL, Poor Link Text
To get started, visit the documentation — you can find setup instructions here at https://docs.example.com/setup. The tutorial is available at the link below.

### ✅ Good: Clear Links with Context
To get started, follow the [setup instructions](https://docs.example.com/setup). The [interactive tutorial](https://docs.example.com/tutorial) walks you through each step.

---

## When This Skill Doesn't Apply

- You're writing highly technical math papers or formal academic prose (different conventions apply).
- You're writing for a specific organization with strict style guidelines (follow their guide, then this one).
- You're generating code comments (see the code sections in the SQLAlchemy skill for that guidance).
- You're writing prose for social media or ultra-casual contexts (brevity and tone can vary, but still aim for clarity).

---

## Checklist Before Submitting a Deliverable

Before handing off any written work:

- [ ] All lists end with periods.
- [ ] No em-dashes or en-dashes in prose.
- [ ] Links have context and aren't bare URLs.
- [ ] Headings are consistent and use proper hierarchy.
- [ ] Tone is warm and direct, not robotic.
- [ ] Navy blue is used for primary UI elements and links.
- [ ] Numbers under 10 are spelled out.
- [ ] Code blocks have language identifiers.
- [ ] Real examples are used instead of abstractions.
- [ ] Capitalization and punctuation are consistent throughout.
