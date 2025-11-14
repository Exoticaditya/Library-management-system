<%@page import="java.sql.*"%>
<html>
<head><title>Admin login</title>
		<style>
			.btn {width:150px;height:30px;
				background-color:darkgrey;
				color:darkblue;border:none;margin-right:10px
				}
			.btn:hover {color:red;width:155px;}
		</style>
</head>
<body bgcolor="#6D6875">
<form>
<center>
<div style="background-color:white;width:40%;height:75%;margin-top:90px">
	<br>
	<h2 style="color:black">ADMINISTRATOR</h2>
	<img src=images/admin.jpg width="60%" height="35%">
	<p>
	<input type="text" size=30 placeholder="NAME" name=admin_name required>
	<p>
	<input type="password" size =30 placeholder="PASSWORD" name=password required>
	<p>
	<br>
	<input class="btn" type="submit" name=login value=LOGIN>
	<%
		String r= request.getParameter("login");
		if("LOGIN".equals(r))
		{
		String n,p;
		n=request.getParameter("admin_name");
		p=request.getParameter("password");
		
		try
		{
		Class.forName("oracle.jdbc.driver.OracleDriver");
		Connection con=DriverManager.getConnection("Jdbc:Oracle:thin:@localhost:1521:xe","system","prerna");
		Statement state=con.createStatement();
		String q="select*from admin_table where name='"+n+"' and password='"+p+"'";
		
		ResultSet res= state.executeQuery(q);
		if(!res.next())
			out.write("<h2>INCORRECT PASSWORD</h2>");
		else
		{
			response.sendRedirect("http://localhost:8088/project/admin_panel.jsp");
		}
		}
		catch(Exception obj)
		{
			out.write(obj.getMessage());
		}
		}
		%>
</div>
</form>
</body>
</html>