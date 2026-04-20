export default function FooterComponent() {
  return (
    <footer className="forTemplate">
      <div className="footer-link">
        <div className="container">
          <ul className="footer-link-group">
            <li><a href=""><strong>개인정보처리방침</strong></a></li>
            <li><a href="">저작권보호정책</a></li>
            <li><a href="">이용약관</a></li>
            <li><a href="">이메일주소무단수집거부</a></li>
            <li><a href="">영상정보처리기기운영방침</a></li>
          </ul>
          <button type="button" className="footer-link-report"><span>방문통계보기</span><i className="xi-signal-4" aria-hidden="true"></i></button>
        </div>
      </div>
      <div className="footer-info">
        <div className="container">
          <p className="footer-info-address">해당 영역은 주소가 들어가는 영역입니다. 주소를 넣어주세요.</p>
          <ul className="footer-info-group">
            <li>TEL : 123-456-7890</li>
            <li>FAX : 123-456-7890</li>
            <li>E-Mail : klic@school.kr</li>
          </ul>
          <p className="footer-info-copyright">Copyright 사이트명. All Right Reversed.</p>
          <button type="button" className="footer-info-top" aria-label="최상단 이동하기"><i className="xi-arrow-top" aria-hidden="true"></i></button>
        </div>
      </div>
    </footer>
  );
}