from contextlib import asynccontextmanager

from fastapi import FastAPI

from app.core.config import settings
from app.routers import chatbot, food_classifier
from app.services.classifier_service import load_food_model


@asynccontextmanager
async def lifespan(app: FastAPI):
    # Load the food classification model once when the server starts.
    print("Loading food classification model...")

    model, class_names = load_food_model()

    app.state.food_model = model
    app.state.food_classes = class_names

    print("Food classification model loaded successfully.")

    yield

    # Release model references when the server shuts down.
    app.state.food_model = None
    app.state.food_classes = None

    print("Backend shut down.")


app = FastAPI(
    title=settings.APP_NAME,
    description="Unified backend for CHOPPACITY AI Tools.",
    version=settings.APP_VERSION,
    lifespan=lifespan,
)


# Register API routers
app.include_router(chatbot.router)
app.include_router(food_classifier.router)


@app.get("/")
def root():
    return {
        "message": "CHOPPACITY AI Tools API is running."
    }


@app.get("/health")
def health_check():
    return {
        "status": "ok"
    }