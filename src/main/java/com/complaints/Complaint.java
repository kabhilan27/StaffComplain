package com.complaints;

public class Complaint {
    
    private int id;
    private String complainantName;
    private String complainantEmail;
    private String complaintDetails;
    private String complaintCategory;
    private String complaintDate;
    private String status;

    // Constructor including id
    public Complaint(int id, String complainantName, String complainantEmail, String complaintDetails, String complaintCategory, String complaintDate, String status) {
        this.id = id;
        this.complainantName = complainantName;
        this.complainantEmail = complainantEmail;
        this.complaintDetails = complaintDetails;
        this.complaintCategory = complaintCategory;
        this.complaintDate = complaintDate;
        this.status = status;
    }

    // Constructor without id
    public Complaint(String complainantName, String complainantEmail, String complaintDetails, String complaintCategory, String complaintDate, String status) {
        this.complainantName = complainantName;
        this.complainantEmail = complainantEmail;
        this.complaintDetails = complaintDetails;
        this.complaintCategory = complaintCategory;
        this.complaintDate = complaintDate;
        this.status = status;
    }

    // Getters
    public int getId() {
        return id;
    }

    public String getComplainantName() {
        return complainantName;
    }

    public String getComplainantEmail() {
        return complainantEmail;
    }

    public String getComplaintDetails() {
        return complaintDetails;
    }

    public String getComplaintCategory() {
        return complaintCategory;
    }

    public String getComplaintDate() {
        return complaintDate;
    }

    public String getStatus() {
        return status;
    }
}
