document.getElementById('theme').onclick=()=>{
  const r=document.documentElement;
  const dark=(r.dataset.theme||(matchMedia('(prefers-color-scheme:light)').matches?'light':'dark'))==='dark';
  r.dataset.theme=dark?'light':'dark';
  try{localStorage.setItem('theme',r.dataset.theme)}catch(e){}
};
// reproduce el video solo cuando está visible
const io=new IntersectionObserver(es=>es.forEach(e=>{if(!e.isIntersecting)e.target.pause()}),{threshold:.2});
document.querySelectorAll('video').forEach(v=>io.observe(v));
