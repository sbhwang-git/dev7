import { useEffect, useRef, useMemo } from 'react';
import { convertColor } from '@/components/Builder/Utils/color';
import { useWidth } from '@/components/Builder/Utils/useWidth';

export default function Widget(props) {
  const widgetRef = useRef(null);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);

  const { image, title, description, linkText } = props;

  // image가 객체인 경우 src를 추출, 문자열인 경우 그대로 사용
  const imageSrc = typeof image === 'object' && image !== null ? image.src : image;

  const colors = useMemo(
    () => ({
      colorPoint: convertColor(props.colorPoint, { format: 'rgba' }),
      colorBackground: convertColor(props.colorBackground, { format: 'rgb' }),
      colorActiveText: convertColor(props.colorActiveText, { format: 'rgba' }),
    }),
    [props.colorPoint, props.colorBackground, props.colorActiveText]
  );

  useEffect(() => {
    const element = widgetRef.current;
    if (element) {
      if (colors.colorPoint) {
        element.style.setProperty('--colorPoint', colors.colorPoint);
      }
      if (colors.colorBackground) {
        element.style.setProperty('--colorBackground', colors.colorBackground);
      }
      if (colors.colorActiveText) {
        element.style.setProperty('--colorActiveText', colors.colorActiveText);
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
    <div className={`custom_T15_D1_02 ${columnWidthClass || ''}`} ref={widgetRef}>
      <a className="item-wrap" href={linkData.link || ''} {...(linkData.linkTarget === '_blank' && { target: linkData.linkTarget })}>
        {imageSrc && imageSrc !== '' ? (
          <p className="img" aria-hidden="true">
            <img src={imageSrc} alt="" />
          </p>
        ) : (
          <p className="no-image" aria-hidden="true">
            <img src="/static/builder/Widgets/common/no_image.png" alt="" />
          </p>
        )}
        <div className="text-group">
          <div className="text-wrap">
            <h2>{title}</h2>
            <p className="description">{description}</p>
          </div>
          <span>
            <strong>{linkText}</strong>
          </span>
        </div>
      </a>
    </div>
  );
}
