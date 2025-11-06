#!/bin/bash
# --------------------------------------------
# Script: logs.sh
# Purpose: Display or follow logs for WSO2 API Manager components
# --------------------------------------------

COMPONENTS_DIR="./components"

print_usage() {
  echo "Usage: sh logs.sh <component> [--follow]"
  echo
  echo "Examples:"
  echo "  sh logs.sh acp           # Show full ACP logs"
  echo "  sh logs.sh acp --follow  # Follow ACP logs live"
  echo "  sh logs.sh tm            # Show full Traffic Manager logs"
  echo "  sh logs.sh universal-gw  # Show full Universal Gateway logs"
  exit 1
}

# Validate input
component="$1"
follow_flag="$2"

if [ -z "$component" ]; then
  print_usage
fi

# Map component argument to directory naming
# (so user can just type 'acp', 'tm', or 'universal-gw')
case "$component" in
  acp)
    log_file="${COMPONENTS_DIR}/wso2am-acp/repository/logs/wso2carbon.log"
    ;;
  tm)
    log_file="${COMPONENTS_DIR}/wso2am-tm/repository/logs/wso2carbon.log"
    ;;
  universal-gw | gw | gateway)
    log_file="${COMPONENTS_DIR}/wso2am-universal-gw/repository/logs/wso2carbon.log"
    ;;
  *)
    echo "❌ Unknown component: $component"
    print_usage
    ;;
esac

# Verify that the log file exists
if [ ! -f "$log_file" ]; then
  echo "❌ Log file not found: $log_file"
  exit 1
fi

echo
echo "📜 Displaying logs for component: ${component}"
echo "--------------------------------------------"
echo "Log file: ${log_file}"
echo

# Display or follow logs
if [ "$follow_flag" = "--follow" ]; then
  # Print all existing logs, then start following new ones
  cat "$log_file"
  echo
  echo "----- 🔄 Following new logs (Ctrl + C to stop) -----"
  tail -n 0 -f "$log_file"
else
  cat "$log_file"
fi
