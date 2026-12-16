Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797397498;
	b=5hA6v73uGs+L07ZlFmru+NKBfa1or6xziwXNZPgC+Eft5aAJMqOGJnxuRE/xo7D0R/eO
	 oevTD/PhCgMMRn09oA3OoQGnjHRfyrLyE0i3MR5OB7GhHXBlF+/ReTjOpc+FLy5PeebGY
	 tgFY3Xd0CtmYatfOYrZVXOstxBEcJc9ZJoUy53+dD0Z6EH/GCs4+31AagNBGqdvCGzUw+
	 D8xhvLpm6V0vEoRA4Xf2vM+zPFHOPvDdF40tdvaLhOZTv4/vHMUA80lawx6XYl2E+cpJH
	 hOJdrXv/vVpA6xbVjIPdLwFHwQmBb/Yw0cmcCaPE4+DS99tLRJzhc30uKaNQICMADIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=oLdSXs6xamGy3rSH/Lfa5q20Itkxi9sNlB8mAZT1Jds=;
	b=sMc3G5lUbGPIQxA/L6/B6KT4Lmh7T5TnwNZRwGodOWqsbHIcS4ZIlw25t9zYjM5VqnZN
	 jJuLUxI8kpSyGoknbhXIxm3gviZ2SrrGfM9TnhXGmgstqQ9hYWbRP+Qa4dW9jhkUYTYwe
	 iD+f1YqQE9Geo3PvA9GfDOnDkKJqd4xHOfC3B9kOTQPaRC6WPnVLv4+py2tZDVVHxQb+f
	 /kaJI41LURXgrTTRyyhq3epOuyghVwoZSNK4qPhT2v9PsrZ/ZFzmXHPlL0tV30kjLZJ6K
	 RCXcHp1o7eUFpxUnhg9XeLrCxlX5RoVK7qQaP+okpyyFz47ZCUNPe53XhLg1DfMdsfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CrYPKSmv;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFD6F606A32F
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 05:04:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFD6F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CrYPKSmv
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5f5190fso907257c88.1
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 21:04:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797397497; x=1798002297; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oLdSXs6xamGy3rSH/Lfa5q20Itkxi9sNlB8mAZT1Jds=;
        b=CrYPKSmveEr+UryEWaz9He6UUU8WiWm78ngcuHTkqc1sF3dA7cf0Z0moazJR35euxs
         GUMfvy2z6Cq3WzOm7XjJ4opAf3ltyUe7NvyaiKZRcxNsLFcMSEKO6QXSFwaV8NMMFEad
         PXNZ15nV6t+F4Q0nSOEviilJLI9M9/hXGnvwJ84cyComfthg3OuL1gczn7ru3SydGOoe
         2X0fLaHPVXq2xj7QFLD7nDRzbjIRuDpb72SuC0UYW3KbxUKHgJnsa8X6+sNekBcQLDYk
         glZWclCOnaY5qQ2psOwWVCMQnmAMnkoJfA6xQW3j/3yh9ViRBPGR1kTR5ZEy/i7whvEs
         NiMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797397497; x=1798002297;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oLdSXs6xamGy3rSH/Lfa5q20Itkxi9sNlB8mAZT1Jds=;
        b=nQUt2/HLsDNnzutLZSQHb20YQvYqE0tZ7Cl0vnPy5ABlA6d35PWXqlDzF2mI89/mnP
         piABNPDHDqcKPrNTYi/IcjK66/0SKaW4e19XPAANyWRbZjs2JqqTmBHEkXqIh3f0b/UW
         BzLrfTyKMYphQYSTnrmOdAimRGm0wP7PV1OhmKHbrvWmfIdqFPSRD0GMcaHBaEVcjN/O
         HwecSGOfjdyA8Sxsm19z5xORzTdzEnNXPZvzzbIW+4aD7ocurbp9ARVJw9ZwvQH0EAYf
         niL2kIAQTX0OZ6P8qrv9dj4vYQacDKxejAz2AIGU9v+l+ilNfl/d0slkjEODRR8YrQKv
         asvA==
X-Forwarded-Encrypted: i=1; AL+hErHkoy2NdNyjbzp9ZFYZ7Zz7hHZrA/B18kvFDWwxdpmzzSO5gxdrn2o9d7kEI2YxRkUD+V5Z42VZfeo+TEFtZ1qL@vger.kernel.org
X-Gm-Message-State: AB4q+uGMbKkuiPQGvekAPckSDa4gO2b+PgdsDKR38AwlxL5XDerIaFuB
	GqZBcT/92o8p/noajuZJ+6UK4T29nOOWZze0fpP3S7KAKb/l8CX/AYtekeEFEN/OehzbNvOGVSO
	5dwIxlIBRRQ==
