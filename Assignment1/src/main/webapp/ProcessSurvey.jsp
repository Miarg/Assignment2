<%-- 
    Document   : ProcessSurvey
    Created on : Mar 8, 2026, 7:38:39 PM
    Author     : hwsch
--%>

<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
    
<jsp:useBean id="surveyData" class="mypack.SurveyBean" scope="request" />

<jsp:setProperty name="surveyData" property="*" />

<jsp:forward page="DisplaySurvey.jsp" />
