package com.mycompany.blooddonation.dao;

import com.blooddonation.model.Donor;
import com.blooddonation.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class DonorDAO {

    // ================= INSERT DONOR =================
    public boolean addDonor(Donor donor) {
        boolean status = false;

        try {
            Connection con = DBConnection.getConnection();

            String sql = "INSERT INTO donors(user_id, name, email, contact, address, blood_group, units, age, dob, hospital, status) VALUES(?,?,?,?,?,?,?,?,?,?,?)";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, donor.getUserId());
            ps.setString(2, donor.getName());
            ps.setString(3, donor.getEmail());
            ps.setString(4, donor.getContact());
            ps.setString(5, donor.getAddress());
            ps.setString(6, donor.getBloodGroup());
            ps.setInt(7, donor.getUnits());
            ps.setInt(8, donor.getAge());
            ps.setString(9, donor.getDob());
            ps.setString(10, donor.getHospital());
            ps.setString(11, "Pending");

            status = ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    // ================= GET ALL DONORS =================
    public List<Donor> getAllDonors() {
        List<Donor> list = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();
            String sql = "SELECT * FROM donors";

            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Donor d = new Donor();

                d.setId(rs.getInt("id"));
                d.setName(rs.getString("name"));
                d.setEmail(rs.getString("email"));
                d.setBloodGroup(rs.getString("blood_group"));
                d.setUnits(rs.getInt("units"));
                d.setHospital(rs.getString("hospital"));
                d.setStatus(rs.getString("status"));

                list.add(d);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // ================= UPDATE DONOR STATUS =================
    public boolean updateStatus(int id, String statusValue) {
        boolean status = false;

        try {
            Connection con = DBConnection.getConnection();
            String sql = "UPDATE donors SET status=? WHERE id=?";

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