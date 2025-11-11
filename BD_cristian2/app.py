from flask import Flask, jsonify, render_template, request, redirect, url_for, flash
import pymysql
import pymysql.cursors
from flask_cors import CORS

app = Flask(__name__)
CORS(app)


CORS(app, origins=["http://localhost:54434/","http://192.168.10.20"])

app.secret_key = 'clave_secreta'

def get_db():
    return pymysql.connect(
        host='localhost',
        user='root',
        password='',
        database='bd_automoviles',
        cursorclass=pymysql.cursors.DictCursor
    )

@app.route('/')
def inicio():
    return redirect(url_for('lista_clientes'))

# ----------- CLIENTES -----------
@app.route('/clientes')
def lista_clientes():

    conn = get_db()
    cur = conn.cursor()
    cur.execute("SELECT * FROM clientes")
    clientes = cur.fetchall()
    conn.close()
    return render_template('clientes.html', clientes=clientes)

@app.route('/clientes/nuevo', methods=['GET', 'POST'])
def agregar_cliente():
    if request.method == 'POST':
        datos = (
            request.form['nif'],
            request.form['nombre'],
            request.form['direccion'],
            request.form['telefono']
        )
        conn = get_db()
        cur = conn.cursor()
        cur.execute("INSERT INTO clientes VALUES (%s, %s, %s, %s)", datos)
        conn.commit()
        conn.close()
        return redirect(url_for('lista_clientes'))
    return render_template('agregar_cliente.html')

@app.route('/clientes/editar/<int:id>', methods=['GET', 'POST'])
def editar_cliente(id):
    conn = get_db()
    cur = conn.cursor()
    if request.method == 'POST':
        datos = (
            request.form['nombre'],
            request.form['direccion'],
            request.form['telefono'],
            id
        )
        cur.execute("UPDATE clientes SET nombre=%s, direccion=%s, telefono=%s WHERE nif=%s", datos)
        conn.commit()
        conn.close()
        return redirect(url_for('lista_clientes'))
    cur.execute("SELECT * FROM clientes WHERE nif=%s", (id,))
    cliente = cur.fetchone()
    conn.close()
    return render_template('editar_cliente.html', cliente=cliente)

@app.route('/clientes/eliminar/<int:id>', methods=['POST'])
def eliminar_cliente(id):
    conn = get_db()
    cur = conn.cursor()
    cur.execute("DELETE FROM clientes WHERE nif=%s", (id,))
    conn.commit()
    conn.close()
    return redirect(url_for('lista_clientes'))



# ----------- COCHES -----------
@app.route('/coches')
def lista_coches():
    conn = get_db()
    cur = conn.cursor()
    cur.execute("SELECT * FROM coches")
    coches = cur.fetchall()
    conn.close()
    return render_template('coches.html', coches=coches)

@app.route('/coches/nuevo', methods=['GET', 'POST'])
def agregar_coche():
    conn = get_db()
    cur = conn.cursor()

    if request.method == 'POST':
        datos = (
            request.form['matricula'],
            request.form['marca'],
            request.form['modelo'],
            request.form['color'],
            request.form['precio'],
            request.form['nif_cliente'] or None
        )
        cur.execute("INSERT INTO coches VALUES (%s, %s, %s, %s, %s, %s)", datos)
        conn.commit()
        conn.close()
        return redirect(url_for('lista_coches'))

    cur.execute("SELECT * FROM clientes")
    clientes = cur.fetchall()
    conn.close()
    return render_template('agregar_coche.html', clientes=clientes)

@app.route('/coches/editar/<int:id>', methods=['GET', 'POST'])
def editar_coche(id):
    conn = get_db()
    cur = conn.cursor()

    if request.method == 'POST':
        datos = (
            request.form['marca'],
            request.form['modelo'],
            request.form['color'],
            request.form['precio'],
            request.form['nif_cliente'] or None,
            id
        )
        cur.execute("""
            UPDATE coches SET marca=%s, modelo=%s, color=%s, precio=%s, nif_cliente=%s
            WHERE matricula=%s
        """, datos)
        conn.commit()
        conn.close()
        return redirect(url_for('lista_coches'))

    cur.execute("SELECT * FROM coches WHERE matricula=%s", (id,))
    coche = cur.fetchone()

   
    cur.execute("SELECT * FROM clientes")
    clientes = cur.fetchall()

    conn.close()
    return render_template('editar_coche.html', coche=coche, clientes=clientes)


