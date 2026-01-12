# Copyright 2018 Embedded Microprocessor Benchmark Consortium (EEMBC)
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#    http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
# 
# Original Author: Shay Gal-on
# PS2 Port - Based on POSIX

# Include POSIX base configuration
include posix/core_portme.mak

# Override compiler to use PS2 toolchain
CC = mips64r5900el-ps2-elf-gcc

# PS2SDK-specific compiler flags (based on Makefile.eeglobal_sample)
EE_INCS := -I$(PS2SDK)/ee/include -I$(PS2SDK)/common/include
EE_OPTFLAGS ?= -O2
EE_WARNFLAGS ?= -Wall
EE_DBGINFOFLAGS ?= -gdwarf-2 -gz

# Override PORT_CFLAGS with PS2-specific flags
PORT_CFLAGS = -D_EE -G0 $(EE_OPTFLAGS) $(EE_WARNFLAGS) $(EE_DBGINFOFLAGS) $(EE_INCS)

# Override CFLAGS to include PS2 flags
FLAGS_STR = "$(PORT_CFLAGS) $(XCFLAGS) $(XLFLAGS) $(LFLAGS_END)"
CFLAGS = $(PORT_CFLAGS) -I$(PORT_DIR) -Iposix -I. -DFLAGS_STR=\"$(FLAGS_STR)\"

# PS2SDK linker flags
LFLAGS_END = -L$(PS2SDK)/ee/lib -Wl,-zmax-page-size=128 -T$(PS2SDK)/ee/startup/linkfile

# Override executable extension
EXE = .elf