Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291881;
	b=U40RMbAf/HlOjQetWgEBvSr0Ynwk4j4GinI4O7wx++VEC36yue305p9AtGSJI+aeKNjk
	 qytXCQayE2lYhTTHFI11RCsq+/8T9kIOEGxCRWlsfY8EHGSt2B4LhJPsWRONy9Frz2QNS
	 uZidaHFAkXP0rcZcOi1EOWIEqT0oKVd8QgOzZzVke70Gsaq9MGVtEqoEWWV0H/Fl26Vaj
	 vumbSbODZoS+/mmQQbKlYy1pbZY+cO99BskCT1WPv32I382jRCcMTrbA4kH55UO3xaicy
	 YOyLZzyr2ocEe506VM3Wbla4eXTncMiYMfVDEgt2Ay4U4n1rELrXpyo49CD4xT5m2+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=AXogB97E1FPLvRipGCoLYufJOCGgc1suuQ/3pj3jSCc=;
	b=ZnECSfMHP5QgdhvAg7dtbGt3Vsbh33VMhIURyL4S9B7m5ATKYQpl9R0WRjr0n+4hwA0E
	 L7+MHQk83I3zKcLKghmJ+CNn24ytnIzP2CRqjKjMNwnSuqtV3aEQBC+3CcT1+ESMUCbBX
	 6/mOxrc8X+3OJe0pTT2liRKq9/owG5QsQV0hDTrKPXMjr6scD8aSZkVthr8J8PrYE3ODF
	 dUqYRBNSMca8m507WYIgDzjVdRO7L1XG/ovyKYPioTqP5QGQw2xOA3nZuHazwaRYZMw7N
	 OAu4lRts51jkVnwlcQPViUfbZrk4wUM4DEd+je8jU/unV29gCkDEntKAOyAn3y0YLXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gMYq3Dzp;
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6081C606A331
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 23:44:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6081C606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gMYq3Dzp
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5cd9ff1caso34251c88.1
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:44:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291880; x=1797896680; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AXogB97E1FPLvRipGCoLYufJOCGgc1suuQ/3pj3jSCc=;
        b=gMYq3DzpxzZ/XEh4W7lVrPJ5gejNGD9FalZQgx2gcbnAsZqON8pf1OXo/cq0M7ZURW
         Vb11DeohxXy5d82OIKG1z0Ye8daLEe7yHFu3/rZ8YTsZWaR8tQrTUUSc9EBzCODAWu6h
         8HmslIjTOuSxDlfe4Zh+TirJEs+04IJ/Igu3+gZnGcIY5cXWoHdjlJ2sd3EV+kn9LhW2
         J9NeOz9O4dm3uqddT0KQIKM381yyRCUE4IljPtILWnYHs8TPMHi1UCwmARxvWXsKQ19z
         SOqKVjhWGOSujXQHO15cHKgj3vxpN2CsZATH3nwt7buMreVg4L7ebD78WDGGOIBp2j6x
         0RmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291880; x=1797896680;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AXogB97E1FPLvRipGCoLYufJOCGgc1suuQ/3pj3jSCc=;
        b=UfaPyz7NM/XjaxvJ0elrRskq4N/cFq4zUGpGSitN9LvDdc67uNO/lT7WU6gyoZ0o9m
         B1j3aNxctr/58NNJNf1VIMRm0EcTwP7i202AOt1iAK4DwcA7I4FyGMVsN+qkAotNn6Ml
         0CgJ4Alo9hBOnOx+lIkpzFOCD1qr5lbDR5bbcDaFX4LrVdZTDAPCewkFuCwscqYLYnsq
         d9aI/en6tZDHx7QAOW35vsF+ImHYQauYpl0LAjOTzvoIFtvP+fKKACUBBQIcYDtwZgWO
         Wv+xGlZZ9ESA7qlUIG4t35WDqMH7KIFtQuV1oB43jpPv3TTnIpQEwuaUT/ToL2ShEWU+
         rWYg==
X-Forwarded-Encrypted: i=1; AL+hErGtnLeWWzz2QWp4Lj+S+NTz1MpDwgvfMDUeKnWIm8e2zMY4nYVzGNXjtAMRyjU2zIh+JpxvvpaBDvFkI5eG1tR1@vger.kernel.org
X-Gm-Message-State: APuU4Z+mu1OEJ3MZleIpneYyvIWt2gMZitxbP3ELmK5mAa4k3R5sx5t+
	DmDtUE67od/UaynOYkUw62EDkwpJ6wcp3AJbwI1/xuxA8RdiFnlPxYXnwVdMT2bR+Nwdl9pGEIp
	JG0ZfWOM0IQ==
