-- Active: 1794842035495@@127.0.0.1@3306
from flask import Flask, jsonify, request
from flask_marshmallow import Marshmallow
from marshmallow import fields

app = Flask(__name__)
ma = Marshmallow(app)

# Esquema de validación
class ProductoSchema(ma.Schema):
    id = fields.Int(dump_only=True)
    nombre = fields.Str(required=True)
    precio = fields.Float(required=True)

producto_schema = ProductoSchema()
productos_schema = ProductoSchema(many=True)

# Base de datos simulada
productos = [
    {"id": 1, "nombre": "Teclado", "precio": 25.0}
]

# 1. Obtener todos los productos
@app.route("/productos", methods=["GET"])
def get_productos():
    return productos_schema.jsonify(productos)

# 2. Crear un producto
@app.route("/productos", methods=["POST"])
def create_producto():
    data = request.json
    errors = producto_schema.validate(data)
    
    if errors:
        return jsonify(errors), 400

    nuevo = {"id": len(productos) + 1, **data}
    productos.append(nuevo)
    return producto_schema.jsonify(nuevo), 201

# 3. Actualizar un producto
@app.route("/productos/<int:id>", methods=["PUT"])
def update_producto(id):
    data = request.json
    errors = producto_schema.validate(data)
    
    if errors:
        return jsonify(errors), 400

    for p in productos:
        if p["id"] == id:
            p.update(data)
            return producto_schema.jsonify(p)
            
    return jsonify({"error": "No encontrado"}), 404

# 4. Eliminar un producto
@app.route("/productos/<int:id>", methods=["DELETE"])
def delete_producto(id):
    for p in productos:
        if p["id"] == id:
            productos.remove(p)
            return jsonify({"mensaje": "Eliminado correctamente"})
            
    return jsonify({"error": "No encontrado"}), 404

if __name__ == "__main__":
    app.run(debug=True)
