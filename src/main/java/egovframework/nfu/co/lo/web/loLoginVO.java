package egovframework.nfu.co.lo.web;

import java.io.Serializable;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import egovframework.nfu.utlsch.AddonUtil;

public class loLoginVO implements Serializable{

	private static final long serialVersionUID = 807821431910254981L;

	private Map userInfo;
	String mberId;
	String mberNm;
	String mberTy;
	String deptNm;
	String beloFourteenAt;
	List authList;
	
	
	public String getMberTy() {
		return mberTy;
	}

	public void setMberTy(String mberTy) {
		this.mberTy = mberTy;
	}

	public Map getRetUserInfo() {
		return userInfo;
	}

	public void setRetUserInfo(Map userInfo) {
		this.userInfo = userInfo;
	}
	
	public String getMberId() {
		return mberId;
	}

	public void setMberId(String mberId) {
		this.mberId = mberId;
	}

	public String getMberNm() {
		return mberNm;
	}

	public void setMberNm(String mberNm) {
		this.mberNm = mberNm;
	}

	public String getDeptNm() {
		return deptNm;
	}

	public void setDeptNm(String deptNm) {
		this.deptNm = deptNm;
	}
	
	public String getBeloFourteenAt() {
		return beloFourteenAt;
	}

	public void setBeloFourteenAt(String beloFourteenAt) {
		this.beloFourteenAt = beloFourteenAt;
	}
	
	public List getAuthList() {
		return authList;
	}

	public void setAuthList(List authList) {
		this.authList = authList;
	}
	
	
	/** WAS 클러스터 Serializable 추가 */
	public static loLoginVO transLoginVO(Map<String,Object> mberInfo) {
		loLoginVO loginVO = null;
		if(mberInfo != null){
			loginVO = new loLoginVO();
			loginVO.setMberId(AddonUtil.nvlEmpty(""+mberInfo.get("mberId")));
			loginVO.setMberNm(AddonUtil.nvlEmpty(""+mberInfo.get("mberNm").toString()));
			loginVO.setAuthList((List)mberInfo.get("authList"));
			loginVO.setRetUserInfo(mberInfo);
		}
		return loginVO;
	}
	public static loLoginVO transLoginVO(HashMap<String,Object> mberInfo) {
		loLoginVO loginVO = null;
		if(mberInfo != null){
			loginVO = new loLoginVO();
			loginVO.setMberId(AddonUtil.nvlEmpty(""+mberInfo.get("mberId")));
			loginVO.setMberNm(AddonUtil.nvlEmpty(""+mberInfo.get("mberNm").toString()));
			loginVO.setAuthList((List)mberInfo.get("authList"));
			loginVO.setRetUserInfo(mberInfo);
		}
		return loginVO;
	}
	public static Map transLoginVO(loLoginVO mberInfo) {
		Map loginVO = null;
		if(mberInfo != null){
			loginVO = new HashMap();
			loginVO.put("mberId",AddonUtil.nvlEmpty(mberInfo.getMberId()));
			loginVO.put("mberNm",AddonUtil.nvlEmpty(mberInfo.getMberNm()));
			loginVO.put("authList",mberInfo.getAuthList());
		}
		return loginVO;
	}
	
	
}
