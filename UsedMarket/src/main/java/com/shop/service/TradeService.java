package com.shop.service;

import java.util.List;

import com.shop.model.AttachImageVO;
import com.shop.model.Criteria;
import com.shop.model.GoodsVO;

public interface TradeService {
	public void goodssellsInsert(GoodsVO goods);
	
	public List<AttachImageVO> attachlistSelect(int goodsId);
	
	public GoodsVO goodsdetailSelect(int goodsId);
	
	public List<GoodsVO> trademainSelect();
	
	public List<GoodsVO> tradelistSelect(Criteria cri);
	
	public int tradetotalSelect(Criteria cri);
	
	void updateTradeStatus(int goodsId, String buyerId, int status);
	
	public void goodsDelete(int goodsId);
	
	/* 상품 검색 */
	public List<GoodsVO> getGoodsList(Criteria cri);
	
	/* 상품 총 갯수 */
	public int goodsGetTotal(Criteria cri);
	
	//status 1->2
	public void shipUpdate(int goodsId, int status);
}
