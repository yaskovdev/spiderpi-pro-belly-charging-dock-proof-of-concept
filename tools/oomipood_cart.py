#!/usr/bin/env python3
"""Fill the Oomipood cart from a list, in Microsoft Edge driven by Playwright. Never places an order.

Adds only what is missing: if the cart already has an item, only the difference
is added. Lines "- CODE" remove the item with that product code (Tootekood).
Other items in the cart that are not in the list are reported, not removed.

The Edge profile lives in ~/.cache/oomipood_playwright, so the login survives
between runs. The first time, run with --login and log in in the opened window.

    pip install playwright
    python3 tools/oomipood_cart.py --login        # once: log in
    python3 tools/oomipood_cart.py                # sync the cart with tools/oomipood_cart.txt
    python3 tools/oomipood_cart.py --show         # only print the cart
"""
import argparse
import html
import re
import sys
from pathlib import Path

from playwright.sync_api import sync_playwright

SITE = "https://www.oomipood.ee"
CART = SITE + "/ostukorv"
PROFILE = Path.home() / ".cache" / "oomipood_playwright"
DEFAULT_LIST = Path(__file__).with_name("oomipood_cart.txt")


def read_list(path):
    items, remove = [], []
    for n, line in enumerate(Path(path).read_text().splitlines(), 1):
        line = line.split("#", 1)[0].strip()
        if not line:
            continue
        if line.startswith("-"):
            remove.append(line[1:].strip())
            continue
        qty, url = line.split(maxsplit=1)
        if not url.startswith((SITE + "/product/", SITE + "/kataloog/")):
            sys.exit(f"{path}:{n}: ожидалась ссылка на товар {SITE}/product/… или {SITE}/kataloog/…")
        items.append((int(qty), url.strip()))
    return items, remove


def logged_in(page):
    return "Logi sisse" not in page.inner_text("a.account-button")


def cart(page):
    """{code: (qty, name, price)} from the shop's analytics object on the cart page."""
    page.goto(CART, wait_until="domcontentloaded")
    data = page.evaluate("() => (typeof ecommerce === 'object' && ecommerce) || {items: [], value: '0'}")
    items = {i["item_id"]: (int(float(i["quantity"])), html.unescape(i["item_name"]), i["price"]) for i in data["items"]}
    return items, data.get("value", "0")


def print_cart(items, total):
    for code, (qty, name, price) in items.items():
        print(f"  {qty:>3} × {price:>7} €  {code:<20} {name}")
    print(f"  Итого: {total} €, позиций: {len(items)}")


def product_code(page):
    m = re.search(r"Tootekood:[ \t]*([^\n]+)", page.inner_text("body"))
    if not m:
        raise RuntimeError(f"на странице {page.url} нет кода товара")
    return m.group(1).strip()


def add(page, qty):
    page.fill("input[name=quantity]", str(qty))
    button = page.locator("button.add-to-cart.flex-grow-1").first
    with page.expect_response(lambda r: r.request.method == "POST" and ("cart/add" in r.url or "tme/add" in r.url), timeout=15000):
        button.click()


def remove(page, code):
    page.goto(CART, wait_until="domcontentloaded")
    row = page.locator("div.product-item").filter(has_text=f"Tootekood: {code}").first
    with page.expect_response(lambda r: r.request.method == "POST" and "cart/remove" in r.url, timeout=15000):
        row.locator("button.button-remove").click()


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("list", nargs="?", default=DEFAULT_LIST, help="файл со списком (по умолчанию %(default)s)")
    ap.add_argument("--login", action="store_true", help="открыть окно Edge для входа в аккаунт")
    ap.add_argument("--show", action="store_true", help="только показать корзину")
    ap.add_argument("--headed", action="store_true", help="показывать окно браузера")
    ap.add_argument("--profile", default=PROFILE, help="папка профиля Edge (по умолчанию %(default)s)")
    args = ap.parse_args()

    with sync_playwright() as p:
        ctx = p.chromium.launch_persistent_context(
            str(args.profile), channel="msedge", headless=not (args.headed or args.login), locale="et-EE")
        page = ctx.pages[0] if ctx.pages else ctx.new_page()

        if args.login:
            page.goto(SITE + "/login")
            print("Войдите в аккаунт Oomipood в окне Edge. Жду до 5 минут…")
            page.wait_for_function(
                "() => !document.querySelector('a.account-button')?.innerText.includes('Logi sisse')",
                timeout=300_000, polling=1000)
            print("Вход выполнен.")

        have, total = cart(page)
        print("Корзина" + ("" if logged_in(page) else " (без входа в аккаунт: она не та, что в обычном браузере)") + ":")
        print_cart(have, total)
        if args.show or args.login:
            ctx.close()
            return

        items, unwanted = read_list(args.list)
        for code in unwanted:
            if code in have:
                remove(page, code)
                print(f"- {code}")

        wanted = set()
        expected = {}
        for qty, url in items:
            page.goto(url, wait_until="domcontentloaded")
            code = product_code(page)
            wanted.add(code)
            expected[code] = qty
            missing = qty - have.get(code, (0,))[0]
            if missing > 0:
                add(page, missing)
                print(f"+ {missing} × {code}")

        # товары каталога TME появляются в корзине не сразу после ответа на добавление
        for _ in range(10):
            have, total = cart(page)
            if all(have.get(c, (0,))[0] >= q for c, q in expected.items()):
                break
            page.wait_for_timeout(3000)
        else:
            print("Внимание: корзина так и не показала все добавленные товары, проверьте её через --show")
        print("Корзина после синхронизации:")
        print_cart(have, total)
        extra = [c for c in have if c not in wanted]
        if extra:
            print("Нет в списке, оставлено как есть: " + ", ".join(extra))
        print(f"Заказ не оформлен. Корзина: {CART}")
        ctx.close()


if __name__ == "__main__":
    main()
