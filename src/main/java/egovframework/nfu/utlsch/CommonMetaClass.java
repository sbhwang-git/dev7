package egovframework.nfu.utlsch;

import java.util.Map;

public class CommonMetaClass {
	
	private static Map<String,String> metaMap;
	
	public static Map<String,String> getServerMetaInfo() {
		
		metaMap.put("aaa", "aaa1");
		metaMap.put("bbb", "bbb1");
		
		return metaMap;
	}
	
}
