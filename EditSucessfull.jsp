<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <meta http-equiv="X-UA-Compatible" content="ie=edge" />
    <title>Success</title>
    <style>
      @import url("https://fonts.googleapis.com/css2?family=Poppins:wght@200;300;400;500;600;700&display=swap");

      * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: "Poppins", sans-serif;
      }

      body {
        min-height: 100vh;
        display: flex;
        align-items: center;
        justify-content: center;
        background: rgb(178, 175, 196);
        padding: 20px;
      }

      .container {
        max-width: 500px;
        width: 100%;
        background: #fff;
        padding: 30px;
        border-radius: 8px;
        box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        text-align: center;
      }

      .container header {
        font-size: 1.75rem;
        color: #333;
        font-weight: 600;
        margin-bottom: 20px;
      }

      .success-icon {
        font-size: 4rem;
        color: #4CAF50;
        margin-bottom: 20px;
      }

      .message {
        font-size: 1.2rem;
        color: #333;
        margin-bottom: 20px;
      }

      .container button {
        height: 50px;
        width: 100%;
        color: #fff;
        font-size: 1rem;
        font-weight: 500;
        border: none;
        cursor: pointer;
        transition: background-color 0.3s, transform 0.3s;
        background: rgb(130, 106, 251);
        border-radius: 6px;
      }

      .container button:hover {
        background: rgb(88, 56, 250);
        transform: translateY(-2px);
      }
      

    </style>
  </head>
  <body>
    <section class="container">
      <header>Success!</header>
      <div class="success-icon">&#10004;</div>
      <div class="message">
        Your operation was completed successfully.
      </div>
      <button onclick="window.location.href='volunteerregister.jsp'">Return to Home</button>
    </section>
    
  </body>
</html>
