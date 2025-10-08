import React from 'react' 
import { Link } from 'react-router-dom' 
export default function Home(){ 
    return ( 
        <div style={{maxWidth:900, margin:'40px auto', fontFamily:'Inter,Arial'}}> 
            <h1>Anthropic Prompt Demo (Client)</h1> 
            <p>Choose an action:</p> 
            <div style={{display:'grid', gridTemplateColumns:'repeat(auto-fit,minmax(240px,1fr))', gap:12}}> 
                <div style={cardStyle}> 
                    <h3>Generate Post</h3> 
                    <p>Write a LinkedIn post from topic + length</p> 
                    <Link to="/generate" style={btn}>Open</Link> 
                </div> 
                <div style={cardStyle}> 
                    <h3>Create Hooks</h3> 
                    <p>Get multiple scroll-stopping hooks</p> 
                    <Link to="/hooks" style={btn}>Open</Link> 
                </div>
                <div style={cardStyle}> 
                    <h3>Analyze Post</h3> 
                    <p>Paste post and get structured analysis</p> 
                    <Link to="/analyze" style={btn}>Open</Link> 
                </div> 
            </div> 
            <hr /> 
            <Settings /> 
        </div> 
    ) 
}

const cardStyle = { background:'#f6f7fb', padding:16, borderRadius:8 } 
const btn = { display:'inline-block', marginTop:8, padding:'8px 12px', background:'#4f46e5', color:'white', textDecoration:'none', borderRadius:6 }

function Settings(){ 
    const [key,setKey] = React.useState(localStorage.getItem('x-api-key')||'') 
    return ( 
        <div style={{marginTop:18}}> 
            <h4>Settings</h4> 
            <p>Enter x-api-key for API calls (stored in localStorage)</p> 
            <input value={key} onChange={e=>setKey(e.target.value)} style={{padding:8, width:320}} /> 
            <button onClick={()=>{ localStorage.setItem('x-api-key', key); alert('Saved') }} style={{marginLeft:8}}>Save</button> 
        </div> 
    ) 
}