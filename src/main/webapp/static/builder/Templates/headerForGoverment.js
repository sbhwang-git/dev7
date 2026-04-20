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
        <header className="forGoverment">
          <div className="header-top">
            <div className="container">
              <h1 className="header-top-logo"><img src="/static/image/common/logo.png" alt="" /></h1>
              <form className="header-top-search">
                <input type="text" name="query" aria-label="검색어 입력" placeholder="검색어를 입력하세요" />
                <button type="submit" aria-label="검색"><i className="xi-search" aria-hidden="true"></i></button>
              </form>
              <div className="header-top-util">
                <ul>
                  <li><a href="">홈</a></li>
                  <li><a href="">로그인</a></li>
                  <li><a href="">회원가입</a></li>
                </ul>
              </div>
            </div>
          </div>
          <nav className="header-bottom">
            <div className="container">
              <div className="header-bottom-menu">
                <ul className="depth-01">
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
              <button type="button" className="btn-fullMenu-open"><i className="ri-menu-2-line" aria-hidden="true"></i><span>전체메뉴</span></button>
            </div>
          </nav>
        </header>
      ) : (
        <header className="forGoverment">
          <div className="container">
            <h1 className="header-logo"><img src="/static/image/common/logo.png" alt="" /></h1>
            <div className="header-util">
              <button type="button" className="btn-search"><i className="ri-search-line" aria-hidden="true"></i></button>
              <button type="button" className="btn-menu"><i className="ri-menu-2-fill" aria-hidden="true"></i></button>
            </div>
          </div>
        </header>
      )}
    </>
  );
}