package com.shop.service;

import java.util.List;

import com.shop.model.AdminpostVO;
import com.shop.model.MemberVO;

public interface AdminService {
	public void adminpostInsert(AdminpostVO admin);
	
	public List<AdminpostVO> adminpostSelect();
	
	public void notionUpdate(AdminpostVO adminpost);
	
	public List<MemberVO> memberlistSelect();
	
	public int membertotalSelect();
	
	public void adminstrationUpdate(MemberVO member);
}
