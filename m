Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797734813;
	b=h8U8FKPgg921fbZ1/JEHORt+BpuNWxxs0A+q3LO4ajhvlrQOgaeZaeKVh6A7fvsaOwmy
	 ohgeobznw6OCCUzho7Zy/UnwWV5xJBoaQXThj+xfe5YsZiQUsHIziYDUXsByqKMO1bRsu
	 7YoQMN7O94YyccXE3kfYLweM1s/IQd8b24yBpyUtoqcRTLt6lhMKWe30iM8k4X7KLMjRL
	 iy1u9NrJBOqOiEp5Uk9odlYaOKk6nnlMP/tkQIKuJBBFbO44tZ0kNYNHi9Cc8Y1TAMoE3
	 hwTQuKB1Bi+uaVgMD7zQ4lKDhqYDB8nfXSQIME6ELptJXQq0Cwzjnp41ojQVxdBbjlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797734813;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zUU1RUAS7dqGq3s+QUJnfnEHvpsnw7jHfc99eMer92E=;
	b=qmagOV06Y5kuG3VrVIqXOFcc3K0vxow6BphwRx3rCF0Glp5VHtrC9UPTI17BiLvaN6ky
	 b+3qJ4oI/nIeiNJvfipTlbpK15RyeLcbnwV1CGJMp+R/IOxmkncca+nS2a+zDDOs27Qol
	 JhytL7F+Lx1ZYUSy+f1VDN5mZHQ5TjEcCN1iZbYCY/7Kr4sy/7AcAgGXmi6fh+0hPANa2
	 n/VP9k9haTRUtNwVGuOKMxksSGTzGlSSzgW8DWkhlTHQFc1sqheRjsK3qd0BZvlH6iNYB
	 rWeT4dzt5Pv0N7cZ8c68Kwi74oiZe1lyPqsT0uoFsChDd9Saxc+WsWdwFa6QsCS/vbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kMfbGbDw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5F67606A325;
	Sun, 20 Dec 2026 02:46:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kMfbGbDw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55F451F000E7;
	Sun, 20 Dec 2026 02:46:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797734812;
	bh=zUU1RUAS7dqGq3s+QUJnfnEHvpsnw7jHfc99eMer92E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kMfbGbDw5ELrE+FfmFOIL49zQ+wfg7TX9/33pe9U2hBfU8G+58wynkr6YnraRwueF
	 Z2JhYPHkfYKYqfyHz+sesmbiRwrWR+1Xag4TUyBFZzh1NUhr2SLy5Ig4AqJZQWTgZV
	 jfGzs9uSURrMw2l0BHL0oVm4lcVrBu5JJuI2Z7cxHBDOmBhRZr5nQ4qnqh9eKqB8Me
	 q7t5J4GU5kq2ggMcxRU/KDEPEd+sfDDZV/ZZ0XIanpmq45ijWNy2LL6YsUu7Xyua5f
	 FJ7B+iVabUGxDfs1WyXy1YWSLp9GBI5ebcwqxZm4RR5gm7E8VeHAHcjr3F5PANnjLx
	 URq7I4eaZFIhQ==
From: Sasha Levin <sashal@kernel.org>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>,
	linux-kbuild@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>,
	Andrew Morton <akpm@linux-foundation.org>,
	Thorsten Leemhuis <linux@leemhuis.info>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 4/9] kbuild: add "make tools_build" to build userspace tools from tools/
Date: Sat, 19 Dec 2026 21:46:35 -0500
Message-ID: <20261220024640.1480089-5-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220024640.1480089-1-sashal@kernel.org>
References: <20261220024640.1480089-1-sashal@kernel.org>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The programs under tools/ have their own build systems and are not built
by "make", so nothing builds them together with the kernel they belong
to, and breakage in them is only noticed when someone happens to build
them by hand, sometimes many stable releases later.

Add a "Build userspace tools from tools/" menu (CONFIG_TOOLS_BUILD) with
an entry for each tool, and a "tools_build" target that builds the
selected ones for the target:

- Each tool is built by its own build system, as it is built
  standalone, into tools-build/ in the object tree. "make clean" removes
  that directory without running the tools' own clean rules.

- The compiler is the one CONFIG_CC_CAN_LINK was tested with: $(CC),
  USERCFLAGS and KBUILD_USERABI, so cross builds, including LLVM=1
  ARCH=<arch> without CROSS_COMPILE, produce target binaries. USERLDFLAGS
  reach the tools as LDFLAGS.

- kbuild's own state (srctree, objtree, VPATH, sub_make_done, ...) and
  the user's CFLAGS/LDFLAGS/O= from the environment or the command line
  are kept away from the tools.

