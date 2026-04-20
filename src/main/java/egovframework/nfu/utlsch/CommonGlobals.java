package egovframework.nfu.utlsch;

import java.io.IOException;
import java.io.InputStream;
import java.util.Properties;

import org.apache.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.core.env.Environment;
import org.springframework.stereotype.Component;

@Component
public class CommonGlobals {

    /**
     * globals.properties의 내용을 저장하는 프로퍼티 필드
     */
    private static Properties globals;
    
    private static Logger log = Logger.getLogger(CommonGlobals.class);

    private static Environment staticEnv;    
	@Autowired
	public void setEnv(Environment env) {
		CommonGlobals.staticEnv = env;
	}
	
    /**
     * CommonGlobals 클래스의 기본생성자.
     * 중요 : private 접근자이므로 생성자를 생성할 수 없다.
     */
    private CommonGlobals() {
    }

    /**
     * egovProps 폴더에 있는 globals.properties파일의 내용을 로딩한다.
     * @return void
     * @throws Exception
     */
    private static void loadGlobals() throws IOException {
    	String activeProfile = staticEnv.getProperty("spring.profiles.active"); // 현재 활성화된 프로파일 확인 기본은 "local"        
        String profileFile = "application" + "-" + activeProfile + ".properties"; // 프로파일에 맞는 파일 경로 설정
        
        InputStream in = null;
        try {
        	ClassLoader loader = Thread.currentThread().getContextClassLoader();
            in = loader != null ? loader.getResourceAsStream(profileFile) : null;
            if (in == null) in = ClassLoader.getSystemResourceAsStream(profileFile);

            if (in == null) {
                throw new IOException("Can't find " + profileFile + " file");
            }

    	    Properties props = new Properties();
			props.load(in);
			in.close();

			globals = props;
        } catch (IOException e) {
            throw new IOException("Can't load globals file");
        } finally {
        	if (in != null) {
        		try {
                    in.close();
                } catch (IOException e) {
                	log.debug("CommonGlobals[loadGlobals] IOException : " + e.getMessage());
                }
        	}
        }
    }

    /**
     * globals.properties 파일을 로딩하여 Properties 객체를 생성하여 리턴한다.
     * @return Properties globals.properties 파일을 로딩한 Properties 객체
     * @throws Exception
     */

    public static Properties getConfig() throws IOException {
        if (globals == null) {
            loadGlobals();
        }
        return globals;
    }

    /**
     * globals.properties의 메타데이타를 지정된 키로 globals 프로퍼티 필드에서
     * 찾아 리턴한다. 이 메소드를 최초 호출시 globals.properties 파일을 로딩하여 globals
     * 프로퍼티 필드에 저장한다.
     *
     * @param key String 프로퍼티의 키
     * @return String 프로퍼티 키의 값
     * @throws Exception
     */
    public static String getProperty(String key) throws IOException  {
        if (globals == null) {
            loadGlobals();
        }
        if (key == null) {
            throw new IOException("Config Exception : key can not be null");
        }
        String value = globals.getProperty(key);
        if (value != null) {
        	value = value.trim();
        }
        return value;
    }

    /**
     * globals.properties에 값을 저장한다.
     *
     * @param key String 프로퍼티의 키
     * @param String 프로퍼티 키의 값
     * @return void
     * @throws Exception
     */
    public static void set(String key, String value) throws IOException {
        if (globals == null) {
            loadGlobals();
        }
        if (key == null || value == null) {
            throw new IOException("Globals Exception : key and value can not be null");
        }
        globals.setProperty(key, value);
    }    
    
}
