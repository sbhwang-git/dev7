package egovframework.nfu.utlsch;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.time.LocalDate;
import java.time.OffsetDateTime;
import java.time.format.DateTimeFormatter;
import java.time.format.DateTimeParseException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.json.JSONObject;
import org.jsoup.Jsoup;
import org.jsoup.nodes.Document;
import org.jsoup.nodes.Element;
import org.jsoup.select.Elements;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;

import com.google.gson.Gson;
import com.google.gson.JsonArray;
import com.google.gson.JsonElement;
import com.google.gson.JsonObject;
import com.google.gson.reflect.TypeToken;

import egovframework.com.cmm.service.Globals;

@Component
public class OrgApiUtil {

    @Value("${Globals.apiSecretKey}")
    private String apiSecretKey;
    
    @Value("${spring.profiles.active}")
    private String activeProfile;
    
    /**
     * 행정 공통 API 호출(목록 조회)
     * @param action 	요청 URI(페이징 폼의 action에 사용)
     * @param API 		API url
     * @param mberId    로그인 사용자 ID
     * @param APIparam  API 전송 파라미터
     * @param regDt  	등록일자 열 명이 다른 경우가 있어서 사용
     * @return resultMap (resultData 부분만 변환)
     */
    public Map<String, Object> selectMyNttList(String action, String API, String mberId, CommonMap APIparam, String regDt) throws Exception {

    	String BASE = Globals.ORG_POD_URL;
    	
    	// 1) mberId 암호화
        String encMberId = CommonPcrypto.encrypt(apiSecretKey + mberId);

        // 2) URL 연결
        URL url = new URL(BASE + API);
        
        // Proxy 설정
        //String proxyServer = GlobalsConfigMap.getProxyServer();
        //Proxy proxy = new Proxy(Proxy.Type.HTTP, new InetSocketAddress(proxyServer, 3128));
        
        HttpURLConnection con = null;
        
        try {
        	//con = (HttpURLConnection) url.openConnection(proxy);
        	con = (HttpURLConnection) url.openConnection();
	        con.setConnectTimeout(5000);
	        con.setReadTimeout(15000);
	        con.setRequestMethod("POST");
	        con.setRequestProperty("Content-Type", "application/x-www-form-urlencoded; charset=UTF-8");
	        con.setRequestProperty("Accept", "application/json");
	        con.setDoOutput(true);
	        
	        // 3) 파라미터 전송
	        StringBuilder params = new StringBuilder();
	        params.append("mberId=").append(URLEncoder.encode(encMberId, "UTF-8"));
	        //입력받은 파라미터
	        for (Map.Entry<String, Object> entry : APIparam.entrySet()) {
	            if (entry.getValue() != null) {
	                params.append("&")
	                      .append(entry.getKey())
	                      .append("=")
	                      .append(URLEncoder.encode(entry.getValue().toString(), "UTF-8"));
	            }
	        }
	        
	        //호출 실행
	        try (OutputStream os = con.getOutputStream()) {
	            byte[] input = params.toString().getBytes("UTF-8");
	            os.write(input, 0, input.length);
	        }
	
	        // 4) 응답 수신
	        StringBuilder res = new StringBuilder();
	
	        try (InputStream is = con.getInputStream();
	             InputStreamReader isr = new InputStreamReader(is, "UTF-8");
	             BufferedReader br = new BufferedReader(isr)) {
	
	            String line;
	            while ((line = br.readLine()) != null) {
	                res.append(line);
	            }
	        }
	
	//        System.out.println("Response Code: " + con.getResponseCode());
	//        System.out.println("Response: " + res.toString());
	
	        // 5) Gson 변환
	        Gson gson = new Gson();
	        JsonObject json = gson.fromJson(res.toString(), JsonObject.class);
	        JsonObject resultData = json.getAsJsonObject("resultData");
	
	        // 6) 날짜타입 형식 변경
	        JsonArray list = resultData.getAsJsonArray("list");
	        DateTimeFormatter inputFormatter = DateTimeFormatter.ISO_OFFSET_DATE_TIME;
	        DateTimeFormatter outputFormatter = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm");
	        for (JsonElement element : list) {
	            JsonObject item = element.getAsJsonObject();
	            if (item.has(regDt) && !item.get(regDt).isJsonNull()) {
	                String regDtStr = item.get(regDt).getAsString();
	                OffsetDateTime odt = OffsetDateTime.parse(regDtStr, inputFormatter);
	                String formatted = odt.format(outputFormatter);
	
	                // 변환된 날짜를 다시 JSON에 넣기
	                item.addProperty(regDt, formatted);
	            }
	        }
	        
	        Map<String, Object> resultMap = gson.fromJson(
	                resultData,
	                new TypeToken<Map<String, Object>>() {}.getType()
	        );
	        
	        // 7) 숫자형 값 정수 변환
	        resultMap = convertNumberFields(resultMap);
	        
	        // 8) 페이징 태그 수정
	        String pageTag = "";
	        if (resultMap.get("pageTag") != null) {
	            pageTag = resultMap.get("pageTag").toString();
	            
	            String newPageTag = convertPageTag(action, pageTag, mberId);
	            resultMap.put("pageTag", newPageTag);
	        }
	        
	        return resultMap;
        } finally {
            if (con != null) {
                con.disconnect();  // 반드시 연결 해제
            }
        }
    }
    
