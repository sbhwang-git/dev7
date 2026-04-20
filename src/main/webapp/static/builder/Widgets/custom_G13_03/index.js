import { useRef, useMemo, useEffect } from 'react';
import { convertColor } from '@/components/Builder/Utils/color';
import { useWidth } from '@/components/Builder/Utils/useWidth';
import { renderTextWithBreaks } from '@/components/Builder/Utils/textUtils';

export default function Widget(props) {
  const widgetRef = useRef(null);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);

  const { title, description } = props;

  const colors = useMemo(() => ({
    colorBackground: convertColor(props.colorBackground, { format: 'rgba' }),
    colorText: convertColor(props.colorText, { format: 'rgba' }),
    colorBtnBackground: convertColor(props.colorBtnBackground, { format: 'rgba' }),
    colorBtnText: convertColor(props.colorBtnText, { format: 'rgba' }),
  }), [props.colorBackground, props.colorText, props.colorBtnBackground, props.colorBtnText]);

  useEffect(() => {
    const element = widgetRef.current;
    if (element) {
      if (colors.colorBackground) {
        element.style.setProperty('--colorBackground', colors.colorBackground);
      }
      if (colors.colorText) {
        element.style.setProperty('--colorText', colors.colorText);
      }
      if (colors.colorBtnBackground) {
        element.style.setProperty('--colorBtnBackground', colors.colorBtnBackground);
      }
      if (colors.colorBtnText) {
        element.style.setProperty('--colorBtnText', colors.colorBtnText);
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
      item.link === 'custom'
        ? item.customLink
        : widgetDataMenu.find((menu) => menu.id === item.link)?.link || item.link || '';
    return {
      link: link,
      linkTarget: item.linkTarget || '_self',
    };
  }, [props.target]);

  return (
    <div className={`custom_G13_03 ${columnWidthClass || ''}`} ref={widgetRef}>
      <a href={linkData.link || ''} {...(linkData.linkTarget === '_blank' && { target: linkData.linkTarget })} className="box-wrap">
        <p className="title">{title}</p>
        <p className="description">{renderTextWithBreaks(description)}</p>
        <span className="btn-more"><i className="ri-arrow-right-up-line" aria-hidden="true"></i></span>
      </a>
    </div>
  );
}
