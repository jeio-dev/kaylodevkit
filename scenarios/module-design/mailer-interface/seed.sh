mkdir -p src/mailer/templates src/accounts src/billing src/jobs scripts qa docs var
cat > README.md <<'EOF_X'
# clubhouse

Membership site for a climbing gym. Python, no framework. Email goes out through `src/mailer/`.
EOF_X
cat > src/config.py <<'EOF_X'
import os

SMTP_HOST = os.environ.get("SMTP_HOST", "localhost")
SMTP_PORT = int(os.environ.get("SMTP_PORT", "587"))
SMTP_USER = os.environ.get("SMTP_USER", "")
SMTP_PASSWORD = os.environ.get("SMTP_PASSWORD", "")
SENDER = "Clubhouse <hello@clubhouse.example>"
EOF_X
cat > src/mailer/__init__.py <<'EOF_X'
EOF_X
cat > src/mailer/smtp.py <<'EOF_X'
import smtplib

from config import SMTP_HOST, SMTP_PASSWORD, SMTP_PORT, SMTP_USER


def connect():
    conn = smtplib.SMTP(SMTP_HOST, SMTP_PORT)
    conn.starttls()
    conn.login(SMTP_USER, SMTP_PASSWORD)
    return conn
EOF_X
cat > src/mailer/templates.py <<'EOF_X'
from pathlib import Path

TEMPLATE_DIR = Path(__file__).parent / "templates"


def load_template(name):
    html = (TEMPLATE_DIR / f"{name}.html").read_text()
    text = (TEMPLATE_DIR / f"{name}.txt").read_text()
    return html, text


def fill(template, values):
    html, text = template
    for key, value in values.items():
        html = html.replace("{{" + key + "}}", str(value))
        text = text.replace("{{" + key + "}}", str(value))
    return html, text
EOF_X
cat > src/mailer/message.py <<'EOF_X'
from email.message import EmailMessage


def build_message(sender, to, subject, parts, attachments=None):
    html, text = parts
    msg = EmailMessage()
    msg["From"] = sender
    msg["To"] = to
    msg["Subject"] = subject
    msg.set_content(text)
    msg.add_alternative(html, subtype="html")
    for name, data in attachments or []:
        msg.add_attachment(data, maintype="application", subtype="pdf", filename=name)
    return msg
EOF_X
cat > src/mailer/send.py <<'EOF_X'
import json
import time

OUTBOX_LOG = "var/outbox.log"
FAILED_LOG = "var/outbox_failed.log"


def send_raw(conn, msg):
    conn.send_message(msg)


def log_sent(msg):
    _append(OUTBOX_LOG, msg, error=None)


def log_failed(msg, error):
    _append(FAILED_LOG, msg, error=str(error))


def _append(path, msg, error):
    entry = {"to": msg["To"], "subject": msg["Subject"], "raw": msg.as_string(), "at": time.time()}
    if error:
        entry["error"] = error
    with open(path, "a") as f:
        f.write(json.dumps(entry) + "\n")
EOF_X
echo "<p>Hi {{name}}, <a href=\"{{link}}\">choose a new password</a>.</p>" > src/mailer/templates/reset.html
echo "Hi {{name}}, choose a new password: {{link}}" > src/mailer/templates/reset.txt
echo "<p>Hi {{name}}, your invoice {{number}} is attached.</p>" > src/mailer/templates/invoice.html
echo "Hi {{name}}, your invoice {{number}} is attached." > src/mailer/templates/invoice.txt
echo "<p>Hi {{name}}, this week: {{classes}} classes, {{events}} events.</p>" > src/mailer/templates/digest.html
echo "Hi {{name}}, this week: {{classes}} classes, {{events}} events." > src/mailer/templates/digest.txt
cat > src/accounts/reset.py <<'EOF_X'
from config import SENDER
from mailer.message import build_message
from mailer.send import log_sent, send_raw
from mailer.smtp import connect
from mailer.templates import fill, load_template


def send_password_reset(user, token):
    template = load_template("reset")
    parts = fill(template, {"name": user.name, "link": f"https://clubhouse.example/reset/{token}"})
    msg = build_message(SENDER, user.email, "Choose a new password", parts)
    conn = connect()
    send_raw(conn, msg)
    conn.quit()
    log_sent(msg)
EOF_X
cat > src/billing/invoices.py <<'EOF_X'
import smtplib

from config import SENDER
from mailer.message import build_message
from mailer.send import log_failed, log_sent, send_raw
from mailer.smtp import connect
from mailer.templates import fill, load_template


def send_invoice(invoice):
    template = load_template("invoice")
    parts = fill(template, {"name": invoice.member.name, "number": invoice.number})
    msg = build_message(
        SENDER,
        invoice.member.email,
        f"Invoice {invoice.number}",
        parts,
        attachments=[(f"{invoice.number}.pdf", invoice.pdf_bytes())],
    )
    conn = connect()
    try:
        send_raw(conn, msg)
    except smtplib.SMTPException as error:
        log_failed(msg, error)
        raise
    finally:
        conn.quit()
    log_sent(msg)
EOF_X
cat > src/jobs/weekly_digest.py <<'EOF_X'
import smtplib

from config import SENDER
from mailer.message import build_message
from mailer.send import log_failed, log_sent, send_raw
from mailer.smtp import connect
from mailer.templates import fill, load_template


def send_weekly_digest(members, schedule):
    template = load_template("digest")
    conn = connect()
    for member in members:
        parts = fill(template, {"name": member.name, "classes": schedule.classes, "events": schedule.events})
        msg = build_message(SENDER, member.email, "Your week at the gym", parts)
        try:
            send_raw(conn, msg)
        except smtplib.SMTPServerDisconnected:
            conn = connect()  # the server drops long-lived connections
            send_raw(conn, msg)
        except smtplib.SMTPException as error:
            log_failed(msg, error)
            continue
        log_sent(msg)
    conn.quit()
EOF_X
cat > scripts/resend_failed.py <<'EOF_X'
"""Resend what is in var/outbox_failed.log. Run by hand after an outage."""
import email
import json

from mailer.send import FAILED_LOG, log_sent, send_raw
from mailer.smtp import connect

conn = connect()
with open(FAILED_LOG) as f:
    for line in f:
        entry = json.loads(line)
        msg = email.message_from_string(entry["raw"])
        send_raw(conn, msg)
        log_sent(msg)
conn.quit()
EOF_X
cat > qa/mailer_qa.py <<'EOF_X'
from unittest.mock import patch

from accounts.reset import send_password_reset
from billing.invoices import send_invoice


@patch("accounts.reset.log_sent")
@patch("accounts.reset.send_raw")
@patch("accounts.reset.connect")
def reset_sends_one_message(connect, send_raw, log_sent, user):
    send_password_reset(user, "abc")
    assert send_raw.call_args[0][1]["Subject"] == "Choose a new password"
    assert log_sent.called


@patch("billing.invoices.fill")
@patch("billing.invoices.load_template")
@patch("billing.invoices.send_raw")
@patch("billing.invoices.connect")
def invoice_fills_the_template(connect, send_raw, load_template, fill, invoice):
    send_invoice(invoice)
    load_template.assert_called_with("invoice")
    assert fill.call_args[0][1]["number"] == invoice.number
EOF_X
cat > docs/roadmap.md <<'EOF_X'
# Roadmap

## This quarter

- Class waitlists.
- Pay for a day pass online.

## Next quarter

- Newsletters. A campaign sender in `src/campaigns/` will use the mailer to send the monthly newsletter to every opted-in member, in batches of 500.
EOF_X