    /**
     * 통합예약 공통 API 호출(목록 조회)
     * @param action 	요청 URI(페이징 폼의 action에 사용)
     * @param API 		API url
     * @param mberId    로그인 사용자 ID
     * @param APIparam  API 전송 파라미터
     * @param regDt  	등록일자 열 명이 다른 경우가 있어서 사용
     * @return resultMap (resultData 부분만 변환)
     */
    public Map<String, Object> selectMyRsvList(String action, String API, String mberId, String mberDupInfo, CommonMap APIparam, String regDt, String rsvTy) throws Exception {
    	
    	String BASE = Globals.RSV_POD_URL;
    	
    	// 1) mberId 암호화
        String encMberId = "";
        //객실예약일 경우
        if(rsvTy.equals("6") || rsvTy.equals("7") || rsvTy.equals("8") || rsvTy.equals("9")) {
        	encMberId = CommonPcrypto.encrypt(apiSecretKey + mberId);
        } else {
        	encMberId = CommonPcrypto.encrypt(apiSecretKey + mberId + "," + mberDupInfo);
        }
        
        // 2) URL 연결
        URL url = new URL(BASE + API);
        HttpURLConnection con = (HttpURLConnection) url.openConnection();
        con.setConnectTimeout(5000);
        con.setReadTimeout(15000);
        con.setRequestMethod("POST");
        con.setRequestProperty("Content-Type", "application/x-www-form-urlencoded; charset=UTF-8");
        con.setRequestProperty("Accept", "application/json");
        con.setDoOutput(true);

        // 3) 파라미터 전송
        StringBuilder params = new StringBuilder();
        params.append("apiParam=").append(URLEncoder.encode(encMberId, "UTF-8"));
        //입력받은 파라미터
        for (Map.Entry<String, Object> entry : APIparam.entrySet()) {
            if (entry.getValue() != null) {
                params.append("&")
                      .append(entry.getKey())
                      .append("=")
                      .append(URLEncoder.encode(entry.getValue().toString(), "UTF-8"));
            }
        }
        
        StringBuilder res = new StringBuilder();
        
        //호출 실행
        try (OutputStream os = con.getOutputStream()) {
            byte[] input = params.toString().getBytes("UTF-8");
            os.write(input, 0, input.length);
            os.flush();
        }
        
        // 4) 응답 수신
        try (InputStream is = con.getInputStream();
    	     InputStreamReader isr = new InputStreamReader(is, "UTF-8");
    	     BufferedReader br = new BufferedReader(isr)) {

    	    String line;
    	    while ((line = br.readLine()) != null) {
    	        res.append(line);
    	    }

    	    //System.out.println("Response Code: " + con.getResponseCode());
    	    //System.out.println("Response: " + res.toString());
    	} finally {
    	    if(con != null) con.disconnect();
    	}

        // 5) Gson 변환
        Gson gson = new Gson();
        JsonObject json = gson.fromJson(res.toString(), JsonObject.class);
        JsonObject resultData = json.getAsJsonObject("resultData");

        // 6) 날짜타입 형식 변경
        JsonArray list = null;
        Map<String, Object> resultMap = new HashMap<>();

        if (resultData != null && resultData.has("list") && !resultData.get("list").isJsonNull()) {
            list = resultData.getAsJsonArray("list");
            
            DateTimeFormatter isoFormatter = DateTimeFormatter.ISO_OFFSET_DATE_TIME;
            DateTimeFormatter dotFormatter = DateTimeFormatter.ofPattern("yyyy.MM.dd");
            DateTimeFormatter outputFormatter = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm");

            for (JsonElement element : list) {
                JsonObject item = element.getAsJsonObject();
                if (item.has(regDt) && !item.get(regDt).isJsonNull()) {
                    String regDtStr = item.get(regDt).getAsString();
                    String formatted = regDtStr; // 기본값

                    try {
                        // ISO 형식인 경우 (2025-10-23T10:00:00+09:00)
                        OffsetDateTime odt = OffsetDateTime.parse(regDtStr, isoFormatter);
                        formatted = odt.format(outputFormatter);
                    } catch (DateTimeParseException e1) {
                        try {
                            // 단순 날짜 형식인 경우 (2025.10.23)
                            LocalDate date = LocalDate.parse(regDtStr, dotFormatter);
                            formatted = date.atStartOfDay().format(outputFormatter);
                        } catch (DateTimeParseException e2) {
                            // 변환 실패 시 로그 출력
                            System.err.println("날짜 변환 실패: " + regDtStr);
                        }
                    }

                    item.addProperty(regDt, formatted);
                }
            }
            
            resultMap = gson.fromJson(
                    resultData,
                    new TypeToken<Map<String, Object>>() {}.getType()
            );
            
            // 객실 예약일 시, drwtList도 추출해서 Map에 추가
            if(rsvTy.equals("6") || rsvTy.equals("7") || rsvTy.equals("8") || rsvTy.equals("9")) {
            	JsonArray drwtList = json.getAsJsonArray("drwtList");
            	resultMap.put(
        		    "drwtList",
        		    gson.fromJson(drwtList, new TypeToken<List<Map<String, Object>>>() {}.getType())
        		);
            }
           
            // 7) 숫자형 값 정수 변환
            resultMap = convertNumberFields(resultMap);
            
            // 8) 페이징 태그 수정
            String pageTag = "";
            if (resultMap.get("pageTag") != null) {
                pageTag = resultMap.get("pageTag").toString();
                
                String newPageTag = convertPageTag2(action, pageTag, mberId, rsvTy);
                resultMap.put("pageTag", newPageTag);
            }
        }
        
        /*DateTimeFormatter inputFormatter = DateTimeFormatter.ISO_OFFSET_DATE_TIME;
        DateTimeFormatter outputFormatter = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm");
        for (JsonElement element : list) {
            JsonObject item = element.getAsJsonObject();
            if (item.has(regDt) && !item.get(regDt).isJsonNull()) {
                String regDtStr = item.get(regDt).getAsString();
                OffsetDateTime odt = OffsetDateTime.parse(regDtStr, inputFormatter);
                String formatted = odt.format(outputFormatter);

                // 변환된 날짜를 다시 JSON에 넣기
                item.addProperty(regDt, formatted);
            }
        }*/
        
        return resultMap;
    }
   
