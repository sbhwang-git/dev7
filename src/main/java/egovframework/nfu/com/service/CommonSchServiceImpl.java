package egovframework.nfu.com.service;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import java.util.Map;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;

import org.egovframe.rte.fdl.cmmn.EgovAbstractServiceImpl;//egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import org.springframework.stereotype.Service;
import org.springframework.ui.ModelMap;

import egovframework.com.cmm.ParamObj;
import egovframework.nfu.utlsch.CommonAuth;

@Service("commonSchService")
public class CommonSchServiceImpl extends EgovAbstractServiceImpl implements CommonSchService{
	
	@Resource(name = "commonSchDAO")
	private CommonSchDAO commonSchDAO;
	
	/**
	 * 단건 Map 조회
	 * @param sqlId
	 * @param paramMap
	 * @return Map
	 * @thorws Exception
	 */
	public <K, V> Map<K, V> selectMap(String sqlId, Map<?, ?> paramMap) throws IOException, SQLException {
		return commonSchDAO.selectMap(sqlId, paramMap);
	}
	
	/**
	 * 단건 Object 조회
	 * @param sqlId
	 * @param paramMap
	 * @return Object
	 * @thorws Exception
	 */
	public Object selectObject(String sqlId, Map paramMap) throws IOException, SQLException {
		return commonSchDAO.selectObject(sqlId, paramMap);
	}
	
	/**
	 * 다건 조회
	 * @param sqlId
	 * @param paramMap
	 * @return List
	 * @thorws Exception
	 */
	public <T> List<T> selectList(String sqlId, Map<?, ?> paramMap) throws IOException, SQLException {
		return commonSchDAO.selectList(sqlId, paramMap);
	}
	
	/**
	 * 다건 조회 페이징
	 * @param sqlId
	 * @param paramMap
	 * @return List
	 * @thorws Exception
	 */
	public Map selectPageList(String sqlId, Map paramMap, int listCo, HttpServletRequest request) throws IOException, SQLException {
		return commonSchDAO.selectPageList(sqlId, paramMap, listCo, request);
	}
	
	/**
	 * 데이터 Insert
	 * @param sqlId
	 * @param paramMap
	 * @return int(처리건수)
	 * @thorws Exception
	 */
	public int insertQuery(String sqlId, Map paramMap) throws IOException, SQLException {
		return commonSchDAO.insertQuery(sqlId, paramMap);
	}
	
	/**
	 * 데이터 Update
	 * @param sqlId
	 * @param paramMap
	 * @return int(처리건수)
	 * @thorws Exception
	 */
	public int updateQuery(String sqlId, Map paramMap) throws IOException, SQLException {
		return commonSchDAO.updateQuery(sqlId, paramMap);
	}
	
	/**
	 * 데이터 Delete
	 * @param sqlId
	 * @param paramMap
	 * @return int(처리건수)
	 * @thorws Exception
	 */
	public int deleteQuery(String sqlId, Map paramMap) throws IOException, SQLException {
		return commonSchDAO.deleteQuery(sqlId, paramMap);
	}
	
	public Boolean setIsAuth(ParamObj paramObj) {
    	Map<String, Object> loginInfo = paramObj.get("loginInfo");
    	String[] item = paramObj.get("item");
    	Map<String, Object> appleInfo = paramObj.get("appleInfo");
    	String sysID = paramObj.get("sysID");
    	ModelMap model = paramObj.get("model");
		boolean isAuth = false;
    	/*사용가능한 권한 체크*/
    	if (loginInfo != null) {
	    	if(item.length > 0){
	    		for(int i=0; i<item.length; i++){
	    			if((appleInfo !=null && CommonAuth.hasAdminAuth(appleInfo)) || CommonAuth.hasAuth(loginInfo,sysID,item[i])){	
	    				isAuth = true;
	    	    	}
	    		}
	    	}
    	}
    	model.addAttribute("isAuth",isAuth);
    	return isAuth;
	}
}
