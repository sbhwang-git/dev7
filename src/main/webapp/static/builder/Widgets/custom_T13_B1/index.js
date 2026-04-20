import { useRef, useEffect, useMemo } from 'react';
import { convertColor } from '@/components/Builder/Utils/color';
import { useWidth } from '@/components/Builder/Utils/useWidth';

export default function Widget(props) {
  const widgetRef = useRef(null);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);

  const { title, subTitle } = props;

  const colors = useMemo(
    () => ({
      colorBackground: convertColor(props.colorBackground, { format: 'rgb' }),
      colorMoreBorder: convertColor(props.colorMoreBorder, { format: 'rgb' }),
      colorText: convertColor(props.colorText, { format: 'rgb' }),
      colorMoreText: convertColor(props.colorMoreText, { format: 'rgba' }),
      colorActiveMoreText: convertColor(props.colorActiveMoreText, { format: 'rgba' }),
    }),
    [props.colorBackground, props.colorMoreBorder, props.colorText, props.colorMoreText, props.colorActiveMoreText]
  );

  useEffect(() => {
    const element = widgetRef.current;
    if (element) {
      if (colors.colorBackground) {
        element.style.setProperty('--colorBackground', colors.colorBackground);
      }
      if (colors.colorMoreBorder) {
        element.style.setProperty('--colorMoreBorder', colors.colorMoreBorder);
      }
      if (colors.colorText) {
        element.style.setProperty('--colorText', colors.colorText);
      }
      if (colors.colorMoreText) {
        element.style.setProperty('--colorMoreText', colors.colorMoreText);
      }
      if (colors.colorActiveMoreText) {
        element.style.setProperty('--colorActiveMoreText', colors.colorActiveMoreText);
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
  ];

  const linkData = useMemo(() => {
    const item = props.target || {};
    const link =
      item.link === 'custom' ? item.customLink : widgetDataMenu.find((menu) => menu.id === item.link)?.link || item.link || '';
    return {
      link: link,
      linkTarget: item.linkTarget || '_self',
    };
  }, [props.target]);

  return (
    <div className={`custom_T13_B1 ${columnWidthClass || ''}`} ref={widgetRef}>
      <a href={linkData.link || ''} {...(linkData.linkTarget === '_blank' && { target: linkData.linkTarget })} className="box-wrap">
        <div className="txt-group">
          <div className="top">
            <p className="title">{title}</p>
            <p className="subTitle">{subTitle}</p>
          </div>
          <p className="more">더보기</p>
        </div>
        <p className="img" aria-hidden="true"></p>
      </a>
    </div>
  );
}
