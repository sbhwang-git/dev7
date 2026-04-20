package egovframework.nfu.com.web;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;
import java.util.List;
import java.util.Map;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import com.google.gson.Gson;

import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.CommonMap;

@Controller
public class CommonController {

	@Resource(name = "commonService")
	CommonService commonService;

	Logger log = Logger.getLogger(this.getClass());

	/**
	 * 조회 (ajax)[selectType : List(다건), Info(단건) / sqlID]
	 *
	 * @param selectType
	 * @param response
	 * @param commonMap
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/common/select{selectType}.do")
	public void selectList(@PathVariable String selectType, HttpServletResponse response, CommonMap commonMap) {
		log.debug("commonmcontroller === "+commonMap.getMap());
		Gson gson = new Gson();

		String sqlId = (String) commonMap.get("sqlId");
		String json = "";

		if (selectType.equals("List")) {
			List list = null;
			
			try {
				list = commonService.selectList(sqlId, commonMap.getMap());
				for(int i = 0 ; i < list.size() ; i ++){
					log.debug("list === "+list.get(i));
				}
			} catch (IOException e) {
				log.debug(" CommonController[selectList] IOException : " + e.getMessage());
			} catch (SQLException e) {
				log.debug(" CommonController[selectList] SQLException : " + e.getMessage());
			}
			
			json = gson.toJson(list);
		} else if (selectType.equals("Info")) {
			Map<String, Object> paramMap = null;
			
			try {
				paramMap = commonService.selectMap(sqlId, commonMap.getMap());
			} catch (IOException e) {
				log.debug(" CommonController[selectList - selectMap] IOException : " + e.getMessage());
			} catch (SQLException e) {
				log.debug(" CommonController[selectList - selectMap] SQLException : " + e.getMessage());
			}
			
			json = gson.toJson(paramMap);
		}

		PrintWriter out = null;

		try {
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();
			out.print(json);
		} catch (IOException e) {
			log.debug(" CommonController[selectList - out.print(json)] IOException : " + e.getMessage());
		} finally {
			out.flush();
			out.close();
		}

		return;
	}

	/**
	 * 추가 (ajax)[sqlID]
	 *
	 * @param response
	 * @param commonMap
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/common/insertInfo.do")
	public void insertInfo(HttpServletResponse response, CommonMap commonMap) {
		String sqlId = (String) commonMap.get("sqlId");
		int json = 0;
		try {
			json += commonService.insertQuery(sqlId, commonMap.getMap());
		} catch (IOException e) {
			log.debug(" CommonController[insertInfo] IOException : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(" CommonController[insertInfo] SQLException : " + e.getMessage());
		}
		
		PrintWriter out = null;

		try {
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();
			out.print(json);
		} catch (IOException e) {
			log.debug(" CommonController[insertInfo - out.print(json)] IOException : " + e.getMessage());
		} finally {
			out.flush();
			out.close();
		}
	}

	/**
	 * 수정 (ajax)[sqlID]
	 *
	 * @param response
	 * @param commonMap
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/common/updateInfo.do")
	public void updateInfo(HttpServletResponse response, CommonMap commonMap) {
		String sqlId = (String) commonMap.get("sqlId");
		int json = 0;
		try {
			json += commonService.updateQuery(sqlId, commonMap.getMap());
		} catch (IOException e) {
			log.debug(" CommonController[updateInfo] IOException : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(" CommonController[updateInfo] SQLException : " + e.getMessage());
		}
		
		PrintWriter out = null;

		try {
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();
			out.print(json);
		} catch (IOException e) {
			log.debug(" CommonController[insertInfo - out.print(json)] IOException : " + e.getMessage());
		} finally {
			out.flush();
			out.close();
		}
	}

	/**
	 * 삭제 (ajax)[sqlID]
	 *
	 * @param commonMap
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/common/deleteInfo.do")
	public void deleteInfo(HttpServletResponse response, CommonMap commonMap) {
		String sqlId = (String) commonMap.get("sqlId");
		int json = 0;
		try {
			json += commonService.deleteQuery(sqlId, commonMap.getMap());
		} catch (IOException e) {
			log.debug(" CommonController[deleteInfo] IOException : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(" CommonController[deleteInfo] SQLException : " + e.getMessage());
		}
		PrintWriter out = null;

		try {
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();
			out.print(json);
		} catch (IOException e) {
			log.debug(" CommonController[insertInfo - out.print(json)] IOException : " + e.getMessage());
		} finally {
			out.flush();
			out.close();
		}
	}

}
