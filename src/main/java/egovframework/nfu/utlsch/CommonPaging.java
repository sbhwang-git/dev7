package egovframework.nfu.utlsch;

import java.util.Iterator;
import java.util.Map;
import java.util.Set;

import javax.servlet.http.HttpServletRequest;

public class CommonPaging {
	
	// 첫페이지
	private int firstPage;
	// 마지막페이지
	private int lastPage;
	// 현재페이지
	private int currPage;
	// 이전페이지
	private int prevPage;
	// 다음페이지
	private int nextPage;
	// 페이징
	private String pageTag;
	// 전체페이지
	private int totalPage;
	// 페이징 단위
	private int pageDefaultCo = 10;
	
	public CommonPaging(HttpServletRequest request, int totalCo, int pageSn, int listCo, Map paramMap){
		setPageDefaultCo(request);
		// 현재페이지
		currPage = pageSn;
		// 첫페이지
		firstPage = 1;
		// 마지막페이지
		totalPage = totalCo/listCo;
		int addList = totalCo%listCo;
		if(addList > 0)
			totalPage += 1;
		lastPage = totalPage;
		// 이전페이지
		prevPage = 0;
		if(currPage > pageDefaultCo){
			if(currPage%pageDefaultCo>0){
				prevPage = currPage/pageDefaultCo*pageDefaultCo;
			} else {
				prevPage = (currPage/pageDefaultCo-1)*pageDefaultCo;
			}
		}
		// 다음페이지
		nextPage = 0;
		if(lastPage > pageDefaultCo){
			if(currPage%pageDefaultCo>0){
				nextPage = (currPage/pageDefaultCo+1)*pageDefaultCo+1;
			} else {
				nextPage = (currPage/pageDefaultCo)*pageDefaultCo+1;
			}
			if(nextPage > lastPage){
				nextPage = 0;
			}
		}
		// 페이징 그리기
		pageTag = createPageTag(request, totalCo, listCo, paramMap);
	}
	
	public String createPageTag(HttpServletRequest request, int totalCo, int listCo, Map paramMap){
		String reqUri = request.getRequestURI();
		String[] reqUriArr = reqUri.split("/");
		String tmpSysId = null;
		
		if (reqUriArr != null && reqUriArr.length > 1) {
			tmpSysId = reqUriArr[1];
		}
		
		//포탈 새로운 페이징 태그 css 사용으로 sysId가 portal일 경우에만 전용 tag 생성 함수 타도록 수정
		if("dreameon".equals(tmpSysId)) {
			return createPortalPageTag(request, totalCo, listCo, paramMap);
		}else {
			return createDefaultPageTag(request, totalCo, listCo, paramMap);
		}
		
	}
	
