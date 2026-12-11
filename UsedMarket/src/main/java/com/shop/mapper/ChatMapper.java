package com.shop.mapper;

import java.util.List;

import com.shop.model.ChatVO;

public interface ChatMapper {
	public void chatInsert(ChatVO chat);
	
	public List<ChatVO> chatlistSelect(int goodsId);
	
	public List<ChatVO> chatlistSelect2(int goodsId);
	
	public List<Integer> sellerSelect(String memberId);
	
	public List<Integer> buyerSelect(String memberId);
}
