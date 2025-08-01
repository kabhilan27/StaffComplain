package com.complaints;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class ComplaintDBUtil {

    private static final String INSERT_COMPLAINT_SQL = "INSERT INTO complaints (complainantName, complainantEmail, complaintDetails, complaintCategory, complaintDate, status) VALUES (?, ?, ?, ?, ?, ?)";
    private static final String SELECT_COMPLAINT_BY_ID_SQL = "SELECT * FROM complaints WHERE id=?";
    private static final String SELECT_ALL_COMPLAINTS_SQL = "SELECT * FROM complaints";
    private static final String UPDATE_COMPLAINT_SQL = "UPDATE complaints SET complainantName=?, complainantEmail=?, complaintDetails=?, complaintCategory=?, complaintDate=?, status=? WHERE id=?";
    private static final String DELETE_COMPLAINT_SQL = "DELETE FROM complaints WHERE id=?";

    // Method to insert a new complaint
    public void insertComplaint(Complaint complaint) throws SQLException {
        try (Connection conn = DBConnect.getConnection();
             PreparedStatement preparedStatement = conn.prepareStatement(INSERT_COMPLAINT_SQL)) {
            preparedStatement.setString(1, complaint.getComplainantName());
            preparedStatement.setString(2, complaint.getComplainantEmail());
            preparedStatement.setString(3, complaint.getComplaintDetails());
            preparedStatement.setString(4, complaint.getComplaintCategory());
            preparedStatement.setString(5, complaint.getComplaintDate());
            preparedStatement.setString(6, complaint.getStatus());

            preparedStatement.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    // Method to update an existing complaint
    public boolean updateComplaint(Complaint complaint) throws SQLException {
        boolean rowUpdated;
        try (Connection conn = DBConnect.getConnection();
             PreparedStatement preparedStatement = conn.prepareStatement(UPDATE_COMPLAINT_SQL)) {
            preparedStatement.setString(1, complaint.getComplainantName());
            preparedStatement.setString(2, complaint.getComplainantEmail());
            preparedStatement.setString(3, complaint.getComplaintDetails());
            preparedStatement.setString(4, complaint.getComplaintCategory());
            preparedStatement.setString(5, complaint.getComplaintDate());
            preparedStatement.setString(6, complaint.getStatus());
            preparedStatement.setInt(7, complaint.getId());

            rowUpdated = preparedStatement.executeUpdate() > 0;
        }
        return rowUpdated;
    }

    // Method to select a complaint by its ID
    public Complaint selectComplaint(int id) {
        Complaint complaint = null;
        try (Connection conn = DBConnect.getConnection();
             PreparedStatement preparedStatement = conn.prepareStatement(SELECT_COMPLAINT_BY_ID_SQL)) {
            preparedStatement.setInt(1, id);
            ResultSet rs = preparedStatement.executeQuery();

            while (rs.next()) {
                String complainantName = rs.getString("complainantName");
                String complainantEmail = rs.getString("complainantEmail");
                String complaintDetails = rs.getString("complaintDetails");
                String complaintCategory = rs.getString("complaintCategory");
                String complaintDate = rs.getString("complaintDate");
                String status = rs.getString("status");

                complaint = new Complaint(id, complainantName, complainantEmail, complaintDetails, complaintCategory, complaintDate, status);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return complaint;
    }

    // Method to select all complaints
    public List<Complaint> selectAllComplaints() {
        List<Complaint> complaints = new ArrayList<>();
        try (Connection conn = DBConnect.getConnection();
             PreparedStatement preparedStatement = conn.prepareStatement(SELECT_ALL_COMPLAINTS_SQL)) {
            ResultSet rs = preparedStatement.executeQuery();

            while (rs.next()) {
                int id = rs.getInt("id");
                String complainantName = rs.getString("complainantName");
                String complainantEmail = rs.getString("complainantEmail");
                String complaintDetails = rs.getString("complaintDetails");
                String complaintCategory = rs.getString("complaintCategory");
                String complaintDate = rs.getString("complaintDate");
                String status = rs.getString("status");

                complaints.add(new Complaint(id, complainantName, complainantEmail, complaintDetails, complaintCategory, complaintDate, status));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return complaints;
    }

    // Method to delete a complaint
    public boolean deleteComplaint(int id) throws SQLException {
        boolean rowDeleted;
        try (Connection conn = DBConnect.getConnection();
             PreparedStatement preparedStatement = conn.prepareStatement(DELETE_COMPLAINT_SQL)) {
            preparedStatement.setInt(1, id);
            rowDeleted = preparedStatement.executeUpdate() > 0;
        }
        return rowDeleted;
    }
}
