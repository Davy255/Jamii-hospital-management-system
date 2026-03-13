from pathlib import Path

from playwright.sync_api import sync_playwright


def main() -> None:
    base = Path(r"c:\Users\user\Documents\Hospital Management System\Jamii Hospital M.S\docs\images")
    edge_path = Path(r"C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe")

    jobs = [
        (base / "database-schema-3d.svg", base / "database-schema-3d.png", 1800, 1200),
        (base / "system-architecture-3d.svg", base / "system-architecture-3d.png", 1800, 1100),
    ]

    with sync_playwright() as p:
        browser = p.chromium.launch(executable_path=str(edge_path), headless=True)
        for svg_path, png_path, width, height in jobs:
            page = browser.new_page(viewport={"width": width, "height": height})
            page.set_default_timeout(0)
            page.goto(svg_path.resolve().as_uri(), wait_until="networkidle")
            page.screenshot(path=str(png_path), full_page=False, timeout=0)
            page.close()
            print(f"EXPORTED {png_path}")
        browser.close()


if __name__ == "__main__":
    main()