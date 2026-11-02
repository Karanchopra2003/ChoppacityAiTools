import json
from pathlib import Path

import numpy as np
from PIL import Image
from tensorflow.keras.models import load_model

from app.core.config import settings


def load_food_model():
    """Load the food classification model and class names."""

    if not settings.FOOD_MODEL_PATH.exists():
        raise FileNotFoundError(
            f"Food model not found: {settings.FOOD_MODEL_PATH}"
        )

    if not settings.FOOD_CLASSES_PATH.exists():
        raise FileNotFoundError(
            f"Class names file not found: {settings.FOOD_CLASSES_PATH}"
        )

    model = load_model(settings.FOOD_MODEL_PATH)

    with open(settings.FOOD_CLASSES_PATH, "r", encoding="utf-8") as file:
        class_names = json.load(file)

    return model, class_names


def predict_food(image_file, model, class_names):
    """Predict the top 3 food classes for an uploaded image."""

    image = Image.open(image_file).convert("RGB")
    image = image.resize((224, 224))

    image_array = np.array(image, dtype=np.float32)
    image_array = np.expand_dims(image_array, axis=0)

    predictions = model.predict(image_array, verbose=0)[0]

    top_indices = np.argsort(predictions)[-3:][::-1]

    results = []

    for index in top_indices:
        results.append({
            "food": class_names[index],
            "confidence": round(float(predictions[index]) * 100, 2),
        })

    return results