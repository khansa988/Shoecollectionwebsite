<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>SOLE STUDIO | Shoe Collection</title>
<meta name="description" content="Explore the latest sneaker, casual and classic shoe collection at Sole Studio.">
<style>
:root{--ink:#171717;--muted:#707070;--cream:#f5f3ef;--accent:#e85d2a;--line:#e5e2dc;--white:#fff}
*{box-sizing:border-box;margin:0;padding:0}
html{scroll-behavior:smooth}
body{font-family:Arial,Helvetica,sans-serif;color:var(--ink);background:var(--white)}
a{color:inherit;text-decoration:none}
.announcement{background:var(--accent);color:white;text-align:center;padding:10px;font-size:11px;letter-spacing:1.7px;text-transform:uppercase}
header{height:78px;padding:0 7%;display:flex;align-items:center;justify-content:space-between;border-bottom:1px solid var(--line)}
.logo{font-size:25px;font-weight:900;letter-spacing:2px}.logo span{color:var(--accent)}
nav{display:flex;gap:28px;font-size:11px;letter-spacing:1.2px;text-transform:uppercase}
nav a:hover{color:var(--accent)}
.bag{font-size:12px;font-weight:bold}
.hero{display:grid;grid-template-columns:1fr 1fr;background:var(--cream);min-height:570px}
.hero-copy{padding:85px 10% 75px 14%;display:flex;flex-direction:column;justify-content:center}
.eyebrow{color:var(--accent);font-size:11px;letter-spacing:3px;text-transform:uppercase;margin-bottom:20px;font-weight:bold}
h1{font-size:clamp(42px,5.5vw,75px);line-height:1.02;letter-spacing:-3px;font-weight:900}
h1 em{font-style:normal;color:var(--accent)}
.hero-copy p{font-size:14px;line-height:1.8;color:var(--muted);max-width:390px;margin:25px 0 30px}
.button{display:inline-block;background:var(--ink);color:white;padding:15px 25px;align-self:flex-start;font-size:11px;letter-spacing:1.5px;text-transform:uppercase;font-weight:bold;border:0;cursor:pointer;transition:.2s}
.button:hover{background:var(--accent)}
.hero-image{min-height:570px;background:url('https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&w=1400&q=85') center/cover}
.hero-image{background-image:url('https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&w=1400&q=85')}
.intro{text-align:center;padding:75px 20px 45px}
.intro h2{font-size:36px;font-weight:900;letter-spacing:-1px;margin-bottom:12px}
.intro p{font-size:13px;line-height:1.7;color:var(--muted);max-width:520px;margin:auto}
.products{padding:0 7% 85px;display:grid;grid-template-columns:repeat(4,1fr);gap:20px}
.product-card{min-width:0}
.product-image{height:300px;background:#f1efeb;position:relative;overflow:hidden}
.product-image img{width:100%;height:100%;object-fit:cover;display:block;transition:transform .45s}
.product-card:hover img{transform:scale(1.06)}
.tag{position:absolute;top:13px;left:13px;background:white;padding:7px 9px;font-size:9px;letter-spacing:1px;text-transform:uppercase;z-index:1}
.product-info{padding:15px 3px}
.product-info h3{font-size:16px;font-weight:bold}
.product-info p{font-size:11px;color:var(--muted);margin-top:7px}
.price{color:var(--accent);font-size:14px;font-weight:bold;margin-top:10px}
.add{display:block;width:100%;margin-top:12px;padding:10px;border:1px solid var(--ink);background:white;font-size:10px;font-weight:bold;letter-spacing:1px;cursor:pointer}
.add:hover{background:var(--ink);color:white}
.banner{margin:0 7% 80px;background:var(--ink);color:white;display:grid;grid-template-columns:1fr 1fr;min-height:360px}
.banner-image{background:url('https://images.unsplash.com/photo-1549298916-b41d501d3772?auto=format&fit=crop&w=1200&q=85') center/cover}
.banner-image{background-image:url('https://images.unsplash.com/photo-1549298916-b41d501d3772?auto=format&fit=crop&w=1200&q=85')}
.banner-image{background-image:url('https://images.unsplash.com/photo-1549298916-b41d501d3772?auto=format&fit=crop&w=1200&q=85')}
.banner-image{background-image:url('https://images.unsplash.com/photo-1549298916-b41d501d3772?auto=format&fit=crop&w=1200&q=85')}
.banner-image{background-image:url('https://images.unsplash.com/photo-1549298916-b41d501d3772?auto=format&fit=crop&w=1200&q=85')}
.banner-image{background-image:url('https://images.unsplash.com/photo-1549298916-b41d501d3772?auto=format&fit=crop&w=1200&q=85')}
.banner-image{background-image:url('https://images.unsplash.com/photo-1549298916-b41d501d3772?auto=format&fit=crop&w=1200&q=85')}
.banner-copy{padding:55px 12%;display:flex;flex-direction:column;justify-content:center}
.banner-copy h2{font-size:38px;line-height:1.1;font-weight:900;letter-spacing:-1px}
.banner-copy p{font-size:13px;line-height:1.8;color:#c5c5c5;margin:18px 0 25px}
.banner-copy .button{background:var(--accent)}
.perks{display:grid;grid-template-columns:repeat(3,1fr);gap:20px;text-align:center;padding:45px 7%;border-top:1px solid var(--line);border-bottom:1px solid var(--line)}
.perk-icon{font-size:26px;color:var(--accent);margin-bottom:12px}
.perks h3{font-size:15px;margin-bottom:8px}
.perks p{font-size:11px;line-height:1.7;color:var(--muted)}
.newsletter{text-align:center;background:var(--cream);padding:60px 20px}
.newsletter h2{font-size:32px;font-weight:900}
.newsletter p{font-size:12px;color:var(--muted);margin:13px 0 22px}
.newsletter form{display:flex;max-width:420px;margin:auto}
.newsletter input{flex:1;min-width:0;border:1px solid #d8d4cc;background:white;padding:13px;font-size:12px}
.newsletter button{background:var(--accent);color:white;border:0;padding:0 18px;font-size:10px;font-weight:bold;letter-spacing:1px;cursor:pointer}
footer{background:var(--ink);color:white;padding:30px 7%;display:flex;justify-content:space-between;align-items:center;gap:18px;font-size:10px;letter-spacing:1px}
footer .logo{font-size:20px}
@media(max-width:900px){nav{gap:13px}.products{grid-template-columns:repeat(2,1fr)}.product-image{height:330px}.hero-copy{padding-left:8%}}
@media(max-width:640px){header{height:auto;padding:18px 5%;flex-wrap:wrap;gap:15px}.logo{font-size:22px}nav{order:3;width:100%;justify-content:space-between;gap:6px;font-size:9px}.hero{grid-template-columns:1fr}.hero-copy{padding:60px 8%}.hero-image{min-height:380px}.intro{padding-top:55px}.intro h2{font-size:29px}.products{padding:0 5% 55px;gap:13px}.product-image{height:225px}.product-info h3{font-size:14px}.banner{margin:0 5% 55px;grid-template-columns:1fr}.banner-image{min-height:260px}.banner-copy{padding:40px 8%}.banner-copy h2{font-size:32px}.perks{grid-template-columns:1fr;padding:40px 8%}footer{flex-direction:column;text-align:center}}
</style>
</head>
<body>
<div class="announcement">Step into style — free shipping on orders over $100</div>
<header>
<a class="logo" href="#home">SOLE<span>.</span>STUDIO</a>
<nav aria-label="Main navigation"><a href="#collection">Shop</a><a href="#about">Our Story</a><a href="#benefits">Why Us</a><a href="#contact">Contact</a></nav>
<div class="bag">🛍 BAG (<span id="bagCount">0</span>)</div>
</header>
<main>
<section class="hero" id="home">
<div class="hero-copy"><div class="eyebrow">Fresh kicks. Fresh energy.</div><h1>Find your<br><em>next step.</em></h1><p>From everyday essentials to bold statement sneakers, discover footwear designed to move with your lifestyle.</p><a class="button" href="#collection">Shop the collection</a></div>
<div class="hero-image" role="img" aria-label="Bold red sneaker featured in the shoe collection"></div>
</section>
<section class="intro" id="collection"><div class="eyebrow">Picked for your style</div><h2>Trending Shoe Collection</h2><p>Meet the pairs that bring comfort, confidence, and standout style to every step.</p></section>
<section class="products" aria-label="Featured shoes">
<article class="product-card"><div class="product-image"><span class="tag">Bestseller</span><img src="https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&w=700&q=80" alt="Red sporty sneaker"></div><div class="product-info"><h3>Urban Runner</h3><p>Lightweight everyday sneaker</p><div class="price">$89.00</div><button class="add" data-product="Urban Runner">ADD TO BAG</button></div></article>
<article class="product-card"><div class="product-image"><span class="tag">New Arrival</span><img src="https://images.unsplash.com/photo-1549298916-b41d501d3772?auto=format&fit=crop&w=700&q=80" alt="Classic white sneaker" onerror="this.src='https://images.unsplash.com/photo-1549298916-b41d501d3772?auto=format&fit=crop&w=700&q=80'"></div><div class="product-info"><h3>Cloud Classic</h3><p>Clean look, all-day comfort</p><div class="price">$75.00</div><button class="add" data-product="Cloud Classic">ADD TO BAG</button></div></article>
<article class="product-card"><div class="product-image"><img src="https://images.unsplash.com/photo-1549298916-b41d501d3772?auto=format&fit=crop&w=700&q=80" alt="Neutral casual shoe"></div><div class="product-info"><h3>Street Flex</h3><p>Casual comfort with an edge</p><div class="price">$95.00</div><button class="add" data-product="Street Flex">ADD TO BAG</button></div></article>
<article class="product-card"><div class="product-image"><span class="tag">Limited</span><img src="https://images.unsplash.com/photo-1600185365483-26d7a4cc7519?auto=format&fit=crop&w=700&q=80" alt="Modern athletic sneaker"></div><div class="product-info"><h3>Motion Pro</h3><p>Performance-inspired design</p><div class="price">$110.00</div><button class="add" data-product="Motion Pro">ADD TO BAG</button></div></article>
</section>
<section class="banner" id="about"><div class="banner-image" role="img" aria-label="Stylish footwear detail"></div><div class="banner-copy"><div class="eyebrow">Made for your journey</div><h2>Every step.<br>Own your style.</h2><p>SOLE STUDIO brings together modern design and everyday comfort. Whether you're hitting the streets or keeping it classic, your perfect pair is waiting.</p><a class="button" href="#collection">Find your pair</a></div></section>
<section class="perks" id="benefits"><div><div class="perk-icon">↗</div><h3>Style that stands out</h3><p>Fresh designs that make every outfit feel complete.</p></div><div><div class="perk-icon">◉</div><h3>Comfort all day</h3><p>Made for your daily hustle and every adventure.</p></div><div><div class="perk-icon">◇</div><h3>Easy shopping</h3><p>A smooth, simple way to find your next favorite pair.</p></div></section>
<section class="newsletter" id="contact"><div class="eyebrow">Join the Sole Club</div><h2>Stay one step ahead.</h2><p>Get updates on new drops, exclusive offers, and style inspiration.</p><form id="newsletterForm"><input type="email" id="email" placeholder="Enter your email address" required aria-label="Email address"><button type="submit">SIGN ME UP</button></form></section>
</main>
<footer><a class="logo" href="#home">SOLE<span>.</span>STUDIO</a><div>© <span id="year"></span> SOLE STUDIO. ALL RIGHTS RESERVED.</div><div>INSTAGRAM &nbsp; | &nbsp; PINTEREST</div></footer>
<script>
let bagCount=0;
document.getElementById('year').textContent=new Date().getFullYear();
document.querySelectorAll('.add').forEach(button=>button.addEventListener('click',()=>{
  bagCount++;
  document.getElementById('bagCount').textContent=bagCount;
  button.textContent='ADDED ✓';
  setTimeout(()=>button.textContent='ADD TO BAG',1100);
}));
document.getElementById('newsletterForm').addEventListener('submit',function(event){
  event.preventDefault();
  alert('Thanks for joining Sole Club! (Demo form — connect an email service to collect subscribers.)');
  this.reset();
});
</script>
</body>
</html>