#!/bin/bash

# 🚀 GitHub Profile Setup Script
# This script helps you configure your GitHub profile automatically

echo "🚀 Setting up your GitHub profile..."

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored messages
print_status() {
    echo -e "${GREEN}✅ $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠️  $1${NC}"
}

print_error() {
    echo -e "${RED}❌ $1${NC}"
}

print_info() {
    echo -e "${BLUE}ℹ️  $1${NC}"
}

# Check if Git is configured
check_git_config() {
    print_info "Checking Git configuration..."
    
    if ! git config --global user.name &> /dev/null; then
        print_warning "Setting up Git username..."
        read -p "Enter your full name: " git_name
        git config --global user.name "$git_name"
        print_status "Name configured: $git_name"
    else
        print_status "Git already configured with: $(git config --global user.name)"
    fi
    
    if ! git config --global user.email &> /dev/null; then
        print_warning "Setting up Git email..."
        read -p "Enter your email: " git_email
        git config --global user.email "$git_email"
        print_status "Email configured: $git_email"
    else
        print_status "Email already configured: $(git config --global user.email)"
    fi
}

# Create repository if it doesn't exist
setup_repository() {
    print_info "Setting up repository..."
    
    if [ ! -d ".git" ]; then
        git init
        print_status "Git repository initialized"
    fi
    
    # Check if remote origin exists
    if ! git remote get-url origin &> /dev/null; then
        print_warning "Setting up remote origin..."
        read -p "Enter your GitHub repository URL (https://github.com/nemesis312/nemesis312.git): " repo_url
        git remote add origin "$repo_url"
        print_status "Remote origin configured: $repo_url"
    else
        print_status "Remote origin already configured: $(git remote get-url origin)"
    fi
}

# Customize README
customize_readme() {
    print_info "Do you want to customize the README now? (y/n)"
    read -p "" customize
    
    if [[ $customize == "y" || $customize == "Y" ]]; then
        print_info "Customizing README..."
        
        # Request personal information
        read -p "Your full name: " full_name
        read -p "Your professional title (e.g. Full Stack Developer): " job_title
        read -p "LinkedIn URL: " linkedin_url
        read -p "Twitter URL (optional): " twitter_url
        read -p "Blog URL (optional): " blog_url
        
        # Replace placeholders in README.md
        sed -i.bak "s/Lesther Ruiz/$full_name/g" README.md
        sed -i.bak "s/Full+Stack+Developer/$job_title/g" README.md
        
        if [ ! -z "$linkedin_url" ]; then
            sed -i.bak "s|https://linkedin.com/in/your-profile|$linkedin_url|g" README.md
        fi
        
        if [ ! -z "$twitter_url" ]; then
            sed -i.bak "s|https://twitter.com/your-username|$twitter_url|g" README.md
        fi
        
        if [ ! -z "$blog_url" ]; then
            sed -i.bak "s|https://your-blog.com|$blog_url|g" README.md
        fi
        
        # Remove backup file
        rm README.md.bak
        
        print_status "README customized successfully"
    fi
}

# Initial commit
initial_commit() {
    print_info "Do you want to make the initial commit? (y/n)"
    read -p "" do_commit
    
    if [[ $do_commit == "y" || $do_commit == "Y" ]]; then
        git add .
        git commit -m "🚀 Initial commit: Setup GitHub profile with modern design
        
        ✨ Features:
        - Modern README with animations
        - GitHub Actions for blog integration
        - Professional issue templates
        - Complete development roadmap
        - Customization snippets
        
        🎯 Ready to showcase skills and build professional presence"
        
        print_status "Initial commit created"
        
        print_info "Do you want to push to repository? (y/n)"
        read -p "" do_push
        
        if [[ $do_push == "y" || $do_push == "Y" ]]; then
            git branch -M main
            git push -u origin main
            print_status "Changes pushed to GitHub"
        fi
    fi
}

# Show next steps
show_next_steps() {
    echo ""
    print_info "🎉 Setup completed!"
    echo ""
    echo -e "${BLUE}📋 Recommended next steps:${NC}"
    echo "1. 🌟 Go to your GitHub repository and enable Pages"
    echo "2. 📝 Customize featured projects in README.md"
    echo "3. 🔗 Update all links with your real URLs"
    echo "4. 📊 Set up Google Analytics (optional)"
    echo "5. 📚 Read PLAN.md file to follow the roadmap"
    echo "6. 🎨 Explore snippets.md for more customizations"
    echo ""
    echo -e "${GREEN}🚀 Your GitHub profile is ready to impress!${NC}"
    echo ""
    echo -e "${YELLOW}💡 Tip: Make regular commits to keep your profile active${NC}"
}

# Check dependencies
check_dependencies() {
    print_info "Checking dependencies..."
    
    if ! command -v git &> /dev/null; then
        print_error "Git is not installed. Please install it first."
        exit 1
    fi
    
    print_status "All dependencies are available"
}

# Main function
main() {
    echo ""
    echo -e "${BLUE}🚀 GitHub Profile Setup Script${NC}"
    echo -e "${BLUE}================================${NC}"
    echo ""
    
    check_dependencies
    check_git_config
    setup_repository
    customize_readme
    initial_commit
    show_next_steps
}

# Execute main function
main