# ==========================================================
# IRCCloud Shared-Hostname Protection
# ==========================================================
#
# File: ircloudBAN.tcl
# Version: 1.0
# Author: AlbaChat
# IRC Server: UnrealIRCd 6.2.7.1
# Bot: Eggdrop
#
# DESCRIPTION:
# Detects and removes overly broad IRCCloud hostname
# restrictions that could affect multiple users.
#
# FEATURES:
#   - SHUN monitoring
#   - GLINE monitoring
#   - KLINE monitoring
#   - GZLINE monitoring
#   - Channel BAN (+b) monitoring
#   - Automatic removal of broad IRCCloud masks
#   - Colored notifications to #ops
#
# INSTALLATION:
# Add the following to eggdrop.conf:
#
# source scripts/ircloudBAN.tcl
#
# CONFIGURATION:
#   Set the operations channel using icguard_ops.
#
# REQUIREMENTS:
#   - Eggdrop
#   - UnrealIRCd 6.2.7.1
#
# ==========================================================
