package com.shop.service;

import java.util.List;

import com.shop.model.ChatVO;

public interface ChatService {
	public void chatInsert(ChatVO chat);
	
	public List<ChatVO> chatlistSelect(int goodsId);
	
	public List<ChatVO> chatlistSelect2(int goodsId);
	
	public List<Integer> goodsidsbymemberSelect(String memberId);
	
}
