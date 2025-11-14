<%@page import="java.sql.*"%>
<html>
<head><title>Purchase Old Book</title>
</head>
<body>
<center>
<h2 style="color:crimson;padding:10px">LIST OF OLD BOOK ORDERS</h2>
</center>
<table width=100% border=1>
	<tr>
		<td>ORDER NO</td>
		<td>ORDER DATE</td>
		<td>SUBJECT</td>
		<td>AUTHOR</td>
		<td>PUBLICATION</td>
		<td>PRICE</td>
		<td>QUANTITY</td>
		<td>NAME</td>
		<td>ADDRESS</td>
		<td>PHONE</td>
	</tr>
	<%
		try
		{
			Class.forName("oracle.jdbc.driver.OracleDriver");
			Connection con=DriverManager.getConnection("Jdbc:Oracle:thin:@localhost:1521:xe","system","prerna");
			Statement state=con.createStatement();
			String q="select * from purchase_old_book";
			ResultSet res=state.executeQuery(q);
			while(res.next())
			{
			%>
				<tr>
					<td><% out.write(res.getString("order_no"));%></td>
					<td><% out.write(res.getString("order_date"));%></td>
					<td><% out.write(res.getString("book_sub"));%></td>
					<td><% out.write(res.getString("author"));%></td>
					<td><% out.write(res.getString("publication"));%></td>
					<td><% out.write(res.getString("price"));%></td>
					<td><% out.write(res.getString("qty"));%></td>
					<td><% out.write(res.getString("name"));%></td>
					<td><% out.write(res.getString("address"));%></td>
					<td><% out.write(res.getString("contact_no"));%></td>
					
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