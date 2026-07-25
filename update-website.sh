#!/bin/bash
# ============================================================
# O'Dotz Ice Cream - HTML Update Script
# This script automates the migration to consolidated CSS
# ============================================================

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}=========================================${NC}"
echo -e "${BLUE}O'Dotz Ice Cream - Website Updater${NC}"
echo -e "${BLUE}=========================================${NC}"
echo ""

# Track changes
UPDATED_FILES=0
FAILED_FILES=0
BACKUP_DIR="backups_$(date +%Y%m%d_%H%M%S)"

# Create backup directory
mkdir -p "$BACKUP_DIR"
echo -e "${YELLOW}Creating backups in: $BACKUP_DIR${NC}"
echo ""

# Function to update HTML file
update_html_file() {
    local file=$1
    
    # Skip if not an HTML file
    if [[ ! "$file" == *.html ]]; then
        return
    fi
    
    # Skip if file doesn't exist
    if [[ ! -f "$file" ]]; then
        echo -e "${RED}[SKIP]${NC} File not found: $file"
        return
    fi
    
    # Create backup
    cp "$file" "$BACKUP_DIR/$(basename "$file").bak"
    
    echo -e "${YELLOW}Updating:${NC} $file"
    
    # Replace old stylesheet links with new one
    if grep -q 'css/style.css\|css/style1.css\|css/style2.css\|css/footer.css' "$file"; then
        # Create temporary file
        sed 's|<link href="css/style.css" rel="stylesheet">||g' "$file" > "${file}.tmp"
        sed -i 's|<link rel="stylesheet" type="text/css" href="css/style1.css">||g' "${file}.tmp"
        sed -i 's|<link rel="stylesheet" type="text/css" href="css/style2.css">||g' "${file}.tmp"
        sed -i 's|<link rel="stylesheet" type="text/css" href="css/footer.css">||g' "${file}.tmp"
        
        # Add new consolidated CSS link (before closing </head> tag)
        sed -i 's|</head>|<link rel="stylesheet" href="css/main.css">\n    </head>|g' "${file}.tmp"
        
        # Replace old jQuery with new one
        sed -i 's|<script src="//code.jquery.com/jquery-1.11.1.min.js"></script>|<script src="https://code.jquery.com/jquery-3.6.0.min.js" integrity="sha256-/xUj3OJU5yExlq6GSYGSHk7tPFijVMxm97hay0f+CjA=" crossorigin="anonymous"></script>|g' "${file}.tmp"
        
        # Replace file
        mv "${file}.tmp" "$file"
        
        echo -e "${GREEN}[DONE]${NC} Updated: $file"
        ((UPDATED_FILES++))
    else
        echo -e "${YELLOW}[SKIP]${NC} Already updated: $file"
        rm "$BACKUP_DIR/$(basename "$file").bak"
    fi
}

# Find and update all HTML files
echo -e "${BLUE}Finding HTML files...${NC}"
echo ""

# Update root level HTML files
for file in *.html; do
    if [[ -f "$file" ]]; then
        update_html_file "$file"
    fi
done

# Update HTML files in nutritional directory
if [[ -d "nutritional" ]]; then
    for file in nutritional/*.html; do
        if [[ -f "$file" ]]; then
            update_html_file "$file"
        fi
    done
fi

# Update demo HTML files if they exist
if [[ -d "demo" ]]; then
    for file in demo/*.html; do
        if [[ -f "$file" ]]; then
            update_html_file "$file"
        fi
    done
fi

# Summary
echo ""
echo -e "${BLUE}=========================================${NC}"
echo -e "${GREEN}Update Complete!${NC}"
echo -e "${BLUE}=========================================${NC}"
echo ""
echo -e "Files Updated: ${GREEN}$UPDATED_FILES${NC}"
echo -e "Backups Created: ${YELLOW}$BACKUP_DIR${NC}"
echo ""
echo -e "${YELLOW}Next Steps:${NC}"
echo "1. Test all HTML files in your browser"
echo "2. Verify all images load correctly"
echo "3. Check that all links work"
echo "4. Test responsive design on mobile"
echo "5. If everything looks good, you can delete the backups folder"
echo ""
echo -e "${YELLOW}Backup Location:${NC} $BACKUP_DIR"
echo "If you need to restore, copy files from backup directory back to original location"
echo ""
