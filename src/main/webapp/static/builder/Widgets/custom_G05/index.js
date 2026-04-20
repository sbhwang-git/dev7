'use client';

import { useRef, useMemo } from 'react';
import { useWidth } from '@/components/Builder/Utils/useWidth';

export default function Widget(props) {
  const widgetRef = useRef(null);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);

  const {
    linkText01,
    prefixText01,
    nameDprtm01,
    link01,
    image01,

    linkText02,
    prefixText02,
    nameDprtm02,
    link02,
    image02,
  } = props;

  const resolveLinkData = (item) => {
    const src = item || {};
    const link = src.link === 'custom' ? src.customLink : src.link || '';
    return {
      link,
      linkTarget: src.linkTarget || '_self',
    };
  };

  const linkData01 = useMemo(() => {
    return resolveLinkData(link01);
  }, [link01]);

  const linkData02 = useMemo(() => {
    return resolveLinkData(link02);
  }, [link02]);

  // image가 객체인 경우 src를 추출, 문자열인 경우 그대로 사용
  const imageSrc01 = typeof image01 === 'object' && image01 !== null ? image01.src : image01;
  const imageSrc02 = typeof image02 === 'object' && image02 !== null ? image02.src : image02;

  const items = [
    { text: linkText01, prefix: prefixText01, title: nameDprtm01, link: linkData01.link, linkTarget: linkData01.linkTarget, src: imageSrc01 },
    { text: linkText02, prefix: prefixText02, title: nameDprtm02, link: linkData02.link, linkTarget: linkData02.linkTarget, src: imageSrc02 },
  ];

  const type2 =
    (sectionWidth > 1280 && ['w-25', 'w-33'].includes(columnWidthClass)) ||
    (sectionWidth <= 1024 && sectionWidth > 768 && ['w-25', 'w-33', 'w-66', 'w-75'].includes(columnWidthClass));

  return (
    <div className={`custom_G05 ${columnWidthClass || ''} ${type2 ? 'type2' : ''}`} ref={widgetRef}>
      <ul>
        {items.map((item, i) => (
          <li key={i}>
            <a href={item.link || ''} {...(item.linkTarget === '_blank' && { target: item.linkTarget })}>
              <div className="thumb" aria-hidden="true">
                <img src={item.src} alt="" loading="lazy" decoding="async" />
              </div>
              <p className="des">{item.text}</p>
              <p className="title-wrap">
                <span className="prefix">{item.prefix}</span>
                <span className="title">{item.title}</span>
              </p>
            </a>
          </li>
        ))}
      </ul>
    </div>
  );
}