X-Received: from dlbvg16.prod.google.com ([2002:a05:7022:7f10:b0:1b7:7b0c:d9ed])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7023:e48:10b0:1b2:32e1:3bb4
 with SMTP id a92af1059eb24-1b85a28f5admr1663647c88.18.1797397496479; Tue, 15
 Dec 2026 21:04:56 -0800 (PST)
Date: Tue, 15 Dec 2026 21:04:46 -0800
In-Reply-To: <20261216050448.4104876-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216050448.4104876-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216050448.4104876-2-irogers@google.com>
Subject: [PATCH v6 1/3] perf build: Add libnvme feature detection
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>
Cc: Christoph Hellwig <hch@infradead.org>, Daniel Wagner <dwagner@suse.de>, Yuzhuo Jing <yuzhuo@google.com>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Tomas Glozar <tglozar@redhat.com>, Michael Jeanson <mjeanson@efficios.com>, 
	Dmitrii Dolgov <9erthalion6@gmail.com>, Alexandre Chartre <alexandre.chartre@oracle.com>, 
	Leo Yan <leo.yan@arm.com>, German Gomez <german.gomez@arm.com>, 
	Anubhav Shelat <ashelat@redhat.com>, linux-perf-users@vger.kernel.org, 
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Introduce a feature check for libnvme using pkg-config so that the
tool-provided NVMe PMU can be conditionally compiled when libnvme (1.4+
with FDP, ZNS, multipath path, Endurance Group identify, and NVMe status
helpers) is available.

Add libnvme to FEATURE_DISPLAY and FEATURE_DUMP_EXTRA (omitting it from
FEATURE_TESTS_BASIC and FEATURE_TESTS_EXTRA so test-all.bin fast-path
builds and NO_LIBNVME=1 feature dumps do not falsely force
feature-libnvme=1), and invoke $(call feature_check,libnvme) under
ifndef NO_LIBNVME in tools/perf/Makefile.config. Pass --static to
pkg-config when LDFLAGS contains -static and query $(PKG_CONFIG) in
tools/build/feature/Makefile so both static perf builds and standalone
feature builds link cleanly.

Wire HAVE_LIBNVME_SUPPORT / NO_LIBNVME into builtin-check.c,
Documentation/perf-check.txt, Makefile.perf, tests/make, and
scripts/install-build-deps.sh.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/build/Makefile.feature             |  1 +
 tools/build/feature/Makefile             |  4 +++
 tools/build/feature/test-libnvme.c       | 37 ++++++++++++++++++++++++
 tools/perf/Documentation/perf-check.txt  |  1 +
 tools/perf/Makefile.config               | 16 +++++++++-
 tools/perf/Makefile.perf                 |  2 ++
 tools/perf/builtin-check.c               |  1 +
 tools/perf/scripts/install-build-deps.sh |  6 ++++
 tools/perf/tests/make                    |  4 ++-
 9 files changed, 70 insertions(+), 2 deletions(-)
 create mode 100644 tools/build/feature/test-libnvme.c

diff --git a/tools/build/Makefile.feature b/tools/build/Makefile.feature
index c010049d9720..3227f8c1d9b5 100644
--- a/tools/build/Makefile.feature
+++ b/tools/build/Makefile.feature
@@ -144,6 +144,7 @@ FEATURE_DISPLAY ?=              \
          libdw                  \
          glibc                  \
          libelf                 \
+         libnvme                \
          libnuma                \
          numa_num_possible_cpus \
          python-module          \
diff --git a/tools/build/feature/Makefile b/tools/build/feature/Makefile
index 359da8b98bc5..e64f61539655 100644
--- a/tools/build/feature/Makefile
+++ b/tools/build/feature/Makefile
@@ -25,6 +25,7 @@ FILES=                                          \
          test-cxa-demangle.bin                  \
          test-libcap.bin			\
          test-libelf.bin                        \
+         test-libnvme.bin                       \
          test-libelf-getphdrnum.bin             \
          test-libelf-gelf_getnote.bin           \
          test-libelf-getshdrstrndx.bin          \
@@ -148,6 +149,9 @@ $(OUTPUT)test-libcap.bin:
 $(OUTPUT)test-libelf.bin:
 	$(BUILD) -lelf
 
+$(OUTPUT)test-libnvme.bin:
+	$(BUILD) $(shell $(PKG_CONFIG) --libs --cflags libnvme 2>/dev/null)
+
 $(OUTPUT)test-eventfd.bin:
 	$(BUILD)
 
