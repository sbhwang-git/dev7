package egovframework.nfu.utlsch;

import java.util.Enumeration;

import javax.servlet.http.HttpServletRequest;

import org.apache.log4j.Logger;
import org.springframework.core.MethodParameter;
import org.springframework.web.bind.support.WebDataBinderFactory;
import org.springframework.web.context.request.NativeWebRequest;
import org.springframework.web.method.support.HandlerMethodArgumentResolver;
import org.springframework.web.method.support.ModelAndViewContainer;
import org.springframework.web.servlet.ModelAndView;
import org.springframework.web.servlet.ModelAndViewDefiningException;

public class CustomArgumentResolver implements HandlerMethodArgumentResolver {
	
	Logger log = Logger.getLogger(this.getClass());
	
	@Override
	/*
	public Object resolveArgument(MethodParameter arg0, ModelAndViewContainer arg1, NativeWebRequest arg2,
			WebDataBinderFactory arg3) throws Exception {
		
		Class clazz = arg0.getParameterType();
        HttpServletRequest request = (HttpServletRequest)arg2.getNativeRequest();

        CommonMap commandMap = new CommonMap();
        
        Enumeration enumeration = request.getParameterNames();

        while (enumeration.hasMoreElements()) {
            String key = (String)enumeration.nextElement();
            String[] values = request.getParameterValues(key);
            if (values != null) {
                commandMap.put(key, (values.length > 1) ? values : values[0]);
            }
        }
        return commandMap;
	}	
	*/
	public Object resolveArgument(MethodParameter arg0, ModelAndViewContainer arg1, NativeWebRequest arg2,
			WebDataBinderFactory arg3) throws Exception {

		Class clazz = arg0.getParameterType();
		HttpServletRequest request = (HttpServletRequest) arg2.getNativeRequest();
		
		// 예외처리( 템플릿 위젯관리 )
		String excepUri = "|/apple/tm/tmplat/uptWidgInfo.do|/apple/tm/tmplat/uptFileInfo.do|";
		String reqUri = request.getRequestURI();
		boolean secCheckAt = true;
		if(excepUri.contains("|"+reqUri+"|")){
			secCheckAt = false;
		}
		
		CommonMap commandMap = new CommonMap();

		Enumeration enumeration = request.getParameterNames();

		while (enumeration.hasMoreElements()) {
			String key = (String) enumeration.nextElement();
			String[] values = request.getParameterValues(key);

			if (values != null) {
				if (values.length > 1) {
					String[] newValues = new String[values.length];

					for (int i = 0; i < values.length; i++) {
						String filterStr = values[i];
						if(secCheckAt){
							filterStr = WebFilterUtil.getSecCheckReturnStr(filterStr);
						}

						if ("0x00000001".equals(filterStr)) {
							ModelAndView modelAndView = new ModelAndView("nfu/sch/ap/am/invalidReq");
							throw new ModelAndViewDefiningException(modelAndView);
						} else {
							newValues[i] = filterStr;
						}
					}

					commandMap.put(key, newValues);
				} else {
					String filterStr = values[0];
					if(secCheckAt){
						filterStr = WebFilterUtil.getSecCheckReturnStr(filterStr);
					}

					if ("0x00000001".equals(filterStr)) {
						ModelAndView modelAndView = new ModelAndView("nfu/sch/ap/am/invalidReq");
						throw new ModelAndViewDefiningException(modelAndView);
					}

					commandMap.put(key, filterStr);
				}
			}
		}

		return commandMap;
	}	

	@Override
	public boolean supportsParameter(MethodParameter arg0) {
		return CommonMap.class.isAssignableFrom(arg0.getParameterType());
	}
	
}
