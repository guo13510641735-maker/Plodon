import { mkdir } from "node:fs/promises";
import path from "node:path";
import { fileURLToPath, pathToFileURL } from "node:url";
import puppeteer from "puppeteer-core";

const root = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..");
const htmlPath = path.join(root, "index.html");
const outDir = path.resolve(root, "../../output/第一口辅食指南");
const sliceDir = path.join(outDir, "slices");

const browser = await puppeteer.launch({
  executablePath: "/opt/google/chrome/chrome",
  headless: true,
  args: [
    "--no-sandbox",
    "--disable-gpu",
    "--disable-dev-shm-usage",
    "--font-render-hinting=none",
    "--hide-scrollbars",
  ],
});

const page = await browser.newPage();
await page.setViewport({ width: 1080, height: 1600, deviceScaleFactor: 2 });
await page.goto(pathToFileURL(htmlPath).href, { waitUntil: "networkidle0" });
await page.evaluate(async () => {
  await document.fonts.ready;
  const imgs = [...document.images];
  await Promise.all(
    imgs.map((img) =>
      img.complete
        ? Promise.resolve()
        : new Promise((resolve) => {
            img.onload = resolve;
            img.onerror = resolve;
          })
    )
  );
});
await new Promise((r) => setTimeout(r, 400));

await mkdir(sliceDir, { recursive: true });
await page.screenshot({
  path: path.join(outDir, "full-long.png"),
  fullPage: true,
  type: "png",
});

const slices = await page.$$(".slice");
for (let i = 0; i < slices.length; i++) {
  const name = String(i + 1).padStart(2, "0");
  await slices[i].screenshot({
    path: path.join(sliceDir, `${name}.png`),
    type: "png",
  });
}

await browser.close();
console.log(`Rendered ${slices.length} slices + full-long.png -> ${outDir}`);
