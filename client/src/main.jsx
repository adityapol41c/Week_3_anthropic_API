import React from 'react' 
import { createRoot } from 'react-dom/client' 
import { BrowserRouter, Routes, Route } from 'react-router-dom' 
import Home from './pages/Home' 
import Generate from './pages/Generate' 
import Hooks from './pages/Hooks' 
import Analyze from './pages/Analyze' 
import './index.css' 
createRoot(document.getElementById('root')).render( 
  <React.StrictMode> 
    <BrowserRouter> 
    <Routes> 
      <Route path="/" element={<Home />} /> 
      <Route path="/generate" element={<Generate />} /> 
      <Route path="/hooks" element={<Hooks />} /> 
      <Route path="/analyze" element={<Analyze />} /> 
      </Routes> 
    </BrowserRouter> 
  </React.StrictMode> 
)