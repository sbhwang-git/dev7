package egovframework.nfu.co.sb.service;

import java.util.List;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.ui.ModelMap;

import egovframework.nfu.utlsch.CommonMap;

public interface sbSbscrbSchService {

	public String insertSbscrbInfo01(HttpServletRequest request, String sysID, ModelMap model);

	public void selectSysList(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap);

	public void selectSysMberCk(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap);

	public String insertSbscrbInfo02(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);

	public void selectMberIdInfo(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap);

	public void selectMbClasHmpgInfo(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap);

	public String insertSbscrbInfo03(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);

	public void insertSbscrbInfo(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);

	public void ssoInsertSbscrbInfo(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);

	public String selectSbscrbInfo(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);

	public void updateSbscrbInfo(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);

	public void updateChldrnInfo(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);

	public void deleteMberSysInfo(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);

	public void deleteChldrnInfo(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);

	public void insertChldrnInfo(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);

	public void secsnMberInfo(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);

	public String selectSbscrbInstt(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);

	public String indvdlinfoAgerPage(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap paramap, ModelMap model);

	public void insertAgreAt(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);

	public String insertMberTyPage(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap paramap, ModelMap model);

	public void insertMberTy(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);

	public void selectClsfList(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);

	public void selectSysClasList(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);

	public String insertSbscrbPinPage(HttpServletRequest request, String sysID, ModelMap model, CommonMap paramap);

	public String insertSbscrbPin(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, ModelMap model);

	public List selectAutoClassViewList(String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);

	public void selectDplctCheckInfo(String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);

	public void insertAddChldrn(String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);

	public void selectAddChldInfoCheck(String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap);

	public String selectNttListByMber(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);

	public void insertBookmrkList(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
	
	public void updateBookmrkList(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);

}
