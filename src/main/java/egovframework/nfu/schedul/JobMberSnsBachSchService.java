package egovframework.nfu.schedul;

import java.io.IOException;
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
import egovframework.nfu.utlsch.CommonLog;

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
public class JobMberSnsBachSchService {
	Logger log = Logger.getLogger(this.getClass());
	
	@Resource(name = "commonService")
	private CommonService commonService;
	
	final String atmcMotionId = "jobMberSnsBach";
	
	public void doJob() throws Exception {
		log.debug("["+AddonUtil.getDateTime1()+"]  스케줄링.............................................");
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
				
				SCAtmcMotionVO.setMberSnsBach(true);
			} catch(DuplicateKeyException e) {
				log.debug("["+AddonUtil.getDateTime1()+"] *****************           stop "+atmcMotionId+" Scheduler : duplication run (other server)           *****************");
				
				return;
			} catch (Exception e) {
				log.debug("["+AddonUtil.getDateTime1()+"] *****************           stop "+atmcMotionId+" Scheduler : 알 수 없음           *****************");
				
				return;
			}
		}
		
		Map tmpMap = new HashMap();
		Map nttInfo = null;
		Map upperNttMap = null;
		List upperNtt = null; 
		String srchNttSn = "";
		
		// 배치테이블 존재여부 체크
		int chkExistBachCnt = (int)commonService.selectObject("sch_isignplus.chkExistBachCnt", null);
		if(chkExistBachCnt > 0) {
			updateAtmcMotionManageInfo(
				"ing"
				, getAtmcMotionDetailInfo("sns계정 연동 시작, (연동 계정 개수 : " + chkExistBachCnt + ")")
			);
			
			Map bachMap = new HashMap<>();
			String kakaoId = "";
			String googleId = "";
			String naverId = "";
			String italkId = "";
			int updatChk = 0;
			int chkExistNtt = 0;
			int chkExistNttAnswer = 0;
			List selectMberBachList = commonService.selectList("sch_isignplus.selectMberBachList", tmpMap);
			for(int idx = 0; selectMberBachList != null && idx < selectMberBachList.size(); idx++) {
				bachMap = (Map)selectMberBachList.get(idx);
				
				kakaoId = Objects.toString(bachMap.get("kakaoId"),"");
    			googleId = Objects.toString(bachMap.get("googleId"),"");
    			naverId = Objects.toString(bachMap.get("naverId"),"");
    			italkId = Objects.toString(bachMap.get("italkId"),"");
				
    			// 카카오ID 체크
				if(!kakaoId.equals("")) {
					updateSnsIdInfo(bachMap, kakaoId);
				}
				
				// 구글ID 체크
				if(!googleId.equals("")) {
					updateSnsIdInfo(bachMap, googleId);
				}
				
				// 네이버ID 체크
				if(!naverId.equals("")) {
					updateSnsIdInfo(bachMap, naverId);
				}
				
				// 아이톡톡ID 체크
				if(!italkId.equals("")) {
					updateSnsIdInfo(bachMap, italkId);
				}
				
				// bach테이블의 상태값 Y로 수정
				updatChk += commonService.updateQuery("sch_isignplus.updateMberBachYn", bachMap);
			}
			
			//종료
			updateAtmcMotionManageInfo(
				"end"
				, getAtmcMotionDetailInfo("sns계정 연동 완료, (연동 계정 카운트 : " + chkExistBachCnt + ", 연동 계정 완료 카운트 : " + String.valueOf(updatChk) + ")")
			);
			SCAtmcMotionVO.setMberSnsBach(false);
			log.debug("["+AddonUtil.getDateTime1()+"] *****************           end "+atmcMotionId+" Scheduler           *****************");
		
		}else {
			System.out.println("["+AddonUtil.getDateTime1()+"] *****************           stop "+atmcMotionId+" Scheduler : sns계정 연동 대상 없음(0 건)           *****************");
			updateAtmcMotionManageInfo("end", getAtmcMotionDetailInfo("sns계정 연동 대상 없음(0 건)"));
			SCAtmcMotionVO.setMberSnsBach(false);
			
			return;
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
	
	/**
	 * snsId 업데이트
	 * @param bachMap
	 * @param snsId
	 */
	public void updateSnsIdInfo(Map bachMap, String snsId){
		
		int chkExistNtt = 0;
		int chkExistNttAnswer = 0;
		int chkExistFr = 0;
		int chkExistEr = 0;
		int chkExistCvpl = 0;
		int chkExistMber = 0;
		int chkExistSnsMber = 0;
		int chkExistSnsMberTy = 0;
		
		try {
			
			bachMap.put("snsId", snsId);
			// 게시물 작성자 ID 수정
			chkExistNtt = (int)commonService.selectObject("sch_isignplus.chkExistNttRegId", bachMap);
			if(chkExistNtt > 0) {
				commonService.updateQuery("sch_isignplus.updateNttRegIdInfo", bachMap);
			}
			
			// 댓글 게시물 작성자 ID 수정
			chkExistNttAnswer = (int)commonService.selectObject("sch_isignplus.chkExistNttAnswerRegId", bachMap);
			if(chkExistNttAnswer > 0) {
				commonService.updateQuery("sch_isignplus.updateNttAnswerRegIdInfo", bachMap);
			}
			
			// 시설예약
			chkExistFr = (int)commonService.selectObject("sch_isignplus.chkExistFacilitiesRentRegId", bachMap);
			if(chkExistFr > 0) {
				commonService.updateQuery("sch_isignplus.updateFacilitiesRentRegIdInfo", bachMap);
			}
			
			// 교외체험
			chkExistEr = (int)commonService.selectObject("sch_isignplus.chkExistEtrmtRegId", bachMap);
			if(chkExistEr > 0) {
				commonService.updateQuery("sch_isignplus.updateEtrmtRegIdInfo", bachMap);
			}
			
			// 민원
			chkExistCvpl = (int)commonService.selectObject("sch_isignplus.chkExistCvplRegId", bachMap);
			if(chkExistCvpl > 0) {
				commonService.updateQuery("sch_isignplus.updateCvplRegIdInfo", bachMap);
			}
			
			// 회원테이블
			//mberId 체크
			chkExistMber = (int)commonService.selectObject("sch_isignplus.chkExistMberRegId", bachMap);
			if(chkExistMber > 0) {
				//회원테이블(TAP_MM_MBER_TY) snsId 체크
				chkExistSnsMberTy = (int)commonService.selectObject("sch_isignplus.chkExistSnsMberTyRegId", bachMap);
				if(chkExistSnsMberTy > 0) {
					commonService.updateQuery("sch_isignplus.updateSnsMberTyRegIdInfo", bachMap);
				}
				
			}else {
				//회원테이블(TAP_MM_MBER_MANAGE) snsId 체크
				chkExistSnsMber = (int)commonService.selectObject("sch_isignplus.chkExistSnsMberRegId", bachMap);
				if(chkExistSnsMber > 0) {
					commonService.updateQuery("sch_isignplus.updateSnsMberRegIdInfo", bachMap);
				}
				
				//회원테이블(TAP_MM_MBER_TY) snsId 체크
				chkExistSnsMberTy = (int)commonService.selectObject("sch_isignplus.chkExistSnsMberTyRegId", bachMap);
				if(chkExistSnsMberTy > 0) {
					commonService.updateQuery("sch_isignplus.updateSnsMberTyRegIdInfo", bachMap);
				}
			}
			
		}catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "updateSnsIdInfo");
		} 

	}
}
