package com.profile;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

//jdbc operation: insert, retrieve, search
public class ProfileDAO {

    //insert new profile
    public void insert(ProfileBean p) throws SQLException {
        String sql = "INSERT INTO Profile (studentID, name, programme, email, hobbies, introduction) "
                   + "VALUES (?, ?, ?, ?, ?, ?)"; //? is placeholder
        try (Connection con = DBConnection.getConnection(); //open the connection
             PreparedStatement ps = con.prepareStatement(sql)) { //send sql template to db
            ps.setString(1, p.getStudentID()); //placeholder 1 for id... etc
            ps.setString(2, p.getName());
            ps.setString(3, p.getProgramme());
            ps.setString(4, p.getEmail());
            ps.setString(5, p.getHobbies());
            ps.setString(6, p.getIntroduction());
            ps.executeUpdate(); //run insert
        }
    }

    //select all profile
    public List<ProfileBean> getAll() throws SQLException {
        String sql = "SELECT * FROM Profile ORDER BY name"; //sorted alphabetically by name
        List<ProfileBean> list = new ArrayList<>();
        try (Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery()) { // run the query,return ResultSet
                //rs.next()move to the next row
                //map(rs) converts into ProfileBean, add it to the list
                while (rs.next()) list.add(map(rs)); 
        }
        return list;
    }

    //select profile by student id
    public ProfileBean getById(String id) throws SQLException {
        String sql = "SELECT * FROM Profile WHERE studentID = ?"; //insert id
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return map(rs); //run the query, if exist convert and return
            }
        }
        return null;
    }

    //search by id or name
    public List<ProfileBean> search(String searchBy, String keyword) throws SQLException {
        //decide which column to search (id/name)
        String column = "studentID".equals(searchBy) ? "studentID" : "name";
        String sql = "SELECT * FROM Profile WHERE UPPER(" + column + ") LIKE ? ORDER BY name";
        List<ProfileBean> list = new ArrayList<>();
        try (Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)) {
                ps.setString(1, "%" + keyword.trim().toUpperCase() + "%");
                try (ResultSet rs = ps.executeQuery()) {
                    while (rs.next()) list.add(map(rs));
                }
        }
        return list;
    }

    //update profile
    public boolean update(ProfileBean p) throws SQLException {
        String sql = "UPDATE Profile SET name = ?, programme = ?, email = ?, hobbies = ?, introduction = ?"
                + "WHERE studentID = ?";
        try (Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, p.getName());
            ps.setString(2, p.getProgramme());
            ps.setString(3, p.getEmail());
            ps.setString(4, p.getHobbies());
            ps.setString(5, p.getIntroduction());
            ps.setString(6, p.getStudentID());
            return ps.executeUpdate() > 0;
        }
    }
    
    //delete profile
    public boolean delete(String studentID) throws SQLException {
        String sql = "DELETE FROM Profile WHERE studentID = ?";
        try(Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, studentID);
            return ps.executeUpdate() > 0;
        }
    }
    
    //convert a row into a ProfileBean
    private ProfileBean map(ResultSet rs) throws SQLException {
        return new ProfileBean(
            rs.getString("studentID"),
            rs.getString("name"),
            rs.getString("programme"),
            rs.getString("email"),
            rs.getString("hobbies"),
            rs.getString("introduction"));
    }
}