#!/bin/bash
# Restaurant Demo Site Generator
# Usage: ./generate.sh "Restaurant Name" "cuisine" "rating" "reviews" "address" "phone" "hours" "tagline" "color1" "color2"
# Example: ./generate.sh "509 Cuisine" "haitian" "4.9" "79" "10180 E Colfax Ave #117" "(720) 850-9999" "Tue-Sun 12pm-9pm" "Authentic Haitian flavors in Denver" "#2D5016" "#1A3A0A"

NAME="$1"
CUISINE="$2"
RATING="$3"
REVIEWS="$4"
ADDRESS="$5"
PHONE="$6"
HOURS="$7"
TAGLINE="$8"
COLOR1="${9:-#C4402F}"
COLOR2="${10:-#8B1A1A}"

# Create slug from name
SLUG=$(echo "$NAME" | tr '[:upper:]' '[:lower:]' | tr ' ' '-' | sed 's/[^a-z0-9-]//g')
DIR="/Users/timgachot/Desktop/Claude Code/ideas/demos/$SLUG"

mkdir -p "$DIR/img"

echo "Generated demo directory: $DIR"
echo "Slug: $SLUG"
echo "Next steps: Add photos to $DIR/img/ and customize $DIR/index.html"
