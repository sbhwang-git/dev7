package egovframework.nfu.ap.st.service;

import java.io.IOException;
import java.sql.SQLException;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.springframework.stereotype.Service;

import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.CommonMap;

@Service("stTransSchService")
public class StTransSchServiceImpl implements StTransSchService{

    @Resource(name = "commonService")
    CommonService commonService;

    Logger log = Logger.getLogger(this.getClass());


    /**
     *  번역 통계 등록
     *
     */
	public void insertTranslateInfo(String sysID,HttpServletRequest request,HttpServletResponse response, CommonMap commonMap) {
		try {
			commonService.insertQuery("sch_st_trans.insertTransInfo", commonMap.getMap());
		} catch (SQLException|IOException e) {
			log.debug(" insertTranslateInfo SQLException : " + e.getMessage());
		}
	}

} 
