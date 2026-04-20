import { useEffect, useRef, useMemo } from 'react';
import { convertColor } from '@/components/Builder/Utils/color';
import { useWidth } from '@/components/Builder/Utils/useWidth';

export default function Widget(props) {
  const widgetRef = useRef(null);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);

  const { image, title, description } = props;

  // image가 객체인 경우 src를 추출, 문자열인 경우 그대로 사용
  const imageSrc = typeof image === 'object' && image !== null ? image.src : image;

  const colors = useMemo(
    () => ({
      colorPoint: convertColor(props.colorPoint, { format: 'rgba' }),
      colorTextPoint: convertColor(props.colorTextPoint, { format: 'rgba' }),
      colorBackground: convertColor(props.colorBackground, { format: 'rgba' }),
    }),
    [props.colorPoint, props.colorTextPoint, props.colorBackground]
  );

  useEffect(() => {
    const element = widgetRef.current;
    if (element) {
      if (colors.colorPoint) {
        element.style.setProperty('--colorPoint', colors.colorPoint);
      }
      if (colors.colorTextPoint) {
        element.style.setProperty('--colorTextPoint', colors.colorTextPoint);
      }
      if (colors.colorBackground) {
        element.style.setProperty('--colorBackground', colors.colorBackground);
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

  const isTextView =
    (sectionWidth < 1480 && sectionWidth > 1280 && ['w-50'].includes(columnWidthClass)) ||
    (sectionWidth > 1280 && ['w-25', 'w-33'].includes(columnWidthClass)) ||
    (sectionWidth <= 1280 && sectionWidth > 768 && ['w-25', 'w-33', 'w-66', 'w-75'].includes(columnWidthClass)) ||
    sectionWidth <= 380;

  return (
    <div className={`custom_T09_D1 ${columnWidthClass || ''} ${isTextView ? 'isTextView' : ''}`} ref={widgetRef}>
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
            <strong>바로가기</strong>
          </span>
        </div>
      </a>
    </div>
  );
}
