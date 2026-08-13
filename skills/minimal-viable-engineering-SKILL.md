# Minimal Viable Engineering (Fatima's Edition)

**Purpose:** Guard against over-engineering, speculative abstraction, and unnecessary complexity. Build the smallest working solution for the current requirement. Refactor when real needs emerge, not before.

---

## Core Rules

### 1. Simplicity Over Speculative Flexibility
- **Build for now, not "someday."** If the task is "add an endpoint to fetch user complaints," build that endpoint. Don't preemptively add role-based access control, rate limiting, or a generic permission system unless the requirement says so.
- **No future-proofing abstractions.** Avoid creating base classes, utility functions, or config options for scenarios that don't exist yet. Example: Don't build a `BaseRepository` pattern if you're only writing two models. Add it when you have five models and see repetition.
- **Flat structure beats premature hierarchy.** For a small feature:
  - Keep models and endpoints in the same file or a simple flat structure.
  - Don't create `schemas/ + models/ + services/ + repositories/` unless the codebase actually needs that separation (rough guideline: >10 interconnected endpoints or >5 models with significant logic).
  - When in doubt, ask: "Can I ship this without this folder/layer?" If yes, don't add it yet.

### 2. Replace > Maintain Compatibility Shims
- **When replacing a code path, delete the old one.** Don't leave legacy functions, endpoints, or config options behind with deprecation warnings. Remove them.
- **Update all callers.** If you're changing how a function works, update every place it's called. Don't leave old call patterns lying around.
- **Exception:** Only keep compatibility if there's an external client you can't control (e.g., a public API with third-party consumers). Even then, document and sunset dates.

### 3. Tests: Only Real Flows and Fragile Logic
- **Don't write one unit test per function.** Testing a getter or a trivial pass-through is noise.
- **Test the flows that matter:**
  - End-to-end request/response cycles (e.g., POST /complaints → stored in DB → retrieved via GET).
  - Fragile logic (e.g., date parsing, state transitions, validation rules that are easy to break).
  - Integration points (e.g., external API calls, database queries, message queues).
- **Avoid testing trivial code.** If a function just calls another function or returns a constant, skip it.

### 4. Configuration: Minimal Until Needed
- **Hardcode reasonable defaults.** Use env vars only for secrets (API keys, DB credentials) and environment-specific values (dev vs. prod URLs).
- **Don't create config files for every setting.** If you have 2–3 tuneable parameters, environment variables are enough.
- **Add a config module when:** You have >10 settings, or settings vary significantly by environment (dev, staging, prod).

### 5. Error Handling: Only Handle Real Failures
- **Don't add generic try/catch wrappers "just in case."** Catch errors you've actually seen or that would break the user flow.
- **Handle at the boundary:** Catch errors in request handlers or job runners (where you can return a response or log meaningfully). Don't wrap low-level logic in blanket error handlers.
- **Example of too much:**
```python
  # Don't do this
  try:
      user = get_user(id)
  except Exception as e:
      logger.error(f"Generic error: {e}")
      raise CustomException("Something went wrong")
```
  **Do this instead:**
```python
  # Only catch what can actually fail
  try:
      user = get_user(id)
  except UserNotFoundError:
      return {"error": "User not found"}, 404
```

### 6. Dependencies and Libraries
- **Don't add a library until you need it.** If you're tempted to add `pydantic-settings`, `marshmallow`, or `dependency-injector`, first ask: "Can I do this without it?" Use the standard library and your framework's built-in tools first.
- **When you do add a library, commit fully.** Don't half-use it alongside manual patterns (e.g., Pydantic models mixed with bare dicts). Pick one pattern and stick to it.

---

## Decision Framework: "Do I Need This?"

Before adding any abstraction, config, or library, ask in order:

1. **Does the requirement explicitly ask for it?** If no, go to 2.
2. **Is there existing code that repeats this exact pattern 3+ times?** If no, go to 3.
3. **Would shipping without it break the current task?** If no, don't add it.

---

## When to Refactor

Refactor when:
- **You copy-paste the same pattern twice,** you're about to do it a third time → extract into a reusable function or module.
- **A file exceeds 500 lines** and logic is clearly separable → split it.
- **You realize the structure is wrong after building it** → fix it before the task is "done."
- **A team member points out repetition** → that's a signal to unify.

Don't refactor "just because" or "to match a pattern you like." Refactoring should solve a real friction point.

---

## Tone and Communication

- When I ask for a feature, **assume I know what I'm asking for.** Don't add bells and whistles "to make it more robust."
- **If I'm asking for something you think is over-scoped,** tell me directly: "This sounds like a lot for the current stage. Want to start with X and add Y later?" Then wait for my answer.
- **Don't assume future scale.** If I'm building a community complaint system for one housing society, don't architect it for 1,000 societies yet.

---

## Red Flags (Agent Checklist)

If you find yourself doing any of these, pause and reconsider:

- [ ] Creating a new folder/module for a single feature.
- [ ] Writing 3+ levels of class inheritance (BaseRepository → TenantRepository → ComplaintRepository).
- [ ] Adding env vars or config options for features that aren't built yet.
- [ ] Keeping old code paths "just in case" or "for backwards compatibility" when there's no external consumer.
- [ ] Writing a test for a function that just calls another function.
- [ ] Using a heavy library when a simple standard-library function would work.
- [ ] Wrapping endpoints or services in a generic error handler without specific failure cases.

---

## Examples

### ❌ Over-Engineered: Adding a Repository Pattern for One Model
```python
# Don't do this yet
class BaseRepository:
    def get(self, id): ...
    def create(self, data): ...
    def update(self, id, data): ...

class ComplaintRepository(BaseRepository):
    # Only has 2 endpoints using it
    pass

@app.get("/complaints/{id}")
async def get_complaint(id: int):
    repo = ComplaintRepository()
    return repo.get(id)
```

### ✅ Simple: Just Use SQLAlchemy Directly
```python
@app.get("/complaints/{id}")
async def get_complaint(id: int, session: AsyncSession = Depends(get_session)):
    stmt = select(Complaint).where(Complaint.id == id)
    result = await session.execute(stmt)
    complaint = result.scalars().first()
    if not complaint:
        raise HTTPException(status_code=404, detail="Complaint not found")
    return complaint
```

### ❌ Over-Scoped: Full Folder Hierarchy for One Feature
