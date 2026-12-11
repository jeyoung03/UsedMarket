package com.shop.mapper;

import java.util.List;

import com.shop.model.AdminpostVO;
import com.shop.model.MemberVO;

public interface AdminMapper {
	
	public void adminpostInsert(AdminpostVO adminpost);
	
	public List<AdminpostVO> adminpostSelect();
	
	public void notionUpdate(AdminpostVO adminpost);
	
	public List<MemberVO> memberlistSelect();
	
	public int membertotalSelect();
	
	public void adminstrationUpdate(MemberVO member);
}
