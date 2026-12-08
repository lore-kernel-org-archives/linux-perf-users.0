Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763113;
	b=yDSF98idc7CexalmLlQZS1Kk4pPZL3LX6cYI2w3wTt12HSW0JoUKDv3lOmCiUzd7pjjY
	 SHmRKtoCJr356iTUChkUHSb1TWM0e4UjNyzYxreR0KeW0xDZi3Mz5OWnbm2vzQeIFlEIc
	 ZeZSSDeZmJMyagysbcn9hEPn65s9M8FIcc1MqtnvqK93XYEL2P8jYuUbfqOKHqaYMz4d/
	 CtqqgLm0Anoa2fCsY82Ro1I/dAbGfjw1EwWBR8BSa2NjYkABQu3KS9lZC9WHmH0nQ7jtx
	 R9YKb8aNnqvBKt9jwEZz3PglcWJ6Y+xqB/AtSTYUCCfszkpFzT2QJDaDSFJOFbmTTEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763113;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=2W1yoj9tN+7VnBBZsCuDAZFXmRTSZX/hUHl7kLGGr2g=;
	b=zju9/I4Otrxbb6ncQjsG0RHTtUPGXP1ttb+Os5muq1Tv4Oj6i2pMcs9l2JdBFU7z9h9F
	 1M+j5z5DEYejvd8oIq4hk6D2fwTXlKNefbh82UapkUkNWjAU1TawGjQVqHPtJzlSJ0S/j
	 BBvHJy9g8+ochmUVVrb4Qd5Rm4r2OVPbCBtLrbrz5HUjY6NS3903nBFhdQemnJKeGMBI2
	 hwWUjXGPaVYrjE43rssC8EPUrl2CYSaq7eJeBsJ8Wtw6xjivF/JoZO+oLq3Q45Mnflyw9
	 /4ys3qOnFmm09RAehuZ+v5o/5YZwxHE34wWR/RaWoPqCDcIy0yXwuk6BKemj8yvFBmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XksvOIfU;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D4DD606A334
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 20:51:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D4DD606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XksvOIfU
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33713e5e6daso336859eec.0
        for <linux-perf-users@vger.kernel.org>; Tue, 08 Dec 2026 12:51:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796763112; x=1797367912; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2W1yoj9tN+7VnBBZsCuDAZFXmRTSZX/hUHl7kLGGr2g=;
        b=XksvOIfU9GquRTGvShnIAZHEGNIBhCcFpIhaMHWozKYs8xmtpfwuiV+Mv5adblxJ+a
         /gwcYQuJzUNhAYcdr0OLiIugOzS+X33tX4rgar4kLmmyT+n58hJAvgWZYNAj6qjCAF6b
         1Fk4GfIPe2NMfdFCxOJt2mWw7uPY0HPeV7ZbsXPc84vOvda2r5l4ntVJSayq4AInyNq0
         DK0Z6NSCxQtC2zelobrrBOp3bCl/iq4cfwbtokttjfPgVUk88edMzMljmwneKRieKMKx
         WSdPLNQbjb1VcKGl1spdmzrPNvmPnBjRb6C/LsM7n024vxGFLOsap7AyKNyPNBMDOTop
         Va5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796763112; x=1797367912;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2W1yoj9tN+7VnBBZsCuDAZFXmRTSZX/hUHl7kLGGr2g=;
        b=0t8bBcrWnjYzjgjc+YQ1bCN6xCjMG7/Qq6+8SutE1TuwVc3fkRygQ/rqgbnNEh09+J
         fWJ0LhAk3UK34lMSkyWUD6zwQeGtGUeisHj5y59UtCH/ZOrzNXg6vc+mA7wTR/qzgyJF
         zVRo38ay9sr24k/Ykxu2kCSYStICmxnw8cGqjg+9gkLgd1WnqJE2InNz7L18/Z/KG0cV
         A7PQtahLvfFb2B37G6t0vZgFDFtEzsipXBdmjt/Gc5hW0y7YbdKKRmhP8hhMDhMq256M
         4w8mFKh9MXAF9PCmGtkWm4NP3/neA1F5OhdbuVszdpnYe8m6CJ8R5uegS1CrS4TuPADM
         qjCQ==
X-Forwarded-Encrypted: i=1; AL+hErE2ShEDGIfRDL2YEmvauKuQZNUbhCV6j8UwjQadEZEU5fKN/G6vGtgUXKYyRB/cf682I8WPQ4Pz94DL0dflViTQ@vger.kernel.org
X-Gm-Message-State: AB4q+uEhU99n1oSg/Hp8gq7ZJHGdW/cXo/tFncUSEvocllxr/dbTzyxq
	j6ZXSz3wKlh104L4VbFmZd8G8kbfcRvevD4Cz5rQ4l0PovArATKYhGu9C2Pzp5L7FFTSbud8qR1
	GtaaZhf9ROw==
