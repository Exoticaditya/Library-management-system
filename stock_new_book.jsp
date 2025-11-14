<%@page import="java.sql.*"%>
<html>
<head><title>stock_new_book</title>
</head>
<body>
<center>
<h2 style="color:crimson;padding:10px">STOCK OF NEW BOOK</h2>
</center>
<table width=100% border=1>
	<tr>
		<td>BOOK NO</TD>
		<td>SUBJECT</td>
		<td>AUTHOR</td>
		<td>PUBLICATION</td>
		<td>PRICE</td>
		<td>QUANTITY</td>
	</tr>
	<%
		try
		{
			Class.forName("oracle.jdbc.driver.OracleDriver");
			Connection con=DriverManager.getConnection("Jdbc:Oracle:thin:@localhost:1521:xe","system","prerna");
			Statement state=con.createStatement();
			String q="select * from new_book";
			ResultSet res=state.executeQuery(q);
			while(res.next())
			{
			%>
				<tr>
					<td><% out.write(res.getString("book_no"));%></td>
					<td><% out.write(res.getString("subject"));%></td>
					<td><% out.write(res.getString("author"));%></td>
					<td><% out.write(res.getString("publication"));%></td>
					<td><% out.write(res.getString("price"));%></td>
					<td><% out.write(res.getString("qty"));%></td>
				</tr>
			<%
			}
		}
		catch(Exception obj)
		{
			out.write(obj.getMessage());
		}
		%>
					
</table>
</body>
</html>