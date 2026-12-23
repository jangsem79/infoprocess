<%@page import="model.StoreDao"%>
<%@page import="model.StoreDto"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
	request.setCharacterEncoding("utf-8");

	String order_date = request.getParameter("order_date");
	String order_time = request.getParameter("order_time");
	String store_code = request.getParameter("store_code");
	String product_code= request.getParameter("product_code");
	int order_cnt= Integer.parseInt(request.getParameter("order_cnt"));
	String buy_name= request.getParameter("buy_name");
	String buy_phone_num= request.getParameter("buy_phone_num");
	int total_price = 0;
	if(product_code.equals("P001")) {
		total_price = order_cnt * 2270000;
	}else if(product_code.equals("P002")) {
		total_price = order_cnt * 1550000;
	}
	
	StoreDto dto = new StoreDto();
	
	dto.setOrder_date(order_date);
	dto.setOrder_time(order_time);
	dto.setProduct_code(product_code);
	dto.setOrder_cnt(order_cnt);
	dto.setStore_code(store_code);
	dto.setBuy_name(buy_name);
	dto.setBuy_phone_number(buy_phone_num);
	dto.setTotal_price(total_price);
	
	StoreDao dao = new StoreDao();
	dao.insert(dto);
	
	response.sendRedirect("index.jsp");
%>    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

</body>
</html>