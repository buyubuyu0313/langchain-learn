from langchain_ollama import ChatOllama

llm = ChatOllama(model="qwen3.5:4b")
res = llm.invoke("介绍自己200字")
print(res.content)