    /**
     * 게시물 스트랩 삭제 API 호출(목록 조회)
     * @param action 	요청 URI(페이징 폼의 action에 사용)
     * @param API 		API url
     * @param mberId    로그인 사용자 ID
     * @param APIparam  API 전송 파라미터
     * @param nttScrpSn  게시물 구분값
     * @return resultAt
     */
    public String selectMyScrpDel(String action, String API, String mberId, String nttScrpSn) throws Exception {
    	
    	String BASE = Globals.ORG_POD_URL;
    	String resultAt = "N";
    	
    	// 1) mberId 암호화
        String encMberId = CommonPcrypto.encrypt(apiSecretKey + mberId + "," + nttScrpSn);
        
        // 2) URL 연결
        URL url = new URL(BASE + API);
        HttpURLConnection con = (HttpURLConnection) url.openConnection();
        con.setConnectTimeout(5000);
        con.setReadTimeout(15000);
        con.setRequestMethod("POST");
        con.setRequestProperty("Content-Type", "application/x-www-form-urlencoded; charset=UTF-8");
        con.setRequestProperty("Accept", "application/json");
        con.setDoOutput(true);

        // 3) 파라미터 전송
        StringBuilder params = new StringBuilder();
        params.append("apiParam=").append(URLEncoder.encode(encMberId, "UTF-8"));
        
        StringBuilder res = new StringBuilder();
        
        //호출 실행
        try (OutputStream os = con.getOutputStream()) {
            byte[] input = params.toString().getBytes("UTF-8");
            os.write(input, 0, input.length);
            os.flush();
        }
        
        // 4) 응답 수신
        try (InputStream is = con.getInputStream();
    	     InputStreamReader isr = new InputStreamReader(is, "UTF-8");
    	     BufferedReader br = new BufferedReader(isr)) {
        	
        	// 파일 내용을 응답 데이터로 사용하기 위한 로직 (디버그용 아님)
    	    String line;
    	    while ((line = br.readLine()) != null) {
    	        res.append(line);
    	    }

    	} finally {
    	    if(con != null) con.disconnect();
    	}
        
        JSONObject obj = new JSONObject(res.toString());
        resultAt = obj.optString("resultAt", "N");  // 기본값 N

        return resultAt;
    }
    
