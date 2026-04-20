package egovframework.nfu.ad.cv.web.sso;

import java.io.BufferedReader;
import java.io.DataOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.util.Map;

import org.apache.log4j.Logger;
import org.json.simple.JSONObject;
import org.json.simple.parser.JSONParser;

public class CvCvplSendBirthday extends AbstractCvCvplSsoSender {
    Logger log = Logger.getLogger(this.getClass());

    public CvCvplSendBirthday(Map<String, Object> map) { super(map); }

    @SuppressWarnings("finally")
    @Override
    public int sender() throws Exception {
        String userId = (String) map.get("regId");
        String birthday = (String) map.get("changeBrthdy");

        birthday = birthday.replace("-", "");

        StringBuilder sb = null;


        try {
            String urlParameter		= "user_Id=" + userId + "&change_birthday=" + birthday;
            byte[] postData			= urlParameter.getBytes(StandardCharsets.UTF_8);
            int postDataLength		= postData.length;
            URL url					= new URL("http://login.cne.go.kr/isignplus/api/api_updateUserBirthday.jsp");
            HttpURLConnection conn 	= (HttpURLConnection) url.openConnection();

            conn.setDoOutput(true);
            conn.setInstanceFollowRedirects(false);
            conn.setRequestMethod("POST");
            conn.setRequestProperty("Content-Type", "application/x-www-form-urlencoded");
            conn.setRequestProperty("charset", "utf-8");
            conn.setRequestProperty("Content-Length", Integer.toString(postDataLength));
            conn.setUseCaches(false);

            try (DataOutputStream wr = new DataOutputStream(conn.getOutputStream());
    				InputStream is = conn.getInputStream();
    				InputStreamReader isr = new InputStreamReader(is, StandardCharsets.UTF_8);
    				BufferedReader br = new BufferedReader(isr)) {
            	
                wr.write(postData);

	            sb = new StringBuilder();
	
	            int cp;
	
	            while((cp = br.read()) != -1) {
	                sb.append((char) cp);
	            }

	        } catch (IOException e) {
				log.error("CvCvplSendBirthday IOException", e);
				throw e;
			} catch (Exception e) {
		        log.error("CvCvplSendBirthday Exception", e);
		        throw e;
		    } finally {
		        if (conn != null) conn.disconnect();
		    }

        } catch (NullPointerException e) {
            log.error(e);
        } catch (Exception e) {
            log.error(e);
        } finally {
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

}
