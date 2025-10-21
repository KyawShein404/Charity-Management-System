<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Donation Form</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f0f8ff;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }

        .form-container {
            background-color: #ffffff;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 0 15px rgba(0, 0, 0, 0.2);
            width: 300px;
        }

        .form-container h2 {
            text-align: center;
            margin-bottom: 20px;
            color: #333333;
        }

        .form-group {
            margin-bottom: 15px;
        }

        .form-group label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
            color: #333333;
        }

        .form-group select, 
        .form-group input[type="checkbox"] {
            width: 100%;
            padding: 8px;
            border-radius: 5px;
            border: 1px solid #cccccc;
            background-color: #f9f9f9;
        }

        .form-group input[type="checkbox"] {
            width: auto;
            margin-right: 10px;
        }

        .checkbox-group {
            display: flex;
            flex-direction: column;
        }

        .checkbox-group label {
            display: flex;
            align-items: center;
            margin-bottom: 8px;
            color: #555555;
        }

        .submit-btn {
            display: block;
            width: 100%;
            padding: 10px;
            background-color: #4CAF50;
            border: none;
            border-radius: 5px;
            color: white;
            font-weight: bold;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        .submit-btn:hover {
            background-color: #45a049;
        }
    </style>
</head>
<body>

    <div class="form-container">
        <h2>Donation Form</h2>
        <form action="Food" method="post">
            <!-- NRC Selection -->
            <div class="form-group">
                <label for="nrc">NRC:</label>
                <select name="nrc" id="nrc" required>
                    <option value="5 KTN (Naing)">5 KTN (Naing)</option>
                    <option value="12 BKK (Naing)">12 BKK (Naing)</option>
                    <option value="8 YGN (Naing)">8 YGN (Naing)</option>
                    <input type="text" placeholder="Enter Your Nrc_Number" required>
                </select>
            </div>

            <!-- Type of Food Selection -->
            <div class="form-group">
                <label for="food">Type of Food:</label>
                <select name="foodType" id="foodType" required>
                    <option value="Rice">Rice</option>
                    <option value="Bread">Bread</option>
                    <option value="Vegetable">Vegetable</option>
                    <input type="text" placeholder="Enter Your Food Amount" required>
                </select>
            </div>
            <td><input type="hidden" name="id" value="${fo.id}"></td>
            <!-- Submit Button -->
            <button type="submit" class="submit-btn">Donate</button>
        </form>
    </div>
</body>
</html>