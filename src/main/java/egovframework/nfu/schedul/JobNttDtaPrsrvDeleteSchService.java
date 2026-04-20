package egovframework.nfu.schedul;

import java.io.IOException;
import java.net.InetAddress;
import java.sql.SQLException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;

import javax.annotation.Resource;

import org.apache.log4j.Logger;
import org.springframework.dao.DuplicateKeyException;
import org.springframework.stereotype.Service;

import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.AddonUtil;

/**
 *	Class Name	: JobNttDtaPrsrvDeleteSchService.java
 *	Description	: 게시판 자료 보존기간 만료에 의한 게시물 삭제 스케줄링
 *	Modification Information
 *
 *	수정일		수정자		수정내용
 *	-----------	----------	---------------------------
 *	2025.11.21	ljm			최초 생성
 *
 *
 *	@author  ljm
 *	@created 2025.11.21
 *	@version 1.0
 */

@Service
public class JobNttDtaPrsrvDeleteSchService {
	Logger log = Logger.getLogger(this.getClass());
	
	@Resource(name = "commonService")
	private CommonService commonService;
	
	final String atmcMotionId = "jobNttDtaPrsvDelete";
	
	public void doJob() throws Exception {
		log.debug("["+AddonUtil.getDateTime1()+"] 게시판 자료 보존기간 만료에 의한 게시물 삭제 스케줄링.............................................");
	}  
	
	public void service() throws Exception {
		
		if(SCAtmcMotionVO.getAutoServiceRunChecker()){
			log.debug("["+AddonUtil.getDateTime1()+"] *****************           stop "+atmcMotionId+" Scheduler : process duplication run           *****************");
			return;
		}
		
		log.debug("["+AddonUtil.getDateTime1()+"] *****************           start "+atmcMotionId+" Scheduler           *****************");
		
		Map<String, Object> atmcMotionManageInfoMap = new HashMap<String, Object>();
		atmcMotionManageInfoMap.put("atmcMotionId", atmcMotionId);
		atmcMotionManageInfoMap.put("atmcMotionRgsde", AddonUtil.getDate()); // yyyy/MM/dd
		List<?> atmcMotionManageList = commonService.selectList("sch_isignplus.searchAtmcMotionManage", atmcMotionManageInfoMap);
		
		if(atmcMotionManageList.size() > 0){
			log.debug("["+AddonUtil.getDateTime1()+"] *****************           stop "+atmcMotionId+" Scheduler : duplication run           *****************");
			
			return;
		}else{
			try{
				atmcMotionManageInfoMap.put("atmcMotionProgrsInfo", "start");
				atmcMotionManageInfoMap.put("atmcMotionDetailInfo", "시작시간 : " + AddonUtil.getDateTime1());
				commonService.insertQuery("sch_isignplus.insertAtmcMotionManageInfo", atmcMotionManageInfoMap);
				
				SCAtmcMotionVO.setNttDtaPrsrvDelete(true);
			} catch(DuplicateKeyException e) {
				log.debug("["+AddonUtil.getDateTime1()+"] *****************           stop "+atmcMotionId+" Scheduler : duplication run (other server)           *****************");
				
				return;
			} catch (Exception e) {
				log.debug("["+AddonUtil.getDateTime1()+"] *****************           stop "+atmcMotionId+" Scheduler : 알 수 없음           *****************");
				
				return;
			}
		}
		
		updateAtmcMotionManageInfo("ing", getAtmcMotionDetailInfo("게시판 자료 보존기간 만료에 의한 게시물 삭제 목록 조회"));
		List<Map<String, Object>> selectNttDelList = commonService.selectList("sch_isignplus.selectNttDtaPrsrvDelList", null);
		
		if(selectNttDelList == null || selectNttDelList.size() == 0) {
			updateAtmcMotionManageInfo("end", getAtmcMotionDetailInfo("게시판 자료 보존기간 만료에 의한 게시물 삭제 대상 없음(0 건)"));
			SCAtmcMotionVO.setNttDtaPrsrvDelete(false);
			
			return;
		}else {
			updateAtmcMotionManageInfo(
					"ing"
					, getAtmcMotionDetailInfo("게시판 자료 보존기간 만료에 의한 게시물 삭제 시작, (전체게시물카운트 : " + selectNttDelList.size() + ")")
				);
			
			final String serverIp = InetAddress.getLocalHost().getHostAddress();
			int deletedCnt = 0;
			
			for(Map<String, Object> nttDelInfo : selectNttDelList) {
				String nttSn = Objects.toString(nttDelInfo.get("nttSn"), "");
				
				try {
					// 게시물삭제
					commonService.updateQuery("sch_isignplus.deleteNttDtaPrsrvInfo", nttDelInfo);
					deletedCnt++;
					
					nttDelInfo.put("histGroupSeq", commonService.selectObject("sch_fr_system.selectSeqHistGroupSeq", null));
					nttDelInfo.put("histUserIp", serverIp);
					nttDelInfo.put("histTy", "D");
					nttDelInfo.put("insertType", "ntt");
					nttDelInfo.put("histUserId", "SYSTEM");
					nttDelInfo.put("histUserNm", "시스템");
					nttDelInfo.put("nttDtrn", "보존기간만료");
					
					// 이력 등록
					commonService.insertQuery("sch_fr_system.insertNttHistInfo", nttDelInfo);
					
				} catch(IOException | SQLException e) {
					log.debug("["+AddonUtil.getDateTime1()+"] *****************           ing " + atmcMotionId + " Scheduler deleteNttDtaPrsrvInfo error occur (nttSn : " + nttSn + ")       *****************");
				} catch (Exception e) {
					log.debug("["+AddonUtil.getDateTime1()+"] *****************           ing " + atmcMotionId + " Scheduler deleteNttDtaPrsrvInfo error occur (nttSn : " + nttSn + ")       *****************");
				}
			}	
			
			//종료
			updateAtmcMotionManageInfo(
					"end"
					, getAtmcMotionDetailInfo("게시판 자료 보존기간 만료에 의한 게시물 삭제 완료, (전체게시물카운트 : " + selectNttDelList.size() + ", 삭제게시물카운트 : " + String.valueOf(deletedCnt) + ")")
				);
			log.debug("["+AddonUtil.getDateTime1()+"] *****************           end "+atmcMotionId+" Scheduler           *****************");
			// 스케줄러 상태값 입력 : 임시파일삭제 종료
			SCAtmcMotionVO.setNttDtaPrsrvDelete(false);
		}
		
	}
	
