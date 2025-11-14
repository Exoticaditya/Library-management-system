<%@page import="java.sql.*"%>
<html>
<head><title>delete_new_book</title>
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
<h2 style="color:crimson;padding:10px">DELETE/EDIT NEW BOOK</h2>
Enter Book Number  <input type="text" size=30 name=book_no>
<br><br>
<input class="btn" type="submit" value=VERIFY name=bb>
<%
		String r= request.getParameter("bb");
		if("VERIFY".equals(r))
		{
			int n=Integer.parseInt(request.getParameter("book_no"));
			try
			{
				Class.forName("oracle.jdbc.driver.OracleDriver");
				Connection con=DriverManager.getConnection("Jdbc:Oracle:thin:@localhost:1521:xe","system","prerna");
				Statement state=con.createStatement();
				String q="select * from new_book where book_no="+n;
				ResultSet res=state.executeQuery(q);
				if(!res.next())
				{
					out.write("<h1>Not found</h2>");
				}
				else
				{
%>				
					<hr style="color=blue">
					<table cellspacing=20px>
						<tr>
							<td>Book Number</td>
							<td><input name=bno type="text" size=30 value=<%out.print(res.getString("book_no"));%>></td>
						</tr>
						<tr>
							<td>Subject</td>
							<td><input name=sub type="text" size=30 value=<%out.write(res.getString("subject"));%>></td>
						</tr>
						<tr>
							<td>Author</td>
							<td><input name=aut type="text" size=30 value=<%out.write(res.getString("author"));%>></td>
						</tr>
						<tr>
							<td>Publication</td>
							<td><input name=pub type="text" size=30 value=<%out.write(res.getString("publication"));%>></td>
						</tr>
						<tr>
							<td>Price</td>
							<td><input name=price type="text" size=30 value=<%out.print(res.getString("price"));%>></td>
						</tr>
						<tr>
							<td>Quantity</td>
							<td><input name=qty type="text" size=30 value=<%out.print(res.getString("qty"));%>></td>
						</tr>
					</table>
					<hr style="color=blue">
							<input class="btn" type="submit" value=DELETE name=b1 >
							<input class="btn" type="submit" value=UPDATE name=b2>
			<%
				}
			}
			catch(Exception obj)
			{
				out.write(obj.getMessage());
			}
		}
		String r2=request.getParameter("b1");
		if("DELETE".equals(r2))
		{

			int n1=Integer.parseInt(request.getParameter("bno"));
			try
			{
				Class.forName("oracle.jdbc.driver.OracleDriver");
				Connection con=DriverManager.getConnection("Jdbc:Oracle:thin:@localhost:1521:xe","system","prerna");
				Statement state=con.createStatement();
				String q="delete from new_book where book_no="+n1;
				state.executeUpdate(q);
				out.write("<h2>Successfully Deleted</h2>");
			}
			catch(Exception obj)
			{
				out.write(obj.getMessage());
			}
		}
		String r3=request.getParameter("b2");
		if("UPDATE".equals(r3))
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
				String q="update new_book set subject='"+dsub+"', author='"+daut+"',publication='"+dpub+"',price="+dprice+",qty="+dqty+" where book_no="+n1;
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