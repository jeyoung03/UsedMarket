package com.shop.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Service;

import com.shop.mapper.MemberMapper;
import com.shop.model.MemberVO;

@Service
public class MemberServiceImpl implements MemberService{
	@Autowired
	private BCryptPasswordEncoder pwEncoder;
    
	@Autowired
	private MemberMapper membermapper;
	
	@Override
	public MemberVO memberLogin(MemberVO member) {
		
		MemberVO lvo = membermapper.memberLogin(member);
		
		if(lvo != null && pwEncoder.matches(member.getMemberPw(),lvo.getMemberPw())) {
			return lvo;
		}
			
		return null;
	}

	@Override
	public void memberJoin(MemberVO member) throws Exception {
		String rawPw = "";
		String encodePw ="";
		
		rawPw = member.getMemberPw();
		encodePw = pwEncoder.encode(rawPw);
		member.setMemberPw(encodePw);
		
		membermapper.memberJoin(member);
		
	}

	@Override
	public int idCheck(String memberId) {
		return membermapper.idCheck(memberId);
	}

	@Override
	public int mailCheck(String memberEmail) {
		// TODO Auto-generated method stub
		return membermapper.mailCheck(memberEmail);
	}

	@Override
	public int membernicknameCheck(String memberNickname) {
		return membermapper.membernicknameCheck(memberNickname);
	}
	

}
