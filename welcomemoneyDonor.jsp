
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thank You Message</title>
    <style>
        body {
            font-family: 'Arial', sans-serif;
            background-color: #f8f9fa;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
            overflow: hidden;
        }

        .thank-you-container {
            background: linear-gradient(135deg, #ff9966, #ff5e62);
            padding: 40px 50px;
            border-radius: 15px;
            box-shadow: 0px 8px 20px rgba(0, 0, 0, 0.2);
            text-align: center;
            max-width: 500px;
            width: 100%;
            position: relative;
            z-index: 1;
            color: #ffffff;
        }

        .thank-you-container h1 {
            font-size: 28px;
            margin-bottom: 20px;
        }

        .thank-you-container p {
            font-size: 18px;
            margin-bottom: 30px;
        }

        .btn-view-history {
            background-color: #ffffff;
            color: #ff5e62;
            padding: 12px 25px;
            border-radius: 5px;
            text-decoration: none;
            font-size: 18px;
            font-weight: bold;
            box-shadow: 0px 4px 8px rgba(0, 0, 0, 0.2);
            transition: background-color 0.3s ease, transform 0.3s ease;
        }

        .btn-view-history:hover {
            background-color: #f1f1f1;
            transform: translateY(-2px);
        }

        /* Sparkles */
        .sparkle {
            position: absolute;
            width: 8px;
            height: 8px;
            background: #ffffff;
            border-radius: 50%;
            opacity: 0.7;
            animation: sparkle-animation 2s infinite ease-in-out;
        }

        .sparkle:nth-child(1) { top: 10%; left: 15%; animation-delay: 0s; }
        .sparkle:nth-child(2) { top: 30%; left: 70%; animation-delay: 0.5s; }
        .sparkle:nth-child(3) { top: 50%; left: 40%; animation-delay: 1s; }
        .sparkle:nth-child(4) { top: 70%; left: 80%; animation-delay: 1.5s; }
        .sparkle:nth-child(5) { top: 90%; left: 25%; animation-delay: 2s; }

        @keyframes sparkle-animation {
            0%, 100% { transform: scale(1); opacity: 0.7; }
            50% { transform: scale(1.5); opacity: 1; }
        }

        /* Gradient Lines (Fern Fronds) */
        .line {
            position: absolute;
            width: 120px;
            height: 2px;
            background: linear-gradient(90deg, rgba(255, 255, 255, 0) 0%, #ffffff 50%, rgba(255, 255, 255, 0) 100%);
            opacity: 0.7;
            animation: line-animation 5s infinite linear;
            transform-origin: center;
        }

        .line:nth-child(6) { top: 10%; left: 60%; transform: rotate(45deg); animation-delay: -1s; }
        .line:nth-child(7) { top: 25%; left: 30%; transform: rotate(-45deg); animation-delay: -2s; }
        .line:nth-child(8) { top: 50%; left: 80%; transform: rotate(90deg); animation-delay: -3s; }
        .line:nth-child(9) { top: 75%; left: 20%; transform: rotate(135deg); animation-delay: -4s; }
        .line:nth-child(10) { top: 90%; left: 50%; transform: rotate(-90deg); animation-delay: -5s; }

        @keyframes line-animation {
            0% { transform: scaleX(0); opacity: 0.5; }
            50% { transform: scaleX(1); opacity: 1; }
            100% { transform: scaleX(0); opacity: 0.5; }
        }
    </style>
</head>
<body>

<%
    String moneyname = (String) session.getAttribute("moneyname");
    String name = request.getParameter("name");
%>

<!-- Gradient Lines -->
<div class="line"></div>
<div class="line"></div>
<div class="line"></div>
<div class="line"></div>
<div class="line"></div>

<!-- Sparkles -->
<div class="sparkle"></div>
<div class="sparkle"></div>
<div class="sparkle"></div>
<div class="sparkle"></div>
<div class="sparkle"></div>
<div class="thank-you-container">
    <h1>Thank, <%=moneyname%>!</h1>
    <p>Thank you for your generous donation. Your contribution helps us make a significant impact on the community.</p>
    <a href="donateform.jsp" class="btn-view-history"> Donation Page</a>
</div>

</body>
</html>