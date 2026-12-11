package com.shop.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.shop.mapper.MypageMapper;
import com.shop.model.Criteria;
import com.shop.model.GoodsVO;
import com.shop.model.MemberVO;

@Service
public class MypageServiceImpl implements MypageService{

	@Autowired
	private MypageMapper mypagemapper;
	
	@Override
	public int setmypageUpdate(MemberVO member) {
		return mypagemapper.setmypageUpdate(member);
		
	}

	@Override
	public MemberVO getmemberUpdate(MemberVO member) {
		
		return mypagemapper.getmemberUpdate(member);
	}

	@Override
	public List<GoodsVO> sellinglistSelect(Criteria cri) {
		return mypagemapper.sellinglistSelect(cri);
	}

	@Override
	public int sellingtotalSelect(Criteria cri) {
		return mypagemapper.sellingtotalSelect(cri);
	}

	@Override
	public List<GoodsVO> buyinglistSelect(Criteria cri) {
		return mypagemapper.buyinglistSelect(cri);
	}

	@Override
	public int buyingtotalSelect(Criteria cri) {
		return mypagemapper.buyingtotalSelect(cri);
	}

	@Override
	public List<GoodsVO> mainlistSelect(Criteria cri) {
		return mypagemapper.mainlistSelect(cri);
	}

	@Override
	public int maintotalSelect(Criteria cri) {
		return mypagemapper.maintotalSelect(cri);
	}
	
}
