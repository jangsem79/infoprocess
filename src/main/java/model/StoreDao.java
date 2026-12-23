package model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class StoreDao {

	public List<StoreDto> sub1Pro() {
		
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		
		String sql="select * from tbl_store_info";
		
		List<StoreDto> list = new ArrayList<StoreDto>();

		try {
			conn = DBmanager.getInstance();
			pstmt = conn.prepareStatement(sql);
			rs = pstmt.executeQuery();
			while(rs.next()) {
				StoreDto dto = new StoreDto();
				dto.setFoundation_day(rs.getString("foundation_day"));
				dto.setStore_code(rs.getString("store_code"));
				dto.setStore_name(rs.getString("store_name"));
				dto.setStore_owner(rs.getString("store_name"));
				list.add(dto);
			}
		}catch(Exception e) {
			e.printStackTrace();
		}finally {
			try {
				if(rs != null) rs.close();
				if(pstmt != null) pstmt.close();
				if(conn != null) conn.close();
			}catch(Exception e) {
				e.printStackTrace();
			}
		}
		return list;
	}
	
	public void insert(StoreDto dto) {
		Connection conn = null;
		PreparedStatement pstmt = null;
		
		String sql="insert into tbl_order_info "
				+ "(order_date,order_time,store_code,product_code,order_cnt,"
				+ "buy_name,buy_phone_num,total_price) "
				+ " values (?,?,?,?,?,?,?,?)";
		
		try {
			conn = DBmanager.getInstance();
			pstmt = conn.prepareStatement(sql);
			pstmt.setString(1,dto.getOrder_date() );
			pstmt.setString(2, dto.getOrder_time() );
			pstmt.setString(3, dto.getStore_code() );
			pstmt.setString(4, dto.getProduct_code());
			pstmt.setInt(5, dto.getOrder_cnt());
			pstmt.setString(6, dto.getBuy_name());
			pstmt.setString(7, dto.getBuy_phone_number());
			pstmt.setInt(8, dto.getTotal_price());
			pstmt.executeUpdate();
		}catch(Exception e) {
			e.printStackTrace();
		}finally {
			try {
				if(pstmt != null) pstmt.close();
				if(conn != null) conn.close();
			}catch(Exception e) {
				e.printStackTrace();
			}
		}
	}
	
	public List<StoreDto> sub3Pro() {
		
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		
		String sql="select c.order_date,c.order_time,a.store_name,b.product_name,c.order_cnt,\r\n"
				+ "    c.buy_name, c.buy_phone_num,c.total_price\r\n"
				+ "from tbl_store_info a, tbl_product_info b, tbl_order_info c\r\n"
				+ "where a.store_code = c.store_code and b.product_code = c.product_code\r\n"
				+ "order by c.order_date asc, c.order_time asc";
		
		List<StoreDto> list = new ArrayList<StoreDto>();

		try {
			conn = DBmanager.getInstance();
			pstmt = conn.prepareStatement(sql);
			rs = pstmt.executeQuery();
			while(rs.next()) {
				StoreDto dto = new StoreDto();
				dto.setOrder_date(rs.getString("order_date"));
				dto.setOrder_time(rs.getString("order_time"));
				dto.setStore_name(rs.getString("store_name"));
				dto.setProduct_name(rs.getString("product_name"));
				dto.setOrder_cnt(rs.getInt("order_cnt"));
				dto.setBuy_name(rs.getString("buy_name"));
				dto.setBuy_phone_number(rs.getString("buy_phone_num"));
				dto.setTotal_price(rs.getInt("total_price"));
				list.add(dto);
			}
		}catch(Exception e) {
			e.printStackTrace();
		}finally {
			try {
				if(rs != null) rs.close();
				if(pstmt != null) pstmt.close();
				if(conn != null) conn.close();
			}catch(Exception e) {
				e.printStackTrace();
			}
		}
		return list;
	}
	
	public List<StoreDto> sub4() {
		
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		
		String sql="select a.store_code,a.store_name,count(b.order_cnt) as cnt, sum(b.total_price) as tprice\r\n"
				+ "from tbl_store_info a, tbl_order_info b\r\n"
				+ "where a.store_code = b.store_code\r\n"
				+ "group by a.store_code,a.store_name\r\n"
				+ "order by tprice desc";
		
		List<StoreDto> list = new ArrayList<StoreDto>();

		try {
			conn = DBmanager.getInstance();
			pstmt = conn.prepareStatement(sql);
			rs = pstmt.executeQuery();
			while(rs.next()) {
				StoreDto dto = new StoreDto();
				dto.setStore_code(rs.getString("store_code"));
				dto.setStore_name(rs.getString("store_name"));
				dto.setCnt(rs.getInt("cnt"));
				dto.setTprice(rs.getInt("tprice"));
				list.add(dto);
			}
		}catch(Exception e) {
			e.printStackTrace();
		}finally {
			try {
				if(rs != null) rs.close();
				if(pstmt != null) pstmt.close();
				if(conn != null) conn.close();
			}catch(Exception e) {
				e.printStackTrace();
			}
		}
		return list;
	}
}










