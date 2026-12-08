import React from 'react';
import {createRoot} from 'react-dom/client';
import home from './home.html?raw';
import './style.css';
function App(){return <div dangerouslySetInnerHTML={{__html:home}}/>;}
createRoot(document.getElementById('root')).render(<App/>);
