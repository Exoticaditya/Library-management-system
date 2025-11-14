<%@page import="java.sql.*"%>
<%@page import="java.util.*"%>
<html>
<head><title>buy_new_book</title>
	<style>
			.btn {width:150px;height:30px;
				background-color:darkgrey;
				color:darkblue;border:none;
				}
			.btn:hover {color:red;width:155px;}
			
	</style>
</head>
<body text=darkblue bgcolor="#c16981">
<form>
<center>
<h2 style="color:crimson;padding:10px">BUY NEW BOOK</h2>
<hr style="color=blue">
<%

	int n=0;
	Calendar c=Calendar.getInstance();
	String current=String.valueOf(c.get(Calendar.DAY_OF_MONTH));
	current=current+"-"+String.valueOf(c.get(Calendar.MONTH)+1);
	current=current+"-"+String.valueOf(c.get(Calendar.YEAR));
	
	try
	{
		Class.forName("oracle.jdbc.driver.OracleDriver");
		Connection con=DriverManager.getConnection("Jdbc:Oracle:thin:@localhost:1521:xe","system","prerna");
		Statement state=con.createStatement();
		String q="select * from purchase_new_book order by order_no desc";
		ResultSet res=state.executeQuery(q);
		if(!res.next())
			n=0;
		else
			n=Integer.parseInt(res.getString("order_no"));
		n++;
	}
	catch(Exception obj)
	{
		out.write(obj.getMessage());
	}
	
%>
<table cellspacing=15px>
	<tr>
		<td>Order Number</td>
		<td><input type="text" size=20 name=order_no readonly value=<%out.print(n);%>></td>
		<td>Order Date</td>
		<td><input type="text" size=20 name=order_date value=<%out.write(current);%> readonly></td>
	</tr>
	<tr>
		<td>Book Subject</td>
		<td><input type="text" size=20 name=subject required></td>
		<td>Author</td>
		<td><input type="text" size=20 name=author required></td>
	</tr>
	<tr>
		<td>Publication</td>
		<td><input type="text" size=20 name=pub required></td>
		<td>Quantity</td>
		<td><input type="text" size=20 name=qty required></td>
	</tr>
	<tr>
		<td>Name</td>
		<td><input type="text" size=20 name=name required></td>
		<td>Contact Number</td>
		<td><input type="text" size=20 name=contact required></td>
	</tr>
	<tr>
		<td>Address</td>
		<td colspan=2><input type="text" size=45 name=address required></td>
	</tr>
</table>
<hr style="color=blue">
		<input class="btn" type="submit" value=SUBMIT name=b1 >
<%
		String r= request.getParameter("b1");
		if("SUBMIT".equals(r))
		{		
			int tono,dqty,tqty,tprice,tamt;
			String tsub,taut,tpub,tname,tdate,tcontact,tadd;
			tono=Integer.parseInt(request.getParameter("order_no"));
			tqty=Integer.parseInt(request.getParameter("qty"));
			tdate=request.getParameter("order_date");
			tsub=request.getParameter("subject");
			taut=request.getParameter("author");
			tpub=request.getParameter("pub");
			tname=request.getParameter("name");
			tadd=request.getParameter("address");
			tcontact=request.getParameter("contact");			
			try
			{
				Class.forName("oracle.jdbc.driver.OracleDriver");
				Connection con=DriverManager.getConnection("Jdbc:Oracle:thin:@localhost:1521:xe","system","prerna");
				Statement state=con.createStatement();
				String q="select * from new_book where subject='"+tsub+"' and author='"+taut+"' and publication='"+tpub+"'";
				ResultSet res=state.executeQuery(q);
				if(!res.next())
				{
					out.write("Book not available");
				}
				else
				{
					tprice=Integer.parseInt(res.getString("price"));
					dqty=Integer.parseInt(res.getString("qty"));
					dqty=dqty-tqty;
					if(dqty<0)
						out.write("</h2>Out of Stock</h2>");
					else
					{
						tamt=tprice*tqty;
									
						q="insert into purchase_new_book(order_no,order_date,book_sub,author,publication,price,qty,total_amount,name,address,contact_no) values("+tono+",'"+tdate+"','"+tsub+"','"+taut+"','"+tpub+"',"+tprice+","+tqty+","+tamt+",'"+tname+"','"+tadd+"','"+tcontact+"')";
						state.executeUpdate(q);
					
						q="update old_book set qty="+dqty+" where  subject='"+tsub+"' and author='"+taut+"' and publication='"+tpub+"'";
						state.executeUpdate(q);
						out.write("<p>Price="+tprice);
						out.write("<br>Total amount="+tamt);
						out.write("<h2>Successfully Saved</h2>");
						
					}
					
				}
		}
		catch(Exception obj)
		{
			out.write(obj.getMessage());
		}
	}
		%>
</center>
		

</form>
</body>
</html>