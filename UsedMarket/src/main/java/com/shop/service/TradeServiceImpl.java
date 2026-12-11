package com.shop.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.shop.mapper.TradeMapper;
import com.shop.model.AttachImageVO;
import com.shop.model.Criteria;
import com.shop.model.GoodsVO;

@Service
public class TradeServiceImpl implements TradeService{
	@Autowired
	private TradeMapper trademapper;
	
	@Transactional
	@Override
	public void goodssellsInsert(GoodsVO goods) {
		trademapper.goodssellsInsert(goods);
		
		if(goods.getImageList() == null || goods.getImageList().size() <= 0) {
			return;
		}
		
		goods.getImageList().forEach(attach ->{
			attach.setGoodsId(goods.getGoodsId());
			trademapper.imageInsert(attach);
		});
		
	}

	@Override
	public List<AttachImageVO> attachlistSelect(int goodsId) {
		return trademapper.attachlistSelect(goodsId);
	}

	@Override
	public GoodsVO goodsdetailSelect(int goodsId) {
		return trademapper.goodsdetailSelect(goodsId);
	}

	@Override
	public List<GoodsVO> trademainSelect() {
		return trademapper.trademainSelect();
	}

	@Override
	public List<GoodsVO> tradelistSelect(Criteria cri) {
		return trademapper.tradelistSelect(cri);
	}

	@Override
	public int tradetotalSelect(Criteria cri) {
		// TODO Auto-generated method stub
		return trademapper.tradetotalSelect(cri);
	}
	
	@Override
	public void updateTradeStatus(int goodsId, String buyerId, int status) {
	    trademapper.updateTradeStatus(goodsId, buyerId, status);
	}
	
	@Override
	@Transactional
	public void goodsDelete(int goodsId) {
		trademapper.goodsDelete(goodsId);
	}
	
	
	/* 상품 검색 */
	@Override
	public List<GoodsVO> getGoodsList(Criteria cri) {
				
		return trademapper.getGoodsList(cri);
	}

	/* 사품 총 갯수 */
	@Override
	public int goodsGetTotal(Criteria cri) {

		
		return trademapper.goodsGetTotal(cri);
		
	}

	@Override
	public void shipUpdate(int goodsId, int stauts) {
		trademapper.goodsstatusUpdate(goodsId,stauts);
		
	}

}
