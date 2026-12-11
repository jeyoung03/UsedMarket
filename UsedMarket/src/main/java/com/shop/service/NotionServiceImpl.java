package com.shop.service;

import java.util.List;

import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.shop.mapper.AdminMapper;
import com.shop.mapper.NotionMapper;
import com.shop.model.AdminpostVO;
import com.shop.model.Criteria;
import com.shop.model.MemberVO;

@Service
public class NotionServiceImpl implements NotionService {

	@Autowired
	private NotionMapper notionmapper;
	
	@Autowired
	private HttpSession session;
	
	@Override
	public AdminpostVO notiondetailSelect(int postId) {
		return notionmapper.notiondetailSelect(postId);
	}

	@Override
	public List<AdminpostVO> notionlistSelect(Criteria cri) {
		return notionmapper.notionlistSelect(cri);
	}

	@Override
	public int notiontotalSelect(Criteria cri) {
		return notionmapper.notiontotalSelect(cri);
	}

	@Override
	public void notionDelete(int postId) {
		
		MemberVO member = (MemberVO) session.getAttribute("member");
		if("ADMIN".equals(member.getMemberRole())) {
			notionmapper.notionDelete(postId);
		} else {
			System.out.print("어드민이 아님");
		}
		
	}
	
	
}
