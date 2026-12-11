<%@ page import="java.sql.*" %>
<%@ page import="com.tt.DBConnection" %>

<%
    int id = 0;
    String task = "", day = "", time = "";

    try {
        id = Integer.parseInt(request.getParameter("id"));

        Connection con = DBConnection.getConnection();
        PreparedStatement ps = con.prepareStatement("SELECT * FROM tasks WHERE id=?");
        ps.setInt(1, id);

        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            task = rs.getString("task_name");
            day = rs.getString("day");
            time = rs.getString("time");
        }

    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Task</title>
    <link rel="stylesheet" href="css/Style.css">

    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #3a3a5f, #7b7b9f);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            color: white;
        }

        .container {
            background: rgba(255,255,255,0.1);
            padding: 30px;
            border-radius: 20px;
            backdrop-filter: blur(10px);
            width: 350px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.3);
        }

        h2 {
            text-align: center;
            margin-bottom: 20px;
        }

        label {
            display: block;
            margin-top: 10px;
            font-size: 14px;
        }

        input, select {
            width: 100%;
            padding: 10px;
            border-radius: 10px;
            border: none;
            margin-top: 5px;
            outline: none;
        }

        button {
            width: 100%;
            margin-top: 20px;
            padding: 10px;
            border: none;
            border-radius: 20px;
            background: #ff7aa2;
            color: white;
            font-weight: bold;
            cursor: pointer;
            transition: 0.3s;
        }

        button:hover {
            background: #ff4f87;
            transform: scale(1.05);
        }
    </style>
</head>

<body>

<div class="container">
    <h2>Edit Task</h2>

    <form action="edit" method="post">
        <input type="hidden" name="id" value="<%= id %>">

        <label>Task</label>
        <input type="text" name="task" value="<%= task %>" required>

        <label>Day</label>
        <select name="day">
            <option <%= day.equals("Monday") ? "selected" : "" %>>Monday</option>
            <option <%= day.equals("Tuesday") ? "selected" : "" %>>Tuesday</option>
            <option <%= day.equals("Wednesday") ? "selected" : "" %>>Wednesday</option>
            <option <%= day.equals("Thursday") ? "selected" : "" %>>Thursday</option>
            <option <%= day.equals("Friday") ? "selected" : "" %>>Friday</option>
            <option <%= day.equals("Saturday") ? "selected" : "" %>>Saturday</option>
            <option <%= day.equals("Sunday") ? "selected" : "" %>>Sunday</option>
        </select>

        <label>Time</label>
        <input type="time" name="time" value="<%= time %>" required>

        <button type="submit">Update Task</button>
    </form>
</div>

</body>
</html>