- Under UML, ARCH and SRCARCH are set to the architecture UML runs on
  (HEADER_ARCH): a UML kernel runs that architecture's programs, and
  the tools' build systems do not know ARCH=um.

- A tool is rebuilt from scratch when its make arguments or the
  compiler change. "make -n" shows the build without removing or
  recording anything.

- What a tool prints on stderr is collected and shown when the tools
  are built, one tool after the other, each below a line naming the
  tool's directory, as the tools name files relative to their own
  directory. It is kept until it was shown, so a build that is
  interrupted has it shown by the next one. The tools are built with
  --output-sync=target, so that compilers running in parallel do not
  write into each other's warnings. That needs GNU make 4.4, as older
  versions can hang with stdout redirected to /dev/null.

- On failure, the message names the option that skips the tool.

The menu depends on CC_CAN_LINK, so toolchains without a C library are
unaffected, and is limited to glibc toolchains for x86_64 and arm64,
which is what it has been tested with.

The first entries are the tools that only need a C library: bootconfig,
counter, dma, gpio, hv, iio, spi and usb.

Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 .gitignore            |   5 ++
 Makefile              |   9 +++-
 lib/Kconfig.debug     |   2 +
 tools/Kconfig         |  70 +++++++++++++++++++++++++++
 tools/Makefile.kbuild | 110 ++++++++++++++++++++++++++++++++++++++++++
 5 files changed, 195 insertions(+), 1 deletion(-)
 create mode 100644 tools/Kconfig
 create mode 100644 tools/Makefile.kbuild

diff --git a/.gitignore b/.gitignore
index f3efefe2db77a..f2f0ccc39dd7b 100644
--- a/.gitignore
+++ b/.gitignore
@@ -102,6 +102,11 @@ modules.order
 #
 /tar-install/
 
+#
+# userspace tools (make tools_build)
+#
+/tools-build/
+
 #
 # pacman files (make pacman-pkg)
 #
diff --git a/Makefile b/Makefile
index 3b274340fa011..1dabc8f79d26e 100644
--- a/Makefile
+++ b/Makefile
@@ -1645,6 +1645,12 @@ tools/%: FORCE
 	$(Q)mkdir -p $(objtree)/tools
 	$(Q)$(MAKE) O=$(abspath $(objtree)) subdir=tools -C $(srctree)/tools/ $*
 
+# The userspace programs selected in tools/Kconfig, built for the target
+PHONY += tools_build
+tools_build: headers
+	$(Q)$(MAKE) -f $(srctree)/tools/Makefile.kbuild; ret=$$?; \
+	$(MAKE) -f $(srctree)/tools/Makefile.kbuild __tools_report && exit $$ret
+
 # ---------------------------------------------------------------------------
 # Kernel selftest
 
@@ -1785,7 +1791,7 @@ CLEAN_FILES += vmlinux.symvers modules-only.symvers \
 	       modules.builtin.ranges vmlinux.o.map vmlinux.unstripped \
 	       vmlinux.BTF.inline \
 	       vmlinux.thinlto-index builtin.order \
-	       compile_commands.json rust/test \
+	       compile_commands.json rust/test tools-build \
 	       rust-project.json .vmlinux.objs .vmlinux.export.c \
 	       .builtin-dtbs-list .builtin-dtbs.S sbom-*.spdx.json
 
@@ -1909,6 +1915,7 @@ help:
 	@echo  '  clang-tidy        - Check with clang-tidy'
 	@echo  ''
 	@echo  'Tools:'
+	@echo  '  tools_build     - Build the userspace tools selected in tools/Kconfig'
 	@echo  '  nsdeps          - Generate missing symbol namespace dependencies'
 	@echo  '  sbom            - Generate Software Bill of Materials'
 	@echo  ''
diff --git a/lib/Kconfig.debug b/lib/Kconfig.debug
index 2d22638ec13a6..cffc089bdb964 100644
--- a/lib/Kconfig.debug
+++ b/lib/Kconfig.debug
@@ -1945,6 +1945,8 @@ config PROVIDE_OHCI1394_DMA_INIT
 
 source "samples/Kconfig"
 
+source "tools/Kconfig"
+
 config ARCH_HAS_DEVMEM_IS_ALLOWED
 	bool
 
