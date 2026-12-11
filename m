Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796956208;
	b=pmiDtAdwJ/pvDGhFdluWCqUyRMh/eY6rXSU0rTH7KqwfFCMxmK680fpW50jyZ0de1ZWa
	 0fwtKbVm4qeRLg2+o2vqvzo7WK//bIMdk6PxXGLkf72OuttPOYblFTprk/imc3XW+ht/i
	 Q//qAdwhJoUOB+YIDAdqiyRtQgrnIgVVmpXt+v88oiIU8QxmanNe7+V0/SV3IvOiCHp5Z
	 Ds7UNzfjNsAdOKvlf3i+nzA9bjcsNeeSx+O2l5xzAQDSUFmyClu5HaGHUSrUHZiQbn/+d
	 vyk8hlQ8Eq54+m/f4Ma5BR7u94Vxu9POl+fIaSbatQ/SPm8/sJIgbIBAXFb4DwmXQQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796956208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=SY8eKNEDkbA7QcIFZl728nVvdBiegBh4dbNHzHgxgW8=;
	b=15vdp6CNUVjQNpWSmlH6fwre6+JpGyFaUYBgJQqXwj5m1v5MO/2f6xh4gf8gBiekxHM9
	 k0xDzdvGdnekOFfKpi8UtglhP9ucR9DdECDmizfQ2HkKqVeL3ZAEFv8YbkdNKTLAQmcHh
	 yG+lThRtdgBeB8LVp3tAbHxPbe5eDknLCcETpJxbF0QYzqZFJJgncaniSzNXRO6OokaAU
	 4twRpJMv1R8ELnm/yVW07aTKC4+nkwODg4zFzlxZzQcKnkWVZBlV4G1mnKfG0trYz05/m
	 92DnhP7hATd2YfmJCED9HXMnYVSYUE4hlHxFRyh3PQDwgAwCesWekhzE2SwjzmOl8pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jJFV843g;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5CFB606A68B
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 02:30:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5CFB606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jJFV843g
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso474540eec.1
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 18:30:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796956207; x=1797561007; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SY8eKNEDkbA7QcIFZl728nVvdBiegBh4dbNHzHgxgW8=;
        b=jJFV843gVCJn6wphg70aLz1KuYrDGMByxdLubCg5qcKIiZp7F76NpmvAIWBf9T2z2+
         7f0GLt573NLy7O3VwObMNMkHzzVbHXpZpXrfrsSj28TWLr1R3SfpRzzsEzjevG5098QC
         NGeAT0t7w9tOPbJSCiOku9fhcN+w4YgwrOhd4juD8uPhtO4JkbCXEjCOT6L10662sb7p
         1IzI4GxtNT/dR2bo5kwqJ1EYDJgouAQN2/KdyZZoEYZEfKyLvx4hmsE9XCrQvpNh7aRq
         6dDoto4m/eQb2ut5KL2wQCLGK1kJPSOLpsZTpxkpRJYYY+q+4HPkGCmTuujQ4OkaG7rM
         +i/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796956207; x=1797561007;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SY8eKNEDkbA7QcIFZl728nVvdBiegBh4dbNHzHgxgW8=;
        b=McAcbdIbqTd841bPYF8aGgolTOmbWPDOBZJhQMsvW7BKL4L9DKL/jHFBthp30XaIwc
         2MGcujr/xL+zQL6EtM/o2SZL6b5zQVq7nw7d0VW7QROpmuYFe9DjcirMhpgNVZyoWkr9
         3ho5C57bquIQOUQ5iC8EAqoU1VDRJiheIOtxYNUDYQMtlzhEU4yH5uoSM7Z5jpYeAoCv
         XadhpqzC9r1fcUp+F0tE7OdLkFXRlB7OFq8nmaqwPhYllZG7kJs8QU1BuS4j8PjmbJaZ
         tvrqJKeJuaRErBYyRxcEVucrVZE3Q4K+9ZskZ3Ez/qn4+b+Y8BRp2gHlPb+2RJ+qN5y1
         YzTA==
