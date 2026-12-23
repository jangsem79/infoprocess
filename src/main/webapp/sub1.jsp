<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="model.*" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>

<%
	StoreDao dao = new StoreDao();
	List<StoreDto> list = dao.sub1Pro();
	
	//List<StoreDto> list = new StoreDao().sub1Pro();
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
	table {margin:0 auto; width:640px;}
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
				<th>매장코드</th>
				<th>매장명</th>
				<th>대표명</th>
				<th>창립일</th>
			</tr>
			<%
				for(StoreDto d: list) {
					String yy = d.getFoundation_day().substring(0,4);
					String mm = d.getFoundation_day().substring(4,6);
					String dd = d.getFoundation_day().substring(6);
			%>
			<tr>
				<td><%=d.getStore_code() %></td>
				<td><%=d.getStore_name() %></td>
				<td><%=d.getStore_owner() %></td>
				<td><%=yy %>년<%=mm %>년<%=dd %>일</td>
			</tr>
			<% } %>
		</table>
	</section>
	<footer>
		<p>HRDKOREA Copyright &copy; All rights reserved. HUman Resources Development Service of Korea</p>
	</footer>
</body>
</html>






