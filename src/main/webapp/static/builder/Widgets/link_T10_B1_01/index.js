/*


- 폴더에 아이콘 넣을 때, 아이콘들의 사이즈들을 150px으로 통일


- 아이콘 추가 기능 고려해서 hover, focus 시 아이콘 변화 주지 X

  : 아이콘 감싸고 있는 박스에 변화를 주는 방식으로 hover, focus 효과 삽입

  : 디자인이 그러할 경우, 디자이너에게 수정 요청


- 25~100% 단 내에서 디자인이

  : 깨지지 않으면 : 디자인 그대로 유지 (텍스트 2줄도 필수 체크)

  : 깨지면
  
    1) 텍스트로 출력 (모바일 화면에서의 레이아웃01 바로가기 위젯 참고)
    
    2) 슬라이더로 출력 (레이아웃02 바로가기 위젯 참고)

    3) 모두 해당 안 되면 디자이너에게 디자인 요구


*/

import React, { useRef, useEffect, useMemo } from 'react';
import { convertColor } from '@/components/Builder/Utils/color';
import { useWidth } from '@/components/Builder/Utils/useWidth';
import { widgetsIcons } from '@/components/Builder/config';

export default function Widget(props) {
  const widgetRef = useRef(null);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);

  const colors = useMemo(
    () => ({
      colorIconBackground: convertColor(props.colorIconBackground, { format: 'rgba' }),
      colorActive: convertColor(props.colorActive, { format: 'rgba' }),
    }),
    [props.colorIconBackground, props.colorActive]
  );

  useEffect(() => {
    const element = widgetRef.current;
    if (element) {
      if (colors.colorIconBackground) {
        element.style.setProperty('--colorIconBackground', colors.colorIconBackground);
      }
      if (colors.colorActive) {
        element.style.setProperty('--colorActive', colors.colorActive);
      }
    }
  }, [colors]);

  const widgetDataMenu = [
    {
      id: 'menu1',
      label: '메뉴1',
      link: '',
    },
    {
      id: 'menu2',
      label: '메뉴2',
      link: '',
    },
    {
      id: 'menu3',
      label: '메뉴3',
      link: '',
    },
    {
      id: 'menu4',
      label: '메뉴4',
      link: '',
    },
  ];

  const widgetDataItem = useMemo(() => {
    let items = [];
    if (!props.target || !Array.isArray(props.target)) {
      let widgetType = 'link_T10_B1_01';

      switch (props.theme) {
        case 'theme-01':
        case 'theme-02':
        case 'theme-03':
        case 'theme-04':
          widgetType = 'link_T10_B1_01';
          break;
        case 'theme-05':
        case 'theme-06':
        case 'theme-07':
        case 'theme-08':
          widgetType = 'link_T10_C1_01';
          break;
        default:
          widgetType = 'link_T10_B1_01';
          break;
      }

      items = widgetsIcons.find((item) => item.widget === widgetType)?.icons || [];
    } else {
      items = props.target.map((item) => {
        const link =
          item.link === 'custom' ? item.customLink : widgetDataMenu.find((menu) => menu.id === item.link)?.link || item.link || '';
        return {
          src: item.src || '',
          alt: item.alt || '',
          link: link,
          linkTarget: item.linkTarget || '',
        };
      });
    }
    return items.filter((item) => item.src && item.alt);
  }, [props.target, props.theme]);

  const validItems = widgetDataItem.filter((item) => item.src && item.alt);

  const isType2 =
    (sectionWidth > 1280 && ['w-66', 'w-75', 'w-100'].includes(columnWidthClass)) ||
    (sectionWidth <= 1280 && sectionWidth > 768 && ['w-50', 'w-100'].includes(columnWidthClass));

  return (
    <div className={`link_T10_B1_01 ${columnWidthClass || ''} ${isType2 ? 'type2' : ''}`} ref={widgetRef}>
      <h2 className="hid">바로가기</h2>
      {validItems.length > 0 ? (
        <ul>
          {validItems.map((item, index) => (
            <li key={index}>
              <a href={item.link} className="link-wrap" {...(item.linkTarget === '_blank' && { target: item.linkTarget, title: '새 창 열기' })}>
                <p className="img">
                  <img src={item.src} alt="" />
                </p>
                <p className="txt">{item.alt}</p>
              </a>
            </li>
          ))}
        </ul>
      ) : (
        <div className="no-data">등록된 바로가기가 없습니다.</div>
      )}
    </div>
  );
}
