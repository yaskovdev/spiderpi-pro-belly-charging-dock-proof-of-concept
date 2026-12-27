# Что купить в Таллине

Список для макета из [README](README.md). Найдено поиском по сайтам магазинов 24–26.12.2026. Цены и наличие могли измениться, а на праздники у магазинов другие часы работы.

Наличие по магазинам видно у Oomipood и в e-shop Bauhaus. Bauhof его на странице товара не показывает: перед поездкой нажмите «Vaata saadavust». Цены Bauhof — без скидки e-shop для вошедших покупателей.

## Oomipood, Peterburi tee 90F — электроника

Всё было в наличии в магазине на Peterburi tee. Минимальная сумма заказа в e-shop — 8 €, в магазине её нет.

Корзину e-shop можно собрать скриптом: список лежит в [tools/oomipood_cart.txt](tools/oomipood_cart.txt), скрипт открывает Edge через Playwright и докладывает в корзину аккаунта недостающее. Лишнее он только показывает, заказ не оформляет.

```sh
pip install playwright
python3 tools/oomipood_cart.py --login   # один раз: войти в аккаунт в окне Edge
python3 tools/oomipood_cart.py           # синхронизировать корзину со списком
python3 tools/oomipood_cart.py --show    # показать корзину
```

- [ ] [Диод 1N4007](https://www.oomipood.ee/product/1n4007_mbr_1n4007_si_d_1000v_1a) — 0,50 €
- [ ] [Светодиод LED5 punane matt](https://www.oomipood.ee/product/led5_r_lc_led5_punane_matt_10ma_low_cost) — 0,50 €
- [ ] [Резистор 1K 1/4W](https://www.oomipood.ee/product/1_4w_1k_1k_1_4w) — 0,50 €
- [ ] [Клип для батарейки 9 В, Patarei pesa 9V T-pesa](https://www.oomipood.ee/product/bat_cl_sn_2_9v_e_ploki_t_pesa_bat_cl_sn_2) — 0,50 €
- [ ] [Батарейка Duracell 9V](https://www.oomipood.ee/product/mn1604_drcl_1tk_patarei_krona_6lr61_9v_duracell_plus_power) — 5,00 €
- [x] Крепёж для контактов на пузе — из набора винтов M2.5 (Okeno, 304 сталь, винты с полукруглой головкой), который уже есть дома. Velleman K/SC2 покупать не нужно:

  | Из набора M2.5 | A | B | Всего |
  | --- | --- | --- | --- |
  | винт M2.5×16 с полукруглой головкой — стержень-контакт | 1 | 1 | 2 |
  | винт M2.5×12 — крышка башни | 1 | 1 | 2 |
  | винт M2.5×8 с полукруглой головкой — крепление к пластине пуза | 2 | 1 | 3 |
  | гайка M2.5 — на стержне, в пазу крышки и к винтам крепления | 4 | 3 | 7 |

- [ ] [Набор пружин Yato YT-06875, 200 шт.](https://www.oomipood.ee/product/yt_06875_vedrude_komplekt_200tk_20_erinevat) — 9,00 €, если не найдутся подходящие пружины от шариковых ручек. Нужны 2 пружины сжатия (по одной на A и B), наружным Ø ≤ 5 мм, внутренним ≥ 2,8 мм, длиной 14–16 мм. Было 9 шт. на Peterburi tee.
- [ ] [Винт M2×3 с потайной головкой, DIN 965 (KRAFTBERG M2X3/D965B)](https://www.oomipood.ee/kataloog/tme/toode?sku=TTJYMy9EOTY1Qg) и [тонкая гайка M2 DIN 439, A2 (M2/D439-A2), высота 0,95 мм](https://www.oomipood.ee/kataloog/tme/toode?sku=TTIvRDQzOS1BMg==) — по 22 шт. на коврик (4 у диска, 6 у кольца, 12 во внешнем кольце). Каталог TME, под заказ (обещали к 7 января): винты по 100 шт. (около 3 €), гайки от 600 шт. (около 4,6 €). Обычная гайка M2 (1,6 мм) не подойдёт: гнездо рассчитано на тонкую.
- [ ] [Медный скотч с токопроводящим клеем, 25 мм × 25 м, 0,05 мм (Okystar OKYN-V05525-25)](https://www.oomipood.ee/product/kahepoolselt_juhtiv_vaskteip_25m_25mm_005mm) — 25,00 € (23,75 € со скидкой постоянного клиента). По желанию: можно наклеить на основу вместо фольги. Клей проводит ток, поэтому полосы можно класть внахлёст.
- [ ] Плотная кухонная фольга для гриля, 30 см (например, «grillfoolium» в Rimi или Prisma): на коврик нужен квадрат 26 × 26 см и ещё 7 × 7 см. Фольга лежит на основе плоско, её не загибают, поэтому алюминиевый лист не нужен. Лист 0,5 мм ещё и не влез бы под прижимные детали: выемки под ними глубиной 1 мм рассчитаны на тонкую фольгу.
- [ ] Провод 0,14 мм², двух цветов, по 1 м: [чёрный](https://www.oomipood.ee/product/awg26_cu_pvc_black_kiuline_montaaijuhe_cu_pvc_26awg_0_14mm2_must_1_mee), [синий](https://www.oomipood.ee/product/awg26_cu_pvc_blue_kiuline_montaaijuhe_cu_pvc_26awg_0_14mm2_sinine_1_me) — 0,50 € за метр

