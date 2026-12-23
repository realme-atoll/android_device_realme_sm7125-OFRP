#
# Copyright (C) 2020-2026 OrangeFox Recovery Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
# http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

DEVICE_PATH ?= $(patsubst %/,%,$(dir $(lastword $(MAKEFILE_LIST))))
ifeq ($(DEVICE_PATH),)
  DEVICE_PATH := device/realme/sm7125
endif

# Shared device settings are in BoardConfigCommon.mk; tree-specific settings follow.
include $(DEVICE_PATH)/BoardConfigCommon.mk

# The OrangeFox welcome log gets this label from OF_CURRENT_BRANCH. repo sync
# checks manifest projects out at detached commits, so set the displayed branch.
override OF_CURRENT_BRANCH := fox_16.0

# Recovery-specific ramdisk folders
BOARD_ROOT_EXTRA_FOLDERS += custom

# Recovery identity and MTP
TW_DEVICE_VERSION := sm7125_R12.0_A16
TW_HAS_MTP := true

# Dynamic partition tools
TW_INCLUDE_LPTOOLS := true
TW_INCLUDE_LPDUMP := true

# Keep /data/data in backups (orangefox.mk forces OF_WORKAROUND_BACKUP_BUG := 1,
# which adds /data/data to backup_exclusions for legacy 14.1 restore issues).
override OF_WORKAROUND_BACKUP_BUG := 0

