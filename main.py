from fastapi import FastAPI
import uvicorn

app = FastAPI()
@app.get("/")
def read_root(name: str):
    # http://127.0.0.2:8000/?name=11
    return name
@app.post("/data/")
def receive_data(data: dict):
    # 可以接收任意的 JSON 对象
    return {"received": data}

def print_hi(name):
    # Use a breakpoint in the code line below to debug your script.
    print(f'Hi, {name}')  # Press Ctrl+F8 to toggle the breakpoint.


# Press the green button in the gutter to run the script.
if __name__ == '__main__':
     uvicorn.run(app, host="127.0.0.2", port=8000)
