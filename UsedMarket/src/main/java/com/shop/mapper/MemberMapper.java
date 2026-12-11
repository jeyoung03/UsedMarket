package com.shop.mapper;

import com.shop.model.MemberVO;

public interface MemberMapper {
	public MemberVO memberLogin(MemberVO member);
	
	
	public int idCheck(String memberId);
	
	public void memberJoin(MemberVO member);

	public int mailCheck(String memberEmail);
	
	public int membernicknameCheck(String memberNickname);
}
