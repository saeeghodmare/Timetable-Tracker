package com.tt;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/update")
public class UpdateServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        String task = request.getParameter("task");
        String day = request.getParameter("day");
        String time = request.getParameter("time");

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "UPDATE tasks SET task_name=?, day=?, time=? WHERE id=?"
            );

            ps.setString(1, task);
            ps.setString(2, day);
            ps.setString(3, time);
            ps.setInt(4, id);

            ps.executeUpdate();

        } catch(Exception e){
            e.printStackTrace();
        }

        response.sendRedirect("index.jsp");
    }
}