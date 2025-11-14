<%@page import="java.sql.*"%>
<html>
<head><title>delete_old_book</title>
	<style>
			.btn {width:150px;height:30px;
				background-color:darkgrey;
				color:darkblue;border:none;
				}
			.btn:hover {color:red;width:155px;}
			
	</style>
</head>
<body text=darkblue>
<form>
<h2 style="color:crimson;padding:10px">DELETE/EDIT OLD BOOK</h2>
Enter Book Number  <input type="text" size=30 name=book_no>
<br><br>
<input class="btn" type="submit" value=VERIFY name=b1>

<%
	String r=request.getParameter("b1");
	if("VERIFY".equals(r))
	{
	int n=Integer.parseInt(request.getParameter("book_no"));
	try
	{
		Class.forName("oracle.jdbc.driver.OracleDriver");
		Connection con=DriverManager.getConnection("Jdbc:Oracle:thin:@localhost:1521:xe","system","prerna");
		Statement state=con.createStatement();
		String q="select * from old_book where book_no="+n;
		ResultSet res=state.executeQuery(q);
		if(!res.next())
		{
			out.write("<h2>NOT FOUND</h2>");
		}
		else
		{
%>
			<hr style="color=blue">
			<table cellspacing=20px>
				<tr>
					<td>Book Number</td>
					<td><input type="text" name=bno size=30 value=<%out.print(res.getString("book_no"));%>></td>
				</tr>
				<tr>
					<td>Subject</td>
					<td><input type="text" name=sub size=30 value=<%out.write(res.getString("subject"));%>></td>
				</tr>
				<tr>
					<td>Author</td>
					<td><input type="text" name=aut size=30 value=<%out.write(res.getString("author"));%>></td>
				</tr>
				<tr>
					<td>Publication</td>
					<td><input type="text" name=pub size=30 value=<%out.write(res.getString("publication"));%>></td>
				</tr>
				<tr>
					<td>Price</td>
					<td><input type="text" name=price size=30 value=<%out.print(res.getString("price"));%>></td>
				</tr>
				<tr>
					<td>Quantity</td>
					<td><input type="text" name=qty size=30 value=<%out.print(res.getString("qty"));%>></td>
				</tr>
			</table>
			<hr style="color=blue">
					<input class="btn" type="submit" value=DELETE name=b2>
					<input class="btn" type="button" value=UPDATE name=b3>
	    <%
				}
			}
			catch(Exception obj)
			{
				out.write(obj.getMessage());
			}
		}
		
		String r1= request.getParameter("b2");
		if("DELETE".equals(r1))
		{	
			int n1=Integer.parseInt(request.getParameter("bno"));
			try
			{
				Class.forName("oracle.jdbc.driver.OracleDriver");
				Connection con=DriverManager.getConnection("Jdbc:Oracle:thin:@localhost:1521:xe","system","prerna");
				Statement state=con.createStatement();
				String q1="delete from old_book where book_no="+n1;
				state.executeUpdate(q1);
				out.write("<h2>Successfully Deleted</h2>");
			}
			catch(Exception obj)
			{
			out.write(obj.getMessage());
			}
		}
			
		String r2=request.getParameter("b3");
		if("UPDATE".equals(r2))
		{

			int n1=Integer.parseInt(request.getParameter("bno"));
			String dsub,daut,dpub;
			int dprice,dqty;
			dsub=request.getParameter("sub");
			daut=request.getParameter("aut");
			dpub=request.getParameter("pub");
			dprice=Integer.parseInt(request.getParameter("price"));
			dqty=Integer.parseInt(request.getParameter("qty"));
			try
			{
				Class.forName("oracle.jdbc.driver.OracleDriver");
				Connection con=DriverManager.getConnection("Jdbc:Oracle:thin:@localhost:1521:xe","system","prerna");
				Statement state=con.createStatement();
				String q="update old_book set subject='"+dsub+"', author='"+daut+"',publication='"+dpub+"',price="+dprice+",qty="+dqty+" where book_no="+n1;
				state.executeUpdate(q);
				out.write("<h2>Successfully Updated</h2>");
			}
			catch(Exception obj)
			{
				out.write(obj.getMessage());
			}
		}
	%>
			
</form>
</body>
</html>