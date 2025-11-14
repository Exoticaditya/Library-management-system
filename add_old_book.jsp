<%@page import="java.sql.*"%>
<html>
<head><title>add old book</title>
<style>
			.btn {width:150px;height:30px;
				background-color:darkgrey;
				color:darkblue;border:none;margin-right:10px
				}
			.btn:hover {color:red;width:155px;}
			
		</style>
</head>
<body text=darkblue>
<h2 style="color:crimson;padding:10px">ADD OLD BOOK</h2>
<hr style="color=blue">
<form>
<table cellspacing=20px>
	<tr>
		<td>Book Number</td>
		<td><input type="text" size=30 name=book_no required></td>
	</tr>
	<tr>
		<td>Subject</td>
		<td><input type="text" size=30 name=subject required></td>
	</tr>
	<tr>
		<td>Author</td>
		<td><input type="text" size=30 name=author required></td>
	</tr>
	<tr>
		<td>Publication</td>
		<td><input type="text" size=30 name=publication required></td>
	</tr>
	<tr>
		<td>Price</td>
		<td><input type="text" size=30 name=price required></td>
	</tr>
	<tr>
		<td>Quantity</td>
		<td><input type="text" size=30 name=quantity required></td>
	</tr>
</table>
	<hr style="color=blue">
		<input class="btn" name=b1 type="submit" value=SAVE >
		<input class="btn" name=b1 type="BUTTON" value=RESET >
		
		<%
		String r= request.getParameter("b1");
		if("SAVE".equals(r))
		{
		String dsub,daut,dpub;
		int dbno,dprice,dqty;
		
		dbno=Integer.parseInt(request.getParameter("book_no"));
		dprice=Integer.parseInt(request.getParameter("price"));
		dqty=Integer.parseInt(request.getParameter("quantity"));
		dsub=request.getParameter("subject");
		daut=request.getParameter("author");
		dpub=request.getParameter("publication");
		
		try
		{
		Class.forName("oracle.jdbc.driver.OracleDriver");
		Connection con=DriverManager.getConnection("Jdbc:Oracle:thin:@localhost:1521:xe","system","prerna");
		Statement State=con.createStatement();
		String q= "insert into old_book(book_no,subject,author,publication,price,qty) values ("+dbno+",'"+dsub+"','"+daut+"','"+dpub+"',"+dprice+","+dqty+")";
		State.executeUpdate(q);
		out.write("<h2>Successfully Saved</h2>");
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