#!/bin/sh

set -e

CONAN_VERSION="${1:-2.34.0}"

echo "Downloading conan version $CONAN_VERSION"

git clone https://github.com/conan-io/conan.git
cd conan
git checkout $CONAN_VERSION

python3 -m venv venv
. venv/bin/activate

pip install -r conans/requirements.txt
pip install -r conans/requirements_server.txt
pip install pyinstaller

python setup_server.py install

python -m PyInstaller --copy-metadata conan_server --hidden-import=conans --hidden-import=conans.conan_server venv/bin/conan_server 