X-Received: from dycoi2.prod.google.com ([2002:a05:7301:da82:b0:385:900:c492])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:2213:10b0:376:b957:c08
 with SMTP id 5a478bee46e88-389bc5ab91dmr483387eec.9.1796763111682; Tue, 08
 Dec 2026 12:51:51 -0800 (PST)
Date: Tue,  8 Dec 2026 12:48:59 -0800
In-Reply-To: <20261208204900.2063768-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208204900.2063768-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208204900.2063768-11-irogers@google.com>
Subject: [PATCH v3 10/11] perf build: Depend on lib*-headers instead of
 archives in prepare
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

All five internal tools/lib libraries (libapi, libbpf, libperf,
libsubcmd, and libsymbol) expose standalone install_headers targets that
install (and for libbpf, generate bpf_helper_defs.h) headers without
compiling any C objects. Previously, tools/perf/Makefile.perf made the
prepare target depend on the full $(LIBAPI), $(LIBPERF), $(LIBSUBCMD),
and $(LIBBPF) archives, made $(LIBPMU_EVENTS_IN) depend on $(LIBPERF),
and made $(LIBPERF_UTIL_IN) and $(LIBPERF_BENCH_IN) depend on
$(LIBSYMBOL) (since commit 96e808e5671d ("perf build: Move libsymbol
dependency out of prepare step")), serializing compilation of perf's
objects and pmu-events behind library compilation even though
compilation only needs headers.

Split out phony libapi-headers, libbpf-headers, libperf-headers,
libsubcmd-headers, and libsymbol-headers targets that run only
install_headers, and have each $(LIB*) archive target depend on its
corresponding lib*-headers target (removing install_headers from the
archive recipe so headers are installed once without racing):
- Make prepare depend on libapi-headers, libperf-headers,
  libsubcmd-headers, libsymbol-headers, and (under LIBBPF_STATIC)
  libbpf-headers.
- Make $(LIBPMU_EVENTS_IN) depend on libperf-headers instead of
  $(LIBPERF) so pmu-events generation and compilation start immediately
  in parallel with libperf and bpf-skel-prepare.
- Remove $(LIBSYMBOL) from $(LIBPERF_BENCH_IN) and $(LIBPERF_UTIL_IN)
  now that prepare provides libsymbol-headers (which also fixes
  single-object builds like util/symbol.o from a clean output dir).
- Update tools/perf/bpf_skel.mak so BPF object compilation depends on
  $(LIBBPF_INCLUDE)/bpf/bpf_helper_defs.h (when $(LIBBPF) is set)
  instead of $(LIBBPF), since $(LIBBPF) is no longer built before
  util/Build and bench/Build run.

All link targets ($(OUTPUT)perf, libperf-gtk.so, perf-%, and the Python
extension) already depend on $(PERFLIBS) / $(PERFLIBS_PY), which still
depend on all full library archives.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/Makefile.perf | 63 +++++++++++++++++++++++++++++-----------
 tools/perf/bpf_skel.mak  |  2 +-
 2 files changed, 47 insertions(+), 18 deletions(-)

diff --git a/tools/perf/Makefile.perf b/tools/perf/Makefile.perf
index 636093fdb435..ca2e63e0bd60 100644
--- a/tools/perf/Makefile.perf
+++ b/tools/perf/Makefile.perf
@@ -619,7 +619,7 @@ build := -f $(srctree)/tools/build/Makefile.build dir=. obj
 $(PERF_IN): prepare FORCE
 	$(Q)$(MAKE) $(build)=perf
 
-$(LIBPMU_EVENTS_IN): FORCE $(LIBPERF)
+$(LIBPMU_EVENTS_IN): FORCE libperf-headers
 	$(Q)$(MAKE) -f $(srctree)/tools/build/Makefile.build dir=pmu-events obj=pmu-events
 
 $(LIBPMU_EVENTS): $(LIBPMU_EVENTS_IN)
@@ -627,7 +627,7 @@ $(LIBPMU_EVENTS): $(LIBPMU_EVENTS_IN)
 
 # The $(LIBPERF_UTIL) dependency is to ensure bpftool and vmlinux.h
 # aren't racily built for bench/bpf_skel/bench_uprobe.bpf.c
-$(LIBPERF_BENCH_IN): FORCE prepare $(LIBSYMBOL) | $(LIBPERF_UTIL)
+$(LIBPERF_BENCH_IN): FORCE prepare | $(LIBPERF_UTIL)
 	$(Q)$(MAKE) $(build)=perf-bench
 
 $(LIBPERF_BENCH): $(LIBPERF_BENCH_IN)
@@ -645,7 +645,7 @@ $(LIBPERF_UI_IN): FORCE prepare
 $(LIBPERF_UI): $(LIBPERF_UI_IN)
 	$(QUIET_AR)$(RM) $@ && $(AR) rcs $@ $<
 
-$(LIBPERF_UTIL_IN): FORCE prepare $(LIBSYMBOL)
+$(LIBPERF_UTIL_IN): FORCE prepare
 	$(Q)$(MAKE) $(build)=perf-util
 
 $(LIBPERF_UTIL): $(LIBPERF_UTIL_IN)
@@ -752,12 +752,13 @@ bpf-skel-prepare:
 prepare: $(OUTPUT)PERF-VERSION-FILE \
 	arm64-sysreg-defs \
 	bpf-skel-prepare \
-	$(LIBAPI) \
-	$(LIBPERF) \
-	$(LIBSUBCMD)
+	libapi-headers \
+	libperf-headers \
+	libsubcmd-headers \
+	libsymbol-headers
 
 ifdef LIBBPF_STATIC
-prepare: $(LIBBPF)
+prepare: libbpf-headers
 endif
 
 $(OUTPUT)%.o: %.c prepare FORCE
@@ -836,46 +837,73 @@ endif
 
 $(patsubst perf-%,%.o,$(PROGRAMS)): $(wildcard */*.h)
 
-$(LIBAPI): FORCE | $(LIBAPI_OUTPUT)
+libapi-headers: | $(LIBAPI_OUTPUT)
 	$(Q)$(MAKE) -C $(LIBAPI_DIR) O=$(LIBAPI_OUTPUT) \
 		OUTPUT=$(LIBAPI_OUTPUT)/ DESTDIR=$(LIBAPI_DESTDIR) prefix= subdir= \
-		$@ install_headers
+		install_headers
+
+$(LIBAPI): libapi-headers FORCE | $(LIBAPI_OUTPUT)
+	$(Q)$(MAKE) -C $(LIBAPI_DIR) O=$(LIBAPI_OUTPUT) \
+		OUTPUT=$(LIBAPI_OUTPUT)/ DESTDIR=$(LIBAPI_DESTDIR) prefix= subdir= \
+		$@
 
 $(LIBAPI)-clean:
 	$(call QUIET_CLEAN, libapi)
 	$(Q)$(RM) -r -- $(LIBAPI_OUTPUT)
 
-$(LIBBPF): FORCE | $(LIBBPF_OUTPUT)
+ifdef LIBBPF_STATIC
+libbpf-headers: | $(LIBBPF_OUTPUT)
 	$(Q)$(MAKE) -C $(LIBBPF_DIR) FEATURES_DUMP=$(FEATURE_DUMP_EXPORT) \
 		O= OUTPUT=$(LIBBPF_OUTPUT)/ DESTDIR=$(LIBBPF_DESTDIR) prefix= subdir= \
-		EXTRA_CFLAGS="-fPIC $(EXTRA_CFLAGS)" $@ install_headers
+		install_headers
+
+$(LIBBPF): libbpf-headers FORCE | $(LIBBPF_OUTPUT)
+	$(Q)$(MAKE) -C $(LIBBPF_DIR) FEATURES_DUMP=$(FEATURE_DUMP_EXPORT) \
+		O= OUTPUT=$(LIBBPF_OUTPUT)/ DESTDIR=$(LIBBPF_DESTDIR) prefix= subdir= \
+		EXTRA_CFLAGS="-fPIC $(EXTRA_CFLAGS)" $@
+endif
 
 $(LIBBPF)-clean:
 	$(call QUIET_CLEAN, libbpf)
 	$(Q)$(RM) -r -- $(LIBBPF_OUTPUT)
 
-$(LIBPERF): FORCE | $(LIBPERF_OUTPUT)
+libperf-headers: | $(LIBPERF_OUTPUT)
 	$(Q)$(MAKE) -C $(LIBPERF_DIR) O=$(LIBPERF_OUTPUT) \
 		OUTPUT=$(LIBPERF_OUTPUT)/ DESTDIR=$(LIBPERF_DESTDIR) prefix= subdir= \
-		$@ install_headers
+		install_headers
+
+$(LIBPERF): libperf-headers FORCE | $(LIBPERF_OUTPUT)
+	$(Q)$(MAKE) -C $(LIBPERF_DIR) O=$(LIBPERF_OUTPUT) \
+		OUTPUT=$(LIBPERF_OUTPUT)/ DESTDIR=$(LIBPERF_DESTDIR) prefix= subdir= \
+		$@
 
 $(LIBPERF)-clean:
 	$(call QUIET_CLEAN, libperf)
 	$(Q)$(RM) -r -- $(LIBPERF_OUTPUT)
 
-$(LIBSUBCMD): FORCE | $(LIBSUBCMD_OUTPUT)
+libsubcmd-headers: | $(LIBSUBCMD_OUTPUT)
+	$(Q)$(MAKE) -C $(LIBSUBCMD_DIR) O=$(LIBSUBCMD_OUTPUT) \
+		OUTPUT=$(LIBSUBCMD_OUTPUT)/ DESTDIR=$(LIBSUBCMD_DESTDIR) prefix= subdir= \
+		install_headers
+
+$(LIBSUBCMD): libsubcmd-headers FORCE | $(LIBSUBCMD_OUTPUT)
 	$(Q)$(MAKE) -C $(LIBSUBCMD_DIR) O=$(LIBSUBCMD_OUTPUT) \
 		OUTPUT=$(LIBSUBCMD_OUTPUT)/ DESTDIR=$(LIBSUBCMD_DESTDIR) prefix= subdir= \
-		$@ install_headers
+		$@
 
 $(LIBSUBCMD)-clean:
 	$(call QUIET_CLEAN, libsubcmd)
 	$(Q)$(RM) -r -- $(LIBSUBCMD_OUTPUT)
 
-$(LIBSYMBOL): FORCE | $(LIBSYMBOL_OUTPUT)
+libsymbol-headers: | $(LIBSYMBOL_OUTPUT)
+	$(Q)$(MAKE) -C $(LIBSYMBOL_DIR) O=$(LIBSYMBOL_OUTPUT) \
+		OUTPUT=$(LIBSYMBOL_OUTPUT)/ DESTDIR=$(LIBSYMBOL_DESTDIR) prefix= subdir= \
+		install_headers
+
+$(LIBSYMBOL): libsymbol-headers FORCE | $(LIBSYMBOL_OUTPUT)
 	$(Q)$(MAKE) -C $(LIBSYMBOL_DIR) O=$(LIBSYMBOL_OUTPUT) \
 		OUTPUT=$(LIBSYMBOL_OUTPUT)/ DESTDIR=$(LIBSYMBOL_DESTDIR) prefix= subdir= \
-		$@ install_headers
+		$@
 
 $(LIBSYMBOL)-clean:
 	$(call QUIET_CLEAN, libsymbol)
@@ -1129,6 +1157,7 @@ FORCE:
 .PHONY: clean config-clean strip
 .PHONY: shell_compatibility_test please_set_SHELL_PATH_to_a_more_modern_shell
 .PHONY: .FORCE-PERF-VERSION-FILE TAGS tags cscope FORCE prepare bpf-skel-prepare
+.PHONY: libapi-headers libbpf-headers libperf-headers libsubcmd-headers libsymbol-headers
 .PHONY: python_perf_target
 
 endif # force_fixdep
diff --git a/tools/perf/bpf_skel.mak b/tools/perf/bpf_skel.mak
index 7b7edf506509..e19ba8a49ee3 100644
--- a/tools/perf/bpf_skel.mak
+++ b/tools/perf/bpf_skel.mak
@@ -95,7 +95,7 @@ else
 endif
 
 # Consolidated Pattern rule for $(dir)/bpf_skel/
-$(SKEL_TMP_OUT)/%.bpf.o: $(srctree)/tools/perf/$(dir)/bpf_skel/%.bpf.c $(LIBBPF) $(VMLINUX_H) $(OUTPUT)PERF-VERSION-FILE util/bpf_skel/perf_version.h
+$(SKEL_TMP_OUT)/%.bpf.o: $(srctree)/tools/perf/$(dir)/bpf_skel/%.bpf.c $(if $(LIBBPF),$(LIBBPF_INCLUDE)/bpf/bpf_helper_defs.h) $(VMLINUX_H) $(OUTPUT)PERF-VERSION-FILE util/bpf_skel/perf_version.h
 	$(call rule_mkdir)
 	$(QUIET_BPF_CC)
 	$(Q)$(BPF_CC) -g -O2 \
-- 
2.56.1.987.g2ec0ab4260-goog

