<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="model.*" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<%@page import="java.text.*"%>

<%
	StoreDao dao = new StoreDao();
	List<StoreDto> list = dao.sub3Pro();
%>
    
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
	table {margin:0 auto; width:800px;}
	td {text-align:center;}
</style>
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
		<h2>매장조회</h2>
		<table>
			<tr>
				<th>주문일자</th>
				<th>주문시간</th>
				<th>매장명</th>
				<th>상품명</th>
				<th>주문수량</th>
				<th>주문자명</th>
				<th>연락처</th>
				<th>총금액</th>
				
			</tr>
			<%
				DecimalFormat df = new DecimalFormat("#,###");
				for(StoreDto d: list) {
					String yy = d.getOrder_date().substring(0,4);
					String mm = d.getOrder_date().substring(4,6);
					String dd = d.getOrder_date().substring(6);
					String tel1 = d.getBuy_phone_number().substring(0,3);
					String tel2 = d.getBuy_phone_number().substring(3,7);
					String tel3 = d.getBuy_phone_number().substring(7);
			%>
			<tr>
				<td><%=yy %>년<%=mm %>월<%=dd %>일</td>
				<td><%=d.getOrder_time() %></td>
				<td><%=d.getStore_name() %></td>
				<td><%=d.getProduct_name() %></td>
				<td style="text-align:right;"><%=d.getOrder_cnt() %></td>
				<td><%=d.getBuy_name() %></td>
				<td><%=tel1 %>-<%=tel2 %>-<%=tel3 %></td>
				<td style="text-align:right;"><%=df.format(d.getTotal_price()) %></td>
			</tr>
			<% } %>
		</table>
	</section>
	<footer>
		<p>HRDKOREA Copyright &copy; All rights reserved. HUman Resources Development Service of Korea</p>
	</footer>
</body>
</html>