    /**
     * 게시물 스트랩 전체 삭제 API 호출(목록 조회)
     * @param action 	요청 URI(페이징 폼의 action에 사용)
     * @param API 		API url
     * @param mberId    로그인 사용자 ID
     * @param APIparam  API 전송 파라미터
     * @return resultAt
     */
    public String selectMyScrpDelAll(String action, String API, String mberId) throws Exception {
    	
    	String BASE = Globals.ORG_POD_URL;
    	String resultAt = "N";
    	
    	// 1) mberId 암호화
        String encMberId = CommonPcrypto.encrypt(apiSecretKey + mberId);
        
        // 2) URL 연결
        URL url = new URL(BASE + API);
        HttpURLConnection con = (HttpURLConnection) url.openConnection();
        con.setConnectTimeout(5000);
        con.setReadTimeout(15000);
        con.setRequestMethod("POST");
        con.setRequestProperty("Content-Type", "application/x-www-form-urlencoded; charset=UTF-8");
        con.setRequestProperty("Accept", "application/json");
        con.setDoOutput(true);

        // 3) 파라미터 전송
        StringBuilder params = new StringBuilder();
        params.append("mberId=").append(URLEncoder.encode(encMberId, "UTF-8"));
        
        StringBuilder res = new StringBuilder();
        
      //호출 실행
        try (OutputStream os = con.getOutputStream()) {
            byte[] input = params.toString().getBytes("UTF-8");
            os.write(input, 0, input.length);
            os.flush();
        }
        
        // 4) 응답 수신
        try (InputStream is = con.getInputStream();
    	     InputStreamReader isr = new InputStreamReader(is, "UTF-8");
    	     BufferedReader br = new BufferedReader(isr)) {
        	
        	// 파일 내용을 응답 데이터로 사용하기 위한 로직 (디버그용 아님)
    	    String line;
    	    while ((line = br.readLine()) != null) {
    	        res.append(line);
    	    }

    	} finally {
    	    if(con != null) con.disconnect();
    	}
            
        JSONObject obj = new JSONObject(res.toString());
        resultAt = obj.optString("resultAt", "N");  // 기본값 N

        return resultAt;
    }
    
    
    //페이징 태그 클래스 및 속성 변환
    public String convertPageTag(String action, String pageTag, String mberId) {
        Document doc = Jsoup.parse(pageTag);
        // 0) form 변경
        Element form = doc.selectFirst("form[name=pagingForm]");
        if (form != null) {
        	//action 변경
            form.attr("action", action);
            
            // path_se hidden input 강제 추가
            Element hiddenInput = form.selectFirst("input[name=path_se]");
            if (hiddenInput == null) { // 이미 있으면 중복 방지
                hiddenInput = doc.createElement("input");
                hiddenInput.attr("type", "hidden");
                hiddenInput.attr("name", "path_se");
                hiddenInput.attr("value", "org"); // 원하는 값으로 설정
                form.appendChild(hiddenInput);
            }
        }
        
        // 1) div class 변경
        Element div = doc.selectFirst("div.BD_paging");
        if (div != null) {
            div.removeClass("BD_paging");
            div.addClass("bbs_pagerA");
        }

        // 2) a 태그 루프
        Elements links = doc.select("a");
        for (Element link : links) {
            // 처음 페이지
            if (link.hasClass("first")) {
                link.clearAttributes();
                link.attr("href", "#wrap");
                link.attr("onclick", "goPaging(1)");
                link.addClass("bbs_arr pgeL2");
                link.attr("title", "처음페이지");
                link.text("«"); // &lt;&lt; 와 동일
            }

            // 현재 페이지
            else if (link.hasClass("on")) {
                String currPage = link.text();
                link.html("<strong class=\"bbs_pge_num\" title=\"현재페이지\">" + currPage + "</strong>");
            }

            // 마지막 페이지
            else if (link.hasClass("last")) {
                String onclick = link.attr("onclick"); // goPaging(20)
                String pageNum = onclick.replaceAll("[^0-9]", "");
                link.clearAttributes();
                link.attr("href", "#wrap");
                link.attr("onclick", "goPaging(" + pageNum + ")");
                link.addClass("bbs_arr pgeR2");
                link.attr("title", "마지막페이지");
                link.text("»"); // &gt;&gt;
            }

            // 일반 페이지 번호
            else {
                String pageNum = link.text();
                link.addClass("bbs_pge_num");
                link.text(pageNum);
            }
        }

        // 3) 히든 필드 교체 (mberId → regId)
        Elements inputs = doc.select("input[name=mberId]");
        for (Element input : inputs) {
            input.attr("name", "regId");
            input.attr("value", mberId);
        }

        return doc.body().html();
    }
    
