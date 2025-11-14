<html>
	<head>
		<title>Admin Panel</title>
		<style>
		a:hover {color:red;}
		</style>
	</head>
	<body style="margin:0" bgcolor=white text=darkblue>
		<div style="background-color:291839;width:100%;height:10%;padding:10px">
			<center> 
				<h2 style="color:orange">
					ADMINISTRATOR PANEL
				</h2>
			</center>
		</div>
		<div style="background-color:lightblue;width:30%;height:87%;float:left">
			<center>
				<br>
				<font color=red size=5>
					<b>ADMINISTRATOR AUTHORITIES</b>
				</font>
				<img src=images/admin.jpg width="70%" height="26%">
				<P>
				<a href=add_new_book.jsp target=adminfrm>
					ADD NEW BOOK
				</a>
				<br>
				<a href=add_old_book.jsp target=adminfrm>
					ADD OLD BOOK
				</a>
				<br>
				<a href=delete_old_book.jsp target=adminfrm>
					DELETE/EDIT OLD BOOK
				</a>
				<br>
				<a href=delete_new_book.jsp target=adminfrm>
					DELETE/EDIT NEW BOOK
				</a>
				<br>
				<a href=list_old_book_order.jsp target=adminfrm>
					LIST OF OLD BOOK ORDERS
				</a>
				<br>
				<a href=list_new_book_order.jsp target=adminfrm>
					LIST OF NEW BOOK ORDERS
				</a>
				<br>
				<a href=stock_old_book.jsp target=adminfrm>
					STOCK REGISTER OF OLD BOOK
				</a>
				<br>
				<a href=stock_new_book.jsp target=adminfrm>
					STOCK REGISTER OF NEW BOOK
				</a>
				<br>
				<a href=list_of_sale_order.jsp target=adminfrm>
					LIST OF SALE ORDERS
				</a>
				<br>
				<a href=change_pass.jsp target=adminfrm>
					CHANGE PASSWORD
				</a>
				<br>
				<a href=home.jsp>
					LOGOUT
				</a>
				
		</div>
		<iframe name=adminfrm width=69.6% height=86% style="border:none:float:left">
		</iframe>
		</body>
</html>