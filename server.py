import os
from flask import Flask, send_from_directory, render_template, redirect
import sqlite3
from flask import request

app = Flask(__name__)

port = int(os.environ.get("PORT", 5000))

@app.route('/static/<path:path>')
def serve_static(path):
    return send_from_directory('static', path)

@app.route('/')
def home():
   return render_template('index.html')

@app.route('/<path:path>')
def all_routes(path):
    return redirect('/')

@app.route('/top5')
def top5():
    return render_template('top5.html')

#everything from here to "if__name..." all are routes to the different pages
@app.route('/Selectedpicks')
def selectedpicks():
    return render_template('Selectedpicks.html')

@app.route("/blurb/don-quixote")
def dq_blurb():
    return render_template("Blurbs/DQ.html")

@app.route("/blurb/hpatss")
def hpatss_blurb():
    return render_template("Blurbs/HPATSS.html")

@app.route("/blurb/TLOTR")
def TLOTR_blurb():
    return render_template("Blurbs/TLOTR.html")

@app.route("/blurb/ATOTCC")
def ATOTCC_blurb():
    return render_template("Blurbs/ATOTCC.html")


@app.route("/blurb/AIW")
def AIW_blurb():
    return render_template("Blurbs/AIW.html")

@app.route("/blurb/selectedpicksblurb/odyssey")
def odyssey_blurb():
    return render_template("Blurbs/Selectedpicksblurb/odyssey.html")

@app.route("/blurb/selectedpicksblurb/iliad")
def iliad_blurb():
    return render_template("Blurbs/Selectedpicksblurb/iliad.html")

@app.route("/blurb/selectedpicksblurb/IT")
def IT_blurb():
    return render_template("Blurbs/Selectedpicksblurb/IT.html")

if __name__ == "__main__":
    app.run(port=port, debug=True)

def get_books():
    import sqlite3 
    conn = sqlite3.connect("database/books.db")  #links the books database 
    conn.row_factory = sqlite3.Row  #allows the columns to be accessed by names     
    cur = conn.cursor() 
    cur.execute("SELECT * FROM books ORDER BY BookId ASC") #sorts by ascending order of boodid
    books = cur.fetchall()
    conn.close()
    return books

@app.route("/az")
def az():
    books = get_books()
    return render_template("az.html", books=books)


#i found this more efficient way of linking urls bc i can just add the description to the database instead of making andi ndivicual page
@app.route("/blurb/<book_url>")
def book_blurb(book_url):
    conn = sqlite3.connect("database/books.db")
    conn.row_factory = sqlite3.Row
    cur = conn.cursor()
    cur.execute("SELECT * FROM books WHERE url = ?", (book_url,))
    book = cur.fetchone()
    conn.close()

    if book:
        return render_template("blurb.html", book=book)
    else:
        return "not availble"



@app.route("/about")
def about():
    return render_template("about.html")

def get_genrebooks():
    import sqlite3
    conn = sqlite3.connect("database/books.db")  
    conn.row_factory = sqlite3.Row               
    cur = conn.cursor()
    cur.execute("SELECT * FROM books ORDER BY genre ASC")
    books = cur.fetchall()
    conn.close()
    return books

@app.route("/genre")
def genre():
    genrebooks = get_genrebooks()
    return render_template("genre.html", books=genrebooks)

@app.route("/genreblurb/<book_url>")
def genrebook_blurb(book_url):
    conn = sqlite3.connect("database/books.db")
    conn.row_factory = sqlite3.Row
    cur = conn.cursor()
    cur.execute("SELECT * FROM books WHERE url = ?", (book_url,))
    book = cur.fetchone()
    conn.close()

    if book:
        return render_template("blurbgenre.html", book=book)
    else:
        return "not availble"


@app.route('/sw.js')
def service_worker():
    return send_from_directory('static', 'sw.js')
