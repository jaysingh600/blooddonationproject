package com.blooddonation.dao;

import com.blooddonation.model.BloodRequest;
import com.blooddonation.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class RequestDAO {

    // ================= INSERT REQUEST =================
    public boolean addRequest(BloodRequest br) {
        boolean status = false;

        try {
            Connection con = DBConnection.getConnection();

            String sql = "INSERT INTO blood_requests(user_id, name, email, contact, blood_group, units, hospital, reason, status) VALUES(?,?,?,?,?,?,?,?,?)";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, br.getUserId());
            ps.setString(2, br.getName());
            ps.setString(3, br.getEmail());
            ps.setString(4, br.getContact());
            ps.setString(5, br.getBloodGroup());
            ps.setInt(6, br.getUnits());
            ps.setString(7, br.getHospital());
            ps.setString(8, br.getReason());
            ps.setString(9, "Pending");

            status = ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    // ================= GET ALL REQUESTS =================
    public List<BloodRequest> getAllRequests() {
        List<BloodRequest> list = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();
            String sql = "SELECT * FROM blood_requests";

            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                BloodRequest br = new BloodRequest();

                br.setId(rs.getInt("id"));
                br.setName(rs.getString("name"));
                br.setEmail(rs.getString("email"));
                br.setBloodGroup(rs.getString("blood_group"));
                br.setUnits(rs.getInt("units"));
                br.setHospital(rs.getString("hospital"));
                br.setStatus(rs.getString("status"));

                list.add(br);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // ================= GET REQUEST BY EMAIL =================
    public List<BloodRequest> getRequestsByEmail(String email) {
        List<BloodRequest> list = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();
            String sql = "SELECT * FROM blood_requests WHERE email=?";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, email);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                BloodRequest br = new BloodRequest();

                br.setId(rs.getInt("id"));
                br.setBloodGroup(rs.getString("blood_group"));
                br.setUnits(rs.getInt("units"));
                br.setHospital(rs.getString("hospital"));
                br.setStatus(rs.getString("status"));

                list.add(br);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // ================= UPDATE REQUEST STATUS =================
    public boolean updateStatus(int id, String statusValue) {
        boolean status = false;

        try {
            Connection con = DBConnection.getConnection();
            String sql = "UPDATE blood_requests SET status=? WHERE id=?";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, statusValue);
            ps.setInt(2, id);

            status = ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }
}