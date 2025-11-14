<%@page import="java.sql.*"%>
<html>
<head><title>old book</title>
<body>
<form>
<center>
<h2 style="color:purple">Search Old Book</h2>
	Search by<select name="searchby" style="width:211px;height:24px">
		<option>--SELECT--</option>
		<option>Subject</option>
		<option>Subject & Author</option>
		<option>Subject & Publication</option>
		</select>
<input type=submit value="OK" name=b1>
<p>
<%

	String r=request.getParameter("b1");
	if("OK".equals(r))
	{
		%>
		<input type=hidden name=sby value="<%out.write(request.getParameter("searchby"));%>">
		<%
		String s=request.getParameter("searchby");
		if("Subject".equals(s))
		{
		%>
			
			Enter subject: <input type=text size=20 name=tsub>
		<%
		}
		else if("Subject & Author".equals(s))
		{
		%>
			Enter subject:<input type=text size=20 name=tsub1>
			<p>
			Enter author: <input type=text size=20 name=taut>
		<%
		}
		else if("Subject & Publication".equals(s))
		{
		%>
			Enter subject:<input type=text size=20 name=tsub2>
			<p>
			Enter publication: <input type=text size=20 name=tpub>
		<%

		}
		%>
		<p>
	
		<input type=submit value="SHOW" name=b2>
		<%
	}
	String r2=request.getParameter("b2");
	if("SHOW".equals(r2))
	{
	%>
	<table width=100% border=1>
	<tr>
		<td>Book no</td>
		<td>SUBJECT</td>
		<td>AUTHOR</td>
		<td>PUBLICATION</td>
		<td>PRICE</td>
		<td>QUANTITY</td>
	</tr>
	<%
	String temp1="",temp2="",temp3="",q="";
		try
		{
			temp1=request.getParameter("sby");
			if("Subject".equals(temp1))
			{
				temp2=request.getParameter("tsub");
				q="select * from old_book where subject='"+temp2+"'";
			}
			else if("Subject & Author".equals(temp1))
			{
				temp2=request.getParameter("tsub1");
				temp3=request.getParameter("taut");
				q="select * from old_book where subject='"+temp2+"' and author='"+temp3+"'";
			}
			else if("Subject & Publication".equals(temp1))
			{
				temp2=request.getParameter("tsub2");
				temp3=request.getParameter("tpub");
				q="select * from old_book where subject='"+temp2+"' and publication='"+temp3+"'";
			}
			
			
			Class.forName("oracle.jdbc.driver.OracleDriver");
			Connection con=DriverManager.getConnection("Jdbc:Oracle:thin:@localhost:1521:xe","system","prerna");
			Statement state=con.createStatement();
			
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
	}
	%>
</table>
</body>
</head>
</html>