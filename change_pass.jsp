<%@page import="java.sql.*"%>
<html>
<head><title>Change password</title>
<style>
			.btn {width:150px;height:30px;
				background-color:darkgrey;
				color:darkblue;border:none;margin-right:10px
				}
			.btn:hover {color:red;width:155px;}
		</style>
</head>
<body text=darkblue>
<form>
<center>
<br>
<h2 style="color:crimson">CHANGE PASSWORD</h2>
<table cellspacing=20px>
	<tr>
		<td>Enter New Password</td>
		<td><input type="text" name=A size=30 placeholder="<Password>"></td>
	</tr>
	<tr>
		<td>Confirm Password</td>
		<td><input type="text" name=B size=30 placeholder="<Confirm password>"></td>
	</tr>
</table>

<br>
<input class="btn" type="submit" value=UPDATE name=b1>

<%
	String r = request.getParameter("b1");
	if("UPDATE".equals(r))
	{
	String n,n1;
	n=request.getParameter("A");
	n1=request.getParameter("B");
	if(!n.equals(n1))
	{
		out.print("<h2>Not Match</h2>");
	}
	else
	{
		try{
			Class.forName("oracle.jdbc.driver.OracleDriver");
			Connection con=DriverManager.getConnection("Jdbc:Oracle:thin:@localhost:1521:xe","system","prerna");
			Statement state=con.createStatement();
			String q="Update admin_table set password='"+n+"'";
			state.executeUpdate(q);
			out.write("<h2>Successfully updated</h2>");
		}
		catch(Exception obj)
		{
			out.write(obj.getMessage());
		}
	}
}
%>	
		
</form>
</body>
</html>