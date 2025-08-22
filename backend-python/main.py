from fastapi import FastAPI, HTTPException
from pydantic import BaseModel
from typing import List
import sqlite3
import datetime

app = FastAPI(title="Bengkel API")

DB_NAME = "bengkel.db"

# ----------------------------
# Database Helper
# ----------------------------
def get_db_connection():
    conn = sqlite3.connect(DB_NAME)
    conn.row_factory = sqlite3.Row
    return conn

# ----------------------------
# Model untuk request/response
# ----------------------------
class Vehicle(BaseModel):
    id: int | None = None
    plate: str
    owner: str
    model: str
    status: str
    notes: str | None = None
    created_at: str | None = None
    updated_at: str | None = None

# ----------------------------
# Routes
# ----------------------------

@app.get("/")
def root():
    return {"message": "API Bengkel jalan!"}

@app.get("/vehicles", response_model=List[Vehicle])
def get_vehicles():
    conn = get_db_connection()
    vehicles = conn.execute("SELECT * FROM vehicles").fetchall()
    conn.close()
    return [dict(row) for row in vehicles]

@app.post("/vehicles", response_model=Vehicle)
def add_vehicle(vehicle: Vehicle):
    conn = get_db_connection()
    now = datetime.datetime.now().isoformat(" ")
    cur = conn.cursor()
    cur.execute(
        """
        INSERT INTO vehicles (plate, owner, model, status, notes, created_at, updated_at)
        VALUES (?, ?, ?, ?, ?, ?, ?)
        """,
        (vehicle.plate, vehicle.owner, vehicle.model, vehicle.status, vehicle.notes, now, now),
    )
    conn.commit()
    new_id = cur.lastrowid
    conn.close()
    vehicle.id = new_id
    vehicle.created_at = now
    vehicle.updated_at = now
    return vehicle

@app.put("/vehicles/{vehicle_id}", response_model=Vehicle)
def update_vehicle(vehicle_id: int, vehicle: Vehicle):
    conn = get_db_connection()
    now = datetime.datetime.now().isoformat(" ")
    cur = conn.cursor()
    cur.execute(
        """
        UPDATE vehicles
        SET plate = ?, owner = ?, model = ?, status = ?, notes = ?, updated_at = ?
        WHERE id = ?
        """,
        (vehicle.plate, vehicle.owner, vehicle.model, vehicle.status, vehicle.notes, now, vehicle_id),
    )
    if cur.rowcount == 0:
        conn.close()
        raise HTTPException(status_code=404, detail="Vehicle not found")
    conn.commit()
    conn.close()
    vehicle.id = vehicle_id
    vehicle.updated_at = now
    return vehicle

@app.delete("/vehicles/{vehicle_id}")
def delete_vehicle(vehicle_id: int):
    conn = get_db_connection()
    cur = conn.cursor()
    cur.execute("DELETE FROM vehicles WHERE id = ?", (vehicle_id,))
    if cur.rowcount == 0:
        conn.close()
        raise HTTPException(status_code=404, detail="Vehicle not found")
    conn.commit()
    conn.close()
    return {"message": f"Vehicle {vehicle_id} deleted successfully"}
