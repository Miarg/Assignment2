<%-- 
    Document   : editSurvey
    Created on : Mar 24, 2026, 9:46:56 PM
    Author     : hwsch
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="mypack.SurveyBean" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Survey</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

    <h1>Edit Survey Details</h1>

    <%
        SurveyBean bean = (SurveyBean) request.getAttribute("surveyBean");
    %>

    <form action="EditSurveyServlet" method="post">

        <!-- Hidden field to identify the record -->
        <input type="hidden" name="email" value="<%= bean.getEmail() %>">

        <fieldset>
            <legend>Personal Information</legend>
            <div>
                <label>Full Name:</label>
                <input type="text" name="full_name" value="<%= bean.getFull_name() %>" required>
            </div>
            <div>
                <label>Email:</label>
                <input type="email" name="email_display" value="<%= bean.getEmail() %>" disabled>
            </div>
            <div>
                <label>Phone:</label>
                <input type="tel" name="phone" value="<%= bean.getPhone() %>" pattern="[0-9]{10}" required>
            </div>
            <div>
                <label>Age:</label>
                <input type="number" name="age" value="<%= bean.getAge() %>" min="1" required>
            </div>
            <div>
                <label>Gender:</label>
                <div>
                    <input type="radio" name="gender" value="Male"   <%= "Male".equals(bean.getGender())   ? "checked" : "" %> required> <label>Male</label>
                    <input type="radio" name="gender" value="Female" <%= "Female".equals(bean.getGender()) ? "checked" : "" %>>            <label>Female</label>
                    <input type="radio" name="gender" value="Other"  <%= "Other".equals(bean.getGender())  ? "checked" : "" %>>            <label>Other</label>
                </div>
            </div>
        </fieldset>

        <fieldset>
            <legend>Education &amp; Employment</legend>
            <div>
                <label>Highest Qualification:</label>
                <select name="qualification">
                    <option value="High School"  <%= "High School".equals(bean.getQualification())  ? "selected" : "" %>>High School</option>
                    <option value="Bachelor's"   <%= "Bachelor's".equals(bean.getQualification())   ? "selected" : "" %>>Bachelor's</option>
                    <option value="Master's"     <%= "Master's".equals(bean.getQualification())     ? "selected" : "" %>>Master's</option>
                    <option value="PhD"          <%= "PhD".equals(bean.getQualification())          ? "selected" : "" %>>PhD</option>
                </select>
            </div>
            <div>
                <label>Employment Status:</label>
                <div>
                    <input type="radio" name="employment" value="Student"    <%= "Student".equals(bean.getEmployment())    ? "checked" : "" %> required> <label>Student</label>
                    <input type="radio" name="employment" value="Employed"   <%= "Employed".equals(bean.getEmployment())   ? "checked" : "" %>>            <label>Employed</label>
                    <input type="radio" name="employment" value="Unemployed" <%= "Unemployed".equals(bean.getEmployment()) ? "checked" : "" %>>            <label>Unemployed</label>
                </div>
            </div>
        </fieldset>

        <fieldset>
            <legend>Technical Skills</legend>
            <div>
                <div>
                    <input type="checkbox" name="skills" value="Java"       <%= bean.getSkills().contains("Java")       ? "checked" : "" %>> <label>Java</label>
                    <input type="checkbox" name="skills" value="Python"     <%= bean.getSkills().contains("Python")     ? "checked" : "" %>> <label>Python</label>
                    <input type="checkbox" name="skills" value="HTML/CSS"   <%= bean.getSkills().contains("HTML/CSS")   ? "checked" : "" %>> <label>HTML/CSS</label>
                    <input type="checkbox" name="skills" value="JavaScript" <%= bean.getSkills().contains("JavaScript") ? "checked" : "" %>> <label>JavaScript</label>
                </div>
            </div>
            <div>
                <label>Rate your coding proficiency:</label>
                <input type="range" name="proficiency" min="0" max="100" value="<%= bean.getProficiency() %>">
            </div>
        </fieldset>

        <fieldset>
            <legend>Upload Documents</legend>
            <div>
                <label>Upload Resume:</label>
                <input type="file" name="resume">
            </div>
        </fieldset>

        <fieldset>
            <legend>Feedback</legend>
            <div>
                <label>Any Comments:</label>
                <textarea name="comments" rows="4"><%= bean.getComments() %></textarea>
            </div>
        </fieldset>

        <div class="button-container">
            <input type="submit" value="Save Changes">
        </div>

    </form>

</body>
</html>
