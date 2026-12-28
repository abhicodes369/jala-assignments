# Front End Assignment

HTML, CSS and most JavaScript pages: open `index.html` in Chrome.

The AngularJS pages and the cookie program need the local server:

1. Install Node.js.
2. Open a terminal in this folder and run `node server.js`.
3. Open http://localhost:3000. Press Ctrl+C in the terminal to stop.

## MySQL page (angularjs/4-mysql.html)

1. Install MySQL and run `setup.sql` in it.
2. Run `npm install` once in this folder.
3. Set the MySQL password and start the server. In PowerShell:

       $env:DB_PASSWORD = "your password"
       node server.js

The defaults are user `root`, host `localhost` and port `3306`. Use `DB_USER`, `DB_HOST` and `DB_PORT` to change them.
