import {createServer} from 'node:http';
import {readFileSync} from 'node:fs';
const home=readFileSync(new URL('./src/home.html',import.meta.url),'utf8');
const css=readFileSync(new URL('./src/style.css',import.meta.url),'utf8');
createServer((req,res)=>{if(req.url!=='/'){res.writeHead(404);return res.end();}res.writeHead(200,{'Content-Type':'text/html; charset=utf-8'});res.end(`<!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>DocuTrack</title><style>${css}</style></head><body>${home}</body></html>`);}).listen(5173,'127.0.0.1',()=>console.log('DocuTrack preview: http://127.0.0.1:5173'));
