<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Error</title>
    <link rel="stylesheet" href="style.css">
    <style>
        .error-banner {
            background-color: #fdecea;
            border: 1px solid red;
            color: darkred;
            padding: 15px 20px;
            border-radius: 8px;
            text-align: center;
            font-weight: bold;
            font-size: 1.1rem;
            margin-bottom: 30px;
        }
        .error-detail {
            background-color: #fff8f8;
            border: 1px solid lightcoral;
            border-radius: 8px;
            padding: 20px 25px;
            margin-bottom: 30px;
            color: #555;
            font-size: 0.95rem;
        }
    </style>
</head>
<body>

    <h1>Something Went Wrong</h1>

    <form>
        <fieldset>
            <legend>Error Details</legend>

            <div class="error-banner">
                &#9888; An error occurred while processing your request.
            </div>

            <div class="error-detail">
                <%
                    String errorMessage = (String) request.getAttribute("errorMessage");
                    if (errorMessage != null && !errorMessage.isEmpty()) {
                %>
                    <strong>Details:</strong> <%= errorMessage %>
                <%
                    } else {
                %>
                    There was a problem saving or retrieving your survey data. 
                    Please check your input and try again, or contact support if the issue persists.
                <%
                    }
                %>
            </div>
        </fieldset>

        <div class="button-container">
            <a href="survey.html">
                <input type="button" value="Go Back to Survey">
            </a>
        </div>
    </form>

</body>
</html>