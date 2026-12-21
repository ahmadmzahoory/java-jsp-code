<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>GCP Developer Lab | Ahmad Zahoory</title>
<link rel="icon" type="image/webp" href="assets/ahmad-favicon.webp">
<style>
:root{--navy:#143971;--ink:#11233e;--muted:#586a80;--blue:#007fba;--red:#d00658;--orange:#ff6100;--green:#77b93f;--line:#dce5ed}
*{box-sizing:border-box}body{margin:0;background:#fff;color:var(--ink);font-family:Arial,Helvetica,sans-serif;min-height:100vh;display:flex;flex-direction:column}
a{color:inherit;text-decoration:none}a:focus-visible{outline:3px solid var(--orange);outline-offset:5px}a:hover{text-decoration:underline}
.wrap{width:min(1160px,calc(100% - 64px));margin:0 auto}
header{border-bottom:1px solid var(--line);background:#fff}
.brandbar{display:grid;grid-template-columns:1fr auto 1fr;align-items:center;min-height:112px;gap:24px;padding:12px 0}
.brand{justify-self:start;display:block}.brand-center{justify-self:center;text-align:center;min-width:0}
.brand img{width:86px;height:86px;object-fit:contain}
.brand-center strong{display:block;font-size:26px;letter-spacing:-.8px;color:var(--navy)}.brand-center small{display:block;color:var(--muted);margin-top:6px;font-size:14px}
nav{justify-self:end;display:flex;align-items:center;gap:28px;color:var(--navy);font-weight:700;font-size:14px}
.colorline{height:4px;background:linear-gradient(90deg,var(--blue) 0 25%,var(--red) 25% 50%,var(--orange) 50% 75%,var(--green) 75%)}
main{flex:1;background:radial-gradient(ellipse at 72% 10%,#e5f4fc 0,transparent 52%),linear-gradient(130deg,#fff 0%,#f4f8fc 100%);padding:54px 0 60px}
.hero{max-width:970px}.intro{text-align:center;max-width:850px;margin:0 auto 30px}
.eyebrow{color:var(--blue);font-size:13px;font-weight:800;letter-spacing:1.5px;text-transform:uppercase;margin:0 0 15px}
h1{font-size:clamp(36px,5vw,58px);line-height:1.07;letter-spacing:-2px;margin:0 0 15px}
h1 span{color:var(--navy)}.description{font-size:18px;line-height:1.65;color:var(--muted);max-width:760px;margin:0 auto 20px}
.stack{display:flex;gap:10px;flex-wrap:wrap;justify-content:center}.stack span{color:var(--navy);font-size:13px;padding:9px 12px;border:1px solid #ccdce9;border-radius:6px;background:#fff;font-weight:700}
.ip-card{max-width:650px;margin:0 auto;color:#fff;background:linear-gradient(145deg,#102b53,#19477d);border-radius:20px;box-shadow:0 22px 42px #16395825;overflow:hidden;border:1px solid #214b7e}
.card-inner{padding:34px 34px 30px}.card-heading{display:flex;align-items:center;gap:12px;color:#d6e5fa;font-size:14px;font-weight:700}
.server-icon{display:inline-flex;width:38px;height:38px;flex-direction:column;gap:4px;justify-content:center;align-items:center;border:1px solid #7397c7;border-radius:8px}
.server-icon i{width:22px;height:5px;border-radius:2px;background:#a8d5ff;display:block;position:relative}.server-icon i::after{content:"";position:absolute;right:3px;top:1px;width:3px;height:3px;border-radius:50%;background:#163971}
.ip-label{font-size:15px;color:#d4e3f3;margin:26px 0 10px}.ip-value{font:700 clamp(28px,4.3vw,49px)/1.2 "Courier New",monospace;display:block;color:#fff;letter-spacing:-1.8px;overflow-wrap:anywhere;margin:0 0 26px;min-height:58px}
.ip-value:empty::after{content:"Private IP not configured";color:#a8c3e6;font-family:Arial,Helvetica,sans-serif;font-size:clamp(18px,3vw,25px);letter-spacing:0}
.card-line{height:1px;background:#5076a3;margin:20px 0}
.detail{display:flex;justify-content:space-between;gap:14px;font-size:13px;color:#cee0f4}.detail strong{color:#fff}
.card-bottom{background:#0e274a;padding:15px 34px;color:#d0dff2;font-size:13px;line-height:1.5}

.technologies{margin:46px auto 0}
.technologies h2{text-align:center;font-size:26px;color:var(--navy);letter-spacing:-.5px;margin:0 0 20px}
.tech-grid{display:grid;grid-template-columns:repeat(3,minmax(0,1fr));gap:18px}
.tech-card{background:#fff;border:1px solid var(--line);border-top:4px solid var(--accent);border-radius:12px;padding:23px 21px;box-shadow:0 5px 15px #15396708}
.tech-card h3{font-size:18px;line-height:1.25;margin:0 0 12px;color:var(--ink)}
.tech-card p{font-size:14px;line-height:1.65;color:var(--muted);margin:0}
.tech-card p+p{margin-top:13px;padding-top:13px;border-top:1px solid var(--line)}
.tech-card strong{color:var(--navy)}
.compute{--accent:var(--blue)}.tomcat{--accent:var(--orange)}.java{--accent:var(--green)}
.labs-banner{background:#edf4fb;border-top:1px solid #dce5ed;border-bottom:1px solid #dce5ed}
.labs-inner{display:flex;align-items:center;justify-content:space-between;gap:26px;padding:26px 0}
.labs-brand{display:flex;align-items:center;gap:22px}
.labs-brand img{width:92px;height:92px;object-fit:contain}
.labs-brand h2{font-size:23px;margin:0 0 7px;color:var(--navy);letter-spacing:-.4px}
.labs-brand p{font-size:14px;line-height:1.5;color:var(--muted);margin:0}
.labs-button{display:inline-block;flex-shrink:0;background:var(--navy);color:#fff;font-size:14px;font-weight:700;border-radius:8px;padding:13px 20px;text-align:center}
.labs-button:hover{background:#0e274a;text-decoration:none}
footer{background:#fff}
.footer-grid{display:grid;grid-template-columns:1.1fr 1.2fr .9fr;gap:30px;align-items:center;padding:28px 0}
.footer-brand{display:flex;align-items:center;gap:14px}
.footer-brand img{width:86px;height:86px;object-fit:contain}
.footer-brand strong,.footer-contact strong,.footer-social strong{display:block;font-size:15px;color:var(--navy)}
.footer-brand small{display:block;margin-top:6px;font-size:13px;color:var(--muted);line-height:1.4}
.footer-contact,.footer-social{min-width:0}
.footer-contact a,.footer-social a{display:block;color:var(--navy);font-size:14px;line-height:1.5;margin-top:8px;text-decoration:underline;text-underline-offset:3px;overflow-wrap:anywhere}
.footer-base{border-top:1px solid var(--line);padding:15px 0;text-align:center;color:var(--muted);font-size:12px}
@media(max-width:800px){.wrap{width:calc(100% - 40px)}main{padding:40px 0}.brandbar{min-height:92px;gap:12px}.brand img{width:64px;height:64px}.brand-center strong{font-size:21px}.brand-center small{font-size:12px}nav{gap:14px;flex-wrap:wrap;justify-content:flex-end;font-size:12px}.footer-grid{grid-template-columns:1fr 1fr}.footer-brand{grid-column:1/-1}.ip-value{min-height:auto}.tech-grid{grid-template-columns:1fr}.tech-card{padding:20px}}
@media(max-width:540px){.brandbar{grid-template-columns:1fr;gap:9px;padding:12px 0}.brand,.brand-center,nav{justify-self:center}.brand img{width:58px;height:58px}nav{justify-content:center;margin-top:7px}.footer-grid{grid-template-columns:1fr;gap:20px}.footer-brand{grid-column:auto}.labs-inner{flex-direction:column;align-items:flex-start;gap:16px}.labs-brand{gap:14px}.labs-brand img{width:68px;height:68px}.labs-brand h2{font-size:19px}.labs-button{width:100%}h1{letter-spacing:-1.3px}.card-inner{padding:24px}.card-bottom{padding:13px 24px}.detail{font-size:12px}.technologies{margin-top:34px}}
</style>
</head>
<body>
<header>
<div class="wrap brandbar">
<a class="brand" href="https://ahmadzahoory.com/" target="_blank" rel="noopener noreferrer">
<img src="assets/ahmad-logo.webp" alt="Ahmad logo">
</a>
<a class="brand-center" href="https://ahmadzahoory.com/" target="_blank" rel="noopener noreferrer"><strong>AHMADZAHOORY.COM</strong><small>Cloud and IT Consultancy and Training</small></a>
<nav aria-label="Main navigation">
<a href="https://ahmadzahoory.com/" target="_blank" rel="noopener noreferrer">Website</a>
<a href="https://alarlabs.com/" target="_blank" rel="noopener noreferrer">Explore labs</a>
</nav>
</div><div class="colorline"></div>
</header>
<main><div class="wrap hero">
<section class="intro">
<p class="eyebrow">Google Cloud Platform</p>
<h1>GCP Developer <span>Lab</span></h1>
<p class="description">Develop and deploy a Java web application on Compute Engine using Apache Tomcat.</p>
<div class="stack" aria-label="Lab configuration"><span>Java 21</span><span>Apache Tomcat</span><span>HTTP / Port 80</span></div>
</section>
<section class="ip-card" aria-labelledby="ip-title">
<div class="card-inner">
<div class="card-heading"><span class="server-icon" aria-hidden="true"><i></i><i></i><i></i></span><span>Compute Engine instance</span></div>
<p class="ip-label" id="ip-title">Application server private IP address</p>
<code class="ip-value">
<%--
    =================================================================
    TO DO - TASK: DISPLAY THE APPLICATION SERVER PRIVATE IP ADDRESS
    =================================================================
--%>
</code>
<div class="card-line"></div>
<div class="detail"><span>Application runtime</span><strong>Java / JSP</strong></div>
</div>
<div class="card-bottom">The IP address identifies the network interface serving this request.</div>
</section>
<section class="technologies" aria-labelledby="tech-title">
<h2 id="tech-title">Technologies used in this lab</h2>
<div class="tech-grid">
<article class="tech-card compute">
<h3>Google Compute Engine</h3>
<p>Compute Engine is Google Cloud's infrastructure service for creating and running virtual machines. It lets you select an operating system, CPU, memory, storage and networking for your workloads.</p>
<p><strong>In this lab:</strong> The virtual machine hosts the Java web application and provides its internal and external IP addresses.</p>
</article>
<article class="tech-card tomcat">
<h3>Apache Tomcat</h3>
<p>Apache Tomcat is an open-source Java web application server that supports Jakarta Servlets and JavaServer Pages (JSP). It receives HTTP requests and executes server-side Java code.</p>
<p><strong>In this lab:</strong> Tomcat listens on HTTP port 80, processes the JSP page and returns the generated HTML to the browser.</p>
</article>
<article class="tech-card java">
<h3>Java</h3>
<p>Java is a general-purpose programming language used to build web applications, enterprise software and other cross-platform applications. Java code runs on the Java Virtual Machine (JVM).</p>
<p><strong>In this lab:</strong> Java 21 runs the JSP application, which retrieves the server's local IP address and displays it on the web page.</p>
</article>
</div>
</section>
</div></main>
<section class="labs-banner" aria-labelledby="labs-title">
<div class="wrap labs-inner">
<div class="labs-brand"><a href="https://alarlabs.com/" target="_blank" rel="noopener noreferrer"><img src="assets/alar-labs-logo.webp" alt="ALAR Labs logo"></a><div><h2 id="labs-title">Explore more labs at ALAR Labs</h2><p>Hands-on cloud learning and practical IT labs.</p></div></div>
<a class="labs-button" href="https://alarlabs.com/" target="_blank" rel="noopener noreferrer">Visit ALARLABS.COM ↗</a>
</div>
</section>
<footer>
<div class="wrap footer-grid">
<a class="footer-brand" href="https://ahmadzahoory.com/" target="_blank" rel="noopener noreferrer"><img src="assets/ahmad-logo.webp" alt="Ahmad logo"><div><strong>AHMADZAHOORY.COM</strong><small>Cloud and IT Consultancy and Training</small></div></a>
<div class="footer-contact"><strong>Contact Ahmad</strong><a href="mailto:ahmad@ahmadzahoory.com">ahmad@ahmadzahoory.com</a><a href="https://ahmadzahoory.com/" target="_blank" rel="noopener noreferrer">ahmadzahoory.com ↗</a></div>
<div class="footer-social"><strong>Connect with Ahmad</strong><a href="https://www.linkedin.com/in/ahmadzahoory/" target="_blank" rel="noopener noreferrer">Connect on LinkedIn ↗</a></div>
</div>
<div class="footer-base">Ahmad Zahoory &amp; ALAR Labs</div>
</footer>
</body>
</html>
