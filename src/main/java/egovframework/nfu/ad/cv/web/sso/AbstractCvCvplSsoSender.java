package egovframework.nfu.ad.cv.web.sso;

import java.util.Map;

public abstract class AbstractCvCvplSsoSender {
	protected Map<String, Object> map;
	
	public AbstractCvCvplSsoSender(Map<String, Object> map) {
		this.map = map;
	}
	
	public abstract int sender() throws Exception;
	
	@Override
	public String toString() {
		return map.toString();
	}
}
