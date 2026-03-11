from fastapi import FastAPI, Depends, HTTPException, status
from fastapi.middleware.cors import CORSMiddleware
from sqlalchemy.orm import Session

from database import get_db, create_tables, User
from schemas import SignupRequest, LoginRequest, AuthResponse
from auth_utils import hash_password, verify_password, create_token

# ── App setup ───────────────────────────────────────────────────
app = FastAPI(title="SkillBid API", version="1.0.0")

# CORS — allow the Flutter app (web) and localhost
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],  # tighten this in production
    allow_methods=["*"],
    allow_headers=["*"],
)

# Create DB tables on startup
@app.on_event("startup")
def startup():
    create_tables()


# ── Health check ────────────────────────────────────────────────
@app.get("/")
def root():
    return {"status": "ok", "service": "SkillBid API"}


# ── Sign up ─────────────────────────────────────────────────────
@app.post("/auth/signup", response_model=AuthResponse, status_code=status.HTTP_201_CREATED)
def signup(body: SignupRequest, db: Session = Depends(get_db)):
    # Check email not already taken
    existing = db.query(User).filter(User.email == body.email).first()
    if existing:
        raise HTTPException(
            status_code=status.HTTP_409_CONFLICT,
            detail="An account with this email already exists",
        )

    user = User(
        name=body.name,
        phone=body.phone,
        email=body.email,
        hashed_password=hash_password(body.password),
        location=body.location,
        role=body.role,
    )
    db.add(user)
    db.commit()
    db.refresh(user)

    token = create_token(user.id, user.role)
    return AuthResponse(
        access_token=token,
        role=user.role,
        name=user.name,
        user_id=user.id,
    )


# ── Log in ──────────────────────────────────────────────────────
@app.post("/auth/login", response_model=AuthResponse)
def login(body: LoginRequest, db: Session = Depends(get_db)):
    user = db.query(User).filter(User.email == body.email).first()
    if not user or not verify_password(body.password, user.hashed_password):
        raise HTTPException(
            status_code=status.HTTP_401_UNAUTHORIZED,
            detail="Incorrect email or password",
        )

    token = create_token(user.id, user.role)
    return AuthResponse(
        access_token=token,
        role=user.role,
        name=user.name,
        user_id=user.id,
    )
