import sqlite3
import subprocess

from flask import Flask, request

app = Flask(__name__)

SECRET_KEY = "Zx9fK2pQ7vL4mN8rT1wY6bH3jD5sA0eC"
app.config["SECRET_KEY"] = SECRET_KEY

def get_db():
    conn = sqlite3.connect(":memory")
    conn.execute("CREATE TABLE users (id INTEGER, name TEXT)")
    conn.execute("INSERT INTO users VALUES (1, 'shin'), (2, 'maria')")
    return conn

@app.route("/")
def index():
    return "Lab DevSecOps funcionando!"

@app.route("/user")
def user():
    name = request.args.get("name", "")
    query = f"SELECT id, name FROM users WHERE name = '{name}'"
    rows = get_db().execute(query).fetchall()
    return {"result": rows}

@app.route("/eco")
def eco():
    msg = request.args.get("msg", "ola")
    output = subprocess.check_output(f"echo {msg}", shell=True)
    return output.decode()

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000, debug=True)