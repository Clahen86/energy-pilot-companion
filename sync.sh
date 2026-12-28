#!/bin/sh
# The integration's one source is now the Energy Pilot repository (custom_components/energy_pilot at its root). This
# copies it here, with the marker that makes this old repository's users see a repair telling them to switch.
set -e
python3 /config/opencode/energy-pilot/scripts/sync_integration.py --old "$(cd "$(dirname "$0")" && pwd)"
