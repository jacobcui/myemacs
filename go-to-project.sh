#!/bin/bash

# Navigate to your WFC project directory
echo "Navigating to WFC project directory..."

# Change to the project directory
cd /home/jacob/projects/wfc

echo "Current directory: $(pwd)"
echo ""
echo "Available projects:"
ls -la | grep "^d" | grep -v "^\."
echo ""
echo "To use Projectile in Emacs:"
echo "1. Open Emacs in this directory: emacs ."
echo "2. Or open Emacs and use SPC p p to switch projects"
echo "3. The following projects should now be available:"
echo "   - wfc-ai-agents"
echo "   - wfc-ai-c4c-feed" 
echo "   - wfc-ai-infra"
echo "   - wfc-ai-microservices"
echo "   - wfcr-data-integration"
echo ""
echo "Projectile commands:"
echo "  SPC p p - Switch project"
echo "  SPC p f - Find file in project"
echo "  SPC p s s - Search in project"
echo "  SPC p d - Open project root in dired"