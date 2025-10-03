# Copyright (C) 2025, lothrond <lothrond@proton.me>
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#  http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

# Setup Debian (bookworm) on Android terminal (droid).

set -e

source config

echo "Fixing initial setup ..."
sudo apt install -y libudev1
sudo apt update -y
sudo apt upgrade -y

echo "Installing packages ..."
sudo apt install -y ${PACKAGES[@]}

echo "Installing development packages ..."
sudo apt install -y ${DEV_PACKAGES[@]}

echo "Installing local dotfiles ..."
cp -r dotfiles/*.* ~

echo "Done."
exit $?
