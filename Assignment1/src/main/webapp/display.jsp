<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="mypack.SurveyBean" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Survey Submitted</title>
    <link rel="stylesheet" href="style.css">
    <style>
        .success-banner {
            background-color: #e6f4ea;
            border: 1px solid green;
            color: darkgreen;
            padding: 15px 20px;
            border-radius: 8px;
            text-align: center;
            font-weight: bold;
            font-size: 1.1rem;
            margin-bottom: 30px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 30px;
        }
        table th, table td {
            text-align: left;
            padding: 12px 16px;
            border-bottom: 1px solid lightsteelblue;
        }
        table th {
            background-color: #f0f4f8;
            font-weight: bold;
            width: 35%;
        }
        table tr:last-child th,
        table tr:last-child td {
            border-bottom: none;
        }
    </style>
</head>
<body>

    <h1>Survey Submitted</h1>

    <%
        SurveyBean bean = (SurveyBean) request.getAttribute("surveyBean");
    %>

    <form>
        <div class="success-banner">
            &#10003; Your survey details have been successfully saved.
        </div>

        <fieldset>
            <legend>Submitted Survey Details</legend>
            <table>
                <tr><th>Full Name</th><td><%= bean.getFull_name() %></td></tr>
                <tr><th>Email</th><td><%= bean.getEmail() %></td></tr>
                <tr><th>Phone</th><td><%= bean.getPhone() %></td></tr>
                <tr><th>Age</th><td><%= bean.getAge() %></td></tr>
                <tr><th>Gender</th><td><%= bean.getGender() %></td></tr>
                <tr><th>Highest Qualification</th><td><%= bean.getQualification() %></td></tr>
                <tr><th>Employment Status</th><td><%= bean.getEmployment() %></td></tr>
                <tr><th>Technical Skills</th><td><%= bean.getSkills() %></td></tr>
                <tr><th>Coding Proficiency</th><td><%= bean.getProficiency() %>%</td></tr>
                <tr><th>Resume</th><td><%= bean.getResume() %></td></tr>
                <tr><th>Comments</th><td><%= bean.getComments() %></td></tr>
            </table>
        </fieldset>

        <div class="button-container">
            <a href="EditSurveyServlet?email=<%= bean.getEmail() %>">
                <input type="button" value="Edit Details">
            </a>
        </div>
    </form>

</body>
</html>