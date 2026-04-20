package egovframework.nfu.ad.sms.service;

import java.io.IOException;
import java.sql.SQLException;
import java.util.Map;

public interface SmsSchService {
	
	public int nuri2SendSmsYeyak(Map paramMap) throws IOException, SQLException;
	public int nuri2SendSmsMMS(Map paramMap) throws IOException, SQLException;
}
