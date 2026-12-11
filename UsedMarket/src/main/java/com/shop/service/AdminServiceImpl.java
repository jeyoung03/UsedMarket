package com.shop.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.shop.mapper.AdminMapper;
import com.shop.model.AdminpostVO;
import com.shop.model.MemberVO;

@Service
public class AdminServiceImpl implements AdminService{

	@Autowired
	private AdminMapper adminmapper;
	
	@Override
	public void adminpostInsert(AdminpostVO admin) {
		adminmapper.adminpostInsert(admin);
		
	}
	
	@Override
	public List<AdminpostVO> adminpostSelect() {
		return adminmapper.adminpostSelect();
	}

	@Override
	public void notionUpdate(AdminpostVO adminpost) {
		adminmapper.notionUpdate(adminpost);
	}

	@Override
	public List<MemberVO> memberlistSelect() {
		
		return adminmapper.memberlistSelect();
	}

	@Override
	public int membertotalSelect() {
		
		return adminmapper.membertotalSelect();
	}

	@Override
	public void adminstrationUpdate(MemberVO member) {
		adminmapper.adminstrationUpdate(member);
		
	}
	
}
