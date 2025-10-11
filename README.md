<div align="center">
	<img src="https://jekyllup.com/assets/images/themes/massively/massively-theme-preview-640px.jpg">
	<br>
	<br>
	<a href="https://iwiedenm.github.io/jekyll-theme-massively">Massively Live Preview!</a>
</div>

# Massively
> # Stellerwave Studio Website

Professional drone videography and aerial cinematography website built with Jekyll and the Massively theme.

## 🚁 About

Stellerwave Studio specializes in capturing stunning aerial perspectives that transform ordinary moments into extraordinary visual experiences. This website showcases our professional drone videography services for real estate, weddings, events, and commercial productions.

## 🛠️ Local Development

### Prerequisites

- Ruby (3.x)
- Bundler gem
- Git

### Quick Start (Using Build Script - Recommended)

1. **Clone the repository**
   ```bash
   git clone <your-repo-url>
   cd stellerwave-site
   ```

2. **First time setup**
   ```bash
   ./buildsite.sh setup
   ```

3. **Start development server**
   ```bash
   ./buildsite.sh serve
   ```

4. **Open in browser**
   Navigate to: http://localhost:4000

### Manual Setup (Alternative)

1. **Clone the repository**
   ```bash
   git clone <your-repo-url>
   cd stellerwave-site
   ```

2. **Set up Ruby PATH** (if using snap-installed Ruby)
   ```bash
   export PATH="$PATH:/home/anurajen/snap/code/209/.local/share/gem/ruby/3.2.0/bin"
   ```

3. **Configure Bundle** (install gems locally)
   ```bash
   bundle config set --local path 'vendor/bundle'
   ```

4. **Install dependencies**
   ```bash
   bundle install
   ```

5. **Build the site**
   ```bash
   bundle exec jekyll build
   ```

6. **Serve locally**
   ```bash
   bundle exec jekyll serve --host 0.0.0.0 --port 4000
   ```

7. **Open in browser**
   Navigate to: http://localhost:4000

## 🛠️ Build Script

The included `buildsite.sh` script automates common Jekyll tasks and includes dependency checking:

```bash
./buildsite.sh help       # Show all available commands
./buildsite.sh setup      # First time setup (check deps + install)
./buildsite.sh serve      # Start development server (default)
./buildsite.sh build      # Build site for production  
./buildsite.sh clean      # Remove build artifacts (asks about deps)
./buildsite.sh fullclean  # Remove ALL artifacts and dependencies
```

**Features:**
- ✅ **Dependency checking** - Verifies Ruby and Bundler installation
- 🎨 **Colored output** - Easy to read status messages
- 🔧 **Auto-setup** - Configures paths and installs dependencies
- 🧹 **Smart cleanup** - Two levels: clean (asks) vs fullclean (removes all)
- 🔄 **Fresh setup testing** - fullclean allows complete reset
- 📱 **Help system** - Built-in documentation

### Usage Examples

**New developer experience:**
```bash
git clone <repo-url>
cd stellerwave-site
./buildsite.sh setup          # One-time setup
./buildsite.sh serve          # Start developing!
```

**Daily development:**
```bash
./buildsite.sh serve          # Just start the server
./buildsite.sh build          # Build for production
./buildsite.sh clean          # Clean up when needed
```

**Testing fresh setup:**
```bash
./buildsite.sh fullclean      # Remove everything
./buildsite.sh setup          # Test fresh installation
```

### One-Liner Commands (Manual)

**Complete setup and serve:**
```bash
export PATH="$PATH:/home/anurajen/snap/code/209/.local/share/gem/ruby/3.2.0/bin" && bundle config set --local path 'vendor/bundle' && bundle install && bundle exec jekyll serve --host 0.0.0.0 --port 4000
```

**Daily development (after initial setup):**
```bash
export PATH="$PATH:/home/anurajen/snap/code/209/.local/share/gem/ruby/3.2.0/bin" && bundle exec jekyll serve --host 0.0.0.0 --port 4000
```

## 📁 Project Structure

```
stellerwave-site/
├── buildsite.sh        # Build automation script
├── _config.yml         # Jekyll configuration
├── _includes/          # Reusable HTML snippets
├── _layouts/           # Page templates
├── _sass/              # Sass stylesheets  
├── assets/             # CSS, JS, images
├── images/             # Site images
├── index.html          # Home page
├── about.md            # About page
├── Gemfile             # Ruby dependencies
├── .gitignore          # Git ignore rules
└── README.md           # This file
```

