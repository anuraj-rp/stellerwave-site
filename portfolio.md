---
layout: page
title: Portfolio - Stellerwave Studio
description: Explore our aerial cinematography portfolio showcasing stunning drone videography and photography work for various clients and projects.
permalink: /portfolio/
sitemap:
    priority: 0.8
    lastmod: 2025-10-12
    changefreq: weekly
---

<style>
/* Portfolio Gallery Styles */
.portfolio-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
    gap: 2rem;
    margin-bottom: 3rem;
}

.portfolio-item {
    position: relative;
    overflow: hidden;
    border-radius: 8px;
    box-shadow: 0 4px 15px rgba(0,0,0,0.1);
    transition: transform 0.3s ease, box-shadow 0.3s ease;
}

.portfolio-item:hover {
    transform: translateY(-5px);
    box-shadow: 0 8px 25px rgba(0,0,0,0.2);
}

.portfolio-item img {
    width: 100%;
    height: 250px;
    object-fit: cover;
    display: block;
}

.portfolio-overlay {
    position: absolute;
    top: 0;
    left: 0;
    right: 0;
    bottom: 0;
    background: linear-gradient(135deg, rgba(0,0,0,0.8), rgba(0,0,0,0.4));
    opacity: 0;
    transition: opacity 0.3s ease;
    display: flex;
    align-items: center;
    justify-content: center;
    flex-direction: column;
    color: white;
    text-align: center;
    padding: 1rem;
}

.portfolio-item:hover .portfolio-overlay {
    opacity: 1;
}

.portfolio-title {
    font-size: 1.2rem;
    font-weight: bold;
    margin-bottom: 0.5rem;
}

.portfolio-description {
    font-size: 0.9rem;
    line-height: 1.4;
}

/* Instagram Carousel Styles */
.instagram-carousel {
    margin-top: 3rem;
    padding: 2rem 0;
    background: #f8f9fa;
    border-radius: 8px;
}

.carousel-container {
    display: flex;
    overflow-x: auto;
    scroll-behavior: smooth;
    gap: 1rem;
    padding: 1rem;
    scrollbar-width: none;
    -ms-overflow-style: none;
}

.carousel-container::-webkit-scrollbar {
    display: none;
}

.carousel-item {
    flex: 0 0 280px;
    position: relative;
    border-radius: 8px;
    overflow: hidden;
    box-shadow: 0 4px 15px rgba(0,0,0,0.1);
}

.carousel-item img {
    width: 100%;
    height: 280px;
    object-fit: cover;
    display: block;
}

.carousel-overlay {
    position: absolute;
    bottom: 0;
    left: 0;
    right: 0;
    background: linear-gradient(transparent, rgba(0,0,0,0.8));
    color: white;
    padding: 1rem;
    transform: translateY(100%);
    transition: transform 0.3s ease;
}

.carousel-item:hover .carousel-overlay {
    transform: translateY(0);
}

/* Instagram button responsive text */
.instagram-button .mobile-text {
    display: none;
}

.instagram-button .desktop-text {
    display: inline;
}

@media (max-width: 768px) {
    .portfolio-grid {
        grid-template-columns: 1fr;
        gap: 1rem;
    }
    
    .carousel-item {
        flex: 0 0 250px;
    }
    
    /* Show mobile text, hide desktop text */
    .instagram-button .mobile-text {
        display: inline;
    }
    
    .instagram-button .desktop-text {
        display: none;
    }
    
    /* Ensure button doesn't overflow */
    .instagram-button {
        max-width: 100%;
        box-sizing: border-box;
        white-space: nowrap;
        overflow: hidden;
        text-overflow: ellipsis;
    }
}
</style>

## Our Portfolio

Discover the artistry and precision behind Stellerwave Studio's aerial cinematography. Each project represents our commitment to capturing breathtaking perspectives that elevate storytelling to new heights.

### Featured Projects

<div class="portfolio-grid">
    <div class="portfolio-item">
        <img src="https://picsum.photos/400/250?random=1" alt="Luxury Real Estate Showcase" />
        <div class="portfolio-overlay">
            <div class="portfolio-title">Luxury Real Estate Showcase</div>
            <div class="portfolio-description">Stunning aerial tour of a waterfront mansion, highlighting architectural details and landscape features from unique perspectives.</div>
        </div>
    </div>
    
    <div class="portfolio-item">
        <img src="https://picsum.photos/400/250?random=2" alt="Wedding Ceremony Aerial Coverage" />
        <div class="portfolio-overlay">
            <div class="portfolio-title">Wedding Ceremony Aerial Coverage</div>
            <div class="portfolio-description">Cinematic drone footage capturing the magical moments of an outdoor wedding celebration with sweeping landscape views.</div>
        </div>
    </div>
    
    <div class="portfolio-item">
        <img src="https://picsum.photos/400/250?random=3" alt="Commercial Construction Progress" />
        <div class="portfolio-overlay">
            <div class="portfolio-title">Commercial Construction Progress</div>
            <div class="portfolio-description">Time-lapse aerial documentation of a major development project, showcasing construction phases and site progress.</div>
        </div>
    </div>
    
    <div class="portfolio-item">
        <img src="https://picsum.photos/400/250?random=4" alt="Coastal Landscape Cinematography" />
        <div class="portfolio-overlay">
            <div class="portfolio-title">Coastal Landscape Cinematography</div>
            <div class="portfolio-description">Breathtaking coastal footage featuring dramatic cliffs, pristine beaches, and crystal-clear waters from aerial perspectives.</div>
        </div>
    </div>
</div>

### Latest Work from Instagram

<div class="instagram-carousel">
    <h3 style="text-align: center; margin-bottom: 2rem; color: #333;">Follow Our Latest Adventures</h3>
    
    <div class="carousel-container">
        <div class="carousel-item">
            <img src="https://picsum.photos/280/280?random=5" alt="Recent aerial shot" />
            <div class="carousel-overlay">
                <p>Golden hour magic over the countryside ✨</p>
            </div>
        </div>
        
        <div class="carousel-item">
            <img src="https://picsum.photos/280/280?random=6" alt="Recent aerial shot" />
            <div class="carousel-overlay">
                <p>Urban skyline from 400ft above 🏙️</p>
            </div>
        </div>
        
        <div class="carousel-item">
            <img src="https://picsum.photos/280/280?random=7" alt="Recent aerial shot" />
            <div class="carousel-overlay">
                <p>Sunset wedding ceremony aerial view 💕</p>
            </div>
        </div>
        
        <div class="carousel-item">
            <img src="https://picsum.photos/280/280?random=8" alt="Recent aerial shot" />
            <div class="carousel-overlay">
                <p>Corporate headquarters aerial tour 🏢</p>
            </div>
        </div>
        
        <div class="carousel-item">
            <img src="https://picsum.photos/280/280?random=9" alt="Recent aerial shot" />
            <div class="carousel-overlay">
                <p>Coastal property showcase 🌊</p>
            </div>
        </div>
        
        <div class="carousel-item">
            <img src="https://picsum.photos/280/280?random=10" alt="Recent aerial shot" />
            <div class="carousel-overlay">
                <p>Behind the scenes: drone setup 🚁</p>
            </div>
        </div>
    </div>
    
    <p style="text-align: center; margin-top: 2rem;">
        <a href="https://instagram.com/{{site.instagram}}" class="button instagram-button" target="_blank">
            <span class="desktop-text">Follow @stellerwave on Instagram</span>
            <span class="mobile-text">Follow on Instagram</span>
        </a>
    </p>
</div>

---

**Ready to create something amazing together?** Contact us to discuss your next aerial videography project and let's bring your vision to life from above.