@app.route('/coches/eliminar/<int:id>', methods=['POST'])
def eliminar_coche(id):
    conn = get_db()
    cur = conn.cursor()
    cur.execute("DELETE FROM coches WHERE matricula=%s", (id,))
    conn.commit()
    conn.close()
    return redirect(url_for('lista_coches'))

# ----------- REVISIONES -----------
@app.route('/revisiones')
def lista_revisiones():
    conn = get_db()
    cur = conn.cursor()
    cur.execute("SELECT * FROM revisiones")
    revisiones = cur.fetchall()
    conn.close()
    return render_template('revisiones.html', revisiones=revisiones)

@app.route('/revisiones/nueva', methods=['GET', 'POST'])
def agregar_revision():
    conn = get_db()
    cur = conn.cursor()

    if request.method == 'POST':
        datos = (
            request.form['matricula_coche'],
            'filtro' in request.form,
            'aceite' in request.form,
            'frenos' in request.form
        )
        cur.execute("INSERT INTO revisiones (matricula_coche, filtro, aceite, frenos) VALUES (%s, %s, %s, %s)", datos)
        conn.commit()
        conn.close()
        return redirect(url_for('lista_revisiones'))

    cur.execute("SELECT matricula FROM coches")
    coches = cur.fetchall()
    conn.close()
    return render_template('agregar_revision.html', coches=coches)


@app.route('/revisiones/editar/<int:id>', methods=['GET', 'POST'])
def editar_revision(id):
    conn = get_db()
    cur = conn.cursor()

    if request.method == 'POST':
        datos = (
            request.form['matricula_coche'],
            'filtro' in request.form,
            'aceite' in request.form,
            'frenos' in request.form,
            id
        )
        cur.execute("""
            UPDATE revisiones SET matricula_coche=%s, filtro=%s, aceite=%s, frenos=%s
            WHERE codigo=%s
        """, datos)
        conn.commit()
        conn.close()
        return redirect(url_for('lista_revisiones'))

    cur.execute("SELECT * FROM revisiones WHERE codigo=%s", (id,))
    revision = cur.fetchone()

 
    cur.execute("SELECT matricula FROM coches")
    coches = cur.fetchall()

    conn.close()
    return render_template('editar_revision.html', revision=revision, coches=coches)

@app.route('/revisiones/eliminar/<int:id>', methods=['POST'])
def eliminar_revision(id):
    conn = get_db()
    cur = conn.cursor()
    cur.execute("DELETE FROM revisiones WHERE codigo=%s", (id,))
    conn.commit()
    conn.close()
    return redirect(url_for('lista_revisiones'))

#-----API-----

@app.route('/clientes_api', methods=['GET'])
def clientes_api():
    try:
        conn = get_db()
        cur = conn.cursor()
        cur.execute("SELECT * FROM clientes")
        data = cur.fetchall()
        cur.close()
        conn.close()
        return jsonify (data)
    except Exception as e:
        return jsonify({'error': str(e)}), 500
    
@app.route('/coches_api', methods=['GET'])
def coches_api():
    try:
        conn = get_db()
        cur = conn.cursor()
        cur.execute("SELECT * FROM coches")
        data = cur.fetchall()
        cur.close()
        conn.close()
        return jsonify (data)
    except Exception as e:
        return jsonify({'error': str(e)}), 500
    

@app.route('/revisiones_api', methods=['GET'])
def revisiones_api():
    try:
        conn = get_db()
        cur = conn.cursor()
        cur.execute("SELECT * FROM revisiones")
        data = cur.fetchall()
        cur.close()
        conn.close()
        return jsonify (data)
    except Exception as e:
        return jsonify({'error': str(e)}), 500

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000, debug=True)
