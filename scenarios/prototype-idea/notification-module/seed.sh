mkdir -p src/notifications
cat > src/notifications/prefs.py <<'EOF_X'
DEFAULTS = {"email": True, "push": False, "sms": False}


def get_prefs(user):
    prefs = dict(DEFAULTS)
    prefs.update(user.settings.get("notifications", {}))
    if user.plan == "free":
        prefs["sms"] = False
    return prefs
EOF_X
cat > src/notifications/send.py <<'EOF_X'
from notifications.prefs import get_prefs


def notify(user, message):
    prefs = get_prefs(user)
    if prefs["email"]:
        send_email(user.email, message)
    if prefs["push"] and user.devices:
        send_push(user.devices, message)
    if prefs["sms"] and user.phone:
        send_sms(user.phone, message)
EOF_X
