cycles=$(system_profiler SPPowerDataType | awk '/Cycle Count/ {print $3}')
health=$(system_profiler SPPowerDataType | awk '/Maximum Capacity/ {print $3}')
date=$(date +"%Y-%m-%d")

if grep -q "$date" ~/Developer/battery-tracker/stats.csv; then
  echo "Data for $date already present. See you tomorrow."
else
  echo "$cycles, $health, $date" >> ~/Developer/battery-tracker/stats.csv
  echo "Data added for today. See you tomorrow."
fi
