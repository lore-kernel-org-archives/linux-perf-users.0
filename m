Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796523139;
	b=wU4cZ3WRkAJocFjMdDAqBZMAVftc7poKH6GJCuHYovCz5iYL3QSvACzmVdAq3N9lJmzE
	 qA+d2PnSsScNja9MUH6it0JnGDR3Js1M1bV0QD3ygL3EvPVehWyk6avwfgJXLeFMQF+IV
	 m+itd618rqOqu0TFZYWehiO1YCAFzovRVBhyr/LzzKQ0IPMTcVgC+I5tGeFWtOxpcAYZP
	 L6rj7JEoI3B7BFB3/kkxofkHf3kEekPfHWZDoGpUMTSpLcenTkowYG/jkcFaL5HDDBxVt
	 c3MfONZo8qP0WMFxJa67BQq8RX1F5zvPM2O48fOQnwDIbtZRpwTo9uk85znKto8uCIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796523139;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Um2ezlpcjmWIoXCPXdV3TI2gTpXBWATvhOwCR0gHanI=;
	b=qKPTk/Yw84Kzjti6pB7cH1BXJZlqcT8/FVIGMXyo/FHdg8iq73XotMbVMNrI/Pj+eabA
	 Ix7UXyeCXV9KWL2Ag4oL3R3KQdZFJRV6cO8XwQ9eckKe5Q4RXRufKaao7C8+3hZqReXTS
	 LCI33GJDUJ6rIMAW6+1rSQHlRrfD2o26hFXF/6uZ/Nw5+m2ON7HdeeYfBxDX6DWqCq0lb
	 XVPqFZOECzPvNeGAvH5xRGQamsld2BM9HSDCnlzUnbY/LXRLOLS+PAZ3uhsGRbB/yxw2X
	 L9HlfPBmU3lAlL6gq7g80zRs4ywKPiodItVl6kxzk0mHH8vBkmVsG09qLKgnxAtzywg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gCfDwZQ+;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B040D606A332
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 02:12:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B040D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gCfDwZQ+
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386a65fca25so3924119eec.0
        for <linux-perf-users@vger.kernel.org>; Sat, 05 Dec 2026 18:12:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796523138; x=1797127938; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Um2ezlpcjmWIoXCPXdV3TI2gTpXBWATvhOwCR0gHanI=;
        b=gCfDwZQ+RBwTHt+qAYfjrJfBamoOmhEo3zEUb84d29fXIUcAqgvSooUPNjomr9sHyL
         nCu3WmHXoXb33F76ln4HpqllmwJQ1d5LnOtS+uDxbhVJbpFTjBRp+DTiR5jNKjk6Yz2c
         xhl606ikOCI0tx1ajLRq0gTGnJlcC3f8gg7sZMnyP9rB2HfZ/zkRyvI8ZaI9pFT/hD/V
         kelXwVwixINJJZM/3JAgtF7NyAsurDEOZ73/sGSbOuFEAtR/juo7356J/udU/n5IgAYe
         g5+jFcIPg7panV+qYerOd3jH80qRN+6hyf42Pz3Smd75d2+zQFnnqjR0yQ7MWaaPtoZU
         ZAFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796523138; x=1797127938;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Um2ezlpcjmWIoXCPXdV3TI2gTpXBWATvhOwCR0gHanI=;
        b=bBWniXVbg+snrSgUoJ/zI4nHCNcz9T7+yPvA1PtCl9qznxPNsqi+u4l9ULV9i3wSR8
         t7WADtIV4aJkn7YzUAaCcOcb49TiYpLnfLsNdBH8qWzuBgLbFKQ0/ymhU/L+LYvaR4xu
         BmtL6XueroIXLTOOXCs2MTF1iQIMUlAmYDTMUIWDn6STPkt3ht7NAufQrf6ZFpsKOUPP
         g6KNG5Qalb3zVUmBhbsWUMY+c2cZpKp55n17TUa5SZ5OZSkzMGfMxCYAY+RX/5CxMmAu
         yy5NcQElYdXiV6w/6yOe2bmU/UMi67RLIi5jNLV4g0SUIBJe86vSDuMrjJ18VjKY2WET
         OFLA==