X-Received: from dled7-n2.prod.google.com ([2002:a05:701b:42c7:20b0:1b5:25e:958b])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:2213:b0:1b7:735d:e4e
 with SMTP id a92af1059eb24-1b78226913emr561028c88.1.1797291880177; Mon, 14
 Dec 2026 15:44:40 -0800 (PST)
Date: Mon, 14 Dec 2026 15:44:33 -0800
In-Reply-To: <20261214234435.2843203-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214234435.2843203-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214234435.2843203-2-irogers@google.com>
Subject: [PATCH v5 1/3] perf build: Add libnvme feature detection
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
with FDP and ZNS APIs) is available.

Add libnvme to FEATURE_TESTS_EXTRA, FEATURE_DISPLAY, and
FEATURE_DUMP_EXTRA, and invoke $(call feature_check,libnvme) under
ifndef NO_LIBNVME in tools/perf/Makefile.config so hosts without
libnvme-dev/libnvme-devel preserve the test-all.bin fast path while
FEATURES_DUMP= builds still record feature-libnvme. Pass --static to
pkg-config when LDFLAGS contains -static and query $(PKG_CONFIG) in
tools/build/feature/Makefile so both static perf builds and standalone
feature builds link cleanly.

Wire HAVE_LIBNVME_SUPPORT / NO_LIBNVME into builtin-check.c,
Documentation/perf-check.txt, Makefile.perf, tests/make, and
scripts/install-build-deps.sh.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/build/Makefile.feature             |  2 ++
 tools/build/feature/Makefile             |  4 ++++
 tools/build/feature/test-libnvme.c       | 24 ++++++++++++++++++++++++
 tools/perf/Documentation/perf-check.txt  |  1 +
 tools/perf/Makefile.config               | 16 +++++++++++++++-
 tools/perf/Makefile.perf                 |  2 ++
 tools/perf/builtin-check.c               |  1 +
 tools/perf/scripts/install-build-deps.sh |  6 ++++++
 tools/perf/tests/make                    |  4 +++-
 9 files changed, 58 insertions(+), 2 deletions(-)
 create mode 100644 tools/build/feature/test-libnvme.c

diff --git a/tools/build/Makefile.feature b/tools/build/Makefile.feature
index c010049d9720..b7dfc6fb822f 100644
--- a/tools/build/Makefile.feature
+++ b/tools/build/Makefile.feature
@@ -118,6 +118,7 @@ FEATURE_TESTS_EXTRA :=                  \
          hello                          \
          babeltrace2-ctf-writer         \
          libcapstone                    \
+         libnvme                        \
          libcheck                       \
          libbfd-liberty                 \
          libbfd-liberty-z               \
@@ -144,6 +145,7 @@ FEATURE_DISPLAY ?=              \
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
index 000000000000..91c9f0313322
--- /dev/null
+++ b/tools/build/feature/test-libnvme.c
@@ -0,0 +1,24 @@
+// SPDX-License-Identifier: (LGPL-2.1 OR BSD-2-Clause)
+#include <stddef.h>
+#include <libnvme.h>
+
+int main(void)
+{
+	struct nvme_fdp_stats_log fdp_log;
+	struct nvme_zns_changed_zone_log zns_log;
+	nvme_root_t r = nvme_scan(NULL);
+
+	if (r) {
+		nvme_host_t h = nvme_first_host(r);
+		nvme_subsystem_t s = h ? nvme_first_subsystem(h) : NULL;
+		nvme_ctrl_t c = s ? nvme_subsystem_first_ctrl(s) : NULL;
+		nvme_ns_t n = c ? nvme_ctrl_first_ns(c) : NULL;
+
+		if (n && nvme_ns_get_csi(n) == NVME_CSI_ZNS) {
+			nvme_get_log_zns_changed_zones(-1, nvme_ns_get_nsid(n), true, &zns_log);
+			nvme_get_log_fdp_stats(-1, 1, 0, sizeof(fdp_log), &fdp_log);
+		}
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

