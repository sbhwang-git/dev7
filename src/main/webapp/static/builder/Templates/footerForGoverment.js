export default function FooterComponent() {
  const handleButtonClick = (event) => {
    const button = event.currentTarget;
    const dl = button.closest('dl');

    const isActive = dl.classList.contains('actv');

    const allDls = document.querySelectorAll('.footer-family-group dl');
    allDls.forEach(dlElement => dlElement.classList.remove('actv'));

    if (isActive) {
      dl.classList.remove('actv');
    } else {
      dl.classList.add('actv');
    }
  };

  return (
    <footer className="forGoverment">
      <div className="footer-bottom">
        <div className="container">
          <div className="footer-family-group">
            <dl>
              <dt>
                <button type="button" onClick={handleButtonClick}>
                  <span>시도교육청</span>
                  <i className="ri-arrow-up-s-line" aria-hidden="true"></i>
                </button>
              </dt>
              <dd>
                <ul className="depth-01">
                  <li>
                    <a href="">하위 메뉴 없는 기관</a>
                  </li>
                  <li>
                    <a href="">하위 메뉴 있는 기관</a>
                    <ul className="depth-02">
                      <li><a href="">하위 기관</a></li>
                      <li><a href="">하위 기관</a></li>
                      <li><a href="">하위 기관</a></li>
                      <li><a href="">하위 기관</a></li>
                    </ul>
                  </li>
                  <li>
                    <a href="">하위 메뉴 없는 기관</a>
                  </li>
                  <li>
                    <a href="">하위 메뉴 없는 기관</a>
                  </li>
                </ul>
              </dd>
            </dl>
            <dl>
              <dt>
                <button type="button" onClick={handleButtonClick}>
                  <span>교육지원청</span>
                  <i className="ri-arrow-up-s-line" aria-hidden="true"></i>
                </button>
              </dt>
              <dd>
                <ul className="depth-01">
                  <li>
                    <a href="">하위 메뉴 없는 기관</a>
                  </li>
                </ul>
              </dd>
            </dl>
            <dl>
              <dt>
                <button type="button" onClick={handleButtonClick}>
                  <span>직속/소속기관</span>
                  <i className="ri-arrow-up-s-line" aria-hidden="true"></i>
                </button>
              </dt>
              <dd>
                <ul className="depth-01">
                  <li>
                    <a href="">하위 메뉴 없는 기관</a>
                  </li>
                </ul>
              </dd>
            </dl>
            <dl>
              <dt>
                <button type="button" onClick={handleButtonClick}>
                  <span>관련누리집</span>
                  <i className="ri-arrow-up-s-line" aria-hidden="true"></i>
                </button>
              </dt>
              <dd>
                <ul className="depth-01">
                  <li>
                    <a href="">하위 메뉴 없는 기관</a>
                  </li>
                </ul>
              </dd>
            </dl>
            <dl>
              <dt>
                <button type="button" onClick={handleButtonClick}>
                  <span>부서별 자료실</span>
                  <i className="ri-arrow-up-s-line" aria-hidden="true"></i>
                </button>
              </dt>
              <dd>
                <ul className="depth-01">
                  <li>
                    <a href="">하위 메뉴 없는 기관</a>
                  </li>
                </ul>
              </dd>
            </dl>
          </div>
          <div className="footer-link">
            <ul>
              <li><a href=""><strong>개인정보처리방침</strong></a></li>
              <li><a href="">저작권보호정책</a></li>
              <li><a href="">이용약관</a></li>
              <li><a href="">이메일주소무단수집거부</a></li>
              <li><a href="">영상정보처리기기운영방침</a></li>
            </ul>
          </div>
          <div className="footer-info">
            <div className="footer-info-left-group">
              <p className="footer-info-address">해당 영역은 주소가 들어가는 영역입니다. 주소를 넣어주세요.</p>
              <div className="footer-info-group">
                <ul>
                  <li>TEL : 123-456-7890</li>
                  <li>FAX : 123-456-7890</li>
                  <li>E-Mail : klic@school.kr</li>
                </ul>
              </div>
              <p className="footer-info-copyright">Copyright 사이트명. All Right Reversed.</p>
            </div>
            <button type="button" className="footer-info-top" aria-label="최상단 이동하기"><i className="xi-arrow-top" aria-hidden="true"></i></button>
          </div>
        </div>
      </div>
    </footer>
  );
}