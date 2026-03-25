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

/**
 *
 * @author hwsch
 */
@WebServlet(name = "EditSurveyServlet", urlPatterns = {"/EditSurveyServlet"})
public class EditSurveyServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String email = request.getParameter("email");
        SurveyBean bean = new SurveyBean();
        
        if (bean.retrieveSurvey(email)) {
            request.setAttribute("surveyData", bean);
            request.getRequestDispatcher("editSurvey.jsp").forward(request, response);
        } else {
            response.sendRedirect("error.jsp");
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        SurveyBean bean = new SurveyBean();
        
        bean.setFull_name(request.getParameter("full_name"));
        bean.setEmail(request.getParameter("email"));
        bean.setPhone(request.getParameter("phone"));
        bean.setAge(Integer.parseInt(request.getParameter("age")));
        bean.setGender(request.getParameter("gender"));
        bean.setQualification(request.getParameter("qualification"));
        bean.setEmployment(request.getParameter("employment"));
        String[] skillsArr = request.getParameterValues("skills");
        bean.setSkills(skillsArr != null ? String.join(", ", skillsArr) : "");
        bean.setProficiency(Integer.parseInt(request.getParameter("proficiency")));
        bean.setResume(request.getParameter("resume"));
        bean.setComments(request.getParameter("comments"));

        if (bean.updateSurvey()) {
            response.sendRedirect("confirmation.jsp");
        } else {
            response.sendRedirect("error.jsp");
        }
    }

}
