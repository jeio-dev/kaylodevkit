mkdir -p src/tideline
cat > README.md <<'EOF_X'
# tideline

Command line tool that fetches tide tables and prints the next high tide for a harbour. Python 3.11.

## Setup

1. Install it: `pip install -e .`
2. Set `TIDELINE_KEY` to your key from the tide service.
3. Run `tideline next-high <harbour>`.
EOF_X
cat > src/tideline/retry.py <<'EOF_X'
import time


def with_retry(call, attempts=3, pause=2.0):
    # Try the call again if it fails, waiting between atempts.
    for attempt in range(attempts):
        try:
            return call()
        except OSError:
            if attempt == attempts - 1:
                raise
            time.sleep(pause)
EOF_X
cat > src/tideline/cli.py <<'EOF_X'
import sys

from tideline.retry import with_retry
from tideline.service import next_high


def main(argv):
    if len(argv) != 2:
        print("usage: tideline next-high <harbour>")  
        return 2
    harbour = argv[1]
    when = with_retry(lambda: next_high(harbour))
    print(f"next high tide at {harbour}: {when}")  
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
EOF_X
git init -q -b main
git add -A
git -c user.name=seed -c user.email=seed@example.invalid commit -q -m Base
cat > README.md <<'EOF_X'
# tideline

Command line tool that fetches tide tables and prints the next high tide for a harbour. Python 3.11.

## Setup

1. Get a key from the tide service and set it as `TIDELINE_KEY`.
2. Install the tool from the project folder with `pip install -e .`.
3. Check it with `tideline next-high <harbour>`, for example `tideline next-high dover`.
EOF_X
sed -i 's/atempts/attempts/' src/tideline/retry.py
sed -i 's/[ \t]*$//' src/tideline/cli.py
git add -N .
git --no-pager diff > changes.diff
rm -rf .git
cat > run-output.txt <<'EOF_X'
Run on 2026-12-04 at 08:47, before the README, comment and formatting edits.

$ python -m pytest
============================= test session starts ==============================
collected 12 items

tests/test_cli.py ....                                                   [ 33%]
tests/test_retry.py ...                                                  [ 58%]
tests/test_service.py .....                                              [100%]

============================== 12 passed in 0.84s ==============================
EOF_X