	/**
	 * 기존 pagetage 생성 함수
	 * @param request
	 * @param totalCo
	 * @param listCo
	 * @param paramMap
	 * @return
	 */
	protected String createDefaultPageTag(HttpServletRequest request, int totalCo, int listCo, Map paramMap) {
		String currentURL = request.getRequestURI();
		StringBuffer sb = new StringBuffer();
		// 1건 이상일경우 페이징 처리
		if(totalCo > 0){
			sb.append("<form name=\"pagingForm\" action=\""+currentURL+"\" method=\"post\">\n");
			sb.append("<input type=\"hidden\" name=\"currPage\" value=\""+currPage+"\" />\n");
			Set<String> keySet = paramMap.keySet();

			Iterator<String> keyIterator = keySet.iterator();

			while(keyIterator.hasNext()) {
			    String key = keyIterator.next();
			    if(!key.equals("currPage")){
//			    	String value = paramMap.get(key).toString();
			    	String value = AddonUtil.nvlEmpty(""+paramMap.get(key),"");
			    	sb.append("<input type=\"hidden\" name=\""+key+"\" value=\""+value+"\" />\n");
			    }
			}  

			sb.append("<div class=\"ac\">\n");
			sb.append("<ul class=\"pagination\">\n");
			if(totalPage > pageDefaultCo){
				int sIdx = 1;
				int eIdx = lastPage;
				if(currPage%pageDefaultCo > 0)
					sIdx = currPage/pageDefaultCo*pageDefaultCo+1;
				else
					sIdx = (currPage/pageDefaultCo-1)*pageDefaultCo+1;
				eIdx = sIdx + (pageDefaultCo-1);
				if(eIdx > lastPage)
					eIdx = lastPage;
				if (currPage == 1) {
					sb.append("<li class=\"page-pre disabled\"><a href=\"#wrap\" onclick=\"goPaging(1)\" class=\"first\" title=\"처음페이지\"><<</a></li>\n");
				} else {
					sb.append("<li class=\"page-pre\"><a href=\"#wrap\" onclick=\"goPaging(1)\" class=\"first\" title=\"처음페이지\"><<</a></li>\n");
				}
				if(prevPage > 0){
				sb.append("<li class=\"page-pre\"><a href=\"#wrap\" onclick=\"goPaging("+prevPage+")\" class=\"first\" title=\"이전페이지\"><</a></li>\n");
				}
				for(int idx=sIdx;idx<=eIdx;idx++){
					if(currPage == idx){
						sb.append("<li class=\"active\"><a class=\"on\" title=\"현재페이지\">"+idx+"</a></li>\n");
					} else {
						sb.append("<li><a href=\"#wrap\" onclick=\"goPaging("+idx+")\">"+idx+"</a></li>");
					}
				}
				if(nextPage > 0){
				sb.append("<li class=\"page-next\"><a href=\"#wrap\" onclick=\"goPaging("+nextPage+")\" class=\"last\" title=\"다음페이지\">></a></li>\n");
				}
				if (currPage == lastPage) {
					sb.append("<li class=\"page-next disabled\"><a href=\"#wrap\" onclick=\"goPaging("+lastPage+")\" class=\"last\" title=\"마지막페이지\">>></a></li>\n");
				} else {
					sb.append("<li class=\"page-next\"><a href=\"#wrap\" onclick=\"goPaging("+lastPage+")\" class=\"last\" title=\"마지막페이지\">>></a></li>\n");
				}
			} else if(totalPage > 1 && totalPage <( pageDefaultCo+1)) {
				sb.append("<li class=\"page-pre\"><a href=\"#wrap\" onclick=\"goPaging(1)\" class=+\"first\" title=\"이전페이지\" ><</a></li>\n");	
				for(int idx=1;idx<=lastPage;idx++){
					if(currPage == idx){
						sb.append("<li class=\"active\"><a class=\"on\" title=\"현재페이지\">"+idx+"</a></li>\n");
					} else {
						sb.append("<li><a href=\"#wrap\" onclick=\"goPaging("+idx+")\">"+idx+"</a></li>");
					}
				}
				sb.append("<li class=\"page-next\"><a href=\"#wrap\" onclick=\"goPaging("+lastPage+")\" class=\"last\" title=\"다음페이지\">></a></li>\n");
			} else {
				sb.append("<li class=\"active\"><a class=\"on\" title=\"현재페이지\">1</a></li>\n");
			}
			sb.append("</ul>\n");	
			sb.append("</div>\n");	
			sb.append("</form>\n");	
			sb.append("<script>function goPaging(pageSn){document.pagingForm.currPage.value=pageSn;document.pagingForm.submit();}</script>\n");
		} 
		return sb.toString();
	}
	
