package com.shop.service;

import java.util.List;

import com.shop.model.Criteria;
import com.shop.model.GoodsVO;
import com.shop.model.MemberVO;

public interface MypageService {
	public int setmypageUpdate(MemberVO member);
	
	public MemberVO getmemberUpdate(MemberVO member);
	
	public List<GoodsVO> sellinglistSelect(Criteria cri);
	
	public int sellingtotalSelect(Criteria cri);
	
	public List<GoodsVO> buyinglistSelect(Criteria cri);
	
	public int buyingtotalSelect(Criteria cri);
	
	public List<GoodsVO> mainlistSelect(Criteria cri);
	
	public int maintotalSelect(Criteria cri);
}