X-Forwarded-Encrypted: i=1; AL+hErHrxErQvhbniqFqRcLrzeZVTl8y0Rr/3ytA+ZDnDcbvt+o9sg3DOwALsC91+VLlDjYgY7xigSb3rSVeEVy0TLCf@vger.kernel.org
X-Gm-Message-State: AB4q+uEX6YFJwmFYwGOxSS7agwGF6nXJDzYRU4EWwxMqlq+pSNVjihQx
	zeSYwHN0hVmjN8jKDjFls4AVD4xTg/MiEnfdZ0cLIOh8h8qtynPk1xHodW090yTIXbV42XAtdA0
	EQ0vab5DGow==
X-Received: from dycmb1-n2.prod.google.com ([2002:a05:693c:20c1:20b0:386:a9a2:8031])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:8b94:b0:372:14fb:2573
 with SMTP id 5a478bee46e88-389e36596ffmr1345261eec.20.1796956206764; Thu, 10
 Dec 2026 18:30:06 -0800 (PST)
Date: Thu, 10 Dec 2026 18:29:42 -0800
In-Reply-To: <20261211022943.4144106-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211022943.4144106-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211022943.4144106-11-irogers@google.com>
Subject: [PATCH v4 10/11] perf build: Depend on lib*-headers instead of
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
  all installed libbpf headers (LIBBPF_HDRS, covering bpf_helper_defs.h
  plus $(wildcard $(LIBBPF_INCLUDE)/bpf/*.h) when $(LIBBPF) is set)
  instead of $(LIBBPF), since $(LIBBPF) is no longer built before
  util/Build and bench/Build run and libbpf-headers already installs
  all headers before those sub-makes are parsed.

All link targets ($(OUTPUT)perf, libperf-gtk.so, perf-%, and the Python
extension) already depend on $(PERFLIBS) / $(PERFLIBS_PY), which still
depend on all full library archives.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/Makefile.perf | 63 +++++++++++++++++++++++++++++-----------
 tools/perf/bpf_skel.mak  |  3 +-
 2 files changed, 48 insertions(+), 18 deletions(-)

diff --git a/tools/perf/Makefile.perf b/tools/perf/Makefile.perf
index 527b3585f960..705e42bc330c 100644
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
index 7b7edf506509..d21b84da2e05 100644
--- a/tools/perf/bpf_skel.mak
+++ b/tools/perf/bpf_skel.mak
@@ -46,6 +46,7 @@ else
 endif
 
 LIBBPF_INCLUDE := $(abspath $(or $(OUTPUT),.))/libbpf/include
+LIBBPF_HDRS := $(if $(LIBBPF),$(sort $(LIBBPF_INCLUDE)/bpf/bpf_helper_defs.h $(wildcard $(LIBBPF_INCLUDE)/bpf/*.h)))
 BPF_INCLUDE := -I$(SKEL_TMP_OUT)/.. -I$(SKEL_TOOL_OUT) -I$(LIBBPF_INCLUDE) $(BPF_SYS_INCLUDES)
 TOOLS_UAPI_INCLUDE := -I$(srctree)/tools/include/uapi
 
@@ -95,7 +96,7 @@ else
 endif
 
 # Consolidated Pattern rule for $(dir)/bpf_skel/
-$(SKEL_TMP_OUT)/%.bpf.o: $(srctree)/tools/perf/$(dir)/bpf_skel/%.bpf.c $(LIBBPF) $(VMLINUX_H) $(OUTPUT)PERF-VERSION-FILE util/bpf_skel/perf_version.h
+$(SKEL_TMP_OUT)/%.bpf.o: $(srctree)/tools/perf/$(dir)/bpf_skel/%.bpf.c $(LIBBPF_HDRS) $(VMLINUX_H) $(OUTPUT)PERF-VERSION-FILE util/bpf_skel/perf_version.h
 	$(call rule_mkdir)
 	$(QUIET_BPF_CC)
 	$(Q)$(BPF_CC) -g -O2 \
-- 
2.56.1.987.g2ec0ab4260-goog

