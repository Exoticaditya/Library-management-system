<%@page import="java.sql.*"%>
<%@page import="java.util.*"%>

<%
Calendar c=Calendar.getInstance();
String current=String.valueOf(c.get(Calendar.DAY_OF_MONTH));
current=current+"-"+String.valueOf(c.get(Calendar.MONTH)+1);
current=current+"-"+String.valueOf(c.get(Calendar.YEAR));
out.write(current);
%>