## 🎨 Features

- **Responsive Design**: Mobile-first, works on all devices
- **Professional Theme**: Clean, modern layout optimized for visual portfolios
- **Fast Loading**: Optimized assets and minimal dependencies
- **SEO Friendly**: Proper meta tags and structure
- **Easy Customization**: Simple configuration and content management

## 🔧 Customization

### Site Configuration

Edit `_config.yml` to update:
- Site title and description
- Contact information
- Social media links
- Analytics settings

### Content Updates

- **Home Page**: Edit `index.html`
- **About Page**: Edit `about.md`
- **Styling**: Modify files in `_sass/` directory
- **Images**: Add to `images/` directory

### Color Scheme

The color palette can be customized in `_sass/lib/_vars.scss`

## 🚀 Deployment

### GitHub Pages

1. Push your changes to a GitHub repository
2. Enable GitHub Pages in repository settings
3. Set source to main branch
4. Your site will be available at: `https://yourusername.github.io/stellerwave-site`

### Other Hosting

The `_site/` directory contains the built website that can be deployed to any web server:
- Netlify
- Vercel
- Traditional web hosting

## 📝 Development Notes

- All build artifacts are gitignored (`_site/`, `vendor/`, `.bundle/`, etc.)
- Fresh clone requires only `bundle install` after PATH setup
- No warnings or errors in Jekyll build process
- Optimized for professional drone videography showcase

## 📞 Contact

**Stellerwave Studio**
- Email: contact@stellerwavestudio.com  
- Phone: (555) 123-4567
- Social: @stellerwavestudio

---

*Built with ❤️ using Jekyll and the Massively theme*

See a preview of the Massively Jekyll Theme here: [live preview](https://iwiedenm.github.io/jekyll-theme-massively/). 

Massively was originally designed by HTML5UP and Jekyll was integrated by [JekyllUp: Jekyll Themes](https://jekyllup.com)

## How to Use This Theme
Jekyll consumes themes in two flavors; gem-based or spread across multiple folders
in the site source. This port is of the second type. Concretely, it means that you
can simply grab the [zip][zip] or clone this repository, run `bundle install`
in the new directory and finally `bundle exec jekyll serve`.
You can now access your brand-new Jekyll site on [http://127.0.0.1:4000/][local].
Enjoy!

If you're completely new to Jekyll, check out it's [documentation][jekyll] first.
It's not too hard, we promise!

[zip]: https://github.com/iwiedenm/jekyll-theme-massively-src/archive/master.zip
[local]: http://127.0.0.1:4000/
[jekyll]: https://jekyllrb.com/

## Features

### Slapform.com Integration
[Slapform](https://slapform.com) is supported out of the box! Just add your email to ```_config.yml``` and test the form.
Every time one of your visitors submits the form, you'll get an email straight to your inbox containing the submission so you can get back to them right away. Slapform is very extendable, including AJAX submissions, webhooks, and more.

### Auto-Generating Sitemap
The sitemap is auto generated! Just simply change the sitemap variable in front matter of each page. It looks like so...
```
sitemap:
  priority: 0.7
  lastmod: 2017-11-02
  changefreq: weekly
```

## Credits
### Original README from HTML5 UP
```
Massively by HTML5 UP
html5up.net | @ajlkn
Free for personal and commercial use under the CCA 3.0 license (html5up.net/license)


This is Massively, a text-heavy, article-oriented design built around a huge background
image (with a new parallax implementation I'm testing) and scroll effects (powered by
Scrollex). A *slight* departure from all the one-pagers I've been doing lately, but one
that fulfills a few user requests and makes use of some new techniques I've been wanting
to try out. Enjoy it :)

Demo images* courtesy of Unsplash, a radtastic collection of CC0 (public domain) images
you can use for pretty much whatever.

(* = not included)

AJ
aj@lkn.io | @ajlkn


Credits:

	Demo Images:
		Unsplash (unsplash.com)

	Icons:
		Font Awesome (fortawesome.github.com/Font-Awesome)

	Other:
		jQuery (jquery.com)
		Misc. Sass functions (@HugoGiraudel)
		Skel (skel.io)
		Scrollex (github.com/ajlkn/jquery.scrollex)
```
