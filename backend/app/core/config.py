
import os
from pathlib import Path

from dotenv import load_dotenv

# Backend directory
BACKEND_DIR = Path(__file__).resolve().parents[2]

# Load environment variables from backend/.env
load_dotenv(BACKEND_DIR / ".env")


class Settings:
    APP_NAME: str = "CHOPPACITY AI Tools API"
    APP_VERSION: str = "1.0.0"

    # Groq configuration
    GROQ_API_KEY: str | None = os.getenv("GROQ_API_KEY")
    GROQ_MODEL: str = "openai/gpt-oss-20b"
    GROQ_TEMPERATURE: float = 0.7
    GROQ_MAX_TOKENS: int = 2048

    # Food classifier model paths
    FOOD_MODEL_PATH: Path = BACKEND_DIR / "models" / "food_classifier.keras"
    FOOD_CLASSES_PATH: Path = BACKEND_DIR / "models" / "class_names.json"


settings = Settings()
