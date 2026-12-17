import { readFileSync, writeFileSync } from 'node:fs';

const readme = new URL('./README.md', import.meta.url);
const contents = readFileSync(readme, 'utf8');

const now = new Date().toISOString();
const [year, month, day] = now.slice(0, 10).split('-');
const timestamp = `${day}/${month}/${year} ${now.slice(11, 19)}`;
const updated = contents.replace(/^Updated: .*/gm, `Updated: ${timestamp}`);

if (updated !== contents) {
  writeFileSync(readme, updated);
}
