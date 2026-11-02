from fastapi import APIRouter, File, HTTPException, Request, UploadFile

from app.services.classifier_service import predict_food

router = APIRouter()


# Get all available food classes
@router.get("/classes")
async def get_classes(request: Request):
    return {"classes": request.app.state.food_classes}


# Predict food from an uploaded image
@router.post("/predict")
async def predict(
    request: Request,
    file: UploadFile = File(...),
):
    if not file.content_type or not file.content_type.startswith("image/"):
        raise HTTPException(
            status_code=400,
            detail="Please upload a valid image file.",
        )

    try:
        predictions = predict_food(
            image_file=file.file,
            model=request.app.state.food_model,
            class_names=request.app.state.food_classes,
        )

        return {
            "filename": file.filename,
            "predictions": predictions,
        }

    except Exception as e:
        print("FOOD CLASSIFIER ERROR:", repr(e))
        raise HTTPException(
            status_code=400,
            detail="Unable to process this image. Please try another image.",
        )

    finally:
        await file.close()