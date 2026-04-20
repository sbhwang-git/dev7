'use client';

import { useRef } from 'react';
import { useWidth } from '@/components/Builder/Utils/useWidth';

export default function Widget(props) {
  const widgetRef = useRef(null);
  const { columnWidthClass } = useWidth(widgetRef);

  const {
    nameDprtm01 = '김해체험분원',
    link01,
    src01 = '',
    linkText01 = 'LINK',
    prefixText01 = '유아교육원',

    nameDprtm02 = '진주체험분원',
    link02,
    src02 = '',
    linkText02 = 'LINK',
    prefixText02 = '유아교육원',

    openNew = false,
  } = props;

  const normHref = (v) => (typeof v === 'string' ? v : v?.link || '#');

  const resolveSrc = (userSrc) => {
    if (typeof userSrc === 'string' && userSrc.trim()) {
      const v = userSrc.trim();
      if (/^https?:\/\//i.test(v) || v.startsWith('/')) return v;
      return v;
    }
    return '/static/builder/Widgets/common/no_image.png';
  };

  const items = [
    { title: nameDprtm01, href: normHref(link01), src: resolveSrc(src01), text: linkText01, prefix: prefixText01 },
    { title: nameDprtm02, href: normHref(link02), src: resolveSrc(src02), text: linkText02, prefix: prefixText02 },
  ];

  return (
    <div className={`custom_G05_02 ${columnWidthClass || ''}`} ref={widgetRef}>
      <ul>
        {items.map((item, i) => (
          <li key={i}>
            <a
              href={item.href}
              {...(openNew ? { target: '_blank', rel: 'noopener' } : {})}
              aria-label={`${item.title} 바로가기`}
            >
              <div className="thumb" aria-hidden="true">
                <img
                  src={item.src}
                  alt=""
                  loading="lazy"
                  decoding="async"
                />
              </div>
              <p className="des">{item.text}</p>
              <p className="title">
                {item.prefix}
                <span>{item.title}</span>
              </p>
            </a>
          </li>
        ))}
      </ul>
    </div>
  );
}
