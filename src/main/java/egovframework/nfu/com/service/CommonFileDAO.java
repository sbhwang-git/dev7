package egovframework.nfu.com.service;

import java.util.List;
import java.util.Map;
import java.util.Properties;

import javax.annotation.Resource;

import org.apache.log4j.Logger;
import org.egovframe.rte.fdl.cmmn.exception.FdlException;//import egovframework.rte.fdl.cmmn.exception.FdlException;
import org.egovframe.rte.psl.dataaccess.EgovAbstractMapper;
import org.egovframe.rte.psl.dataaccess.util.EgovMap;
import org.springframework.stereotype.Repository;

@Repository("commonFileDAO")
public class CommonFileDAO extends EgovAbstractMapper {

	Logger log = Logger.getLogger(this.getClass());

	@Resource(name = "globalsProperties")
	private Properties globalsProperties;

    /**
     * Method 쿼리 결과 Map 리턴
     * @param sqlMapId - ibatis sqlMapId
     * @param parameterMap - FORM 객체
     * @return 쿼리 결과 Map
     * @throws FdlException
     * @exception   Exception
     * @see
     */
	public Map getSelectMap(String sqlMapId, Map parameterMap) {
		Map resultMap = null;

		try {
			long startTime = System.currentTimeMillis();

			List resultList = getSqlSession().selectList(sqlMapId, parameterMap);
			
			if (resultList.size() > 0)
				resultMap = (Map) resultList.get(0);
			else
				resultMap = new EgovMap();

			long endTime = System.currentTimeMillis();
			
			if (log.isDebugEnabled())
				log.debug("[sqlMapId:" + sqlMapId + "]query execute TIME : " + (endTime - startTime) + "(ms)]]");
		} catch (NullPointerException e) {
			log.debug("CommonFileDAO [getSelectMap] NullPointerException : " + e.getMessage());
		}

		return resultMap;
	}

    /* IBATIS의 selectKey를 사용하기 위해 추가 - kss */
	public int getInsertResult(String sqlMapId, Object parameterMap) {

		int rObj = 0;

		try {
			long startTime = System.currentTimeMillis();
			
			rObj = getSqlSession().insert(sqlMapId, parameterMap);			
			log.debug("rObj :" + rObj);

			long endTime = System.currentTimeMillis();
			
			if (log.isDebugEnabled())
				log.debug("[sqlMapId:" + sqlMapId + "]query execute TIME : " + (endTime - startTime) + "(ms)]]");
		} catch (NullPointerException e) {
			log.debug("CommonFileDAO [getInsertResult] NullPointerException : " + e.getMessage());
		}

		return rObj;
	}

    /**
     * Method 쿼리 결과 LIST 리턴
     * @param sqlMapId - ibatis sqlMapId
     * @param parameterMap - FORM 객체
     * @return 쿼리 결과 List
     * @throws FdlException
     * @exception   Exception
     * @see
     */
	public List getSelectResult(String sqlMapId, Map parameterMap) {
		List list = null;

		try {
			long startTime = System.currentTimeMillis();

			list = getSqlSession().selectList(sqlMapId, parameterMap);

			long endTime = System.currentTimeMillis();
			
			if (log.isDebugEnabled())
				log.debug("[sqlMapId:" + sqlMapId + "] query execute TIME : " + (endTime - startTime) + "(ms)]]");
		} catch (NullPointerException e) {
			log.debug("CommonFileDAO [getSelectResult] NullPointerException : " + e.getMessage());
		}

		return list;
	}

}