diff --git a/tools/build/feature/test-libnvme.c b/tools/build/feature/test-libnvme.c
new file mode 100644
index 000000000000..dff60c186468
--- /dev/null
+++ b/tools/build/feature/test-libnvme.c
@@ -0,0 +1,37 @@
+// SPDX-License-Identifier: (LGPL-2.1 OR BSD-2-Clause)
+#include <stdbool.h>
+#include <stddef.h>
+#include <libnvme.h>
+
+int main(void)
+{
+	struct nvme_fdp_stats_log fdp_log;
+	struct nvme_zns_changed_zone_log zns_log;
+	struct nvme_id_endurance_group_list eg_list;
+	struct nvme_id_ns id_ns;
+	nvme_root_t r = nvme_scan(NULL);
+
+	if (r) {
+		nvme_host_t h = nvme_first_host(r);
+		nvme_subsystem_t s = h ? nvme_first_subsystem(h) : NULL;
+		nvme_ctrl_t c = s ? nvme_subsystem_first_ctrl(s) : NULL;
+		nvme_ns_t n = c ? nvme_ctrl_first_ns(c) : NULL;
+		nvme_path_t p = c ? nvme_ctrl_first_path(c) : NULL;
+		int ret;
+
+		if (!n && p)
+			n = nvme_path_get_ns(p);
+
+		if (n && nvme_ns_get_csi(n) == NVME_CSI_ZNS) {
+			nvme_get_log_zns_changed_zones(-1, nvme_ns_get_nsid(n), true, &zns_log);
+			nvme_get_log_fdp_stats(-1, 1, 0, sizeof(fdp_log), &fdp_log);
+		}
+		ret = nvme_identify_endurance_group_list(-1, 0, &eg_list);
+		if (ret > 0 && nvme_status_get_type(ret) == NVME_STATUS_TYPE_NVME &&
+		    nvme_status_code_type(nvme_status_get_value(ret)) == NVME_SCT_GENERIC &&
+		    nvme_status_code(nvme_status_get_value(ret)) == NVME_SC_FDP_DISABLED)
+			nvme_identify_ns(-1, 1, &id_ns);
+		nvme_free_tree(r);
+	}
+	return 0;
+}
diff --git a/tools/perf/Documentation/perf-check.txt b/tools/perf/Documentation/perf-check.txt
index 1406a41c5d09..98949c5ca1ec 100644
--- a/tools/perf/Documentation/perf-check.txt
+++ b/tools/perf/Documentation/perf-check.txt
@@ -57,6 +57,7 @@ feature::
                 libelf                  /  HAVE_LIBELF_SUPPORT
                 libLLVM                 /  HAVE_LIBLLVM_SUPPORT
                 libnuma                 /  HAVE_LIBNUMA_SUPPORT
+                libnvme                 /  HAVE_LIBNVME_SUPPORT
                 libopencsd              /  HAVE_CSTRACE_SUPPORT
                 libpfm4                 /  HAVE_LIBPFM
                 libslang                /  HAVE_SLANG_SUPPORT
diff --git a/tools/perf/Makefile.config b/tools/perf/Makefile.config
index 576afb8ebfb6..3a319ac15ecb 100644
--- a/tools/perf/Makefile.config
+++ b/tools/perf/Makefile.config
@@ -1130,6 +1130,20 @@ ifndef NO_CAPSTONE
   endif
 endif
 
+ifndef NO_LIBNVME
+  $(call feature_check,libnvme)
+  ifeq ($(feature-libnvme), 1)
+    LIBNVME_PKG_CONFIG_FLAGS := $(if $(findstring -static,${LDFLAGS}),--static)
+    CFLAGS += -DHAVE_LIBNVME_SUPPORT $(shell $(PKG_CONFIG) $(LIBNVME_PKG_CONFIG_FLAGS) --cflags libnvme 2>/dev/null)
+    LDFLAGS += $(shell $(PKG_CONFIG) $(LIBNVME_PKG_CONFIG_FLAGS) --libs-only-L libnvme 2>/dev/null)
+    EXTLIBS += $(shell $(PKG_CONFIG) $(LIBNVME_PKG_CONFIG_FLAGS) --libs-only-l libnvme 2>/dev/null)
+    $(call detected,CONFIG_LIBNVME)
+  else
+    $(warning No libnvme found, disables NVMe PMU support, please install libnvme-dev/libnvme-devel)
+    NO_LIBNVME := 1
+  endif
+endif
+
 ifdef EXTRA_TESTS
     $(call detected,CONFIG_EXTRA_TESTS)
     CFLAGS += -DHAVE_EXTRA_TESTS
