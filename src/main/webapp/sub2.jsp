<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="model.*" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>

   
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>스마트매장관리</title>
<style>
	* {margin:0; padding:0;}
	header {background:#00f;}
	h1 {color:#fff; text-align:center; padding:20px 0;}
	nav {background:#0cf; padding:12px 0;}
	a {padding:0 20px; text-decoration:none; color:#fff;}
	section {height:480px;}
	h2 {padding:20px 0; text-align:center;}
	section > p {padding-left:20px;}
	footer {background:#00f; padding:16px 0; text-align:center;}
	footer > p {color:#fff;}
	
	table,th,td {border:1px solid #ccc;}
	table {margin:0 auto; width:640px;}

</style>
<script>
	function check() {
		if(my.order_date.value == "") {
			alert("주문일자를 입력하세요");
			my.order_date.focus();
			return false;
		}
		if(my.order_time.value == "") {
			alert("주문시간를 입력하세요");
			my.order_time.focus();
			return false;
		}
		if(my.store_code.value == "") {
			alert("매장명을 입력 하세요");
			my.store_code.focus();
			return false;
		}
		if(my.product_code.value == "") {
			alert("상품명을 입력 하세요");
			my.product_code.focus();
			return false;
		}
		if(my.order_cnt.value == "") {
			alert("주문수량을 입력 하세요");
			my.order_cnt.focus();
			return false;
		}
		if(my.buy_name.value == "") {
			alert("주문자명을 입력 하세요");
			my.buy_name.focus();
			return false;
		}
		if(my.buy_phone_num.value == "") {
			alert("연락처을 입력 하세요");
			my.buy_phone_num.focus();
			return false;
		}
		alert("주문 정보 등록이 등록되었습니다");
		return true;
	}
</script>
</head>
<body>
	<header><h1>스마트 매장 관리 프로그램 Ver1.0</h1></header>
	<nav>
		<a href="sub1.jsp">매장조회</a>
		<a href="sub2.jsp">주문정보등록</a>
		<a href="sub3.jsp">주문내역조회</a>
		<a href="sub4.jsp">매장별매출</a>
		<a href="index.jsp">홈으로</a>
	</nav>
	<section>
		<h2>주문 정보 등록</h2>
		<form name="my" method="post" action="sub2pro.jsp" onsubmit="return check();">
		<table>
			<tr>
				<th>주문일자</th>
				<td><input type="text" name="order_date">예)20250106</td>
			</tr>
			<tr>
				<th>주문시간</th>
				<td><input type="text" name="order_time">예)오전 8시) 0800</td>
			</tr>
			<tr>
				<th>매장명</th>
				<td>
					<select name="store_code">
						<option value="">매장명</option>
						<option value="S001">[S001]쿠팡</option>
						<option value="S002">[S002]11번가</option>
					</select>
				</td>
			</tr>
			<tr>
				<th>상품명(가격)</th>
				<td>
					<select name="product_code">
						<option value="">상품명(가격)</option>
						<option value="P001">[P001]그램16인치(2270000)</option>
						<option value="P002">[P002]로보락울트라(1550000)</option>
					</select>
				</td>
			</tr>
			<tr>
				<th>주문수량</th>
				<td><input type="text" name="order_cnt">0~10</td>
			</tr>
			<tr>
				<th>주문자명</th>
				<td><input type="text" name="buy_name"></td>
			</tr>
			<tr>
				<th>연락처</th>
				<td><input type="text" name="buy_phone_num"></td>
			</tr>
			<tr>
				<td colspan="2" style="text-align:center;">
					<input type="submit" value="등록">
					<input type="reset" value="다시쓰기" 
						onclick="alert('정보를 지우고 처음부터 다시 입력합니다');	my.order_date.focus();">
				</td>
			</tr>
		</table>
		</form>
	</section>
	<footer>
		<p>HRDKOREA Copyright &copy; All rights reserved. HUman Resources Development Service of Korea</p>
	</footer>
</body>
</html>






