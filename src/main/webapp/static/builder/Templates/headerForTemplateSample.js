import { useState, useEffect } from "react";

export default function HeaderForTemplate() {
  const [isResp, setIsResp] = useState(false);
  const [activeMenu, setActiveMenu] = useState(0);

  useEffect(() => {
    const canvasIframe = document.querySelector('.gjs-canvas iframe');
    if (canvasIframe) {
      const handleResize = () => {
        const iframeWidth = canvasIframe.offsetWidth || window.innerWidth;
        setIsResp(iframeWidth <= 1280);
      };

      handleResize();
      const resizeObserver = new ResizeObserver(handleResize);
      resizeObserver.observe(canvasIframe);

      return () => {
        resizeObserver.disconnect();
      };
    } else {
      console.warn('Header: Canvas iframe not found');
      const handleResize = () => {
        const windowWidth = window.innerWidth;
        setIsResp(windowWidth <= 1280);
      };

      handleResize();
      window.addEventListener('resize', handleResize);
      return () => {
        window.removeEventListener('resize', handleResize);
      };
    }
  }, []);

  const handleMenuInteraction = (index) => {
    setActiveMenu(index);
  };

  return (
    <>
      {!isResp ? (
        <header id="header">
          <div className="top container">
            <h1>
              <a href="" className="logo">
                <img src="/static/image/common/logo.png" alt="" />
              </a>
            </h1>
            <div className="total-search">
              <form id="searchForm">
                <input type="text" placeholder="검색어를 입력하세요" id="total_search" name="qt" title="검색어를 입력해주세요" />
                <button><i className="ri-search-line" aria-hidden="true"></i><span className="hid">검색</span></button>
              </form>
            </div>
            <div className="topUtil">
              <div className="util_wrap">
                <a href="" className="alarm new">새알림 <em>2</em>건</a>
                <a href="">홈</a>
                <ul className="util">
                  <li className="name">홍길동</li>
                  <li><a href="">마이페이지</a></li>
                  <li><a onClick="">로그아웃</a></li>
                  <li><a href="">관리자시스템</a></li>
                </ul>
              </div>
              <div className="font-size">
                <p>글자크기</p>
                <a href="">
                  <em className="hid">글자축소</em><i className="ri-subtract-line" aria-hidden={true}></i>
                </a>
                <a href="">
                  <em className="hid">원래대로</em><i className="ri-reset-left-line" aria-hidden={true}></i>
                </a>
                <a href="">
                  <em className="hid">글자확대</em><i className="ri-add-line" aria-hidden={true}></i>
                </a>
              </div>
              <a href="" className="btn-sitemap"><i className="ri-menu-line" aria-hidden="true"></i><span>전체메뉴</span></a>
              <a href="" className="btn-mGnb mob" id="mGnbOpen" onClick=""><i className="ri-menu-line" aria-hidden="true"></i><span className="hid">모바일메뉴 열기</span></a>
            </div>
          </div>
          <div id="gnb" className="oneDown">
            <div className="depth01">
              <ul>
                {[
                  "학교소개",
                  "교육마당",
                  "알림마당",
                  "교사마당",
                  "학부모마당",
                  "정보공개자료실",
                  "포토갤러리",
                  "자유게시판",
                ].map((menu, index) => (
                  <li
                    key={index}
                    className={activeMenu === index ? "active" : ""}
                    onMouseEnter={() => handleMenuInteraction(index)}
                    onFocus={() => handleMenuInteraction(index)}
                  >
                    <a href="">
                      <span>{menu}</span>
                    </a>
                  </li>
                ))}
              </ul>
            </div>
          </div>
        </header>
      ) : (
        <header className="forTemplate">
          <div className="container">
            <h1 className="header-logo"><img src="/static/image/common/logo.png" alt="" /></h1>
            <div className="header-util">
              <button type="button" className="btn-search"><i className="xi-search" aria-hidden="true"></i></button>
              <button type="button" className="btn-menu"><i className="xi-bars" aria-hidden="true"></i></button>
            </div>
          </div>
        </header>
      )
      }
    </>
  );
}