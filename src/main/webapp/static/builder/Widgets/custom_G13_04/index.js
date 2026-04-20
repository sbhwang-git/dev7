import { useRef, useMemo, useEffect } from 'react';
import { convertColor } from '@/components/Builder/Utils/color';
import { useWidth } from '@/components/Builder/Utils/useWidth';

export default function Widget(props) {
  const widgetRef = useRef(null);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);

  const { title, addressFirst, addressSecondThird, infoTitle, infoDescription } = props;

  const colors = useMemo(() => ({
    colorBackground: convertColor(props.colorBackground, { format: 'rgba' }),
    colorText: convertColor(props.colorText, { format: 'rgba' }),
  }), [props.colorBackground, props.colorText]);

  useEffect(() => {
    const element = widgetRef.current;
    if (element) {
      if (colors.colorBackground) {
        element.style.setProperty('--colorBackground', colors.colorBackground);
      }
      if (colors.colorText) {
        element.style.setProperty('--colorText', colors.colorText);
      }
    }
  }, [colors]);

  return (
    <div className={`custom_G13_04 ${columnWidthClass || ''}`} ref={widgetRef}>
      <p className="title">{title}</p>
      <div className="content-wrap">
        <p className="address">
          <span>{addressFirst}</span>
          <strong>{addressSecondThird}</strong>
        </p>
        <p className="info"><strong>{infoTitle}</strong><span>{infoDescription}</span></p>
      </div>
    </div>
  );
}
