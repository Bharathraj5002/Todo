import React, { useState, useEffect } from 'react';
import ReactDOM from 'react-dom/client';
import './index.css';
import App from './App';

function Main() {
  const [config, setConfig] = useState(null);

  useEffect(() => {
    fetch('/config/config.json')
      .then((res) => res.json())
      .then((data) => setConfig(data))
      .catch(() => {
        setConfig({ REACT_APP_API_URL: 'http://fallback-url:8080' });
      });
  }, []);

  if (!config) return <div>Loading config...</div>;

  return <App config={config} />;
}

const root = ReactDOM.createRoot(document.getElementById('root'));
root.render(<Main />);
