<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.tt.DBConnection" %>

<html>
<head>
<link rel="stylesheet" href="<%= request.getContextPath() %>/css/Style.css">
<link rel="stylesheet" href="css/style.css">  <!-- ✅ FIXED PATH -->
<title>Timetable Tracker</title>
</head>

<body>

<div class="container">
    <h1>✨ Weekly Timetable Tracker ✨</h1>

    <div class="form-box">
        <form action="addTask" method="post">
            <input type="text" name="task" placeholder="Enter Task" required><br>

            <select name="day">
                <option>Monday</option>
                <option>Tuesday</option>
                <option>Wednesday</option>
                <option>Thursday</option>
                <option>Friday</option>
                <option>Saturday</option>
                <option>Sunday</option>
            </select><br>

            <input type="time" name="time" required><br>

            <button type="submit">Add Task</button>
        </form>
    </div>

    <table>
        <tr>
            <th>Task</th>
            <th>Day</th>
            <th>Time</th>
            <th>Action</th>
            <th>Edit</th>
        </tr>

        <%
            try {
                Connection con = DBConnection.getConnection();
                Statement st = con.createStatement();
                ResultSet rs = st.executeQuery("SELECT * FROM tasks");

                while(rs.next()){
        %>
        <tr>
            <td><%= rs.getString("task_name") %></td>
            <td><%= rs.getString("day") %></td>
            <td><%= rs.getString("time") %></td>
            
            <!-- ✅ DELETE -->
            <td>
                <a href="delete?id=<%= rs.getInt("id") %>">Delete</a>
            </td>

            <!-- ✅ EDIT -->
            
            <td>
    <a href="edit?id=<%= rs.getInt("id") %>">Edit</a>
</td>
        </tr>
        <%
                }
                con.close();   // ✅ GOOD PRACTICE
            } catch(Exception e){
                e.printStackTrace();
            }
        %>

    </table>

</div>

</body>
</html>