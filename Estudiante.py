

from flask import Flask, request, jsonify # type: ignore
import mysql.connector # type: ignore


app = Flask(__name__)

# Configuración de conexión
db = mysql.connector.connect(
    host="localhost",
    user="root",
    password="",
    database="students_db"
)

# Crear datos
@app.route('/create', methods=['POST'])
def create_user():
    data = request.json

    cursor = db.cursor()
    sql = "INSERT INTO students (name, grade) VALUES (%s, %s)"
    values = (data['name'], data['grade'])

    cursor.execute(sql, values)
    db.commit()
    cursor.close()

    return jsonify({"message": "Usuario creado"}), 201

# Leer datos
@app.route('/users', methods=['GET'])
def get_users():
    cursor = db.cursor()
    cursor.execute("SELECT * FROM students")
    users = cursor.fetchall()
    cursor.close()

    return jsonify(users)

# Actualizar datos
@app.route('/update/<int:id>', methods=['PUT'])
def update_user(id):
    data = request.json

    cursor = db.cursor()
    sql = "UPDATE students SET name = %s, grade = %s WHERE id = %s"
    values = (data['name'], data['grade'], id)

    cursor.execute(sql, values)
    db.commit()
    cursor.close()

    return jsonify({"message": "Usuario actualizado"})

# Eliminar datos
@app.route('/delete/<int:id>', methods=['DELETE'])
def delete_user(id):
    cursor = db.cursor()
    sql = "DELETE FROM students WHERE id = %s"

    cursor.execute(sql, (id,))
    db.commit()
    cursor.close()

    return jsonify({"message": "Usuario eliminado"})

if __name__ == "__main__":
    app.run(debug=True)
