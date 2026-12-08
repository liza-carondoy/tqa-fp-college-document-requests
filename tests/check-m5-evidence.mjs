import {fileURLToPath} from 'node:url';
import {readFileSync,readdirSync,statSync} from 'node:fs';
import {join} from 'node:path';
const env=JSON.parse(readFileSync(new URL('./postman/DocuTrack.local.json',import.meta.url)));
const secrets=[env.values.find(x=>x.key==='studentPassword').value,...readFileSync(new URL('./robot/secrets.robot',import.meta.url),'utf8').split(/\r?\n/).filter(x=>x.startsWith('${')).map(x=>x.trim().split(/\s+/).at(-1))].filter(Boolean);
const found=[];function walk(dir){for(const f of readdirSync(dir)){const p=join(dir,f);if(statSync(p).isDirectory())walk(p);else if(/\.(html|xml|json|txt|log|md)$/i.test(p)){const s=readFileSync(p,'utf8');if(secrets.some(v=>s.includes(v)))found.push(p);}}}walk(fileURLToPath(new URL('../evidence/m5/',import.meta.url)));
if(found.length){console.log('STOP: local credentials appear in these files (do not commit):',found);process.exitCode=1;}else console.log('No current M5 demo passwords found in text evidence. Manually inspect screenshots and remove any cookies or tokens before committing.');