@@ -1378,7 +1392,7 @@ $(foreach feat,$(FEATURE_TESTS),$(shell echo "$(call feature_assign,$(feat))" >>
 # Features checked outside FEATURE_TESTS aren't part of the test-all fast
 # path, so they have to be checked explicitly and recorded here too,
 # otherwise a FEATURES_DUMP= build silently disables them.
-FEATURE_DUMP_EXTRA := llvm-perf rust jvmti jvmti-cmlr
+FEATURE_DUMP_EXTRA := llvm-perf rust jvmti jvmti-cmlr libnvme
 ifeq ($(FEATURES_DUMP),)
 $(foreach feat,$(FEATURE_DUMP_EXTRA),$(shell echo "$(call feature_assign,$(feat))" >> $(FEATURE_DUMP_FILENAME)))
 endif
diff --git a/tools/perf/Makefile.perf b/tools/perf/Makefile.perf
index 8e69c3570644..3597cbad5204 100644
--- a/tools/perf/Makefile.perf
+++ b/tools/perf/Makefile.perf
@@ -84,6 +84,8 @@ include ../scripts/utilities.mak
 # Define NO_CAPSTONE if you do not want libcapstone support
 # for disasm engine.
 #
+# Define NO_LIBNVME if you do not want libnvme support for the NVMe PMU.
+#
 # Define NO_LZMA if you do not want to support compressed (xz) kernel modules
 #
 # Define NO_LIBBPF if you do not want BPF support
diff --git a/tools/perf/builtin-check.c b/tools/perf/builtin-check.c
index 1e43e097e7a7..5d78ca0d5cee 100644
--- a/tools/perf/builtin-check.c
+++ b/tools/perf/builtin-check.c
@@ -50,6 +50,7 @@ struct feature_status supported_features[] = {
 	FEATURE_STATUS("libelf", HAVE_LIBELF_SUPPORT),
 	FEATURE_STATUS("libLLVM", HAVE_LIBLLVM_SUPPORT),
 	FEATURE_STATUS("libnuma", HAVE_LIBNUMA_SUPPORT),
+	FEATURE_STATUS("libnvme", HAVE_LIBNVME_SUPPORT),
 	FEATURE_STATUS("libopencsd", HAVE_CSTRACE_SUPPORT),
 	FEATURE_STATUS("python-module", HAVE_PYTHON_MODULE_SUPPORT),
 	FEATURE_STATUS("libpfm4", HAVE_LIBPFM),
diff --git a/tools/perf/scripts/install-build-deps.sh b/tools/perf/scripts/install-build-deps.sh
index 3e53c7bf0f85..10005701db03 100755
--- a/tools/perf/scripts/install-build-deps.sh
+++ b/tools/perf/scripts/install-build-deps.sh
@@ -155,6 +155,9 @@ fedora_pkg_for() {
 	libcapstone)
 		echo "capstone-devel"
 		;;
+	libnvme)
+		echo "libnvme-devel"
+		;;
 	python-module)
 		echo "python3-devel"
 		;;
@@ -314,6 +317,9 @@ debian_pkg_for() {
 	libcapstone)
 		echo "libcapstone-dev"
 		;;
+	libnvme)
+		echo "libnvme-dev"
+		;;
 	python-module)
 		echo "python3-dev"
 		;;
diff --git a/tools/perf/tests/make b/tools/perf/tests/make
index 18878132c095..c1f2db58c2a4 100644
--- a/tools/perf/tests/make
+++ b/tools/perf/tests/make
@@ -102,6 +102,7 @@ make_libunwind      := LIBUNWIND=1
 make_no_backtrace   := NO_BACKTRACE=1
 make_no_libcapstone := NO_CAPSTONE=1
 make_libcapstone_dlopen := LIBCAPSTONE_DLOPEN=1
+make_no_libnvme     := NO_LIBNVME=1
 make_no_libnuma     := NO_LIBNUMA=1
 make_no_libbionic   := NO_LIBBIONIC=1
 make_no_libbpf	    := NO_LIBBPF=1
@@ -138,7 +139,7 @@ make_minimal        += NO_DEMANGLE=1 NO_LIBELF=1 NO_BACKTRACE=1
 make_minimal        += NO_LIBNUMA=1 NO_LIBBIONIC=1 NO_LIBDW=1
 make_minimal        += NO_LIBBPF=1
 make_minimal        += NO_SDT=1 NO_JVMTI=1 NO_LIBZSTD=1
-make_minimal        += NO_CAPSTONE=1
+make_minimal        += NO_CAPSTONE=1 NO_LIBNVME=1
 
 override FEATURE_OUTPUT := $(shell mktemp -d)
 ifeq ($(FEATURE_OUTPUT),)
@@ -237,6 +238,7 @@ run += make_libunwind
 run += make_no_backtrace
 run += make_no_libcapstone
 run += make_libcapstone_dlopen
+run += make_no_libnvme
 run += make_no_libnuma
 run += make_no_libbionic
 run += make_no_libbpf
-- 
2.56.1.987.g2ec0ab4260-goog

