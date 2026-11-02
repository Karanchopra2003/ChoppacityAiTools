
import json

from groq import AsyncGroq

from app.core.config import settings


# Initialize Groq client once
client = (
    AsyncGroq(api_key=settings.GROQ_API_KEY)
    if settings.GROQ_API_KEY
    else None
)


def build_messages(request):
    messages = [
        {
            "role": "system",
            "content": (
                "You are a helpful AI assistant. "
                "Give clear and useful answers."
            ),
        }
    ]

    for item in request.history:
        messages.append({
            "role": item.role,
            "content": item.content,
        })

    messages.append({
        "role": "user",
        "content": request.message,
    })

    return messages


async def generate_chat_response(request):
    return await client.chat.completions.create(
        model=settings.GROQ_MODEL,
        messages=build_messages(request),
        temperature=settings.GROQ_TEMPERATURE,
        max_tokens=settings.GROQ_MAX_TOKENS,
    )


async def generate_chat_stream(request):
    return await client.chat.completions.create(
        model=settings.GROQ_MODEL,
        messages=build_messages(request),
        temperature=settings.GROQ_TEMPERATURE,
        max_tokens=settings.GROQ_MAX_TOKENS,
        stream=True,
    )
