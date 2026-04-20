'use client';

import { useRef, useEffect, useMemo } from 'react';
import { convertColor } from '@/components/Builder/Utils/color';
import { useWidth } from '@/components/Builder/Utils/useWidth';

export default function Widget(props) {
  const widgetRef = useRef(null);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);

  const { title, titleColor01, titleBlack01, titleDescription01, image01, titleColor02, titleBlack02, titleDescription02, image02 } =
    props;

  // image가 객체인 경우 src를 추출, 문자열인 경우 그대로 사용
  const imageSrc01 = typeof image01 === 'object' && image01 !== null ? image01.src : image01;
  const imageSrc02 = typeof image02 === 'object' && image02 !== null ? image02.src : image02;

  const colors = useMemo(
    () => ({
      colorTitleBackground: convertColor(props.colorTitleBackground, { format: 'rgba' }),
      colorTitle: convertColor(props.colorTitle, { format: 'rgba' }),
      colorContentBackground: convertColor(props.colorContentBackground, { format: 'rgba' }),
      colorContentPointText: convertColor(props.colorContentPointText, { format: 'rgba' }),
      colorContentText: convertColor(props.colorContentText, { format: 'rgba' }),
    }),
    [props.colorTitleBackground, props.colorTitle, props.colorContentBackground, props.colorContentPointText, props.colorContentText]
  );

  useEffect(() => {
    const element = widgetRef.current;
    if (element) {
      if (colors.colorTitleBackground) {
        element.style.setProperty('--colorTitleBackground', colors.colorTitleBackground);
      }
      if (colors.colorTitle) {
        element.style.setProperty('--colorTitle', colors.colorTitle);
      }
      if (colors.colorContentBackground) {
        element.style.setProperty('--colorContentBackground', colors.colorContentBackground);
      }
      if (colors.colorContentPointText) {
        element.style.setProperty('--colorContentPointText', colors.colorContentPointText);
      }
      if (colors.colorContentText) {
        element.style.setProperty('--colorContentText', colors.colorContentText);
      }
    }
  }, [colors]);

  const items = [
    { titleColor: titleColor01, titleBlack: titleBlack01, titleDescription: titleDescription01, src: imageSrc01 },
    { titleColor: titleColor02, titleBlack: titleBlack02, titleDescription: titleDescription02, src: imageSrc02 },
  ];

  const isType2 =
    (sectionWidth >= 1480 && ['w-25'].includes(columnWidthClass)) ||
    (sectionWidth < 1479 && sectionWidth > 1280 && ['w-25', 'w-33'].includes(columnWidthClass)) ||
    (sectionWidth < 1024 && sectionWidth > 768 && ['w-25', 'w-33', 'w-66', 'w-75'].includes(columnWidthClass)) ||
    sectionWidth <= 380;

  return (
    <div className={`custom_G14_03 ${columnWidthClass || ''} ${isType2 ? 'isType2' : ''}`} ref={widgetRef}>
      <div className="title-group">
        <h2>{title}</h2>
      </div>
      <ul>
        {items.map((item, i) => (
          <li key={i}>
            <p className="img" aria-hidden="true">
              <img src={item.src} alt="" />
            </p>
            <div className="text-group">
              <p className="title">
                <span>{item.titleColor}</span>
                {item.titleBlack}
              </p>
              <p className="description">{item.titleDescription}</p>
            </div>
          </li>
        ))}
      </ul>
    </div>
  );
}
