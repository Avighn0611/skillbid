# SkillBid Backend

FastAPI + SQLite auth backend. Handles signup and login, returns JWT + role so Flutter can route to the correct shell.

## Setup

```bash
cd backend
python3 -m venv venv
source venv/bin/activate        # Windows: venv\Scripts\activate
pip install -r requirements.txt
uvicorn main:app --reload --port 8000
```

API is now at `http://127.0.0.1:8000`.
Interactive docs at `http://127.0.0.1:8000/docs`.

## Endpoints

| Method | Path | Description |
|--------|------|-------------|
| POST | `/auth/signup` | Create account → returns token + role |
| POST | `/auth/login` | Log in → returns token + role |
| GET | `/` | Health check |

## Signup payload
```json
{
  "name": "Dhruv Sharma",
  "phone": "+91 98765 43210",
  "email": "dhruv@example.com",
  "password": "secret123",
  "location": "Mumbai",
  "role": "client"
}
```
`role` must be `"client"` or `"worker"`.

## Login payload
```json
{
  "email": "dhruv@example.com",
  "password": "secret123"
}
```

## Response (both endpoints)
```json
{
  "access_token": "<jwt>",
  "token_type": "bearer",
  "role": "client",
  "name": "Dhruv Sharma",
  "user_id": 1
}
```

## Revert / bypass backend in Flutter
Open `lib/services/auth_service.dart` and set:
```dart
const bool kUseMockAuth = true;
```
This skips all API calls. Any email containing "worker" routes to the worker shell, everything else to the client shell.

## Database
SQLite file is created at `backend/skillbid.db` automatically on first run. Delete it to reset all users.

## Production
- Set `JWT_SECRET` env variable to a strong random string
- Replace SQLite with PostgreSQL by changing `DATABASE_URL` in `database.py`
- Restrict `allow_origins` in CORS middleware