    //페이징 태그 클래스 및 속성 변환(통합예약)
    public String convertPageTag2(String action, String pageTag, String mberId, String rsvTy) {
        Document doc = Jsoup.parse(pageTag);
        // 0) form 변경
        Element form = doc.selectFirst("form[name=pagingForm]");
        if (form != null) {
        	//action 변경
            form.attr("action", action);
            
            // path_se hidden input 강제 추가
            Element hiddenInput = form.selectFirst("input[name=path_se]");
            if (hiddenInput == null) { // 이미 있으면 중복 방지
                hiddenInput = doc.createElement("input");
                hiddenInput.attr("type", "hidden");
                hiddenInput.attr("name", "path_se");
                hiddenInput.attr("value", "org"); // 원하는 값으로 설정
                form.appendChild(hiddenInput);
            }
            
            // rsvTy hidden input 강제 추가
            Element hiddenInput2 = form.selectFirst("input[name=rsvTy]");
            if (hiddenInput2 == null) { // 이미 있으면 중복 방지
            	hiddenInput2 = doc.createElement("input");
            	hiddenInput2.attr("type", "hidden");
            	hiddenInput2.attr("name", "rsvTy");
            	hiddenInput2.attr("value", rsvTy); // 원하는 값으로 설정
                form.appendChild(hiddenInput2);
            }
        }
        
        // 1) div class 변경
        Element div = doc.selectFirst("div.BD_paging");
        if (div != null) {
            div.removeClass("BD_paging");
            div.addClass("bbs_pagerA");
        }

        // 2) a 태그 루프
        Elements links = doc.select("a");
        for (Element link : links) {
            // 처음 페이지
            if (link.hasClass("first")) {
                link.clearAttributes();
                link.attr("href", "#wrap");
                link.attr("onclick", "goPaging(1)");
                link.addClass("bbs_arr pgeL2");
                link.attr("title", "처음페이지");
                link.text("«"); // &lt;&lt; 와 동일
            }

            // 현재 페이지
            else if (link.hasClass("on")) {
                String currPage = link.text();
                link.html("<strong class=\"bbs_pge_num\" title=\"현재페이지\">" + currPage + "</strong>");
            }

            // 마지막 페이지
            else if (link.hasClass("last")) {
                String onclick = link.attr("onclick"); // goPaging(20)
                String pageNum = onclick.replaceAll("[^0-9]", "");
                link.clearAttributes();
                link.attr("href", "#wrap");
                link.attr("onclick", "goPaging(" + pageNum + ")");
                link.addClass("bbs_arr pgeR2");
                link.attr("title", "마지막페이지");
                link.text("»"); // &gt;&gt;
            }

            // 일반 페이지 번호
            else {
                String pageNum = link.text();
                link.addClass("bbs_pge_num");
                link.text(pageNum);
            }
        }

        // 3) 히든 필드 교체 (mberId → regId)
        Elements inputs = doc.select("input[name=mberId]");
        for (Element input : inputs) {
            input.attr("name", "regId");
            input.attr("value", mberId);
        }

        return doc.body().html();
    }
    
