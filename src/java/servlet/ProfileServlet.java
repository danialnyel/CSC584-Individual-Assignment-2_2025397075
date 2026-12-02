package servlet;

import java.io.IOException;
import java.net.URLEncoder;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.ProfileBean;

@WebServlet(name = "ProfileServlet", urlPatterns = {"/ProfileServlet"})
public class ProfileServlet extends HttpServlet {

    private static final String DB_URL = "jdbc:derby://localhost:1527/StudentProfilesDB";
    private static final String DB_USER = "app";
    private static final String DB_PASS = "app";

    private Connection getConnection() throws SQLException, ClassNotFoundException {
        Class.forName("org.apache.derby.jdbc.ClientDriver");
        return DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
    }

    
    public static String esc(String s) {
        if (s == null) return "";
        return s.replace("&", "&amp;").replace("<", "&lt;")
                .replace(">", "&gt;").replace("\"", "&quot;");
    }

    private static String limit(String s, int max) {
        if (s == null) return "";
        s = s.trim();
        return s.length() > max ? s.substring(0, max) : s;
    }

    private ProfileBean readBean(HttpServletRequest request) {
        ProfileBean p = new ProfileBean();
        p.setStudentID(limit(request.getParameter("studentId"), 20));
        p.setName(limit(request.getParameter("name"), 100));
        p.setProgramme(limit(request.getParameter("programme"), 100));
        p.setEmail(limit(request.getParameter("email"), 100));
        p.setHobbies(limit(request.getParameter("hobbies"), 255));
        p.setIntroduction(limit(request.getParameter("intro"), 500));
        return p;
    }

    private ProfileBean fromRow(ResultSet rs) throws SQLException {
        return new ProfileBean(
                rs.getString("studentID"), rs.getString("name"),
                rs.getString("programme"), rs.getString("email"),
                rs.getString("hobbies"), rs.getString("introduction"));
    }

    private ProfileBean findById(Connection con, String id) throws SQLException {
        if (id == null) return null;
        try (PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM Profile WHERE studentID = ?")) {
            ps.setString(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? fromRow(rs) : null;
            }
        }
    }

    private List<ProfileBean> findAll(Connection con, String q) throws SQLException {
        List<ProfileBean> list = new ArrayList<>();
        String sql;
        boolean search = (q != null && !q.trim().isEmpty());
        if (search) {
            sql = "SELECT * FROM Profile WHERE LOWER(studentID) LIKE ? "
                + "OR LOWER(name) LIKE ? ORDER BY name";
        } else {
            sql = "SELECT * FROM Profile ORDER BY name";
        }
        try (PreparedStatement ps = con.prepareStatement(sql)) {
            if (search) {
                String like = "%" + q.trim().toLowerCase() + "%";
                ps.setString(1, like);
                ps.setString(2, like);
            }
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) list.add(fromRow(rs));
            }
        }
        return list;
    }

    private void insert(Connection con, ProfileBean p) throws SQLException {
        try (PreparedStatement ps = con.prepareStatement(
                "INSERT INTO Profile (studentID, name, programme, email, hobbies, introduction) "
              + "VALUES (?, ?, ?, ?, ?, ?)")) {
            ps.setString(1, p.getStudentID());
            ps.setString(2, p.getName());
            ps.setString(3, p.getProgramme());
            ps.setString(4, p.getEmail());
            ps.setString(5, p.getHobbies());
            ps.setString(6, p.getIntroduction());
            ps.executeUpdate();
        }
    }

    private void update(Connection con, ProfileBean p) throws SQLException {
        try (PreparedStatement ps = con.prepareStatement(
                "UPDATE Profile SET name = ?, programme = ?, email = ?, hobbies = ?, "
              + "introduction = ? WHERE studentID = ?")) {
            ps.setString(1, p.getName());
            ps.setString(2, p.getProgramme());
            ps.setString(3, p.getEmail());
            ps.setString(4, p.getHobbies());
            ps.setString(5, p.getIntroduction());
            ps.setString(6, p.getStudentID());
            ps.executeUpdate();
        }
    }

    private void delete(Connection con, String id) throws SQLException {
        try (PreparedStatement ps = con.prepareStatement(
                "DELETE FROM Profile WHERE studentID = ?")) {
            ps.setString(1, id);
            ps.executeUpdate();
        }
    }

    private void forward(HttpServletRequest request, HttpServletResponse response,
                         String page) throws ServletException, IOException {
        request.getRequestDispatcher(page).forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");
        if (action == null) action = "save";

        try (Connection con = getConnection()) {
            if ("delete".equals(action)) {
                delete(con, request.getParameter("studentId"));
                response.sendRedirect("ProfileServlet?action=list&msg=deleted");
                return;
            }

            ProfileBean p = readBean(request);
            if (p.getStudentID().isEmpty() || p.getName().isEmpty()) {
                request.setAttribute("error", "Student ID and Name are required.");
                forward(request, response, "profile.jsp");
                return;
            }

            String msg;
            if ("update".equals(action)) {
                update(con, p);
                msg = "updated";
            } else {
                insert(con, p);
                msg = "saved";
            }
            response.sendRedirect("ProfileServlet?action=view&id="
                    + URLEncoder.encode(p.getStudentID(), "UTF-8") + "&msg=" + msg);

        } catch (SQLException e) {
            if ("23505".equals(e.getSQLState())) {
                request.setAttribute("error", "This Student ID already exists.");
            } else {
                request.setAttribute("error", "Database error: " + e.getMessage());
            }
            forward(request, response, "profile.jsp");
        } catch (ClassNotFoundException e) {
            request.setAttribute("error", "JDBC driver not found: " + e.getMessage());
            forward(request, response, "profile.jsp");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");
        if (action == null) action = "list";

        try (Connection con = getConnection()) {
            if ("view".equals(action)) {
                ProfileBean p = findById(con, request.getParameter("id"));
                if (p == null) {
                    request.setAttribute("error", "Profile not found.");
                } else {
                    request.setAttribute("profile", p);
                }
                forward(request, response, "profile.jsp");

            } else if ("edit".equals(action)) {
                ProfileBean p = findById(con, request.getParameter("id"));
                if (p == null) {
                    request.setAttribute("error", "Profile not found.");
                    forward(request, response, "profile.jsp");
                } else {
                    request.setAttribute("profile", p);
                    forward(request, response, "editProfile.jsp");
                }

            } else {
                String q = request.getParameter("q");
                request.setAttribute("profiles", findAll(con, q));
                request.setAttribute("q", q == null ? "" : q);
                forward(request, response, "viewProfiles.jsp");
            }

        } catch (SQLException | ClassNotFoundException e) {
            request.setAttribute("error", "Database error: " + e.getMessage());
            forward(request, response, "profile.jsp");
        }
    }
}