diff --git a/tools/Kconfig b/tools/Kconfig
new file mode 100644
index 0000000000000..99de0437c14af
--- /dev/null
+++ b/tools/Kconfig
@@ -0,0 +1,70 @@
+# SPDX-License-Identifier: GPL-2.0-only
+
+config TOOLS_BUILD_ABI
+	def_bool X86_64 || ARM64
+
+config TOOLS_BUILD_GLIBC
+	def_bool $(success,echo '#include <features.h>' | $(CC) $(CLANG_FLAGS) $(USERCFLAGS) $(m64-flag) -E -dM -x c - | grep -q __GLIBC__)
+
+menuconfig TOOLS_BUILD
+	bool "Build userspace tools from tools/"
+	depends on CC_CAN_LINK
+	depends on TOOLS_BUILD_ABI
+	depends on TOOLS_BUILD_GLIBC
+	help
+	  Build the selected programs under tools/ for the target with
+	  "make tools_build". Each program is built by its own build system
+	  into tools-build/ in the object tree.
+
+	  This needs a compiler that can link glibc programs for the target,
+	  and is currently limited to x86_64 and arm64.
+
+	  If unsure, say N.
+
+if TOOLS_BUILD
+
+config TOOLS_BUILD_BOOTCONFIG
+	bool "bootconfig"
+	help
+	  Build tools/bootconfig, the boot configuration editor, for the
+	  target. This is independent of the host copy that the kernel
+	  build uses for CONFIG_CMDLINE_FROM_BOOTCONFIG.
+
+config TOOLS_BUILD_COUNTER
+	bool "Counter tools"
+	help
+	  Build tools/counter (counter_example, counter_watch_events).
+
+config TOOLS_BUILD_DMA
+	bool "DMA map benchmark"
+	help
+	  Build tools/dma (dma_map_benchmark).
+
+config TOOLS_BUILD_GPIO
+	bool "GPIO tools"
+	help
+	  Build tools/gpio (lsgpio, gpio-hammer, gpio-event-mon,
+	  gpio-watch).
+
+config TOOLS_BUILD_HV
+	bool "Hyper-V guest daemons"
+	help
+	  Build tools/hv (hv_kvp_daemon, hv_vss_daemon and, on x86,
+	  hv_fcopy_uio_daemon).
+
+config TOOLS_BUILD_IIO
+	bool "IIO tools"
+	help
+	  Build tools/iio (lsiio, iio_event_monitor, iio_generic_buffer).
+
+config TOOLS_BUILD_SPI
+	bool "SPI tools"
+	help
+	  Build tools/spi (spidev_test, spidev_fdx).
+
+config TOOLS_BUILD_USB
+	bool "USB tools"
+	help
+	  Build tools/usb (testusb, ffs-test).
+
+endif # TOOLS_BUILD
diff --git a/tools/Makefile.kbuild b/tools/Makefile.kbuild
new file mode 100644
index 0000000000000..ff9fa17274bba
--- /dev/null
+++ b/tools/Makefile.kbuild
@@ -0,0 +1,110 @@
+# SPDX-License-Identifier: GPL-2.0-only
+#
+# Builds the userspace programs selected in tools/Kconfig for the target.
+# Invoked by "make tools_build". Each program is built by its own build
+# system, the way it is built standalone, into $(objtree)/tools-build/.
+
+PHONY := __tools_build
+__tools_build:
+
+include include/config/auto.conf
+
+abs_srctree := $(realpath $(srctree))
+toolsdir := $(abs_srctree)/tools
+outdir := $(CURDIR)/tools-build
+
+# kbuild's state and the user's compiler flags, from the environment or the
+# command line, would change how these build
+unexport srctree objtree srcroot VPATH building_out_of_srctree sub_make_done
+unexport CLANG_FLAGS INSTALL_HDR_PATH O
+unexport CFLAGS CPPFLAGS LDFLAGS EXTRA_CFLAGS EXTRA_LDFLAGS USERCFLAGS USERLDFLAGS
+space := $(subst ,, )
+overrides := $(subst \$(space),\@space@,$(MAKEOVERRIDES))
+MAKEOVERRIDES := $(subst \@space@,\$(space),$(filter-out O=% CFLAGS=% CPPFLAGS=% \
+	LDFLAGS=% EXTRA_CFLAGS=% EXTRA_LDFLAGS=% USERCFLAGS=% USERLDFLAGS=% \
+	$(if $(CONFIG_UML),ARCH=% SRCARCH=%),$(overrides)))
+
+# A UML kernel runs the programs of the architecture it is built on. The tools
+# are built for that architecture, as they do not know ARCH=um.
+ifdef CONFIG_UML
+override ARCH := $(HEADER_ARCH)
+override SRCARCH := $(HEADER_ARCH)
+export ARCH SRCARCH
+endif
+
+# The compiler CONFIG_CC_CAN_LINK was tested with. The tools take linker
+# flags from LDFLAGS.
+tools-cc := $(CC) $(USERCFLAGS) $(KBUILD_USERABI)
+ifneq ($(USERLDFLAGS),)
+override LDFLAGS := $(USERLDFLAGS)
+export LDFLAGS
+endif
+
+squote := '
+escsq = $(subst $(squote),'\$(squote)',$1)
+
+# $(call build,<directory in tools/>,<output directory>,<make arguments>,<files to check>,<CONFIG_ symbol>)
+# Builds in an empty directory when the make arguments, LDFLAGS or the
+# compiler changed, or when one of the files, or a file in one of the
+# directories, is newer than the last build. "make -n" only shows the build.
+#
+# The tools name files relative to their own directory, and compilers that
+# run in parallel write into each other's messages. What a tool prints on
+# stderr goes to a file next to its output directory, below the name of the
+# tool's directory, and __tools_report shows these files one after the
+# other when the tools are built. A file is kept and added to until it was
+# shown, so that an interrupted build does not lose what it holds.
+build-key = $(call escsq,-C $(toolsdir)/$(1) $(3) LDFLAGS=$(USERLDFLAGS) $(CONFIG_CC_VERSION_TEXT))
+dry-run := $(findstring n,$(firstword -$(MAKEFLAGS)))
+# GNU make before 4.4 locks stdout to synchronize its output, and can hang
+# when that is /dev/null.
+output-sync := $(if $(filter notintermediate,$(.FEATURES)),-Otarget)
+
+define build
+	+$(Q)$(if $(dry-run),,if [ "$$(cat $(2)/.tools_build 2>/dev/null)" != '$(build-key)' ] $(if $(4),|| \
+	   [ -n "$$(find $(4) -newer $(2)/.tools_build -type f -print -quit 2>/dev/null)" ]); then \
+		rm -rf $(2); \
+	fi;) \
+	mkdir -p $(2) && \
+	$(if $(dry-run),,{ [ -s $(2).tools_build.log ] || echo 'tools_build: tools/$(1):' > $(2).tools_build.log; } && \
+	exec 2>> $(2).tools_build.log &&) \
+	$(MAKE) $(output-sync) -C $(toolsdir)/$(1) $(3) && \
+	$(if $(dry-run),:,printf '%s' '$(build-key)' > $(2)/.tools_build) || \
+	{ echo >&2 "tools_build: tools/$(1) failed to build; set CONFIG_$(5)=n to skip it"; false; }
+endef
+
+# A file with nothing after its first line has nothing to show. A file is
+# removed once it was read and shown; failing to do that fails the build.
+PHONY += __tools_report
+__tools_report:
+	$(Q)[ -d $(outdir) ] || exit 0; set -f; \
+	logs=$$(find $(outdir) -name '*.tools_build.log') && \
+	logs=$$(printf '%s\n' $$logs | sort) || exit 1; ret=0; \
+	for log in $$logs; do \
+		size=$$(wc -c < "$$log") && header=$$(head -n 1 "$$log") || { ret=1; continue; }; \
+		[ $$((size)) -le $$(($${#header} + 1)) ] || cat "$$log" >&2 || { ret=1; continue; }; \
+		rm -f "$$log" || ret=1; \
+	done; exit $$ret
+
+# Programs in tools/<name>, which track their own header dependencies
+tools-$(CONFIG_TOOLS_BUILD_BOOTCONFIG)	+= bootconfig
+tools-$(CONFIG_TOOLS_BUILD_COUNTER)	+= counter
+tools-$(CONFIG_TOOLS_BUILD_DMA)		+= dma
+tools-$(CONFIG_TOOLS_BUILD_GPIO)	+= gpio
+tools-$(CONFIG_TOOLS_BUILD_HV)		+= hv
+tools-$(CONFIG_TOOLS_BUILD_IIO)		+= iio
+tools-$(CONFIG_TOOLS_BUILD_SPI)		+= spi
+tools-$(CONFIG_TOOLS_BUILD_USB)		+= usb
+
+tool-targets := $(addprefix tool-,$(tools-y))
+
+__tools_build: $(tool-targets)
+
+PHONY += $(tool-targets)
+$(tool-targets): tool-%: FORCE
+	$(call build,$*,$(outdir)/$*,O=$(outdir)/$* CC='$(call escsq,$(tools-cc))',,TOOLS_BUILD_$(shell echo $* | tr a-z A-Z))
+
+PHONY += FORCE
+FORCE:
+
+.PHONY: $(PHONY)
-- 
2.53.0

