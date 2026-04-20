/*


- 25~100% 단 내에서 디자인이

  : 깨지지 않으면 : 디자인 그대로 유지 (텍스트 2줄도 필수 체크)

  : 깨지면
  
    1) 텍스트로 출력 (모바일 화면에서의 레이아웃01 바로가기 위젯 참고)
    
    2) 슬라이더로 출력 (레이아웃02 바로가기 위젯 참고)

    3) 모두 해당 안 되면 디자이너에게 디자인 요구


*/

import React, { useRef, useEffect, useMemo } from 'react';
import { useWidth } from '@/components/Builder/Utils/useWidth';
import { widgetsNoIcons } from '@/components/Builder/config';

export default function Widget(props) {
  const widgetRef = useRef(null);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);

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
    {
      id: 'menu5',
      label: '메뉴5',
      link: '',
    },
    {
      id: 'menu6',
      label: '메뉴6',
      link: '',
    },
    {
      id: 'menu7',
      label: '메뉴7',
      link: '',
    },
    {
      id: 'menu8',
      label: '메뉴8',
      link: '',
    },
  ];

  const widgetDataItem = useMemo(() => {
    let items = [];
    if (!props.target || !Array.isArray(props.target)) {
      items = widgetsNoIcons.find((item) => item.widget === 'link_G09')?.icons || [];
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
    return items.filter((item) => item && item.alt);
  }, [props.target]);

  const validItems = widgetDataItem.filter((item) => item && item.alt);

  const isType2 =
    (sectionWidth > 1280 && ['w-25', 'w-33', 'w-50', 'w-66'].includes(columnWidthClass)) ||
    (sectionWidth < 1280 && sectionWidth > 768 && ['w-25', 'w-33', 'w-66', 'w-75'].includes(columnWidthClass)) ||
    sectionWidth <= 768;

  return (
    <div className={`link_G09 ${columnWidthClass || ''} ${isType2 ? 'isType2' : ''}`} ref={widgetRef}>
      <div className="img-group">
        <img src="/static/builder/Widgets/link_G09/image/icon_01.png" alt="" />
      </div>
      <div className="content-group">
        {validItems.length > 0 ? (
          <ul>
            {validItems.map((item, index) => (
              <li key={index} className={`item_${(index + 1).toString().padStart(2, '0')}`}>
                <a href={item.link} className="link-wrap" {...(item.linkTarget === '_blank' && { target: item.linkTarget, title: '새 창 열기' })}>
                  <p>
                    <span>{item.alt}</span>
                  </p>
                  <i className="ri-arrow-right-up-line" aria-hidden="true"></i>
                </a>
              </li>
            ))}
          </ul>
        ) : (
          <div className="no-data">등록된 바로가기가 없습니다.</div>
        )}
      </div>
    </div>
  );
}
