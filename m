Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583116;
	b=EQ88A+1TpH6UdAhe+EJ5n0uszfgy8F3TjXhdiB/9m05kh40/HKaF9x2YVG027K05RwW/
	 17oVXAtqSV3Pz9BEPWmKnxSowa3w3xVfUu2PXV2iaEfuiOuHZGZ1KsqQ+Upw/tkOEme/4
	 F0OtvvFKvGzzxrzXLIJkRXEXXLM701muH3XOxbfTEz7VmjJw28pyV/gKULhBXPe60IBU3
	 llx46Zxgf5eWN4W9sOLSUyenXOf2WoDg8Mr7BmQueRfDSFps0ZGjngpCvZEbdQi7CPrhL
	 cgvuqAz2If+Z4Kj+GvcsntxQhk38hlDd1hR2SHNqZ6X4DaCAtOV2QDyOaFeF6CP8sig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=grOfaszbiM+mZ6v6Ga0PkyInpZABEncRnDftHS52MAI=;
	b=HySq9U9Qow8adv+msE85CtF1eBxfDqFkfTctvA1AleXNxGGK24dLrR+i24m3CVoazFL5
	 RLyPV9mwc9cJWLOutz2l9gAVqGA8P8d5n0vZWPw+x1lfSy5SVc6dQfNwigRRlIDM1s3lk
	 azhWWmzpJXEfOe53qfFV2FMNa0gBkWyenn6RJ2SRhrB0N9e7saFHgsQkecWnidZvpJXj1
	 Xe5TGTvDZVsgEoopArR4UAezek3Kmf9PO2bibErlm9aJA6KEz/vnJxPyZUgowStB6OVYV
	 tGILka/i2LLbT5Id1+IgS02a52wvZu6Nj2QcuAGNrUetCTzineq486QAkI1U4Q6uWsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=chxHVI1j;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2C9F606A332
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 18:51:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2C9F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=chxHVI1j
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-341eff9e381so5564929eec.1
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 10:51:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796583115; x=1797187915; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=grOfaszbiM+mZ6v6Ga0PkyInpZABEncRnDftHS52MAI=;
        b=chxHVI1j7bmPHeQbNloD5XOwGeZYuvbs4kXbUnBN2ewNsfD/6IrK9EE7JwBHdHJgRA
         kKFrLjpfDp1rjAbiacfAQdzXSbrQflnsUCg0rzG81NVCJ4q1xnpfIIm6HBLnwN1Bu1O/
         Rg0UiLWYRAE2qYrBLb/gpygHjyKXruogTD/ZqGppEaJCBGIxdhr+4uc4F545hgIaslLw
         JC5i96MJ+/AIcb3O1IuxvUAVg1aCqAGKE1ajug127V4bjuv3WIJQJ1yO/IuWawDeB58t
         /KOYK9hfhi9vLNhU42reFCWroBdu+VKZrLnYjP3qFJP7FlPlv5KVFtwxsjozl9G5xGB2
         rY3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796583115; x=1797187915;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=grOfaszbiM+mZ6v6Ga0PkyInpZABEncRnDftHS52MAI=;
        b=oZALGzS5f5mivlTnGgVwepTZBUmz0YYSdo2QbpKGInmm6pE667bgOmuvy9X1PY/Nbr
         pa4g1fFoJi+a6g4mFNEf2gCrtVZwdaH5PtKdpdgmuNbs4kD3lC524v5amI0qCOzjwASY
         HaGhVKnSRg7WwPB3Hf0qPQjjr+nbQer7q5Yz20hDZBkmvMPTx9zB/TXDpKIR+SLCoIyT
         vsHaFpthMKWwK1T7E4LbI+XgCblHQxttgT5eKF6RrvhRabMYONz9Ft7jml7ywjSkhHhk
         JlpOeB45jemKu7LwVhY4L+I2wk7xCwf1v/2DahirjiyXs4OSPr+qaqUAitLaQsq3gwjS
         eDsQ==
X-Forwarded-Encrypted: i=1; AL+hErH0W4Pw79DE3voX4/cqnT/39IXDnbuxRF1V8mMEnm3/vq6bmRIVaWveWxggv1i7EMT9qZcT5zyDiQSj3y8m/YEl@vger.kernel.org
X-Gm-Message-State: AB4q+uGPZXA9yuNIM8MPgNkHcmtHB1aHlefmz9ip652VTusEYDehW/+g
	hQVtr1clwBIvMvoHGWDj7sO6bg+1ICQInW6f2rnTSULR0kfLA5CXlB0M5P5I18m2tDQz50EJc/S
	7Q3CfDYzCrQ==
X-Received: from dyba7.prod.google.com ([2002:a05:693c:63c7:b0:387:27c3:7fd9])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:c009:b0:386:a8a1:9855
 with SMTP id 5a478bee46e88-38751fc4070mr7817741eec.1.1796583114657; Sun, 06
 Dec 2026 10:51:54 -0800 (PST)
Date: Sun,  6 Dec 2026 10:51:22 -0800
In-Reply-To: <20261206185123.4143797-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206185123.4143797-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206185123.4143797-9-irogers@google.com>
Subject: [PATCH v2 8/9] perf build: Depend on lib*-headers instead of archives
 in prepare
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
index 60830a2a5f81..7ee4761d0c75 100644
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
@@ -830,46 +831,73 @@ endif
 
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
@@ -1123,6 +1151,7 @@ FORCE:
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

