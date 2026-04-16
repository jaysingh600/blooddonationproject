package com.blooddonation.dao;

import com.blooddonation.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class InventoryDAO {

    // ================= ADD BLOOD (ONLY UPDATE) =================
    public boolean addBlood(String bloodGroup, int units) {
        boolean status = false;

        try {
            Connection con = DBConnection.getConnection();

            String update = "UPDATE blood_inventory SET units_available = units_available + ? WHERE blood_group=?";
            PreparedStatement ps = con.prepareStatement(update);

            ps.setInt(1, units);
            ps.setString(2, bloodGroup);

            status = ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    // ================= REDUCE BLOOD =================
    public boolean reduceBlood(String bloodGroup, int units) {
        boolean status = false;

        try {
            Connection con = DBConnection.getConnection();

            String check = "SELECT units_available FROM blood_inventory WHERE blood_group=?";
            PreparedStatement ps1 = con.prepareStatement(check);
            ps1.setString(1, bloodGroup);
            ResultSet rs = ps1.executeQuery();

            if (rs.next()) {
                int available = rs.getInt("units_available");

                if (available >= units) {
                    String update = "UPDATE blood_inventory SET units_available = units_available - ? WHERE blood_group=?";
                    PreparedStatement ps2 = con.prepareStatement(update);
                    ps2.setInt(1, units);
                    ps2.setString(2, bloodGroup);

                    status = ps2.executeUpdate() > 0;
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    // ================= GET INVENTORY =================
    public ResultSet getInventory() {
        ResultSet rs = null;

        try {
            Connection con = DBConnection.getConnection();
            String sql = "SELECT * FROM blood_inventory";

            PreparedStatement ps = con.prepareStatement(sql);
            rs = ps.executeQuery();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return rs;
    }
}