#!/bin/bash

# Stellerwave Studio Build Script
# Automates Jekyll build, serve, and cleanup operations

set -e  # Exit on any error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Configuration
RUBY_PATH="/home/anurajen/snap/code/209/.local/share/gem/ruby/3.2.0/bin"
SERVE_HOST="0.0.0.0"
SERVE_PORT="4000"

# Function to print colored output
print_color() {
    local color=$1
    local message=$2
    echo -e "${color}${message}${NC}"
}

# Function to print help
print_help() {
    echo ""
    print_color $BLUE "🚁 Stellerwave Studio Build Script"
    echo ""
    echo "Usage: ./buildsite.sh [command]"
    echo ""
    echo "Commands:"
    echo "  setup      - Install dependencies and configure bundle"
    echo "  build      - Build the Jekyll site"
    echo "  serve      - Build and serve the site locally (default)"
    echo "  clean      - Remove build artifacts (asks about dependencies)"
    echo "  fullclean  - Remove ALL build artifacts and dependencies"
    echo "  help       - Show this help message"
    echo ""
    echo "Examples:"
    echo "  ./buildsite.sh setup      # First time setup"
    echo "  ./buildsite.sh serve      # Start development server"
    echo "  ./buildsite.sh build      # Build site for production"
    echo "  ./buildsite.sh clean      # Clean build artifacts"
    echo "  ./buildsite.sh fullclean  # Complete cleanup for fresh setup"
    echo ""
    echo ""
    echo "Development server will be available at: http://localhost:${SERVE_PORT}"
    echo ""
    echo "Clean vs Fullclean:"
    echo "  clean     - Removes _site/, .sass-cache/, asks about dependencies"
    echo "  fullclean - Removes everything (ideal for testing fresh setup)"
    echo ""
}

# Function to check if command exists
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# Function to check dependencies
check_dependencies() {
    print_color $BLUE "🔍 Checking dependencies..."
    
    local missing_deps=false
    
    # Check Ruby
    if ! command_exists ruby; then
        print_color $RED "❌ Ruby is not installed"
        echo "   Please install Ruby 3.x:"
        echo "   - On Ubuntu: sudo apt install ruby-full"
        echo "   - On macOS: brew install ruby"
        echo "   - Or visit: https://www.ruby-lang.org/en/installation/"
        missing_deps=true
    else
        local ruby_version=$(ruby --version)
        print_color $GREEN "✅ Ruby found: $ruby_version"
    fi
    
    # Check if bundler is available
    if ! command_exists bundle && ! command_exists bundler; then
        print_color $RED "❌ Bundler is not installed"
        echo "   Install with: gem install bundler"
        missing_deps=true
    else
        print_color $GREEN "✅ Bundler found"
    fi
    
    # Check Jekyll (optional, will be installed via bundle)
    if command_exists jekyll; then
        local jekyll_version=$(jekyll --version)
        print_color $GREEN "✅ Jekyll found: $jekyll_version"
    else
        print_color $YELLOW "ℹ️  Jekyll will be installed via bundle"
    fi
    
    if [ "$missing_deps" = true ]; then
        echo ""
        print_color $RED "❌ Missing required dependencies. Please install them first."
        exit 1
    fi
    
    echo ""
}

# Function to setup Ruby PATH
setup_path() {
    if [ -d "$RUBY_PATH" ]; then
        export PATH="$PATH:$RUBY_PATH"
        print_color $GREEN "✅ Ruby PATH configured"
    else
        print_color $YELLOW "⚠️  Custom Ruby PATH not found, using system Ruby"
    fi
}

# Function to setup project
setup_project() {
    print_color $BLUE "🔧 Setting up Stellerwave Studio website..."
    
    check_dependencies
    setup_path
    
    print_color $BLUE "📦 Configuring Bundle..."
    bundle config set --local path 'vendor/bundle'
    
    print_color $BLUE "📥 Installing dependencies..."
    bundle install
    
    print_color $GREEN "✅ Setup complete! Run './buildsite.sh serve' to start development server."
    echo ""
}

# Function to build site
build_site() {
    print_color $BLUE "🔨 Building Jekyll site..."
    
    setup_path
    
    if [ ! -f "Gemfile.lock" ] && [ ! -d "vendor/bundle" ]; then
        print_color $YELLOW "⚠️  Dependencies not found. Running setup first..."
        setup_project
    fi
    
    bundle exec jekyll build
    
    print_color $GREEN "✅ Site built successfully!"
    echo "   Output directory: _site/"
    echo ""
}

# Function to serve site
serve_site() {
    print_color $BLUE "🚀 Starting Jekyll development server..."
    
    setup_path
    
    if [ ! -f "Gemfile.lock" ] && [ ! -d "vendor/bundle" ]; then
        print_color $YELLOW "⚠️  Dependencies not found. Running setup first..."
        setup_project
    fi
    
    print_color $GREEN "🌐 Starting server at http://localhost:${SERVE_PORT}"
    print_color $YELLOW "   Press Ctrl+C to stop the server"
    echo ""
    
    bundle exec jekyll serve --host "$SERVE_HOST" --port "$SERVE_PORT"
}

# Function to clean build artifacts
clean_site() {
    print_color $BLUE "🧹 Cleaning build artifacts..."
    
    # Remove build directories
    rm -rf _site/
    rm -rf .sass-cache/
    rm -rf .jekyll-cache/
    rm -rf .jekyll-metadata
    
    # Remove dependency directories (optional)
    read -p "Remove vendor/ and .bundle/ directories? (y/N): " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        rm -rf vendor/
        rm -rf .bundle/
        rm -f Gemfile.lock
        print_color $GREEN "✅ All build artifacts and dependencies removed"
        print_color $YELLOW "   Run './buildsite.sh setup' before next use"
    else
        print_color $GREEN "✅ Build artifacts cleaned (dependencies preserved)"
    fi
    
    echo ""
}

# Function to completely clean everything (for fresh setup testing)
fullclean_site() {
    print_color $BLUE "🗑️  Performing full cleanup..."
    
    # Remove all build directories
    rm -rf _site/
    rm -rf .sass-cache/
    rm -rf .jekyll-cache/
    rm -rf .jekyll-metadata
    
    # Remove all dependency directories
    rm -rf vendor/
    rm -rf .bundle/
    rm -f Gemfile.lock
    
    print_color $GREEN "✅ Complete cleanup finished!"
    print_color $YELLOW "   All build artifacts and dependencies removed"
    print_color $YELLOW "   Run './buildsite.sh setup' to start fresh"
    
    echo ""
}

# Main script logic
main() {
    # Change to script directory
    cd "$(dirname "$0")"
    
    # Check if Gemfile exists
    if [ ! -f "Gemfile" ]; then
        print_color $RED "❌ Gemfile not found. Are you in the correct directory?"
        exit 1
    fi
    
    # Parse command
    case "${1:-serve}" in
        setup)
            setup_project
            ;;
        build)
            build_site
            ;;
        serve|start|dev)
            serve_site
            ;;
        clean)
            clean_site
            ;;
        fullclean|full-clean|reset)
            fullclean_site
            ;;
        help|--help|-h)
            print_help
            ;;
        *)
            print_color $RED "❌ Unknown command: $1"
            print_help
            exit 1
            ;;
    esac
}

# Run main function with all arguments
main "$@"