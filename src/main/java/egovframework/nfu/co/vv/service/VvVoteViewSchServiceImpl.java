package egovframework.nfu.co.vv.service;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.springframework.stereotype.Service;
import org.springframework.ui.ModelMap;

import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.AddonUtil;
import egovframework.nfu.utlsch.CommonAuth;
import egovframework.nfu.utlsch.CommonLog;
import egovframework.nfu.utlsch.CommonMap;
import egovframework.nfu.utlsch.CommonUtil;
import egovframework.nfu.utlsch.SystemSchSessionInfo;
import egovframework.nfu.utlsch.WebFilterUtil;

@Service("vvVoteViewSchService")
public class VvVoteViewSchServiceImpl implements VvVoteViewSchService{
	Logger log = Logger.getLogger(this.getClass());

	@Resource(name = "commonService")
    private CommonService commonService;
	
	/**
	 * 투표 리스트 조회(사용자페이지)
	 * @param sysID
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return
	 */
	public String selectVoteViewList(String sysID,HttpServletRequest request, CommonMap commonMap, ModelMap model)  {
		try {
			if( commonMap.get("startDate") == null){   
				//월 첫째날
				String beginDt = CommonUtil.getMonthFirst();
				commonMap.put("startDate", beginDt);
			}
			
			if( commonMap.get("endDate") == null){ 
				//월말날짜
				String endDt = CommonUtil.getMonthEnmt();					
				commonMap.put("endDate", endDt);
			}
			
			//시스템 아이디 설정
			commonMap.put("sysId", sysID);
			//투표리스트 조회
			Map voteListPaging = commonService.selectPageList("sch_vm_vote.selectVoteList", commonMap.getMap(), 10, request);
			model.addAttribute("voteListPaging",voteListPaging);
			model.addAttribute("voteMap",commonMap.getMap());
			
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "selectVoteViewList");
		}
		model.addAttribute("content", "nfu/sch/co/vv/voteViewList.jsp");
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
	}
	
	/**
	 * 투표 조회 페이지
	 * @param sysID
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return
	 */
	public String viewVote(String sysID, HttpServletRequest request, CommonMap commonMap, ModelMap model)  {
		try {
			
			//투표 상세조회
			Map voteinfo = commonService.selectMap("sch_vm_vote.viewVoteInfo", commonMap.getMap());
			if(voteinfo != null){
			
				//투표 설명 태그 처리
				//String voteDc = (String)voteinfo.get("voteDc");
				//voteinfo.put("voteDc", CommonUtil.getTextareaPrint(voteDc));
				
	    		String voteCn = voteinfo.get("voteDc").toString();
	    		voteCn = WebFilterUtil.getSecReverseTxt(voteCn);
				model.addAttribute("voteCn", voteCn);
	    		
				model.addAttribute("voteinfo", voteinfo);
				
	    		//투표수 조회
	    		Map votePrtcpnt = commonService.selectMap("sch_vm_vote.votePrtcpnt", commonMap.getMap());
	    		model.addAttribute("votePrtcpnt", votePrtcpnt);
	    		
	    		//일반투표, 항목리스트 검색
	    		String voteKind = voteinfo.get("voteKind").toString();
	    		String voteMulit = AddonUtil.nvlEmpty(""+voteinfo.get("voteMulit"));
	    		if (voteKind.equals("일반투표")) {
	    				//투표항목리스트 조회
	    			if(voteMulit.equals("B")){
		    			commonMap.put("voteMulit","B");
	    			}
		    			List voteIteminfo = commonService.selectList("sch_vm_vote.viewVoteItemInfo", commonMap.getMap());
		    			model.addAttribute("voteIteminfo", voteIteminfo);   
		    			
		    			HashMap voteCountMap = new HashMap();
		    			HashMap voteCountMap2= new HashMap();
	 
		    			voteCountMap.put("voteNm", commonMap.get("voteNm"));
		    			if(voteMulit.equals("B")){
		    			List voteGroupList = commonService.selectList("sch_vm_vote.selectVoteGroup", voteinfo);	
		 		         model.addAttribute("voteGroupList",voteGroupList);
		    			//전체 투표수 설정
		    			int total = 0;
		    			int k = 1;
		    			Map chk = new HashMap<>();
		    			for (int i = 0; i < voteGroupList.size(); i++) {
		    				Map a = (Map) voteGroupList.get(i);
		    				String groupSn = a.get("voteGroupSn").toString();
		    				voteCountMap2.put("groupIem",groupSn);
		    				voteCountMap2.put("voteNm",commonMap.get("voteNm"));
		    				List voteIteminfo2 = commonService.selectList("sch_vm_vote.viewVoteItemInfo2", voteCountMap2);
		    				
		    				for(int j =1; j<=voteIteminfo2.size(); j++ ){
		    					//항목별 투표수 조회
		    					voteCountMap.put("item", ""+j);
		    					voteCountMap.put("groupIem", ""+groupSn);
		    					
		    					chk = commonService.selectMap("sch_vm_vote.voteCount", voteCountMap);
		    					voteCountMap.put(k+"count", chk.get("cnt"));
		    					k++;
		    				
		    				}
		    				total += Integer.parseInt(chk.get("cnt").toString());
						}
		    			voteCountMap.put("total", total);
		    			model.addAttribute("voteCountMap",voteCountMap);
		    			}else{
		    			int total = 0;
		    			
		    			for (int i = 1; i <= voteIteminfo.size(); i++) {
		    				
		    				//항목별 투표수 조회
		    				voteCountMap.put("item", ""+i);
		    				Map chk = commonService.selectMap("sch_vm_vote.voteCount", voteCountMap);
		    				voteCountMap.put(i+"count", chk.get("cnt"));
		    				
		    				//전체 투표수
		    				total += Integer.parseInt(chk.get("cnt").toString());
						}
		    			
		    			voteCountMap.put("total", total);
		    			model.addAttribute("voteCountMap",voteCountMap);
		    			}
	    		}else if (voteKind.equals("다중투표")) {
	    			//투표항목리스트 조회
		    			commonMap.put("voteMulit","B");
		    			List voteIteminfo = commonService.selectList("sch_vm_vote.mulitVoteItemInfo", commonMap.getMap());
		    			
		    			
		    			HashMap voteCountMap = new HashMap();
		    			HashMap voteCountMap2= new HashMap();
	 
		    			voteCountMap.put("voteNm", commonMap.get("voteNm"));
		    			List voteGroupList = commonService.selectList("sch_vm_vote.selectVoteGroup", voteinfo);	
		 		         model.addAttribute("voteGroupList",voteGroupList);
		    			//전체 투표수 설정
		    			int total = 0;
		    			int k = 1;
		    			Map chk = new HashMap<>();
		    			for (int i = 0; i < voteGroupList.size(); i++) {
		    				Map voteGroup = (Map) voteGroupList.get(i);
		    				
		    				String groupSn = voteGroup.get("voteGroupSn").toString();
		    				voteCountMap2.put("groupIem",groupSn);
		    				voteCountMap2.put("voteNm",commonMap.get("voteNm"));
		    				List voteIteminfo2 = commonService.selectList("sch_vm_vote.mulitVoteItemInfo", voteCountMap2);
		    				
		    			}
		    			model.addAttribute("voteIteminfo", voteIteminfo);   
	    	    //찬반 투표
				} else{
					HashMap voteCountMap = new HashMap();
					voteCountMap.put("voteNm", commonMap.get("voteNm"));
					
					//투표 전체수 설정
					int total = 0;
					
					//항목 투표수 조회
					voteCountMap.put("item", "1");
					Map chk = commonService.selectMap("sch_vm_vote.voteCount", voteCountMap);
					voteCountMap.put("apprvl", chk.get("cnt"));
					
					//전체투표수 설정
					total += Integer.parseInt(chk.get("cnt").toString());
					
					//항목 투표수 조회
					voteCountMap.put("item", "2");
					chk = commonService.selectMap("sch_vm_vote.voteCount", voteCountMap);
					voteCountMap.put("opps", chk.get("cnt"));
					
					//전체투표수 설정
					total += Integer.parseInt(chk.get("cnt").toString());
					
					voteCountMap.put("total", total);
					model.addAttribute("voteCountMap",voteCountMap);
				}
	    		model.addAttribute("voteMap",commonMap.getMap());
	    		model.addAttribute("content", "nfu/sch/co/vv/voteViewInfo.jsp");
			}else{
				return "redirect:/"+sysID+"/vv/vote/selectVoteViewList.do";
			}
    		
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "viewVote");
		}
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
	}
	
	/**
	 * 투표 하기
	 * @param sysID
	 * @param request
	 * @param commonMap
	 * @param model
	 */
	public void voteCompt(String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
		int chk = 0;
		try {
			//사용자 정보 호출
			Map<String, Object> userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			//시스템 정보 호출
			Map<String,String> sysInfo = SystemSchSessionInfo.getSessionSysInfo(request, sysID);
			
			Map voteinfo = commonService.selectMap("sch_vm_vote.viewVoteInfo", commonMap.getMap());
			String vTkind = Objects.toString(voteinfo.get("kind"),"");
			if(vTkind.equals("진행")) {
				String voteAuthor = voteinfo.get("voteAuthor").toString();
				String voteKind = voteinfo.get("voteKind").toString();
				String voteMulit = AddonUtil.nvlEmpty(""+voteinfo.get("voteMulit"));
				
				if (commonMap.get("voteAuthor").equals("voteListChk")) {
					
					Map comfirm = commonService.selectMap("sch_vm_vote.voteListChk", commonMap.getMap());
					//대상자인지 확인
					if (comfirm != null) {
						//대상자일 때 투표했으면
						if (comfirm.get("flag").equals("Y")) {
							//이미 투표 한 경우
							chk = 2;
						} else {
							//투표처리 flag = N > Y 
							chk = commonService.updateQuery("sch_vm_vote.updateVoteList", commonMap.getMap());
							
							//이력등록
							commonMap.put("userId", commonMap.get("orginlId"));
							if (voteKind.equals("복수투표")) {
								String item = commonMap.get("iemSn").toString();
								String[] arrItem = item.split(",");
								
								//투표
								for (int i = 0; i < arrItem.length; i++) {
									commonMap.put("iemSn", arrItem[i]);
									chk = commonService.insertQuery("sch_vm_vote.voteCompt", commonMap.getMap());
								}
								
							} else {
								if(voteMulit.equals("B")){
									String item = commonMap.get("iemSn").toString();
									String[] arrItem = item.split(",");
									String[] groupItem = new String[50];
									for (int i = 0; i < arrItem.length; i++) {
										String iemSn= arrItem[i];
										groupItem = iemSn.split("/");
										commonMap.put("groupIem", groupItem[0]);
										commonMap.put("iemSn", groupItem[1]);
										chk = commonService.insertQuery("sch_vm_vote.voteCompt", commonMap.getMap());
									}
								}else{
								//투표
								chk = commonService.insertQuery("sch_vm_vote.voteCompt", commonMap.getMap());
								}
							}
						}
						
					//투표대상 아님
					} else {
						chk = 3;
					}
					
				//투표대상인지 조회	
				} else if(CommonAuth.hasAuthForBbs(userInfo,voteAuthor,sysInfo) && userInfo != null) {
					commonMap.put("userId", userInfo.get("mberId"));
					commonMap.put("userIp", CommonUtil.getPublicIpByUser(request));
					
					//투표여부 조회
					Map comfirm = commonService.selectMap("sch_vm_vote.comfirm", commonMap.getMap());
					int cnt = Integer.parseInt(comfirm.get("cnt").toString());
					
					//투표안함
					if (cnt==0) { 
						if (voteKind.equals("복수투표") ) {
							
							String item = commonMap.get("iemSn").toString();
							String[] arrItem = item.split(",");
							
							//투표
							for (int i = 0; i < arrItem.length; i++) {
								commonMap.put("iemSn", arrItem[i]);
								chk = commonService.insertQuery("sch_vm_vote.voteCompt", commonMap.getMap());
							}
							
						} else {
						
							if(voteMulit.equals("B")){
								String item = commonMap.get("iemSn").toString();
								String[] arrItem = item.split(",");
								String[] groupItem = new String[50];
								for (int i = 0; i < arrItem.length; i++) {
									String iemSn= arrItem[i];
									groupItem = iemSn.split("/");
									commonMap.put("groupIem", groupItem[0]);
									commonMap.put("iemSn", groupItem[1]);
									chk = commonService.insertQuery("sch_vm_vote.voteCompt", commonMap.getMap());
									}
									 	
								
							}else{
								//투표
								chk = commonService.insertQuery("sch_vm_vote.voteCompt", commonMap.getMap());
							}
						}
						
					} else {
						 //이미 투표 한 경우
						chk = 2;
					}
				} else {
					//투표대상 아님
					chk = 3;
				}
			}
			else {
				chk = -1;
			}
			
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "voteCompt");
		}
		
		PrintWriter out = null;
		
		try {
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();
			out.print(chk);
		} catch (IOException e) {
			CommonLog.debug(e, this.getClass(), "voteCompt");
		} finally {
			if ( out != null ) {
	             out.flush();
			     out.close();
			}
		}
	}
	
	/**
	 * 투표결과표시알림창
	 *
	 * @param request 
	 * @param response
	 * @param paramMap
	 * @param model
	 * @return List RSsysList, Map nttsList, Map paramMap
	 */
	public String selectVoteResult(String sysID, HttpServletRequest request, CommonMap commonMap, ModelMap model) {
		try {
			//투표 상세조회
			Map voteinfo = commonService.selectMap("sch_vm_vote.viewVoteInfo", commonMap.getMap());
			if(voteinfo != null){
			
				//투표 설명 태그 처리
				//String voteDc = (String)voteinfo.get("voteDc");
				//voteinfo.put("voteDc", CommonUtil.getTextareaPrint(voteDc));
				
	    		String voteCn = voteinfo.get("voteDc").toString();
	    		voteCn = WebFilterUtil.getSecReverseTxt(voteCn);
				model.addAttribute("voteCn", voteCn);
	    		
				model.addAttribute("voteinfo", voteinfo);
				String voteMulit = AddonUtil.nvlEmpty(""+voteinfo.get("voteMulit"));
				if(voteMulit.equals("B")){
    				 commonMap.put("voteMulit","B");
				}
 	            	//투표 그룹조회
 		            List voteGroupList = commonService.selectList("sch_vm_vote.selectVoteGroup", voteinfo);	
 		            model.addAttribute("voteGroupList",voteGroupList);
				
	    		//투표수 조회
	    		Map votePrtcpnt = commonService.selectMap("sch_vm_vote.votePrtcpnt", commonMap.getMap());
	    		model.addAttribute("votePrtcpnt", votePrtcpnt);
	    		
	    		//일반투표, 항목리스트 검색
	    		String voteKind = voteinfo.get("voteKind").toString();
	    		if (voteKind.equals("일반투표")) {
	    			//투표항목리스트 조회

	    			List voteIteminfo = commonService.selectList("sch_vm_vote.viewVoteItemInfo", commonMap.getMap());
	    			model.addAttribute("voteIteminfo", voteIteminfo);   
	    			
	    			HashMap voteCountMap = new HashMap();
	    			HashMap voteCountMap2= new HashMap();
 
	    			voteCountMap.put("voteNm", commonMap.get("voteNm"));
	    			if(voteMulit.equals("B")){
	    			//전체 투표수 설정
	    			int total = 0;
	    			int k = 1;
	    			Map chk = new HashMap<>();
	    			for (int i = 0; i < voteGroupList.size(); i++) {
	    				Map voteGroup = (Map) voteGroupList.get(i);
	    				String groupSn = voteGroup.get("voteGroupSn").toString();
	    				voteCountMap2.put("groupIem",groupSn);
	    				voteCountMap2.put("voteNm",commonMap.get("voteNm"));
	    				List voteIteminfo2 = commonService.selectList("sch_vm_vote.viewVoteItemInfo2", voteCountMap2);
	    				
	    				for(int j =1; j<=voteIteminfo2.size(); j++ ){
	    					//항목별 투표수 조회
	    					voteCountMap.put("item", ""+j);
	    					voteCountMap.put("groupIem", ""+groupSn);
	    					
	    					chk = commonService.selectMap("sch_vm_vote.voteCount", voteCountMap);
	    					voteCountMap.put(k+"count", chk.get("cnt"));
	    					k++;
	    				}
	    				total += Integer.parseInt(chk.get("cnt").toString());
  				
					}
	    		
	    			voteCountMap.put("total", total);
	    			model.addAttribute("voteCountMap",voteCountMap);
	    			}else{
	    			int total = 0;
	    			
	    			for (int i = 1; i <= voteIteminfo.size(); i++) {
	    				
	    				//항목별 투표수 조회
	    				voteCountMap.put("item", ""+i);
	    				Map chk = commonService.selectMap("sch_vm_vote.voteCount", voteCountMap);
	    				voteCountMap.put(i+"count", chk.get("cnt"));
	    				
	    				//전체 투표수
	    				total += Integer.parseInt(chk.get("cnt").toString());
					}
	    			
	    			voteCountMap.put("total", total);
	    			model.addAttribute("voteCountMap",voteCountMap);
	    			}
	    		
	    		}else if (voteKind.equals("다중투표")) {
	    			//투표항목리스트 조회
		    			commonMap.put("voteMulit","B");
		    			List voteIteminfo = commonService.selectList("sch_vm_vote.mulitVoteItemInfo", commonMap.getMap());
		    			
		    			
		    			HashMap voteCountMap = new HashMap();
		    			HashMap voteCountMap2= new HashMap();
	 
		    			voteCountMap.put("voteNm", commonMap.get("voteNm"));
		    			 voteGroupList = commonService.selectList("sch_vm_vote.selectVoteGroup", voteinfo);	
		 		         model.addAttribute("voteGroupList",voteGroupList);
		    			//전체 투표수 설정
		    			int total = 0;
		    			int k = 1;
		    			Map chk = new HashMap<>();
		    			for (int i = 0; i < voteGroupList.size(); i++) {
		    				Map voteGroup = (Map) voteGroupList.get(i);
		    				
		    				String groupSn = voteGroup.get("voteGroupSn").toString();
		    				voteCountMap2.put("groupIem",groupSn);
		    				voteCountMap2.put("voteNm",commonMap.get("voteNm"));
		    				List voteIteminfo2 = commonService.selectList("sch_vm_vote.mulitGroupItemInfo", voteCountMap2);
		    				for(int j =1; j<=voteIteminfo2.size(); j++ ){
		    					//항목별 투표수 조회
		    					voteCountMap.put("item", ""+j);
		    					voteCountMap.put("groupIem", ""+groupSn);
		    					
		    					chk = commonService.selectMap("sch_vm_vote.voteCount", voteCountMap);
		    					voteCountMap.put(k+"count", chk.get("cnt"));
		    					k++;
		    					
		    				
		    					
		    					voteCountMap.put("voteNm", commonMap.get("voteNm"));
		    					
		    					if(voteGroup.get("voteKind").equals("찬반투표")){
		    						voteCountMap.put("item", "1");
			    					chk = commonService.selectMap("sch_vm_vote.voteCount", voteCountMap);
			    					voteCountMap.put("apprvl"+groupSn, chk.get("cnt"));
			    					
			    					//전체투표수 설정
			    					total += Integer.parseInt(chk.get("cnt").toString());
			    					
			    					//항목 투표수 조회
			    					voteCountMap.put("item", "2");
			    					chk = commonService.selectMap("sch_vm_vote.voteCount", voteCountMap);
			    					voteCountMap.put("opps"+groupSn, chk.get("cnt"));
		    					}
		    					//항목 투표수 조회
		    					
		    				}
		    				
		    				
		    				
		    			}
		    			total =  (int) commonService.selectObject("sch_vm_vote.voteTotal", voteCountMap2);
		    			voteCountMap.put("total", total);
		    			model.addAttribute("voteCountMap",voteCountMap);
		    			model.addAttribute("voteIteminfo", voteIteminfo);   
	    	    //찬반 투표
				} else{
					HashMap voteCountMap = new HashMap();
					voteCountMap.put("voteNm", commonMap.get("voteNm"));
					
					//투표 전체수 설정
					int total = 0;
					
					//항목 투표수 조회
					voteCountMap.put("item", "1");
					Map chk = commonService.selectMap("sch_vm_vote.voteCount", voteCountMap);
					voteCountMap.put("apprvl", chk.get("cnt"));
					
					//전체투표수 설정
					total += Integer.parseInt(chk.get("cnt").toString());
					
					//항목 투표수 조회
					voteCountMap.put("item", "2");
					chk = commonService.selectMap("sch_vm_vote.voteCount", voteCountMap);
					voteCountMap.put("opps", chk.get("cnt"));
					
					//전체투표수 설정
					total += Integer.parseInt(chk.get("cnt").toString());
					
					voteCountMap.put("total", total);
					model.addAttribute("voteCountMap",voteCountMap);
				}
	    		model.addAttribute("voteMap",commonMap.getMap());
			}
    		
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "viewVote");
		}
		return "forward:/WEB-INF/jsp/nfu/sch/co/vv/voteResult.jsp";
	}
	
	/**
	 * 투표수 조회
	 */
	public void selectVoteListPagingCount2(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
		int chk = 0;
		
		try {
			//투표수 조회
			Map map = commonService.selectMap("sch_vm_vote.selectVoteListPagingCount2", commonMap.getMap());
			chk = Integer.parseInt(map.get("cnt").toString());
			
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "selectVoteListPagingCount2");
		}
		
		PrintWriter out = null;
		try {
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();
			out.print(chk);
		} catch (IOException e) {
			CommonLog.debug(e, this.getClass(), "selectVoteListPagingCount2");
		} finally {
			if ( out != null ) {
	             out.flush();
			     out.close();
			}
		}
	}
	
	/**
	 * 투표하기 체크
	 * @param sysID
	 * @param request
	 * @param commonMap
	 * @param model
	 */
	public void voteAuthCheck(String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
		boolean authCheck = false;
		try {
			//사용자 정보 호출
			Map<String, Object> userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			
			//투표 상세조회
			Map voteinfo = commonService.selectMap("sch_vm_vote.viewVoteInfo", commonMap.getMap());
			if(voteinfo != null){
				if (voteinfo.get("voteAuthor").equals("voteListChk")) {
					authCheck = true;
				}else{
					if(userInfo != null){
						authCheck = true;
					}else{
						authCheck = false;
					}
				}
				
			}
			
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "voteCompt");
		}
		
		PrintWriter out = null;
		
		try {
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();
			out.print(authCheck);
		} catch (IOException e) {
			CommonLog.debug(e, this.getClass(), "voteCompt");
		} finally {
			if ( out != null ) {
	             out.flush();
			     out.close();
			}
		}
	} 
	
}