    /**
     * Double → int 변환 유틸
     */
    @SuppressWarnings("unchecked")
	public Map<String, Object> convertNumberFields(Map<String, Object> resultMap) {
        Map<String, Object> newMap = new HashMap<>(resultMap);
        
        if (newMap.get("currPage") instanceof Number) {
            newMap.put("currPage", ((Number) newMap.get("currPage")).intValue());
        }
        if (newMap.get("totalPage") instanceof Number) {
            newMap.put("totalPage", ((Number) newMap.get("totalPage")).intValue());
        }
        if (newMap.get("maxIdx") instanceof Number) {
            newMap.put("maxIdx", ((Number) newMap.get("maxIdx")).intValue());
        }
        if (newMap.get("totalCo") instanceof Number) {
            newMap.put("totalCo", ((Number) newMap.get("totalCo")).intValue());
        }
        
        // list 숫자 변환
        List newList = (List) newMap.get("list");
        if(newList != null) {
	        for(int i=0; i<newList.size(); i++) {
	        	Map<String, Object> listMap = (Map<String, Object>) newList.get(i);
	        	
	        	for (Map.Entry<String, Object> entry : listMap.entrySet()) {
	        	    Object value = entry.getValue();
	
	        	    if (value instanceof Number) {
	        	        Number num = (Number) value;
	        	        System.out.println(entry.getKey() + " = 숫자 (" + num + " => "+num.intValue()+")");
	        	        listMap.put(entry.getKey(), num.intValue());
	        	    }
	        	}
	        }
        }
        
        // drwtList 숫자 변환
        List drwtList = (List) newMap.get("drwtList");
        if(drwtList != null) {
        	for(int i=0; i<drwtList.size(); i++) {
            	Map<String, Object> drwtMap = (Map<String, Object>) drwtList.get(i);
            	
            	for (Map.Entry<String, Object> entry : drwtMap.entrySet()) {
            	    Object value = entry.getValue();

            	    if (value instanceof Number) {
            	        Number num = (Number) value;
            	        System.out.println(entry.getKey() + " = 숫자 (" + num + " => "+num.intValue()+")");
            	        drwtMap.put(entry.getKey(), num.intValue());
            	    }
            	}
            }
        }
        
        return newMap;
    }
    
    /**
     * 행정 관리자 여부 API 호출
     * @param action 	요청 URI(페이징 폼의 action에 사용)
     * @param mberId    로그인 사용자 ID
     * @return resultMap (resultData 부분만 변환)
     */
public Map<String, Object> chkHmpgMng(String action, String mberId) throws Exception {
    	
		String BASE = Globals.MNG_POD_URL;
    	String API = "api/v1/org/au/chkHmpgMng.do";
    	// 1) mberId 암호화
        String encMberId = CommonPcrypto.encrypt(apiSecretKey + mberId);
        // 2) URL 연결
        URL url = new URL(BASE + API);
        HttpURLConnection con = (HttpURLConnection) url.openConnection();
	    con.setConnectTimeout(5000);
	    con.setReadTimeout(15000);
	    con.setRequestMethod("POST");
	    con.setRequestProperty("Content-Type", "application/x-www-form-urlencoded; charset=UTF-8");
	    con.setRequestProperty("Accept", "application/json");
	    con.setDoOutput(true);
        // 3) 파라미터 전송
        StringBuilder params = new StringBuilder();
        params.append("mberId=").append(URLEncoder.encode(encMberId, "UTF-8"));
        //입력받은 파라미터
        
        //호출 실행
        try (OutputStream os = con.getOutputStream()) {
            byte[] input = params.toString().getBytes("UTF-8");
            os.write(input, 0, input.length);
        }
        
        // 4) 응답 수신
        StringBuilder res = new StringBuilder();

        try (BufferedReader br = new BufferedReader(
                new InputStreamReader(con.getInputStream(), StandardCharsets.UTF_8))) {

            String line;
            while ((line = br.readLine()) != null) {
                res.append(line);
            }

        } catch (IOException e) {
        	CommonLog.debug(e, this.getClass(), "Failed to read response");
            throw e;
        }

//        System.out.println("Response Code: " + con.getResponseCode());
//        System.out.println("Response: " + res.toString());

        // 5) Gson 변환
        Gson gson = new Gson();
        JsonObject json = gson.fromJson(res.toString(), JsonObject.class);
        JsonObject resultData = json.getAsJsonObject("resultData");
        
        Map<String, Object> resultMap = gson.fromJson(
                resultData,
                new TypeToken<Map<String, Object>>() {}.getType()
        );
        
        return resultMap;
    }
}