	/**
	 * 자동동작 상세 정보를 리턴한다.
	 * @param msg
	 * @param startTime
	 * @param endTime
	 * @return
	 */
	private String getAtmcMotionDetailInfo(String msg) {
		return "[" + AddonUtil.getDateTime1() + "]" + msg;
	}
	
	/**
	 * 자동동작관리 정보를 업데이트 한다.
	 * @param atmcMotionProgrsInfo
	 * @param atmcMotionDetailInfo
	 * @throws IOException
	 * @throws SQLException
	 */
	private void updateAtmcMotionManageInfo(String atmcMotionProgrsInfo, String atmcMotionDetailInfo) {
		try {
			Map<String, Object> selectMap = new HashMap<String, Object>();
			selectMap.put("atmcMotionId", atmcMotionId);
			selectMap.put("atmcMotionRgsde", AddonUtil.getDate()); // yyyy/MM/dd
			selectMap.put("atmcMotionProgrsInfo", atmcMotionProgrsInfo);
			selectMap.put("atmcMotionDetailInfo", atmcMotionDetailInfo);
			commonService.updateQuery("sch_isignplus.updateAtmcMotionManageInfo", selectMap);
		} catch (SQLException | IOException e) {
			log.debug("["+AddonUtil.getDateTime1()+"] *****************           ing " + atmcMotionId + " Scheduler updateAtmcMotionManageInfo error occur     *****************");
		} catch (Exception e) {
			log.debug("["+AddonUtil.getDateTime1()+"] *****************           ing " + atmcMotionId + " Scheduler updateAtmcMotionManageInfo error occur     *****************");
		}
	}
}
