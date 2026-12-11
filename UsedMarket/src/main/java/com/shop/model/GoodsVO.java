package com.shop.model;

import java.util.List;

public class GoodsVO {
	private int goodsId;
	
	private String title;
	
	private String image;

	private int price;
	
	private String region1;
	
	private String region2;
	
	private String content;

	private String safe;
	
	private String seller;
	
	private String buyer;
	
	private List<AttachImageVO> imageList;
	
	private String memberNickname;
	
	private int status;
	
	@Override
	public String toString() {
		return "GoodsVO [goodsId=" + goodsId + ", title=" + title + ", image=" + image + ", price=" + price
				+ ", region1=" + region1 + ", region2=" + region2 + ", content=" + content + ", safe=" + safe
				+ ", seller=" + seller + ", buyer=" + buyer + ", imageList=" + imageList + ", memberNickname="
				+ memberNickname + ", status=" + status + "]";
	}

	public String getMemberNickname() {
		return memberNickname;
	}

	public void setMemberNickname(String memberNickname) {
		this.memberNickname = memberNickname;
	}

	public List<AttachImageVO> getImageList() {
		return imageList;
	}

	public void setImageList(List<AttachImageVO> imageList) {
		this.imageList = imageList;
	}

	public String getImage() {
		return image;
	}

	public void setImage(String image) {
		this.image = image;
	}

	public int getGoodsId() {
		return goodsId;
	}

	public void setGoodsId(int goodsId) {
		this.goodsId = goodsId;
	}

	public String getTitle() {
		return title;
	}

	public void setTitle(String title) {
		this.title = title;
	}

	public int getPrice() {
		return price;
	}

	public void setPrice(int price) {
		this.price = price;
	}

	public String getRegion1() {
		return region1;
	}

	public void setRegion1(String region1) {
		this.region1 = region1;
	}

	public String getRegion2() {
		return region2;
	}

	public void setRegion2(String region2) {
		this.region2 = region2;
	}

	public String getContent() {
		return content;
	}

	public void setContent(String content) {
		this.content = content;
	}

	public String getSafe() {
		return safe;
	}

	public void setSafe(String safe) {
		this.safe = safe;
	}

	public String getSeller() {
		return seller;
	}

	public void setSeller(String seller) {
		this.seller = seller;
	}

	public String getBuyer() {
		return buyer;
	}

	public void setBuyer(String buyer) {
		this.buyer = buyer;
	}
	

	public int getStatus() {
		return status;
	}

	public void setStatus(int status) {
		this.status = status;
	}
}
