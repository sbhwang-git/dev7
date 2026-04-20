
package egovframework.nfu.ad.cv.web.sso;

import java.io.BufferedReader;
import java.io.DataOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.util.Map;

import org.apache.log4j.Logger;
import org.json.simple.JSONObject;
import org.json.simple.parser.JSONParser;

public class CvCvplSendName extends AbstractCvCvplSsoSender {
	Logger log = Logger.getLogger(this.getClass());

	public CvCvplSendName(Map<String, Object> map) { super(map); }

	@SuppressWarnings("finally")
	@Override
	public int sender() throws Exception {
		
		String userId = (String) map.get("regId");
//		String changeNm = (String) map.get("changeUserNm");
//		String legacyNm = (String) map.get("legacyUserNm");

		String changeNm = URLEncoder.encode((String) map.get("changeUserNm"), "EUC-KR") ;
		String legacyNm = URLEncoder.encode((String) map.get("legacyUserNm"), "EUC-KR");
		
		String urlParameter		= "user_Id=" + userId + "&name=" + legacyNm + "&change_name=" + changeNm;
		byte[] postData			= urlParameter.getBytes(StandardCharsets.UTF_8);
		int postDataLength		= postData.length;
		URL url					= new URL("http://login.cne.go.kr/isignplus/api/api_updateUserName.jsp");
		HttpURLConnection conn 	= (HttpURLConnection) url.openConnection();
		
		conn.setDoOutput(true);
		conn.setInstanceFollowRedirects(false);
		conn.setRequestMethod("POST");
		conn.setRequestProperty("Content-Type", "application/x-www-form-urlencoded");
		conn.setRequestProperty("charset", "utf-8");
		conn.setRequestProperty("Content-Length", Integer.toString(postDataLength));
		conn.setUseCaches(false);
		
		StringBuilder sb = new StringBuilder();
		
		try (DataOutputStream wr = new DataOutputStream(conn.getOutputStream());
				InputStream is = conn.getInputStream();
				InputStreamReader isr = new InputStreamReader(is, StandardCharsets.UTF_8);
				BufferedReader br = new BufferedReader(isr)) {
			
			wr.write(postData);
			int cp;
			while((cp = br.read()) != -1) {
				sb.append((char) cp);
			}
		} catch (IOException e) {
			log.error("API 호출 오류", e);
			throw e;
		} catch (Exception e) {
	        log.error("API 호출 오류", e);
	        throw e;
	    } finally {
	        if (conn != null) conn.disconnect();
	    }
		
		JSONParser parser = new JSONParser();
		String sbstr = "";
		if(sb != null) {
			sbstr = sb.toString();
		}
		JSONObject object = (JSONObject) parser.parse(sbstr);
		String resultCode = Long.toString((long) object.get("result_code"));
		
		return Integer.parseInt(resultCode);
	}

}
