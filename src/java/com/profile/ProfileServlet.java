package com.profile;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "ProfileServlet", urlPatterns = {"/ProfileServlet"})
public class ProfileServlet extends HttpServlet {

    private final ProfileDAO dao = new ProfileDAO();

    //POST (controller)
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");

        //deleteProfile()
        if ("delete".equals(action)) {
            deleteProfile(request, response);
        } 
        //updateProfile()
        else if ("update".equals(action)) {
            updateProfile(request, response);
        } 
        //createProfile()
        else {
            createProfile(request, response);
        }
    }

    //readForm()
    private ProfileBean readForm(HttpServletRequest request) {
        ProfileBean p = new ProfileBean();
        p.setStudentID(request.getParameter("studentId").trim());
        p.setName(request.getParameter("name").trim());
        p.setProgramme(request.getParameter("programme").trim());
        p.setEmail(request.getParameter("email").trim());
        p.setHobbies(request.getParameter("hobbies").trim());
        p.setIntroduction(request.getParameter("introduction").trim());
        return p;
    }

    //createProfile()
    private void createProfile(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ProfileBean profile = readForm(request);
        try {
            //receive POST, build bean, insert to dao.insert 
            dao.insert(profile);
            request.setAttribute("profile", profile);
        } catch (SQLException e) {
            request.setAttribute("error", friendlyError(e, profile));
        }
        //put bean in request scope, profile.jsp show the saved profile
        forward("profile.jsp", request, response);
    }

    //updateProfile()
    private void updateProfile(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ProfileBean profile = readForm(request);
        try {
            //update profile
            if (dao.update(profile)) {
                response.sendRedirect(request.getContextPath() + "/ProfileServlet?action=view&msg=updated");
                return;
            }
            //update failed
            request.setAttribute("error", "Profile not found. It may have been deleted.");
        } 
        catch (SQLException e) {
            request.setAttribute("error", friendlyError(e, profile));
        }
        
        request.setAttribute("profile", profile);
        forward("editProfile.jsp", request, response);
    }

    //deleteProfile()
    private void deleteProfile(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try { //delete by id
            boolean ok = dao.delete(request.getParameter("id"));
            response.sendRedirect(request.getContextPath()
                    + "/ProfileServlet?action=view&msg=" + (ok ? "deleted" : "notfound"));
        } catch (SQLException e) {
            request.setAttribute("error", "Database error: " + e.getMessage());
            forward("viewProfile.jsp", request, response);
        }
    }

    //doGet() (view / search / detail / edit / flash messages)
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        
        String action = request.getParameter("action");
        if (action == null) action = "view";

        try { //show one profile
            if ("detail".equals(action)) {
                ProfileBean p = dao.getById(request.getParameter("id"));
                if (p == null) request.setAttribute("error", "Profile not found.");
                else request.setAttribute("profile", p);
                //retrieve one profile to profile.jsp
                forward("profile.jsp", request, response);
                return;
            }

            //show edit form
            if ("edit".equals(action)) {
                ProfileBean p = dao.getById(request.getParameter("id"));
                if (p == null) request.setAttribute("error", "Profile not found.");
                else request.setAttribute("profile", p);
                //edit at editProfile.jsp
                forward("editProfile.jsp", request, response);
                return;
            }

            //view / search
            String keyword  = request.getParameter("keyword");
            String searchBy = request.getParameter("searchBy");
            List<ProfileBean> list;

            if (keyword != null && !keyword.trim().isEmpty()) {
                //if keyword exist
                list = dao.search(searchBy, keyword);
            } 
            else { //if not exist display all
                list = dao.getAll();
            }
            
            request.setAttribute("profiles", list);
            request.setAttribute("keyword", keyword == null ? "" : keyword.trim());
            request.setAttribute("searchBy", searchBy == null ? "name" : searchBy);

            // success message after update / delete 
            String msg = request.getParameter("msg");
            if ("updated".equals(msg))       request.setAttribute("message", "Profile updated successfully.");
            else if ("deleted".equals(msg))  request.setAttribute("message", "Profile deleted successfully.");
            else if ("notfound".equals(msg)) request.setAttribute("error", "Profile not found. It may already be deleted.");

        } catch (SQLException e) {
            request.setAttribute("error", "Database error: " + e.getMessage());
        }
        //display
        forward("viewProfile.jsp", request, response);
    }

    //helper
    private String friendlyError(SQLException e, ProfileBean p) {
        if ("23505".equals(e.getSQLState()))
            return "Student ID " + p.getStudentID() + " already exists. Please use a different ID.";
        if ("22001".equals(e.getSQLState()))
            return "One of your inputs is too long (introduction max 500 characters, hobbies max 255).";
        return "Database error: " + e.getMessage();
    }

    private void forward(String page, HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        RequestDispatcher d = req.getRequestDispatcher(page);
        d.forward(req, resp);
    }
}