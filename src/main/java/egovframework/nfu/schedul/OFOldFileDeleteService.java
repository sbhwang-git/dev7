package egovframework.nfu.schedul;

import java.util.List;

import javax.annotation.Resource;

import org.apache.log4j.Logger;
import org.springframework.stereotype.Service;

import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.AddonOldFilesDelete;
import egovframework.nfu.utlsch.AddonUtil;
import egovframework.nfu.utlsch.CommonMap;

@Service
public class OFOldFileDeleteService {
	
	Logger log = Logger.getLogger(this.getClass());
	
	@Resource(name = "commonService")
	private CommonService commonService;
	
	// 스케줄링 아이디 : 임시파일삭제
	String atmcMotionId = "oldFileDelete";
	
	public void doJob() throws Exception {
		System.out.println("["+AddonUtil.getDateTime1()+"] 이전달파일 삭제 스케줄링.............................................");
	}
	
	public void service() throws Exception {
		
		// 현재 수행중인 프로세스가 있을 경우 중단
		if(SCAtmcMotionVO.getAutoServiceRunChecker()){
			System.out.println("["+AddonUtil.getDateTime1()+"] *****************           stop "+atmcMotionId+" Scheduler : process duplication run           *****************");
			return;
		}
		
		System.out.println("["+AddonUtil.getDateTime1()+"] *****************           start "+atmcMotionId+" Scheduler           *****************");
		
		String atmcMotionDetailInfo_timer_msg = "시작시간 : "+AddonUtil.getDateTime1(); 
		CommonMap selectCommonMap = new CommonMap();
		selectCommonMap.put("atmcMotionId", atmcMotionId);
		selectCommonMap.put("atmcMotionRgsde", AddonUtil.getDate());
		List searchAtmcMotionManage = commonService.selectList("sch_isignplus.searchAtmcMotionManage", selectCommonMap.getMap());
		int searchAtmcMotionManageSize = searchAtmcMotionManage.size();
		if(searchAtmcMotionManageSize > 0){
			System.out.println("["+AddonUtil.getDateTime1()+"] *****************           stop "+atmcMotionId+" Scheduler : duplication run           *****************");
			return;
		}else{
			// 자동동작관리 시작
			selectCommonMap.put("atmcMotionProgrsInfo", "start");
			selectCommonMap.put("atmcMotionDetailInfo", atmcMotionDetailInfo_timer_msg);
			try{
				commonService.insertQuery("sch_isignplus.insertAtmcMotionManageInfo", selectCommonMap.getMap());
				// 스케줄러 상태값 입력 : 임시파일삭제 시작
				SCAtmcMotionVO.setOldFileDelete(true);
			} catch (NullPointerException e) {
				System.out.println("["+AddonUtil.getDateTime1()+"] *****************           stop "+atmcMotionId+" Scheduler : duplication run (other server)           *****************");
				return;
			} catch (Exception e) {
				System.out.println("["+AddonUtil.getDateTime1()+"] *****************           stop "+atmcMotionId+" Scheduler : duplication run (other server)           *****************");
				return;
			}
		}
		
		// 자동동작관리 대기
		selectCommonMap.put("atmcMotionProgrsInfo", "ing");
		selectCommonMap.put("atmcMotionDetailInfo", "ready," + atmcMotionDetailInfo_timer_msg + ",종료시간 : " + AddonUtil.getDateTime1());
		commonService.updateQuery("sch_isignplus.updateAtmcMotionManageInfo", selectCommonMap.getMap());
		System.out.println("["+AddonUtil.getDateTime1()+"] *****************           "+atmcMotionId+" Scheduler ing(ready)           *****************");
		
		String resultMsg = AddonOldFilesDelete.AddonOldFilesDelete("clasHmpg");
		String returnResultMsg = "clasHmpg 이전달파일 삭제 실패";
		if(resultMsg.equals("success")){
			returnResultMsg = "clasHmpg 이전달파일 삭제 성공";
		}
		
		// 자동동작관리 대기
		selectCommonMap.put("atmcMotionProgrsInfo", "ing");
		selectCommonMap.put("atmcMotionDetailInfo", returnResultMsg + "," + atmcMotionDetailInfo_timer_msg + ",종료시간 : " + AddonUtil.getDateTime1());
		commonService.updateQuery("sch_isignplus.updateAtmcMotionManageInfo", selectCommonMap.getMap());
		System.out.println("["+AddonUtil.getDateTime1()+"] *****************           "+atmcMotionId+" Scheduler ing("+returnResultMsg+")           *****************");
		
		resultMsg = AddonOldFilesDelete.AddonOldFilesDelete("clubHmpg");
		if(resultMsg.equals("success")){
			returnResultMsg += ",clubHmpg 이전달파일 삭제 성공";
		}else{
			returnResultMsg += ",clubHmpg 이전달파일 삭제 실패";
		}

		// 자동동작관리 대기 - 서버단에서 처리함, 사용X
		/*selectCommonMap.put("atmcMotionProgrsInfo", "ing");
		selectCommonMap.put("atmcMotionDetailInfo", returnResultMsg + "," + atmcMotionDetailInfo_timer_msg + ",종료시간 : " + AddonUtil.getDateTime1());
		commonService.updateQuery("sch_isignplus.updateAtmcMotionManageInfo", selectCommonMap.getMap());
		System.out.println("["+AddonUtil.getDateTime1()+"] *****************           "+atmcMotionId+" Scheduler ing("+returnResultMsg+")           *****************");
		
		resultMsg = AddonOldFilesDelete.AddonOldFilesDelete("convertToHtml");
		if(resultMsg.equals("success")){
			returnResultMsg += ",convertToHtml 이전달파일 삭제 성공";
		}else{
			returnResultMsg += ",convertToHtml 이전달파일 삭제 실패";
		}*/

		// 자동동작관리 대기
		selectCommonMap.put("atmcMotionProgrsInfo", "ing");
		selectCommonMap.put("atmcMotionDetailInfo", returnResultMsg + "," + atmcMotionDetailInfo_timer_msg + ",종료시간 : " + AddonUtil.getDateTime1());
		commonService.updateQuery("sch_isignplus.updateAtmcMotionManageInfo", selectCommonMap.getMap());
		System.out.println("["+AddonUtil.getDateTime1()+"] *****************           "+atmcMotionId+" Scheduler ing("+returnResultMsg+")           *****************");
		
		resultMsg = AddonOldFilesDelete.AddonOldFilesDelete("excelDownload");
		if(resultMsg.equals("success")){
			returnResultMsg += ",excelDownload 이전달파일 삭제 성공";
		}else{
			returnResultMsg += ",excelDownload 이전달파일 삭제 실패";
		}
		
		// 자동동작관리 대기
		selectCommonMap.put("atmcMotionProgrsInfo", "ing");
		selectCommonMap.put("atmcMotionDetailInfo", returnResultMsg + "," + atmcMotionDetailInfo_timer_msg + ",종료시간 : " + AddonUtil.getDateTime1());
		commonService.updateQuery("sch_isignplus.updateAtmcMotionManageInfo", selectCommonMap.getMap());
		System.out.println("["+AddonUtil.getDateTime1()+"] *****************           "+atmcMotionId+" Scheduler ing("+returnResultMsg+")           *****************");
		
		resultMsg = AddonOldFilesDelete.AddonOldFilesDelete("scData");
		if(resultMsg.equals("success")){
			returnResultMsg += ",scData 이전달파일 삭제 성공";
		}else{
			returnResultMsg += ",scData 이전달파일 삭제 실패";
		}

		// 자동동작관리 진행중 상태값 입력
		selectCommonMap.put("atmcMotionProgrsInfo", "end");
		selectCommonMap.put("atmcMotionDetailInfo", returnResultMsg+"," + atmcMotionDetailInfo_timer_msg + ",종료시간 : " + AddonUtil.getDateTime1());
		commonService.updateQuery("sch_isignplus.updateAtmcMotionManageInfo", selectCommonMap.getMap());
		System.out.println("["+AddonUtil.getDateTime1()+"] *****************           end "+atmcMotionId+" Scheduler           *****************");
		// 스케줄러 상태값 입력 : 임시파일삭제 종료
		SCAtmcMotionVO.setOldFileDelete(false);
		
	}
	
}
