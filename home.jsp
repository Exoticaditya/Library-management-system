<html>
	<head>
		<title>Online Book Shopping</title>
		<style>
			.btn {width:165px;height:30px;
				background-color:#E7E9F0;
				color:#081F62;border:none;margin-right:10px}
			a {text-decoration:none}
			iframe {border:none}
			.btn:hover {color:red;width:170px;}
		</style>
	</head>
	<body bgcolor=#333A56 style="margin:0">
	<div style="background-color:red;width:12%;height:14%;float:left">
		<img src=images/logo2.jpg width=100% height=100%>
	</div>
	<div style="background-color:#F5F5F5;width:88%;height:14%;float:left">
      <center><h1 style="color:#051747" >ONLINE BOOK SHOPPING</h1></center>
	</div>
	<br><br><br><br><br>
	<div style="background-color:#535F80;width:100%;height:10%;margin-top:-1">
		<center>
		<br>
			<a href="home.jsp">
				<input type="button" class="btn" value="HOME">
			</a>
			<a href=old_book_option.jsp target="frm">
				<input type="button" class="btn" value="BUY/SALE OLD BOOK">
			</a>
			<a href=purchase_new_book.jsp target="frm">
				<input type="button" class="btn" value="BUY NEW BOOK">
			</a>
			<a href=admin.jsp>
				<input type="button" class="btn" value="ADMINISTRATION">
			</a>
			<a href=search_book.jsp>
				<input type="button" class="btn" value="SEARCHING">
			</a>
			<a href=contact.jsp target="frm"> 
				<input type="button" class="btn" value="CONTACT US">
			</a>
	</div>
	
	<div>
	<iframe name=frm width="100%" height="73%" src="main.jsp">
	</iframe>
	</div>
	<center>
		<font color=#E8E8E8>
			Copyright : www.online_book_shopping.com
		</font>
		</center>
	</body>
</html>