#!/bin/bash

# Add repo
dnf5 -y copr enable ryanabx/cosmic-epoch
# Install cosmic
dnf5 -y install cosmic-desktop