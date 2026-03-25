package mypack;
import java.io.Serializable;
import java.sql.*;
import java.util.Arrays;

public class SurveyBean implements Serializable {
    private String full_name;
    private String email;
    private String phone;
    private int age;
    private String gender;
    private String qualification;
    private String employment;
    private String[] skills;
    private int proficiency;
    private String resume;
    private String comments;
    
    private final String url = "jdbc:mysql://localhost:3306/mysql?zeroDateTimeBehavior=CONVERT_TO_NULL";
    private final String user = "root";
    private final String password = "@Antonio50";

    public SurveyBean() {}
    
    public Connection getConnection() throws SQLException {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            System.out.println("Connection Error: "+ e);
        }
        return DriverManager.getConnection(url, user, password);
    }

    public boolean saveSurvey() {
        String sql = "INSERT INTO survey_data (full_name, email, phone, age, gender, qualification, employment, skills, proficiency, resume, comments) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, full_name);
            pstmt.setString(2, email);
            pstmt.setString(3, phone);
            pstmt.setInt(4, age);
            pstmt.setString(5, gender);
            pstmt.setString(6, qualification);
            pstmt.setString(7, employment);
            pstmt.setString(8, skills != null ? String.join(",", skills) : "");
            pstmt.setInt(9, proficiency);
            pstmt.setString(10, resume);
            pstmt.setString(11, comments);
            return pstmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            return false;
        }
    }
    
    public boolean updateSurvey() {
        String sql = "UPDATE survey_data SET full_name=?, phone=?, age=?, gender=?, qualification=?, employment=?, skills=?, proficiency=?, resume=?, comments=? WHERE email=?";
        
        try (Connection conn = getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, full_name);
            pstmt.setString(2, phone);
            pstmt.setInt(3, age);
            pstmt.setString(4, gender);
            pstmt.setString(5, qualification);
            pstmt.setString(6, employment);
            pstmt.setString(7, skills != null ? String.join(",", skills) : "");
            pstmt.setInt(8, proficiency);
            pstmt.setString(9, resume);
            pstmt.setString(10, comments);
            pstmt.setString(11, email); 

            return pstmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            return false;
        }
    }
    
    public boolean retrieveSurvey(String email) {
        String sql = "SELECT * FROM survey_data WHERE email = ?";
        
        try (Connection conn = getConnection();
            PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, email);
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    this.full_name = rs.getString("full_name");
                    this.email = rs.getString("email");
                    this.phone = rs.getString("phone");
                    this.age = rs.getInt("age");
                    this.gender = rs.getString("gender");
                    this.qualification = rs.getString("qualification");
                    this.employment = rs.getString("employment");
                    String skillsRaw = rs.getString("skills");
                    this.skills = (skillsRaw != null && !skillsRaw.isEmpty()) ? skillsRaw.split(",") : new String[0];
                    this.proficiency = rs.getInt("proficiency");
                    this.resume = rs.getString("resume");
                    this.comments = rs.getString("comments");
                    return true;
                }
            }
        } catch (SQLException e) {}
        return false;
    }
    
    public String getFull_name() { return full_name; }
    public void setFull_name(String full_name) { this.full_name = full_name; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }

    public int getAge() { return age; }
    public void setAge(int age) { this.age = age; }

    public String getGender() { return gender; }
    public void setGender(String gender) { this.gender = gender; }

    public String getQualification() { return qualification; }
    public void setQualification(String qualification) { this.qualification = qualification; }

    public String getEmployment() { return (employment == null || employment.isEmpty()) ? "Unemployed" : employment; }
    public void setEmployment(String employment) { this.employment = employment; }

    public String[] getSkills() { return skills; }
    public void setSkills(String[] skills) { this.skills = skills; }

    public int getProficiency() { return proficiency; }
    public void setProficiency(int proficiency) { this.proficiency = proficiency; }

    public String getResume() { return (resume == null || resume.isEmpty()) ? "No file uploaded" : resume; }
    public void setResume(String resume) { this.resume = resume; }

    public String getComments() { return (comments == null || comments.isEmpty()) ? "None provided" : comments; }
    public void setComments(String comments) { this.comments = comments; }
}