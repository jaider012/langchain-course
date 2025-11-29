import os
from dotenv import load_dotenv

load_dotenv()

# from langchain_anthropic import ChatAnthropic
from langchain_openai import ChatOpenAI

llm = ChatOpenAI(model="gpt-4o-mini", base_url="http://localhost:1234/v1", api_key="not-required")

try:
    response = llm.invoke("What is the capital of France?")
    print(response.content)
except Exception as e:
    print(f"Error: {e}")
    print("\nPosibles soluciones:")
    print("1. Verifica que el servidor local esté corriendo en http://localhost:1234")
    print("2. Si usas Ollama, asegúrate de que esté corriendo y el modelo esté descargado")
    print("3. Verifica que el endpoint sea correcto para tu servidor local")