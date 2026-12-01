<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List, com.profile.ProfileBean"%>
<!DOCTYPE html>
<html>
    <head>
        <title>All Profiles</title>
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <style>
            @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap');
            * { box-sizing: border-box; margin: 0; padding: 0; }
            body { font-family: 'Poppins', sans-serif; background: #eef2f6; padding: 30px 20px; }
            .wrapper { max-width: 1000px; margin: 0 auto; }
            .header {
                background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                color: #fff; padding: 30px 35px; border-radius: 15px 15px 0 0;
                display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 15px;
            }
            .header h2 { font-size: 24px; font-weight: 600; }
            .header p { font-size: 13px; opacity: .85; }
            .btn {
                display: inline-block; padding: 10px 22px; background: #fff; color: #667eea;
                border: 2px solid #fff; border-radius: 8px; font-weight: 600; font-size: 14px;
                text-decoration: none; cursor: pointer; font-family: inherit; transition: all .3s;
            }
            .btn:hover { background: transparent; color: #fff; }
            .panel { background: #fff; padding: 30px 35px; border-radius: 0 0 15px 15px; box-shadow: 0 15px 35px rgba(0,0,0,.1); }

            /* search bar */
            .search-form { display: flex; gap: 10px; margin-bottom: 25px; flex-wrap: wrap; }
            .search-form select, .search-form input[type=text] {
                padding: 12px 15px; border: 1px solid #ddd; border-radius: 8px;
                font-family: inherit; font-size: 14px; background: #f9f9f9;
            }
            .search-form input[type=text] { flex: 1; min-width: 200px; }
            .search-form select:focus, .search-form input:focus {
                border-color: #667eea; outline: none; background: #fff; box-shadow: 0 0 8px rgba(102,126,234,.3);
            }
            .btn-search {
                padding: 12px 25px; border: none; border-radius: 8px; color: #fff; font-weight: 600;
                font-family: inherit; font-size: 14px; cursor: pointer;
                background: linear-gradient(to right, #667eea, #764ba2);
            }
            .btn-clear {
                padding: 12px 20px; border-radius: 8px; border: 2px solid #667eea; color: #667eea;
                text-decoration: none; font-weight: 600; font-size: 14px;
            }
            .btn-clear:hover { background: #667eea; color: #fff; }

            .result-info { font-size: 13px; color: #777; margin-bottom: 15px; }
            .error-box { background:#fff5f5; border-left:4px solid #e53e3e; color:#c53030; padding:15px 20px; border-radius:0 8px 8px 0; margin-bottom:20px; font-size:14px; }

            /* table */
            .table-wrap { overflow-x: auto; }
            table { width: 100%; border-collapse: collapse; font-size: 14px; }
            th { text-align: left; padding: 12px 14px; background: #f8faff; color: #667eea;
                 font-size: 12px; text-transform: uppercase; letter-spacing: .5px; border-bottom: 2px solid #e5e9f5; }
            td { padding: 14px; border-bottom: 1px solid #eee; color: #333; vertical-align: top; }
            tr:hover td { background: #fafbff; }
            .avatar-sm { display:inline-flex; width:34px; height:34px; border-radius:50%; align-items:center; justify-content:center;
                         background: linear-gradient(135deg,#667eea,#764ba2); color:#fff; font-weight:600; margin-right:10px; }
            .name-cell { display:flex; align-items:center; font-weight:600; }
            .actions { white-space: nowrap; }
            .actions form { display: inline-block; margin: 0; }

            .btn-action {
                display: inline-flex; align-items: center; gap: 5px;
                padding: 7px 14px; margin-right: 4px;
                border-radius: 20px; border: 1.5px solid;
                font-family: inherit; font-size: 12px; font-weight: 600;
                text-decoration: none; cursor: pointer; background: #fff;
                transition: all .2s ease;
            }
            .btn-action svg { width: 13px; height: 13px; fill: none; stroke: currentColor; stroke-width: 2;
                              stroke-linecap: round; stroke-linejoin: round; }
            .btn-action:hover { transform: translateY(-2px); box-shadow: 0 4px 10px rgba(0,0,0,.15); }

            .btn-view   { color: #667eea; border-color: #667eea; }
            .btn-view:hover   { background: #667eea; color: #fff; }

            .btn-edit   { color: #d69e2e; border-color: #d69e2e; }
            .btn-edit:hover   { background: #d69e2e; color: #fff; }

            .btn-delete { color: #e53e3e; border-color: #e53e3e; }
            .btn-delete:hover { background: #e53e3e; color: #fff; }
            .empty { text-align:center; padding:50px 0; color:#999; }
            mark { background:#fff3b0; padding:0 2px; border-radius:3px; }
        </style>
    </head>
    
    <body>
        <%!
            private String esc(String s) {
                if (s == null) return "";
                return s.replace("&","&amp;").replace("<","&lt;").replace(">","&gt;").replace("\"","&quot;").replace("'","&#39;");
            }
        %>

        <%
            List<ProfileBean> profile = (List<ProfileBean>) request.getAttribute("profiles");
            String error    = (String) request.getAttribute("error");
            String message = (String) request.getAttribute("error");
            String keyword  = (String) request.getAttribute("keyword");
            String searchBy = (String) request.getAttribute("searchBy");
            if (keyword == null) keyword = "";
            if (searchBy == null) searchBy = "name";
        %>
    
        <!--<div class="wrapper">-->
            <div class="header">
                <div>
                    <h2>Student Profiles</h2>
                    <p>Browse and search all saved profiles</p>
                </div>
                <a href="index.html" class="btn">+ New Profile</a>
            </div>

            <div class="panel">
                <!-- search feature -->
                <form class="search-form" action="ProfileServlet" method="get">
                    <input type="hidden" name="action" value="search">
                    <select name="searchBy">
                        <option value="name" <%= "name".equals(searchBy) ? "selected" : "" %>>Name</option>
                        <option value="studentID" <%= "studentID".equals(searchBy) ? "selected" : "" %>>Student ID</option>
                    </select>
                    <input type="text" name="keyword" placeholder="Type a name or student ID..." value="<%= esc(keyword) %>">
                    <button type="submit" class="btn-search">Search</button>
                    <% if (!keyword.isEmpty()) { %><a href="ProfileServlet?action=view" class="btn-clear">Clear</a><% } %>
                </form>

                <% if (message != null) { %>
                <div class="success-box">&#10003; <%= esc(message) %></div>
                <% } %>

                <% if (error != null) { %>
                    <div class="error-box"><%= esc(error) %></div>
                <% } %>

                <% if (profile != null) { %>
                    <div class="result-info">
                        <%= profile.size() %> profile(s) found
                        <% if (!keyword.isEmpty()) { %> for "<strong><%= esc(keyword) %></strong>" in <%= "studentID".equals(searchBy) ? "Student ID" : "Name" %><% } %>
                    </div>

                    <% if (profile.isEmpty()) { %>
                        <div class="empty">No profiles found.</div>
                    <% } else { %>

                    <div class="table-wrap">
                        <table>
                            <thead>
                                <tr><th>#</th><th>Name</th><th>Student ID</th><th>Programme</th><th>Email</th><th>Hobbies</th><th></th></tr>
                            </thead>

                            <tbody>
                            <% int i = 1; for (ProfileBean p : profile) { %>

                                <tr>
                                    <td><%= i++ %></td>
                                    <td><div class="name-cell"><span class="avatar-sm"><%= esc(p.getName().substring(0,1).toUpperCase()) %></span><%= esc(p.getName()) %></div></td>
                                    <td><%= esc(p.getStudentID()) %></td>
                                    <td><%= esc(p.getProgramme()) %></td>
                                    <td><%= esc(p.getEmail()) %></td>
                                    <td><%= esc(p.getHobbies()) %></td>
                                    <td class="actions">
                                        <a class="btn-action btn-view" href="ProfileServlet?action=detail&id=<%= java.net.URLEncoder.encode(p.getStudentID(), "UTF-8") %>">
                                            <svg viewBox="0 0 24 24"><path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/><circle cx="12" cy="12" r="3"/></svg>
                                            View
                                        </a>

                                        <a class="btn-action btn-edit" href="ProfileServlet?action=edit&id=<%= java.net.URLEncoder.encode(p.getStudentID(), "UTF-8") %>">
                                            <svg viewBox="0 0 24 24"><path d="M12 20h9"/><path d="M16.5 3.5a2.1 2.1 0 0 1 3 3L7 19l-4 1 1-4z"/></svg>
                                            Edit
                                        </a>

                                        <form action="ProfileServlet" method="post"
                                              onsubmit="return confirm('Delete profile of <%= esc(p.getName()).replace("\\","\\\\").replace("&#39;","\\'") %>? This cannot be undone.');">
                                            <input type="hidden" name="action" value="delete">
                                            <input type="hidden" name="id" value="<%= esc(p.getStudentID()) %>">
                                            <button type="submit" class="btn-action btn-delete">
                                                <svg viewBox="0 0 24 24"><polyline points="3 6 5 6 21 6"/><path d="M19 6l-1 14H6L5 6"/><path d="M10 11v6M14 11v6"/><path d="M9 6V4h6v2"/></svg>
                                                Delete
                                            </button>
                                        </form>
                                    </td>

                                </tr>

                            <% } %>
                            </tbody>

                        </table>
                    </div>
                    <% } %>
                <% } %>
            </div>
        <!--</div>-->
            
    </body>
</html>
