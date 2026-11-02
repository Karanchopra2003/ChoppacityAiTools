
import json

from fastapi import APIRouter, HTTPException
from fastapi.responses import StreamingResponse
from pydantic import BaseModel, Field
from typing import Literal

from app.services.groq_service import (
    client,
    generate_chat_response,
    generate_chat_stream,
)


router = APIRouter()


class ChatHistoryMessage(BaseModel):
    role: Literal["user", "assistant"]
    content: str = Field(min_length=1, max_length=4000)


class ChatRequest(BaseModel):
    message: str = Field(min_length=1, max_length=4000)
    history: list[ChatHistoryMessage] = Field(
        default_factory=list,
        max_length=10,
    )


# Non-streaming chatbot endpoint
@router.post("/chat")
async def chat(request: ChatRequest):

    if client is None:
        raise HTTPException(
            status_code=500,
            detail="Groq API key is not configured.",
        )

    try:
        response = await generate_chat_response(request)

        reply = response.choices[0].message.content or ""

        print("\nAI RESPONSE:")
        print(reply)

        return {
            "reply": reply
        }

    except Exception as e:
        print("GROQ ERROR:", repr(e))

        raise HTTPException(
            status_code=502,
            detail="Unable to get a response from the AI service.",
        )


# Streaming chatbot endpoint
@router.post("/chat/stream")
async def chat_stream(request: ChatRequest):

    if client is None:
        raise HTTPException(
            status_code=500,
            detail="Groq API key is not configured.",
        )

    try:
        stream = await generate_chat_stream(request)

    except Exception as e:
        print("GROQ STREAM START ERROR:", repr(e))

        raise HTTPException(
            status_code=502,
            detail="Unable to start AI response generation.",
        )

    async def generate():
        collected_chunks = []

        try:
            async for chunk in stream:
                content = chunk.choices[0].delta.content

                if content:
                    collected_chunks.append(content)

                    event = {
                        "type": "chunk",
                        "content": content,
                    }

                    yield json.dumps(event) + "\n"

            print("\nAI STREAM RESPONSE:")
            print("".join(collected_chunks))

            yield json.dumps({
                "type": "done",
            }) + "\n"

        except Exception as e:
            print("GROQ STREAM ERROR:", repr(e))

            yield json.dumps({
                "type": "error",
                "message": "The AI response was interrupted. Please try again.",
            }) + "\n"

    return StreamingResponse(
        generate(),
        media_type="application/x-ndjson",
        headers={
            "Cache-Control": "no-cache",
            "X-Accel-Buffering": "no",
        },
    )
