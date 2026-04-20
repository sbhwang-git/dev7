package egovframework.nfu.ad.cv.web.validate;

import java.util.Map;

public abstract class AbstractCvCvplVaildator {
	protected Map<String, Object> map;
	
	public AbstractCvCvplVaildator(Map<String, Object> map) {
		this.map = map;
	}
	
	public abstract boolean validator() throws Exception;
	
	@Override
	public String toString() {
		return map.toString();
	}
}
