package com.shop.mapper;

import java.util.List;

import org.apache.ibatis.annotations.Param;

import com.shop.model.AttachImageVO;
import com.shop.model.Criteria;
import com.shop.model.GoodsVO;

public interface TradeMapper {
	public void goodssellsInsert(GoodsVO goods);
	
	public void imageInsert(AttachImageVO vo);
	
	public List<AttachImageVO> attachlistSelect(int goodsId);
	
	public GoodsVO goodsdetailSelect(int goodsId);
	
	public List<GoodsVO> trademainSelect();
	
	public List<GoodsVO> tradelistSelect(Criteria cri);
	
	public int tradetotalSelect(Criteria cri);
	
	void updateTradeStatus(@Param("goodsId") int goodsId,
            @Param("buyerId") String buyerId,
            @Param("status")  int status);
	
	public void goodsDelete(int goodsId);
	
	/* 상품 검색 */
	public List<GoodsVO> getGoodsList(Criteria cri);
	
	/* 상품 총 갯수 */
	public int goodsGetTotal(Criteria cri);
	
	//status 1-> 2 배송 보냄
	public void goodsstatusUpdate(@Param("goodsId")int goodsId,@Param("status") int status);
}
