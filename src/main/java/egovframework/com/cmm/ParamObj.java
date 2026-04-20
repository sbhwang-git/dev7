package egovframework.com.cmm;

import java.util.HashMap;
import java.util.Objects;

public class ParamObj extends HashMap<String, Object> {
	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	
	public static final int KEY = 0;
	public static final int VALUE = 1;
	
	public <T> ParamObj(T[][] objs) {
		for (T[] obj : objs) {
			String key = Objects.toString(obj[KEY], "");
			T val = obj[VALUE];
			if (!"".equals(key) ) {
				this.set(key, val);
			}
		}
	}
	
	@SuppressWarnings("unchecked")
	public <T> T get(String key) {
		return (T)super.get(key);
	}
	
	public <T> T set(String key, T obj) {
		super.put(key, obj);
		return obj;
	}
}
