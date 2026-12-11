package com.shop.service;

import com.shop.model.MemberVO;

public interface MemberService {
	public MemberVO memberLogin(MemberVO member);
	
	public void memberJoin(MemberVO member) throws Exception;
	
	public int idCheck(String memberId);
	
	public int mailCheck(String memberEmail);
	
	public int membernicknameCheck(String memberNickname);
}
