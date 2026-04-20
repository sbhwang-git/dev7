<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%-- 공통 레이아웃 1  --%>
<c:import url="/WEB-INF/jsp/nfu/sch/la/common/main1.jsp" /> 
<c:import url="/sub/sch/common/commonRightMenu.jsp"/>
<c:import url="/sub/sch/common/commonAnn.jsp"/>
				
				 <div class="MC_wrap1">
                	<div class="MC_cont1">
						<c:import url="/WEB-INF/jsp/nfu/sch/la/common/widgDiv.jsp" >
							<c:param name="parWidgId" value="1" />
							<c:param name="parWidgClass" value="MC_box1" />
						</c:import> 
						<c:import url="/WEB-INF/jsp/nfu/sch/la/common/widgDiv.jsp" >
							<c:param name="parWidgId" value="2" />
							<c:param name="parWidgClass" value="MC_box2" />
						</c:import> 
					</div>
					<div class="container">
						<c:import url="/WEB-INF/jsp/nfu/sch/la/common/widgDiv.jsp" >
							<c:param name="parWidgId" value="3" />
							<c:param name="parWidgClass" value="MC_box3" />
						</c:import>
					</div>
				</div>
				
				<div class="MC_wrap2">
              	  <div class="container">
						<c:import url="/WEB-INF/jsp/nfu/sch/la/common/widgDiv.jsp" >
							<c:param name="parWidgId" value="4" />
							<c:param name="parWidgClass" value="MC_box4" />
						</c:import> 
						 <c:import url="/WEB-INF/jsp/nfu/sch/la/common/widgDiv.jsp" >
							<c:param name="parWidgId" value="5" />
							<c:param name="parWidgClass" value="MC_box5" />
						</c:import>
						<c:import url="/WEB-INF/jsp/nfu/sch/la/common/widgDiv.jsp" >
							<c:param name="parWidgId" value="6" />
							<c:param name="parWidgClass" value="MC_box6" />
						</c:import>
					</div>
				</div>
					
			    <div class="MC_wrap3">
               		<div class="container">
						<c:import url="/WEB-INF/jsp/nfu/sch/la/common/widgDiv.jsp" >
							<c:param name="parWidgId" value="7" />
							<c:param name="parWidgClass" value="MC_box7" />
						</c:import>
						
						<div class="MC_cont2">
							<c:import url="/WEB-INF/jsp/nfu/sch/la/common/widgDiv.jsp" >
								<c:param name="parWidgId" value="8" />
								<c:param name="parWidgClass" value="MC_box8" />
							</c:import>
							<c:import url="/WEB-INF/jsp/nfu/sch/la/common/widgDiv.jsp" >
								<c:param name="parWidgId" value="9" />
								<c:param name="parWidgClass" value="MC_box9" />
							</c:import>
						</div>
					</div>
				</div>
							
		      <c:import url="/sub/sch/common/commonBannerZone2.jsp"/>
		      
<%-- 공통 레이아웃 2  --%>
<c:import url="/WEB-INF/jsp/nfu/sch/la/common/main2.jsp" /> 
				            



