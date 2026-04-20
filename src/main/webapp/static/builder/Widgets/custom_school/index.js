import { useRef } from 'react';
import { useWidth } from '@/components/Builder/Utils/useWidth';

export default function Widget(props) {
  const widgetRef = useRef(null);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);

  return (
    <div className={`custom_school ${columnWidthClass || ''}`} ref={widgetRef}>
      <h1>테스트 맞춤형 위젯</h1>
      <ul>
        <li>sysId가 school일 때 출력</li>
        <li>info.json의 primaryCategory와 secondaryCategory를 설정하여 필터링</li>
      </ul>
    </div>
  );
}