<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Donate Form</title>
    <style>
    body {
    font-family: Arial, sans-serif;
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
    background-color: #f5f5f5;
    margin: 0;
}

.form-container {
    background-color: white;
    padding: 20px;
    border-radius: 10px;
    box-shadow: 0px 0px 10px rgba(0, 0, 0, 0.1);
}

form {
    display: flex;
    flex-direction: column;
}

.form-group {
    margin-bottom: 15px;
}

label {
    font-weight: bold;
    margin-bottom:
    }
    </style>
</head>
<body>
    <div class="form-container">
        <form action="MoneyController" method="post" enctype="multipart/form-data" >
            <div class="form-group">
                <label for="amount">Amount:</label>
                <input type="number" id="amount" name="amount" placeholder="KYAT Enter Amount" required value="${mo.amount}">
            </div>
            <div class="form-group">
                <label for="receipt">Receipt:</label>
                <input type="file" id="receipt" name="recPart" required value="${mo.recPart}">
            </div>
            
            <div class="form-group">
                <label for="payment-method">Payment:</label>
                <div>
                    <input type="radio" id="kbz" name="payment" value="KBZ" required value="${mo.payment}" >
                    <label for="kbz">KBZ</label>
                </div>
                <div>
                    <input type="radio" id="wave" name="payment" value="Wave" required value="${mo.payment}">
                    <label for="wave">Wave</label>
                </div>
            </div>
            
            <div class="form-group">
            <center>
            <td><input type="hidden" name="id" value="${mo.id}"></td>
                <button type="submit">Donate</button>
             </center>
            </div>
        </form>
    </div>
</body>
</html>