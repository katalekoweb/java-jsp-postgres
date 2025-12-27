<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
 <script src="https://cdn.jsdelivr.net/npm/@tailwindcss/browser@4"></script>
</head>
<body>
 101 <br/>
 Julian <br/>
 88 <br/>
 
 <%
 String url = "jdbc:postgresql://localhost:5432/meubanco";
 String username = "admin";
 String password = "admin";
 
 Class.forName("org.postgresql.Driver");
 Connection con = DriverManager.getConnection(url, username, password);
 Statement st = con.createStatement();
 
 String sql = "select * from student";
 ResultSet rs = st.executeQuery(sql);
 
 rs.next();
 
 
 %>
 <hr />
 <div class="container mx-auto mt-6 shadow rounded-md p-4 border">
 <div class="text-lg text-sky-700">ID : <%= rs.getString(1) %> <br></div>
 Name : <%= rs.getString(2) %> <br>
 Marks : <%= rs.getString(3) %> <br>
 </div>
</body>
</html>