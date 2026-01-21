#!/bin/bash

# --- Configuration ---
COMMAND_FILE_ROOT="/var/tmp"
BACKGROUND_COMMAND_FILE="${COMMAND_FILE_ROOT}/dialog.log"
DIALOG_JSON="/private/tmp/dialog_config.json"
ICON_PATH="$HOME/NudgeBridge_Project/branding/yelpvpn.png"
TITLE="Timesheet Reminder"
MESSAGE="🔔 Please do not forget to submit your timesheets."
BUTTON1_ACTION="https://wd5.myworkday.com/yelp/d/pex/home.htmld"https://www.linkedin.com/news/story/mortgage-demand-pops-nearly-29-as-rates-fall-6877836/
BUTTON2_TEXT="Close"

# --- Create JSON for swiftDialog ---
cat > "$DIALOG_JSON" <<EOF


{
  "preset": "preset2",
  "icon": "$ICON_PATH",
  "title": "$TITLE",
  "titleAlignment": "center",
  "message": "Please do not forget to submit your timesheets.\n\nTo access your timesheet, click the blue button below.",
  "messageAlignment": "center",
  "infotext": "Timely submission helps ensure accurate payroll.",
  "button1text": "Open Timesheets",
  "button1action": "$BUTTON1_ACTION",
  "button2text": "Close",
  "width": 800,
  "height": 275
}
EOF

# --- Launch swiftDialog ---
dialog --jsonfile "$DIALOG_JSON" --commandfile "$BACKGROUND_COMMAND_FILE" &