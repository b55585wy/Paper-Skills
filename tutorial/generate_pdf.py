"""
Generate tutorial PDF from HTML using Playwright.
Supports both the basic tutorial and the VS Code screenshot version.
Usage: python tutorial/generate_pdf.py [--vscode]
"""
import asyncio
import sys
from pathlib import Path
from playwright.async_api import async_playwright


async def main():
    use_vscode = "--vscode" in sys.argv or True  # default to vscode version
    html_name = "tutorial_with_vscode.html" if use_vscode else "tutorial.html"
    pdf_name = "Claude_Code_olcli_LaTeX_Guide.pdf" if use_vscode else "tutorial.pdf"

    html_path = Path(__file__).parent / html_name
    pdf_path = Path(__file__).parent / pdf_name

    async with async_playwright() as p:
        browser = await p.chromium.launch()
        page = await browser.new_page()

        await page.goto(f"file:///{html_path.resolve().as_posix()}")
        await page.wait_for_load_state("networkidle")
        # Wait for images to load
        await page.wait_for_timeout(2000)

        await page.pdf(
            path=str(pdf_path),
            format="A4",
            margin={"top": "18mm", "bottom": "18mm", "left": "22mm", "right": "22mm"},
            print_background=True,
            display_header_footer=False,
        )

        await browser.close()

    print(f"PDF: {pdf_path}")
    print(f"Size: {pdf_path.stat().st_size / 1024:.0f} KB")


if __name__ == "__main__":
    asyncio.run(main())
