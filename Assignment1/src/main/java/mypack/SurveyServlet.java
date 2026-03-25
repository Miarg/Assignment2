/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package mypack;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.RequestDispatcher;

/**
 *
 * @author hwsch
 */
@WebServlet(name = "SurveyServlet", urlPatterns = {"/SurveyServlet"})
public class SurveyServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        SurveyBean bean = new SurveyBean();
        
        bean.setFull_name(request.getParameter("full_name"));
        bean.setEmail(request.getParameter("email"));
        bean.setPhone(request.getParameter("phone"));
        bean.setGender(request.getParameter("gender"));
        bean.setQualification(request.getParameter("qualification"));
        bean.setEmployment(request.getParameter("employment"));
        String[] skillsArr = request.getParameterValues("skills");
        bean.setSkills(skillsArr != null ? String.join(", ", skillsArr) : "");
        bean.setResume(request.getParameter("resume"));
        bean.setComments(request.getParameter("comments"));

        try {
            bean.setAge(Integer.parseInt(request.getParameter("age")));
            bean.setProficiency(Integer.parseInt(request.getParameter("proficiency")));
        } catch (NumberFormatException e) {}


        if (bean.saveSurvey()) {
            request.setAttribute("surveyData", bean);
            RequestDispatcher rd = request.getRequestDispatcher("display.jsp");
            rd.forward(request, response);
        } else {
            response.sendRedirect("error.jsp");
        }
        }
}

