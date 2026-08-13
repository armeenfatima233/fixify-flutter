# SQLAlchemy 2.0 + Alembic in FastAPI (Fatima's Stack)

**Purpose:** Enforce consistent SQLAlchemy 2.0 patterns across FastAPI projects. No 1.x patterns, no async/sync mixing, proper type hints, and Alembic migrations that preserve 2.0 semantics.

**Stack:** FastAPI, SQLAlchemy 2.0, Alembic, PostgreSQL, async `AsyncSession`.

---

## Core Rules

### 1. Use `select()` Statements, Never `session.query()`
- **Always use the new `select()` API.** It's the 2.0 standard and works cleanly with async.
- **Old way (1.x) — don't do this:**
```python
  user = session.query(User).filter(User.id == 1).first()
```
- **New way (2.0) — do this:**
```python
  stmt = select(User).where(User.id == 1)
  result = await session.execute(stmt)
  user = result.scalars().first()
```

### 2. Keep Async and Sync Sessions Strictly Separate
- **Use `AsyncSession` for async code (FastAPI).**
- **Use synchronous `Session` only if you're in a separate sync context** (CLI tools, batch jobs, background workers with `ProcessPoolExecutor`, etc.). Don't mix them in the same file.
- **If a file is async, all database calls must use `AsyncSession`:**
```python
  # ✅ All async
  async def get_user(session: AsyncSession, id: int):
      stmt = select(User).where(User.id == id)
      result = await session.execute(stmt)
      return result.scalars().first()
```
- **Never do this:**
```python
  # ❌ Mixing async and sync in the same function
  async def get_user(id: int):
      # Sync session in async function = deadlock risk
      session = Session()
      user = session.query(User).filter(User.id == id).first()
      session.close()
      return user
```

### 3. Type Hints: Use `Mapped[]` for Model Attributes
- **Define model columns with `Mapped[]` type hints.** This is the 2.0 style and enables IDE autocomplete.
- **Old way (1.x) — don't do this:**
```python
  class User(Base):
      id = Column(Integer, primary_key=True)
      name = Column(String)
      email = Column(String)
```
- **New way (2.0) — do this:**
```python
  from sqlalchemy.orm import Mapped, mapped_column
  from typing import Optional
  
  class User(Base):
      __tablename__ = "users"
      
      id: Mapped[int] = mapped_column(primary_key=True)
      name: Mapped[str]
      email: Mapped[str]
      created_at: Mapped[datetime] = mapped_column(default=datetime.utcnow)
```
- **For optional fields, use `Optional[]`:**
```python
  bio: Mapped[Optional[str]] = None
```

### 4. Relationships: Use `Mapped[]` with `relationship()`
- **Type-hint relationships the new way:**
```python
  from sqlalchemy.orm import Mapped, relationship
  from typing import List
  
  class Tenant(Base):
      __tablename__ = "tenants"
