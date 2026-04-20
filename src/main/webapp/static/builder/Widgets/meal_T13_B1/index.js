import { useEffect, useRef, useMemo, useState, useCallback } from 'react';
import { convertColor } from '@/components/Builder/Utils/color';
import { useWidth } from '@/components/Builder/Utils/useWidth';
import { todayMeal } from '@/components/Builder/actions/server';

const widgetData = [
  {
    id: 'breakfast',
    label: '조식',
    menu: '',
    calories: '860',
  },
  {
    id: 'lunch',
    label: '중식',
    menu: '카레라이스 (2.5.6.10.12.13.16.18)\n팽이된장국 (5.6)\n새우튀김 (5.9.13)\n포기김치 (9)\n양상추보코치니샐러드 (2.12.13)\n카레라이스 (2.5.6.10.12.13.16.18)\n팽이된장국 (5.6)\n새우튀김 (5.9.13)\n포기김치 (9)\n양상추보코치니샐러드 (2.12.13)',
    calories: '860',
  },
  {
    id: 'dinner',
    label: '석식',
    menu: '카레라이스 (2.5.6.10.12.13.16.18)\n팽이된장국 (5.6)\n새우튀김 (5.9.13)\n포기김치 (9)\n양상추보코치니샐러드 (2.12.13)\n카레라이스 (2.5.6.10.12.13.16.18)\n팽이된장국 (5.6)\n새우튀김 (5.9.13)\n포기김치 (9)\n양상추보코치니샐러드 (2.12.13)',
    calories: '',
  },
];

export default function Widget(props) {
  const [mealData, setMealData] = useState([]);
  const [mealLink, setMealLink] = useState('');
  const widgetRef = useRef(null);
  const contentRef = useRef(null);
  const [hasScroll, setHasScroll] = useState(false);
  const { columnWidthClass } = useWidth(widgetRef);

  const title = props.title;

  const colors = useMemo(
    () => ({
      colorText: convertColor(props.colorText, { format: 'rgb' }),
      colorPointText: convertColor(props.colorPointText, { format: 'rgba' }),
      colorBackground: convertColor(props.colorBackground, { format: 'rgba' }),
      colorMoreBorder: convertColor(props.colorMoreBorder, { format: 'rgb' }),
      colorMoreText: convertColor(props.colorMoreText, { format: 'rgba' }),
    }),
    [props.colorText, props.colorPointText, props.colorBackground, props.colorMoreBorder, props.colorMoreText]
  );

  useEffect(() => {
    const element = widgetRef.current;
    if (element) {
      if (colors.colorText) {
        element.style.setProperty('--colorText', colors.colorText);
      }
      if (colors.colorPointText) {
        element.style.setProperty('--colorPointText', colors.colorPointText);
      }
      if (colors.colorBackground) {
        element.style.setProperty('--colorBackground', colors.colorBackground);
      }
      if (colors.colorMoreBorder) {
        element.style.setProperty('--colorMoreBorder', colors.colorMoreBorder);
      }
      if (colors.colorMoreText) {
        element.style.setProperty('--colorMoreText', colors.colorMoreText);
      }
    }
  }, [colors]);

  const fetchMealData = useCallback(async () => {
    if (props.sysId) {
      const res = await todayMeal(props.sysId);
      if (res) {
        setMealData(
          res.dietList.map((item, key) => ({
            id: key,
            label: item.dietTy,
            menu: item.dietCn,
            calories: parseInt(item.dietCal).toLocaleString('ko-KR'),
          }))
        );
        setMealLink(res.menuUrl);
      }
    } else {
      setMealData(widgetData);
      setMealLink('');
    }
  }, [props.sysId]);

  useEffect(() => {
    fetchMealData();
  }, [fetchMealData]);

  const processedWidgetData = useMemo(
    () =>
      mealData
        .map((item) => ({
          ...item,
          menu: item.menu
            ? item.menu
                .split('\n')
                .map((menuItem) => menuItem.trim())
                .filter((menuItem) => menuItem)
            : [],
        }))
        .filter((item) => item.menu.length > 0),
    [mealData]
  );

  useEffect(() => {
    const content = contentRef.current;
    if (!content) return;

    const checkScroll = () => {
      const hasVerticalScroll = content.scrollHeight > content.clientHeight;
      setHasScroll(hasVerticalScroll);
    };

    checkScroll();

    window.addEventListener('resize', checkScroll);

    const observer = new MutationObserver(checkScroll);
    observer.observe(content, {
      childList: true,
      subtree: true,
    });

    return () => {
      window.removeEventListener('resize', checkScroll);
      observer.disconnect();
    };
  }, [processedWidgetData]);

  return (
    <div className={`meal_T13_B1 ${columnWidthClass || ''}`} ref={widgetRef}>
      <h2>{title}</h2>
      <div className="content-group">
        <div className={`content ${hasScroll ? 'scroll' : ''}`} ref={contentRef}>
          {processedWidgetData.length === 0 ? (
            <div className="no-data">등록된 식단이 없습니다.</div>
          ) : (
            processedWidgetData.map((item) => (
              <dl key={item.id}>
                <dt>
                  <span>{item.label}</span>
                  <strong>{item.calories ? item.calories : '0'}kcal</strong>
                </dt>
                <dd>
                  <span>{item.menu.join(', ')}</span>
                </dd>
              </dl>
            ))
          )}
        </div>
      </div>
      <a
        href={mealLink} // 식단 링크
        className="btn-more"
        aria-label={`${title} 더보기`}
      >
        더보기
      </a>
      <p className="img-wrap"></p>
    </div>
  );
}
