file="static/pie_chart.png"
if [ -e "$file" ]; then
    rm -f "$file" "static/line_chart.png" "static/bar_chart.png" "static/bar_chart1.png"
fi