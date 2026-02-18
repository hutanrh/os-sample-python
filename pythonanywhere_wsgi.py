# PythonAnywhere WSGI configuration
#
# Copy the contents of this file into the WSGI configuration file shown in
# the PythonAnywhere Web tab (Code section > WSGI configuration file).
#
# Replace YOUR_USERNAME with your actual PythonAnywhere username.

import sys
import os

# Path to your project directory on PythonAnywhere
path = '/home/YOUR_USERNAME/os-sample-python'
if path not in sys.path:
    sys.path.insert(0, path)

# Activate your virtualenv
activate_this = '/home/YOUR_USERNAME/.virtualenvs/os-sample-python-env/bin/activate_this.py'
with open(activate_this) as f:
    exec(f.read(), dict(__file__=activate_this))

from wsgi import application
