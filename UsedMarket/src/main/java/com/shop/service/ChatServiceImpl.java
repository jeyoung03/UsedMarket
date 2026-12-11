package com.shop.service;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.shop.mapper.ChatMapper;
import com.shop.model.ChatVO;

@Service
public class ChatServiceImpl implements ChatService{
	
	@Autowired
	private ChatMapper chatmapper;
	
	@Override
	public void chatInsert(ChatVO chat) {
		chatmapper.chatInsert(chat);
		
	}

	@Override
	public List<ChatVO> chatlistSelect(int goodsId) {
		return chatmapper.chatlistSelect(goodsId);
	}
	
	@Override
	public List<ChatVO> chatlistSelect2(int goodsId) {
		return chatmapper.chatlistSelect2(goodsId);
	}

	@Override
	public List<Integer> goodsidsbymemberSelect(String memberId) {
		List<Integer> sellerGoods = chatmapper.sellerSelect(memberId);
        List<Integer> buyerGoods = chatmapper.buyerSelect(memberId);

        Set<Integer> goodsIds = new HashSet<>();
        if (sellerGoods != null) goodsIds.addAll(sellerGoods);
        if (buyerGoods != null) goodsIds.addAll(buyerGoods);

        return new ArrayList<>(goodsIds);
		
	}

}
