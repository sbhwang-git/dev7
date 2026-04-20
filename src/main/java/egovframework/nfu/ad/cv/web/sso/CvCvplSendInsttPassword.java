package egovframework.nfu.ad.cv.web.sso;

import java.io.BufferedReader;
import java.io.DataOutputStream;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.util.Map;

import org.apache.log4j.Logger;
import org.json.simple.JSONObject;
import org.json.simple.parser.JSONParser;

public class CvCvplSendInsttPassword extends AbstractCvCvplSsoSender {
	Logger log = Logger.getLogger(this.getClass());
	
	public CvCvplSendInsttPassword(Map<String, Object> map) { super(map); }

	@SuppressWarnings("finally")
	@Override
	public int sender() throws Exception {
		System.out.println("-------1 CvCvplSendInsttPassword start---------");
		System.out.println("-------2 map--------- :"+map);
		String userId = (String) map.get("regId");
		System.out.println("-------2 userId--------- :"+userId);
		StringBuilder sb = new StringBuilder();
		HttpURLConnection conn = null;
		
		try {
			System.out.println("-------2 user_Id--------- :"+userId);
			String urlParameter		= "user_Id=" + userId;
			byte[] postData			= urlParameter.getBytes(StandardCharsets.UTF_8);
			System.out.println("-------3 postData--------- :"+postData);
			int postDataLength		= postData.length;
			System.out.println("-------4 postDataLength--------- :"+postDataLength);
			URL url					= new URL("http://login.cne.go.kr/isignplus/api/api_initUserPwd.jsp");
			System.out.println("-------5 url--------- :"+url);
			conn 	= (HttpURLConnection) url.openConnection();
			System.out.println("-------6 conn--------- :"+conn);
			conn.setDoOutput(true);
			conn.setInstanceFollowRedirects(false);
			conn.setRequestMethod("POST");
			conn.setRequestProperty("Content-Type", "application/x-www-form-urlencoded");
			conn.setRequestProperty("charset", "utf-8");
			conn.setRequestProperty("Content-Length", Integer.toString(postDataLength));
			conn.setUseCaches(false);
			
			System.out.println("-------7--------- :");
			try (DataOutputStream wr = new DataOutputStream(conn.getOutputStream());
				InputStream is = conn.getInputStream();
	            InputStreamReader isr = new InputStreamReader(is, StandardCharsets.UTF_8);
	            BufferedReader br = new BufferedReader(isr)) {
				System.out.println("-------8--------- :");
				wr.write(postData);
				System.out.println("-------9--------- :");
				int cp;
				System.out.println("-------10--------- :");
				while((cp = br.read()) != -1) {
					sb.append((char) cp);
				}
				System.out.println("-------11--------- :");
			}
			
		} catch (NullPointerException e) {
			System.out.println("-------12 NullPointerException e--------- :"+e);
			log.error(e);
			throw e;
		} catch (Exception e) {
			System.out.println("-------13 Exception e--------- :"+e);
			log.error(e);
			throw e;
		} finally {
			if (conn != null) conn.disconnect();
		}
		
		System.out.println("-------14 succ --------- :");
		JSONParser parser = new JSONParser();
		String sbstr = "";
		if(sb != null) {
			sbstr = sb.toString();
		}
		JSONObject object = (JSONObject) parser.parse(sbstr);
		System.out.println("-------15 object --------- :"+object);
		
		String resultCode = Long.toString((long) object.get("result_code"));
		System.out.println("-------16 resultCode --------- :"+resultCode);	
		
		return Integer.parseInt(resultCode);
	}

}
