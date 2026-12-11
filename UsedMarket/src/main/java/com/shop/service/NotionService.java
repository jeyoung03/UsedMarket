package com.shop.service;

import java.util.List;

import com.shop.model.AdminpostVO;
import com.shop.model.Criteria;

public interface NotionService {
	public AdminpostVO notiondetailSelect(int postId);
	
	public List<AdminpostVO> notionlistSelect(Criteria cri);
	
	public int notiontotalSelect(Criteria cri);
	
	public void notionDelete(int postId);
}
