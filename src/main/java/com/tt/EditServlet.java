package com.tt;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/edit")
public class EditServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    // 👉 HANDLE CLICK (GET)
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        // redirect to edit page with id
        response.sendRedirect("edit.jsp?id=" + id);
    }

    // 👉 HANDLE UPDATE (POST)
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        String task = request.getParameter("task");
        String day = request.getParameter("day");
        String time = request.getParameter("time");

        try {
            Connection con = DBConnection.getConnection();

            String query = "UPDATE tasks SET task_name=?, day=?, time=? WHERE id=?";
            PreparedStatement ps = con.prepareStatement(query);

            ps.setString(1, task);
            ps.setString(2, day);
            ps.setString(3, time);
            ps.setInt(4, id);

            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("index.jsp");
    }
}