	/**
	 * 포탈 전용 pagetage 생성 함수
	 * @param request
	 * @param totalCo
	 * @param listCo
	 * @param paramMap
	 * @return
	 */
	protected String createPortalPageTag(HttpServletRequest request, int totalCo, int listCo, Map paramMap) {
		String currentURL = request.getRequestURI();
		StringBuffer sb = new StringBuffer();
		// 1건 이상일경우 페이징 처리
		if(totalCo > 0){
			sb.append("<form name=\"pagingForm\" action=\""+currentURL+"\" method=\"post\">\n");
			sb.append("<input type=\"hidden\" name=\"currPage\" value=\""+currPage+"\" />\n");
			Set<String> keySet = paramMap.keySet();

			Iterator<String> keyIterator = keySet.iterator();

			while(keyIterator.hasNext()) {
			    String key = keyIterator.next();
			    if(!key.equals("currPage")){
//			    	String value = paramMap.get(key).toString();
			    	String value = AddonUtil.nvlEmpty(""+paramMap.get(key),"");
			    	sb.append("<input type=\"hidden\" name=\""+key+"\" value=\""+value+"\" />\n");
			    }
			}  

			sb.append("<div class=\"bbs_pagerA\">\n");
			if(totalPage > pageDefaultCo){
				int sIdx = 1;
				int eIdx = lastPage;
				if(currPage%pageDefaultCo > 0)
					sIdx = currPage/pageDefaultCo*pageDefaultCo+1;
				else
					sIdx = (currPage/pageDefaultCo-1)*pageDefaultCo+1;
				eIdx = sIdx + (pageDefaultCo-1);
				if(eIdx > lastPage)
					eIdx = lastPage;
				/*if (currPage == 1) {
					sb.append("<a href=\"#wrap\" onclick=\"goPaging(1)\" class=\"bbs_arr pgeL2\" title=\"처음페이지\"><<</a>\n");
				} else {
					sb.append("<a href=\"#wrap\" onclick=\"goPaging(1)\" class=\"bbs_arr pgeL2\" title=\"처음페이지\"><<</a>\n");
				}*/
				sb.append("<a href=\"#wrap\" onclick=\"goPaging(1)\" class=\"bbs_arr pgeL2\" title=\"처음페이지\"><<</a>\n");
				if(prevPage > 0){
				sb.append("<a href=\"#wrap\" onclick=\"goPaging("+prevPage+")\" class=\"bbs_arr w_paging pgeL1\" title=\"이전페이지\"><</a>\n");
				}
				for(int idx=sIdx;idx<=eIdx;idx++){
					if(currPage == idx){
						sb.append("<a class=\"on\" title=\"현재페이지\"><strong class=\"bbs_pge_num\" title=\"현재페이지\">"+idx+"</strong></a>\n");
					} else {
						sb.append("<a href=\"#wrap\" onclick=\"goPaging("+idx+")\" class=\"bbs_pge_num\">"+idx+"</a>");
					}
				}
				if(nextPage > 0){
				sb.append("<a href=\"#wrap\" onclick=\"goPaging("+nextPage+")\" class=\"bbs_arr w_paging pgeR1\" title=\"다음페이지\">></a>\n");
				}
				/*if (currPage == lastPage) {
					sb.append("<a href=\"#wrap\" onclick=\"goPaging("+lastPage+")\" class=\"bbs_arr pgeR2\" title=\"마지막페이지\">>></a>\n");
				} else {
					sb.append("<a href=\"#wrap\" onclick=\"goPaging("+lastPage+")\" class=\"bbs_arr pgeR2\" title=\"마지막페이지\">>></a>\n");
				}*/
				sb.append("<a href=\"#wrap\" onclick=\"goPaging("+lastPage+")\" class=\"bbs_arr pgeR2\" title=\"마지막페이지\">>></a>\n");
			} else if(totalPage > 1 && totalPage <( pageDefaultCo+1)) {
				sb.append("<a href=\"#wrap\" onclick=\"goPaging(1)\" class=+\"bbs_arr w_paging pgeL1\" title=\"이전페이지\" ><</a>\n");	
				for(int idx=1;idx<=lastPage;idx++){
					if(currPage == idx){
						sb.append("<a class=\"on\" title=\"현재페이지\"><strong class=\"bbs_pge_num\" title=\"현재페이지\">"+idx+"</strong></a>\n");
					} else {
						sb.append("<a href=\"#wrap\" onclick=\"goPaging("+idx+")\" class=\"bbs_pge_num\">"+idx+"</a>");
					}
				}
				sb.append("<a href=\"#wrap\" onclick=\"goPaging("+lastPage+")\" class=\"bbs_arr w_paging pgeR1\" title=\"다음페이지\">></a>\n");
			} else {
				sb.append("<a class=\"on\" title=\"현재페이지\"><strong class=\"bbs_pge_num\" title=\"현재페이지\">1</strong></a>\n");
			}
			/* sb.append("</ul>\n"); */	
			sb.append("</div>\n");	
			sb.append("</form>\n");	
			sb.append("<script>function goPaging(pageSn){document.pagingForm.currPage.value=pageSn;document.pagingForm.submit();}</script>\n");
		} 
		return sb.toString();
	}
	
	// PC, 모바일 체크하여 페이징 수 설정
	public void setPageDefaultCo(HttpServletRequest request) {
    	String filter = "iphone|ipod|android|windows ce|blackberry|symbian|windows phone|webos|opera mini|opera mobi|polaris|iemobile|lgtelecom|nokia|sonyericsson|lg|samsung";
    	String filters[] = filter.split("\\|");
    	String webType = "";		
    	for(String tmp : filters){
	    	if ( request.getHeader("User-Agent").toLowerCase().indexOf(tmp) != -1) {
		    	webType = "MOBILE";
		    	break;
	    	} else {
	    		webType = "PC";
	    	}
    	}
    	
    	if(webType.equals("MOBILE")) {
    		pageDefaultCo = 5;	
    	} else {
    		pageDefaultCo = 10;	
    	}
	}
	
	public int getFirstPage() {
		return firstPage;
	}
	public void setFirstPage(int firstPage) {
		this.firstPage = firstPage;
	}
	public int getLastPage() {
		return lastPage;
	}
	public void setLastPage(int lastPage) {
		this.lastPage = lastPage;
	}
	public int getCurrPage() {
		return currPage;
	}
	public void setCurrPage(int currPage) {
		this.currPage = currPage;
	}
	public int getPrevPage() {
		return prevPage;
	}
	public void setPrevPage(int prevPage) {
		this.prevPage = prevPage;
	}
	public int getNextPage() {
		return nextPage;
	}
	public void setNextPage(int nextPage) {
		this.nextPage = nextPage;
	}
	public String getPageTag(){
		return pageTag;
	}
	public int getTotalPage() {
		return totalPage;
	}
	public void setTotalPage(int totalPage) {
		this.totalPage = totalPage;
	}
	
}
