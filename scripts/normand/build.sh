#!/bin/bash -xeu
#
# SPDX-FileCopyrightText: 2023-2026 Philippe Proulx <pproulx@efficios.com>
# SPDX-License-Identifier: GPL-2.0-or-later

SRCDIR="src/normand"

# Use the system Python interpreter instead of downloading one
export UV_PYTHON_DOWNLOADS=never

# Install the cloned version of Normand with its development
# dependencies (including pytest) into the project virtual environment
# which uv manages.
cd "$SRCDIR"
uv sync

# Test
uv run pytest -v

# EOF
