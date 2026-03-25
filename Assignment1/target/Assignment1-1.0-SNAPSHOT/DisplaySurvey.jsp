<%-- 
    Document   : DisplaySurvey
    Created on : Mar 8, 2026, 7:38:53 PM
    Author     : hwsch
--%>

<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<jsp:useBean id="surveyData" class="mypack.SurveyBean" scope="request" />

<!DOCTYPE html>
<head>
    <meta charset="utf-8">
    <link rel="stylesheet" href="style.css">
    <title>Displaying Results</title>
</head>
<body>

    <h1>Survey Submission Summary</h1>
 
    <div class="form">
        <fieldset>
            <legend>Personal Information</legend>
            <div>
                <label>Full Name:</label> 
                <jsp:getProperty name="surveyData" property="full_name" />
            </div>
            <div>
                <label>Email:</label> 
                <jsp:getProperty name="surveyData" property="email" />
            </div>
            <div>
                <label>Phone:</label> 
                <jsp:getProperty name="surveyData" property="phone" />
            </div>
            <div>
                <label>Age:</label> 
                <jsp:getProperty name="surveyData" property="age" />
            </div>
            <div>
                <label>Gender:</label> 
                <jsp:getProperty name="surveyData" property="gender" />
            </div>
        </fieldset>

        <fieldset>
            <legend>Education & Employment</legend>
            <div>
                <label>Qualification:</label> 
                <jsp:getProperty name="surveyData" property="qualification" />
            </div>
            <div>
                <label>Employment Status:</label> 
                <jsp:getProperty name="surveyData" property="employment" />
            </div>
        </fieldset>

        <fieldset>
            <legend>Technical Skills</legend>
            <div>
                <label>Skills Selected:</label>
                    <% 
                        String[] skills = surveyData.getSkills();
                        if (skills != null && skills.length > 0) {
                            for (int i = 0; i < skills.length; i++) {
                                out.print(skills[i]);
                                if (i < skills.length - 1) {
                                    out.print(", ");
                                }
                            }
                        } else {
                            out.print("No skills selected");
                        }
                    %>
            </div>
            <div>
                <label>Coding Proficiency:</label> 
                <jsp:getProperty name="surveyData" property="proficiency" />
            </div>
        </fieldset>
            
        <fieldset>
            <legend>Upload Documents</legend>
            <div>
                <label>Uploaded Resume:</label>
                <jsp:getProperty name="surveyData" property="resume" />
            </div>
        </fieldset>
        
        <fieldset>
            <legend>Feedback</legend>
            <div>
                <label>Comments:</label>
            </div>
            <div class="comment">
                <jsp:getProperty name="surveyData" property="comments" />
            </div>
        </fieldset>
      
    </div>
</body>
</html>
