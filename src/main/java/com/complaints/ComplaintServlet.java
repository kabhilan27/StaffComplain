package com.complaints;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/ComplaintServlet")
public class ComplaintServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private ComplaintDBUtil complaintDBUtil;

    public ComplaintServlet() {
        super();
        this.complaintDBUtil = new ComplaintDBUtil();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getServletPath();

        try {
            switch (action) {
                case "/complaint_new":
                    showNewComplaintForm(request, response);
                    break;
                case "/complaint_insert":
                    insertComplaint(request, response);
                    break;
                case "/complaint_delete":
                    deleteComplaint(request, response);
                    break;
                case "/complaint_edit":
                    showEditComplaintForm(request, response);
                    break;
                case "/complaint_update":
                    updateComplaint(request, response);
                    break;
                default:
                    listComplaints(request, response);
                    break;
            }
        } catch (SQLException ex) {
            throw new ServletException(ex);
        }
    }

    private void showNewComplaintForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        RequestDispatcher dispatcher = request.getRequestDispatcher("complaint-form.jsp");
        dispatcher.forward(request, response);
    }

    private void insertComplaint(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException, ServletException {
        String complainantName = request.getParameter("complainant-name");
        String complainantEmail = request.getParameter("complainant-email");
        String complaintDetails = request.getParameter("complaint-details");
        String complaintCategory = request.getParameter("complaint-category");
        String complaintDate = request.getParameter("complaint-date");
        String status = request.getParameter("status");

        try {
            Complaint newComplaint = new Complaint(complainantName, complainantEmail, complaintDetails, complaintCategory, complaintDate, status);
            complaintDBUtil.insertComplaint(newComplaint);
            request.setAttribute("status", "complaintInserted");
            response.sendRedirect("complaint_list");
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Complaint insertion failed.");
            RequestDispatcher dispatcher = request.getRequestDispatcher("error.jsp");
            dispatcher.forward(request, response);
        }
    }

    private void deleteComplaint(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        complaintDBUtil.deleteComplaint(id);

        HttpSession session = request.getSession();
        session.setAttribute("deleteMessage", "Complaint deleted successfully.");
        response.sendRedirect("complaint_list?success=true");
    }

    private void showEditComplaintForm(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Complaint existingComplaint = complaintDBUtil.selectComplaint(id);
        RequestDispatcher dispatcher = request.getRequestDispatcher("complaint-form.jsp");
        request.setAttribute("complaintInfo", existingComplaint);
        dispatcher.forward(request, response);
    }

    private void updateComplaint(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        String complainantName = request.getParameter("complainant-name");
        String complainantEmail = request.getParameter("complainant-email");
        String complaintDetails = request.getParameter("complaint-details");
        String complaintCategory = request.getParameter("complaint-category");
        String complaintDate = request.getParameter("complaint-date");
        String status = request.getParameter("status");

        Complaint updatedComplaint = new Complaint(id, complainantName, complainantEmail, complaintDetails, complaintCategory, complaintDate, status);
        complaintDBUtil.updateComplaint(updatedComplaint);
        response.sendRedirect("complaint_list");
    }

    private void listComplaints(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException, ServletException {
        List<Complaint> listComplaints = complaintDBUtil.selectAllComplaints();
        request.setAttribute("listComplaints", listComplaints);
        RequestDispatcher dispatcher = request.getRequestDispatcher("complaint-list.jsp");
        dispatcher.forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
