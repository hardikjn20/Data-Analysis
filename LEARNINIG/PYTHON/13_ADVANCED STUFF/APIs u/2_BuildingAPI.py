from fastapi import FastAPI

app = FastAPI() # app object

@app.get("/")
def hello():
   return "IT IS AN AMAZNG"