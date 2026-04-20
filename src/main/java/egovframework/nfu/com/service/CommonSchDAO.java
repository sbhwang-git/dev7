package egovframework.nfu.com.service;

import java.io.IOException;
import java.sql.SQLException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.servlet.http.HttpServletRequest;

import org.egovframe.rte.psl.dataaccess.EgovAbstractMapper;
import org.springframework.stereotype.Repository;

import egovframework.nfu.utlsch.CommonPaging;
import egovframework.nfu.utlsch.CommonUtil;

@Repository("commonSchDAO")
public class CommonSchDAO extends EgovAbstractMapper {
	
	/**
	 * 단건 Map 조회
	 * @param sqlId
	 * @param paramMap
	 * @return Map
	 * @thorws Exception
	 */
	public <K, V> Map<K, V> selectMap(String sqlId, Map<?, ?> paramMap) throws IOException, SQLException {
		return getSqlSession().selectOne(sqlId, paramMap);
	}
	
	/**
	 * 단건 Object 조회
	 * @param sqlId
	 * @param paramMap
	 * @return Object
	 * @thorws Exception
	 */
	public Object selectObject(String sqlId, Map paramMap) throws IOException, SQLException {
		return getSqlSession().selectOne(sqlId, paramMap);
	}
	
	/**
	 * 다건 조회
	 * @param sqlId
	 * @param paramMap
	 * @return List
	 * @thorws Exception
	 */
	public <T> List<T> selectList(String sqlId, Map<?, ?> paramMap) throws IOException, SQLException {
		return getSqlSession().selectList(sqlId, paramMap);
	}

	/**
	 * 다건 조회 페이징
	 * @param sqlId
	 * @param paramMap
	 * @return List
	 * @thorws Exception
	 */
	public Map selectPageList(String sqlId, Map paramMap, int listCo, HttpServletRequest request) throws IOException, SQLException {
		//int totalCo = (int)selectObject(sqlId+"PagingCount", paramMap);
		int pageSn = 1;
		String mapPageSn = (String)paramMap.get("currPage");
		if(mapPageSn != null && !mapPageSn.equals(""))
			pageSn = Integer.parseInt(mapPageSn);
		paramMap.put("maxSn", pageSn*listCo);
		paramMap.put("minSn", (pageSn-1)*listCo);
		
		Map<String,Object> returnMap = new HashMap<String,Object>();
		List list = getSqlSession().selectList(sqlId+"Paging", paramMap);
		returnMap.put("list", list);
		int totalCo = 0;
		if(list != null && list.size() > 0){
			String strTotalCo = ""+((Map<String, Object>)list.get(0)).get("listTotalCount");
			if(strTotalCo != null){
				totalCo = Integer.parseInt(strTotalCo);
			}
			// 발생할 경우 추가적인 작업필요 : 서비스하는 경우에는 원래 로직이 돌아가도록 보정
			else{
				//totalCo = (int)selectObject(sqlId+"PagingCount", paramMap);
				//Integer.parseInt("작업중 미처리사항발생으로 에러");
			}
		} 
		CommonPaging commonPaging = new CommonPaging(request, totalCo, pageSn, listCo, paramMap);
		returnMap.put("pageTag", commonPaging.getPageTag());
		returnMap.put("totalCo", totalCo);
		int maxIdx = totalCo-(pageSn-1)*listCo;
		returnMap.put("maxIdx", maxIdx);
		returnMap.put("totalCoComma", CommonUtil.getCommaString(""+totalCo));
		returnMap.put("currPage", pageSn);
		returnMap.put("totalPage", commonPaging.getTotalPage());
		return returnMap;
	}
	
	/**
	 * 데이터 Insert
	 * @param sqlId
	 * @param paramMap
	 * @return int(처리건수)
	 * @thorws Exception
	 */
	public int insertQuery(String sqlId, Map paramMap) throws IOException, SQLException {
		return getSqlSession().insert(sqlId, paramMap);
	}
	
	/**
	 * 데이터 Update
	 * @param sqlId
	 * @param paramMap
	 * @return int(처리건수)
	 * @thorws Exception
	 */
	public int updateQuery(String sqlId, Map paramMap) throws IOException, SQLException {
		return getSqlSession().update(sqlId, paramMap);
	}
	
	/**
	 * 데이터 Delete
	 * @param sqlId
	 * @param paramMap
	 * @return int(처리건수)
	 * @thorws Exception
	 */
	public int deleteQuery(String sqlId, Map paramMap) throws IOException, SQLException {
		return getSqlSession().delete(sqlId, paramMap);
	}
	
	
}
