<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.profile.ProfileBean"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Edit Profile</title>
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <style>
            @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap');
            * { box-sizing: border-box; margin: 0; padding: 0; }
            body {
                font-family: 'Poppins', sans-serif;
                background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                min-height: 100vh; display: flex; align-items: center; justify-content: center; padding: 20px;
            }
            .container { width: 100%; max-width: 550px; background: #fff; padding: 40px; border-radius: 15px; box-shadow: 0 15px 30px rgba(0,0,0,0.2); }
            h2 { text-align: center; color: #333; margin-bottom: 30px; font-weight: 600; font-size: 24px; }
            .form-group { margin-bottom: 20px; }
            label { display: block; font-weight: 600; margin-bottom: 8px; color: #555; font-size: 14px; }
            input[type="text"], input[type="email"], textarea {
                width: 100%; padding: 12px 15px; border: 1px solid #ddd; border-radius: 8px;
                font-family: 'Poppins', sans-serif; font-size: 14px; transition: all 0.3s ease; background: #f9f9f9;
            }
            input:focus, textarea:focus { border-color: #667eea; background: #fff; outline: none; box-shadow: 0 0 8px rgba(102,126,234,.3); }
            input[readonly] { background: #eee; color: #888; cursor: not-allowed; }
            .hint { font-size: 12px; color: #999; margin-top: 4px; }
            textarea { resize: vertical; min-height: 100px; }
            button {
                width: 100%; padding: 14px; background: linear-gradient(to right, #667eea, #764ba2); color: #fff;
                border: none; border-radius: 8px; font-size: 16px; font-weight: 600; cursor: pointer;
                transition: transform .2s, box-shadow .2s; margin-top: 10px; font-family: inherit;
            }
            button:hover { transform: translateY(-2px); box-shadow: 0 5px 15px rgba(118,75,162,.4); }
            .link-back { display:block; text-align:center; margin-top:18px; color:#667eea; font-weight:600; font-size:14px; text-decoration:none; }
            .link-back:hover { text-decoration: underline; }
            .error-box { background:#fff5f5; border-left:4px solid #e53e3e; color:#c53030; padding:15px 20px; border-radius:0 8px 8px 0; margin-bottom:20px; font-size:14px; }
        </style>
    </head>

    <body>
        <%! //jsp declaration, make esc reusable
            private String esc(String s) {
                if (s == null) return "";
                return s.replace("&","&amp;").replace("<","&lt;").replace(">","&gt;").replace("\"","&quot;").replace("'","&#39;");
            }
        %>
        
        <% //read data passed by servlet
            ProfileBean p = (ProfileBean) request.getAttribute("profile");
            String error = (String) request.getAttribute("error");
        %>

        <div class="container">
            <h2>Edit Profile</h2>

            <!--display error message-->
            <% if (error != null) { %>
                <div class="error-box"><%= esc(error) %></div>
            <% } %>

            <% if (p == null) { %> <!--profile not found-->
                <a class="link-back" href="ProfileServlet?action=view">&larr; Back to All Profiles</a>
            <% } 
            else { %>
                <form action="ProfileServlet" method="post"> <!--submits as an HTTP POST, trigger ProfileServlet.doPost()-->
                    <input type="hidden" name="action" value="update">

                    <div class="form-group">
                        <label>Student ID</label>
                        <input type="text" name="studentId" value="<%= esc(p.getStudentID()) %>" readonly>
                        <div class="hint">Student ID is the record key and cannot be changed.</div>
                    </div>

                    <div class="form-group">
                        <label>Full Name</label>
                        <input type="text" name="name" value="<%= esc(p.getName()) %>" required>
                    </div>

                    <div class="form-group">
                        <label>Programme</label>
                        <input type="text" name="programme" value="<%= esc(p.getProgramme()) %>" required>
                    </div>

                    <div class="form-group">
                        <label>Email Address</label>
                        <input type="email" name="email" value="<%= esc(p.getEmail()) %>" required>
                    </div>

                    <div class="form-group">
                        <label>Hobbies</label>
                        <input type="text" name="hobbies" value="<%= esc(p.getHobbies()) %>" required>
                    </div>

                    <div class="form-group">
                        <label>Short Self-Introduction</label>
                        <textarea name="introduction" required><%= esc(p.getIntroduction()) %></textarea>
                    </div>

                    <button type="submit">Save Changes</button>
                </form>
                <a class="link-back" href="ProfileServlet?action=view">Cancel</a>
            <% } %>
        </div>
    </body>
</html>