X-Forwarded-Encrypted: i=1; AL+hErGG+I3Zpf5II2gd2RwgebpXgH5TcF6dJ/4vm5E4JA4doPxR352v2nASQcXHZM0C6zRhRmbHedx2P5uyf/oGCeGw@vger.kernel.org
X-Gm-Message-State: AB4q+uGQufDC4bqJZ9qKATNnASEzU6A7WoG/AW3w/jzPG7Pk3F9zV7RJ
	K21VtWJe0Xa0+02vXaGuX04yAvCMslpkaZmIdUkjMnVZ4MaWM2NolQ07Va1cmz9pEd73YkMds1k
	wJp/NSmqHyQ==
X-Received: from dybmt11.prod.google.com ([2002:a05:7300:d58b:b0:378:1191:3e95])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:d509:b0:386:b99:8ff9
 with SMTP id 5a478bee46e88-387521c9434mr8611222eec.40.1796523137483; Sat, 05
 Dec 2026 18:12:17 -0800 (PST)
Date: Sat,  5 Dec 2026 18:11:46 -0800
In-Reply-To: <20261206021147.3036701-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206021147.3036701-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206021147.3036701-8-irogers@google.com>
Subject: [PATCH 7/8] perf build: Depend on lib*-headers instead of archives in prepare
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
index a4f9e88f40df..4e73127f08e3 100644
--- a/tools/perf/Makefile.perf
+++ b/tools/perf/Makefile.perf
@@ -613,7 +613,7 @@ build := -f $(srctree)/tools/build/Makefile.build dir=. obj
 $(PERF_IN): prepare FORCE
 	$(Q)$(MAKE) $(build)=perf
 
-$(LIBPMU_EVENTS_IN): FORCE $(LIBPERF)
+$(LIBPMU_EVENTS_IN): FORCE libperf-headers
 	$(Q)$(MAKE) -f $(srctree)/tools/build/Makefile.build dir=pmu-events obj=pmu-events
 
 $(LIBPMU_EVENTS): $(LIBPMU_EVENTS_IN)
@@ -621,7 +621,7 @@ $(LIBPMU_EVENTS): $(LIBPMU_EVENTS_IN)
 
 # The $(LIBPERF_UTIL) dependency is to ensure bpftool and vmlinux.h
 # aren't racily built for bench/bpf_skel/bench_uprobe.bpf.c
-$(LIBPERF_BENCH_IN): FORCE prepare $(LIBSYMBOL) | $(LIBPERF_UTIL)
+$(LIBPERF_BENCH_IN): FORCE prepare | $(LIBPERF_UTIL)
 	$(Q)$(MAKE) $(build)=perf-bench
 
 $(LIBPERF_BENCH): $(LIBPERF_BENCH_IN)
@@ -639,7 +639,7 @@ $(LIBPERF_UI_IN): FORCE prepare
 $(LIBPERF_UI): $(LIBPERF_UI_IN)
 	$(QUIET_AR)$(RM) $@ && $(AR) rcs $@ $<
 
-$(LIBPERF_UTIL_IN): FORCE prepare $(LIBSYMBOL)
+$(LIBPERF_UTIL_IN): FORCE prepare
 	$(Q)$(MAKE) $(build)=perf-util
 
 $(LIBPERF_UTIL): $(LIBPERF_UTIL_IN)
@@ -746,12 +746,13 @@ bpf-skel-prepare:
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
@@ -809,46 +810,73 @@ endif
 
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
@@ -1103,6 +1131,7 @@ FORCE:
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
2.56.1.915.g69d5ec7298-goog

