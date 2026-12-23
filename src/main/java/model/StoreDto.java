package model;

public class StoreDto {

	private String store_code;
    private String store_name;
    private String store_owner;
    private String foundation_day;
    
    private String order_date;
    private String order_time;
    private String product_code;
    private int order_cnt;
    private String buy_name;
    private String buy_phone_number;
    private int total_price;
    private String product_name;
    
    private int cnt;
    private int tprice;
    
    
    
	
	public int getCnt() {
		return cnt;
	}
	public void setCnt(int cnt) {
		this.cnt = cnt;
	}
	public int getTprice() {
		return tprice;
	}
	public void setTprice(int tprice) {
		this.tprice = tprice;
	}
	public String getProduct_name() {
		return product_name;
	}
	public void setProduct_name(String product_name) {
		this.product_name = product_name;
	}
	public String getOrder_date() {
		return order_date;
	}
	public void setOrder_date(String order_date) {
		this.order_date = order_date;
	}
	public String getOrder_time() {
		return order_time;
	}
	public void setOrder_time(String order_time) {
		this.order_time = order_time;
	}
	public String getProduct_code() {
		return product_code;
	}
	public void setProduct_code(String product_code) {
		this.product_code = product_code;
	}
	public int getOrder_cnt() {
		return order_cnt;
	}
	public void setOrder_cnt(int order_cnt) {
		this.order_cnt = order_cnt;
	}
	public String getBuy_name() {
		return buy_name;
	}
	public void setBuy_name(String buy_name) {
		this.buy_name = buy_name;
	}
	public String getBuy_phone_number() {
		return buy_phone_number;
	}
	public void setBuy_phone_number(String buy_phone_number) {
		this.buy_phone_number = buy_phone_number;
	}
	public int getTotal_price() {
		return total_price;
	}
	public void setTotal_price(int total_price) {
		this.total_price = total_price;
	}
	public String getStore_code() {
		return store_code;
	}
	public void setStore_code(String store_code) {
		this.store_code = store_code;
	}
	public String getStore_name() {
		return store_name;
	}
	public void setStore_name(String store_name) {
		this.store_name = store_name;
	}
	public String getStore_owner() {
		return store_owner;
	}
	public void setStore_owner(String store_owner) {
		this.store_owner = store_owner;
	}
	public String getFoundation_day() {
		return foundation_day;
	}
	public void setFoundation_day(String foundation_day) {
		this.foundation_day = foundation_day;
	}
    
    
}
