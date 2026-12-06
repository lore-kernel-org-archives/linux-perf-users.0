Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583120;
	b=FlPJQmzbElBCFDh1WN7jRDsmqJPoJ9Jq1GWrKu+qXrVRGn6Lv7YjWpjuB2RwX0z+KCLj
	 wfFX22AG1ulvY3Mxso3wl8w63HUvmKCZ9nl4VRUvxeKLXf6QNJcQQE6IZ/ZB3ma4FfgAp
	 JfH+afB5oWuyblue0WYQW2RSTrdaSs5/jIW7SSu718OHSISSMlbZi4GXL1WJPKyJemzjV
	 s9Sys/g1P6Ua7AgShcHbhsV6PcBkw3hSiuuxPek0q8+lFpJJRI1e3ofgrnX+plbyZ4Nxv
	 MvCiw9zaEJmH8B5AJ9Bhs5QOg5N18OhTfM8DpEpnIIWIwH7lJ0yUdbQHR0yGwIov9Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=b0pVouLK7NKdenEVxZ2fTuNWLslQYaCSEgVuIFcI+l8=;
	b=Zjw8KSlsJPuEKWt0kwqK9YFUyrhTzrz7mNVp34/LmjO5xyUz2n7Q8+2/mQDWmcuND4rh
	 6WcCHduizJj9v9d1DMoeLFeuKwRmvJQx0LCys95aLMKZIUvgB/TbBVSquyUIKYg8m9EQ9
	 nbYRwivCwlleYVNJe1FqUxPqvFCmJNU4fwY8Sj7AKfDFytPERnds5gsxDttX3u8+POSoH
	 AsR+l/h7klcQJjGEf8KvLbaa06ERZPzEmspYhdNuMQzEubjj20mE4ZoHRUJz3+C5J75Zk
	 ++FXfBSbeMFGLVzIxZKGUxfoBdMZFVgNYadctXJTZ+83SWKYZ1ofnlTSeKKm3Da6MFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dAzqMxlM;
	arc=none smtp.remote-ip=209.85.160.70
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com [209.85.160.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86727606A31F
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 18:52:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86727606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dAzqMxlM
Received: by mail-oa1-f70.google.com with SMTP id 586e51a60fabf-45a07949855so2858029fac.2
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 10:52:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796583119; x=1797187919; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b0pVouLK7NKdenEVxZ2fTuNWLslQYaCSEgVuIFcI+l8=;
        b=dAzqMxlMaff1g/Q08BXs7fjsVAYWYkBqPrDW3iCU40PYq2/inRtjbNt0rau7zNkuAA
         OjvFsevBTRwChaaIWF5hrnzVyTQIy/ujtXg7D55nUEk8VHvgUec/NGRNaBaWVe1p3cRy
         uuLeiZTxL0l5oFwkgmYP9jizq5POdYwelyhLM6Wajo/GAw/6mOsaFP927jHkWBrxoHVj
         NXm1+dEa4aSk7hF+DvGIibrtgZZx+ex3qJLRnvd6DJtdYrDpBwZpQSNoDWg4Bf6RpiU+
         GNBf0efuzRFbr7yMofjnHQkHViVHs+z84fj0Ojotwyhbwztx22TCSCOdk9l3biPk5XD+
         DKXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796583119; x=1797187919;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b0pVouLK7NKdenEVxZ2fTuNWLslQYaCSEgVuIFcI+l8=;
        b=m6ltMVqRMc0Z/nm67LHJSOvH7wb2GZKIlk4zWTYhC4Ax7aIaFzChKoaj3mxVFxFXtU
         ubvaiBQ4QTM5YH0r0wtEVCyRPoAd43U4dfz0oGG3aYgByqI2oqb/qv26onR8bNT+a4/N
         t1+UGiKjVH1wOm0EwCJsD36+HtlXw2Y/JHbz3NZbKFhPDrAIJqM4ieIWsuzuOduci1Ez
         60VFH2RwcSgfGVR03w4rZnthdhXJ9uSUiMK+jLn5gNWoXW9FNAgdH5lBvOMyrk/+6WJ0
         ZsyeiYi8Nu4TuvT/DOJFyGbRF2yIA38bLEhCrh1TJf+PEWXCUVHR3KKXYpesIHGpgwMM
         ZwTg==
X-Forwarded-Encrypted: i=1; AL+hErGy8luE+JNoyzIlaWGepdrc+Zysfy1lMnh8uWPSQftV1Jg25vp6ICX7aRd3282xYQmr5bZXZM7rmbJ1KLbwUb9M@vger.kernel.org
X-Gm-Message-State: APuU4Z9y5MnwXtGsgcDCuJVx9E8sSiTMwAyANN79sY5FNDWeeEoE/6CQ
	Rvdfy63rmvLyRdmj3LQVKKDN64ejLfzTiJizGXvhFgvEuT7W3VtYqQ26Q+FU1XC2/4zOHh8Rxo2
	JXk2lFZHM1Q==
X-Received: from oacwa11-n1.prod.google.com ([2002:a05:6870:b40b:10b0:4a7:348d:4121])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6871:eb09:b0:49e:4ed0:11ca
 with SMTP id 586e51a60fabf-4e3d7db972bmr6871581fac.53.1796583119230; Sun, 06
 Dec 2026 10:51:59 -0800 (PST)
Date: Sun,  6 Dec 2026 10:51:23 -0800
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
Message-ID: <20261206185123.4143797-10-irogers@google.com>
Subject: [PATCH v2 9/9] perf tests make: Only run shellcheck, mypy and pylint
 in pure builds
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

tools/perf/Makefile.perf automatically enables SHELLCHECK, MYPY and
PYLINT whenever those tools are found on PATH and attaches all of their
check targets to 'all'. Because none of the other build configurations
in tools/perf/tests/make change the shell scripts or Python files being
checked (beyond NO_JEVENTS=1 skipping pmu-events/*.py, which is already
checked by the default build), build-test was repeating hundreds of
identical shellcheck, mypy and pylint invocations on every build target.

Pass NO_SHELLCHECK=1 NO_MYPY=1 NO_PYLINT=1 to every build target in
tools/perf/tests/make except make_pure and make_pure_O (including
make_with_gtk4, make_static, make_kernelsrc, make_kernelsrc_tools, and
the auxiliary python_perf_target, clean, and feature-dump sub-makes).
This keeps full linter coverage once in out-of-tree builds (make_pure_O,
exercised by build-test and build-test-tarball) and once in in-tree
builds (make_pure), while eliminating redundant linter runs and version
probing across all other configurations.

Also chain '&&' from ( eval $$cmd ) through echo into $(call test,$@)
and $(call test_O,$@) in $(run), make_with_gtk4, make_static, and
$(run_O). Previously those recipes ended with a semicolon before the
post-build test, discarding a non-zero exit status from make when
$(OUTPUT)perf had already linked before a linter target failed.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/make | 43 ++++++++++++++++++++++++-------------------
 1 file changed, 24 insertions(+), 19 deletions(-)

diff --git a/tools/perf/tests/make b/tools/perf/tests/make
index 491a0813b630..22f730c007fd 100644
--- a/tools/perf/tests/make
+++ b/tools/perf/tests/make
@@ -64,8 +64,13 @@ else
 lib = lib
 endif
 
+# Only run shellcheck, mypy and pylint in the pure build so build-test doesn't
+# repeat identical static checks on every build configuration.
+NO_LINT_OPT := NO_SHELLCHECK=1 NO_MYPY=1 NO_PYLINT=1
+lint_opt = $(if $(filter make_pure make_pure_O,$1),,$(NO_LINT_OPT))
+
 has = $(shell which $1 2>/dev/null)
-python_perf_so := $(shell $(MAKE) python_perf_target|grep "Target is:"|awk '{print $$3}')
+python_perf_so := $(shell $(MAKE) $(NO_LINT_OPT) python_perf_target|grep "Target is:"|awk '{print $$3}')
 BPF_GCC ?= bpf-gcc
 
 # standard single make variable specified
@@ -392,16 +397,16 @@ endif
 
 MAKEFLAGS := --no-print-directory
 
-clean := @(cd $(PERF); $(MAKE_F) -s $(O_OPT) clean >/dev/null && $(MAKE) -s $(O_OPT) -C ../build clean >/dev/null)
+clean := @(cd $(PERF); $(MAKE_F) -s $(NO_LINT_OPT) $(O_OPT) clean >/dev/null && $(MAKE) -s $(O_OPT) -C ../build clean >/dev/null)
 
 $(run):
 	$(call clean)
 	+@TMP_DEST=$$(mktemp -d); \
 	trap 'rm -rf $@ $$TMP_DEST; exit 130' INT TERM; \
-	cmd="cd $(PERF) && $(MAKE_F) $($@) $(PARALLEL_OPT) $(O_OPT) DESTDIR=$$TMP_DEST"; \
+	cmd="cd $(PERF) && $(MAKE_F) $($@) $(call lint_opt,$@) $(PARALLEL_OPT) $(O_OPT) DESTDIR=$$TMP_DEST"; \
 	printf "%*.*s: %s\n" $(max_width) $(max_width) "$@" "$$cmd" && echo $$cmd > $@ && \
-	( eval $$cmd ) >> $@ 2>&1; \
-	echo "  test: $(call test,$@)" >> $@ 2>&1; \
+	( eval $$cmd ) >> $@ 2>&1 && \
+	echo "  test: $(call test,$@)" >> $@ 2>&1 && \
 	$(call test,$@) && \
 	rm -rf $@ $$TMP_DEST || (cat $@ ; false)
 
@@ -409,10 +414,10 @@ make_with_gtk4:
 	$(call clean)
 	+@TMP_DEST=$$(mktemp -d); \
 	trap 'rm -rf $@ $$TMP_DEST; exit 130' INT TERM; \
-	cmd="cd $(PERF) && $(MAKE_F) $($@) $(PARALLEL_OPT) $(O_OPT) DESTDIR=$$TMP_DEST"; \
+	cmd="cd $(PERF) && $(MAKE_F) $($@) $(NO_LINT_OPT) $(PARALLEL_OPT) $(O_OPT) DESTDIR=$$TMP_DEST"; \
 	printf "%*.*s: %s\n" $(max_width) $(max_width) "$@" "$$cmd" && echo $$cmd > $@ && \
-	( eval $$cmd ) >> $@ 2>&1; \
-	echo "  test: $(call test,$@)" >> $@ 2>&1; \
+	( eval $$cmd ) >> $@ 2>&1 && \
+	echo "  test: $(call test,$@)" >> $@ 2>&1 && \
 	$(call test,$@) && \
 	rm -rf $@ $$TMP_DEST || (cat $@ ; false)
 
@@ -420,10 +425,10 @@ make_static:
 	$(call clean)
 	+@TMP_DEST=$$(mktemp -d); \
 	trap 'rm -rf $@ $$TMP_DEST; exit 130' INT TERM; \
-	cmd="cd $(PERF) && $(MAKE_F) $($@) $(PARALLEL_OPT) $(O_OPT) DESTDIR=$$TMP_DEST"; \
+	cmd="cd $(PERF) && $(MAKE_F) $($@) $(NO_LINT_OPT) $(PARALLEL_OPT) $(O_OPT) DESTDIR=$$TMP_DEST"; \
 	printf "%*.*s: %s\n" $(max_width) $(max_width) "$@" "$$cmd" && echo $$cmd > $@ && \
-	( eval $$cmd ) >> $@ 2>&1; \
-	echo "  test: $(call test,$@)" >> $@ 2>&1; \
+	( eval $$cmd ) >> $@ 2>&1 && \
+	echo "  test: $(call test,$@)" >> $@ 2>&1 && \
 	$(call test,$@) && \
 	rm -rf $@ $$TMP_DEST || (cat $@ ; false)
 
@@ -434,10 +439,10 @@ endif
 	+@TMP_O=$$(mktemp -d); \
 	TMP_DEST=$$(mktemp -d); \
 	trap 'rm -rf $@ $$TMP_O $$TMP_DEST; exit 130' INT TERM; \
-	cmd="cd $(PERF) && $(MAKE_F) $($(patsubst %_O,%,$@)) $(PARALLEL_OPT) O=$$TMP_O DESTDIR=$$TMP_DEST"; \
+	cmd="cd $(PERF) && $(MAKE_F) $($(patsubst %_O,%,$@)) $(call lint_opt,$@) $(PARALLEL_OPT) O=$$TMP_O DESTDIR=$$TMP_DEST"; \
 	printf "%*.*s: %s\n" $(max_width) $(max_width) "$@" "$$cmd" && echo $$cmd > $@ && \
 	( eval $$cmd ) >> $@ 2>&1 && \
-	echo "  test: $(call test_O,$@)" >> $@ 2>&1; \
+	echo "  test: $(call test_O,$@)" >> $@ 2>&1 && \
 	$(call test_O,$@) && \
 	rm -rf $@ $$TMP_O $$TMP_DEST || (cat $@ ; false)
 
@@ -453,15 +458,15 @@ ifneq ($(O),)
 endif
 
 make_kernelsrc:
-	@echo "- make -C <kernelsrc> $(PARALLEL_OPT) $(K_O_OPT) tools/perf"
+	@echo "- make -C <kernelsrc> $(PARALLEL_OPT) $(K_O_OPT) $(NO_LINT_OPT) tools/perf"
 	$(call clean); \
-	($(MAKE) -C ../.. $(PARALLEL_OPT) $(K_O_OPT) tools/perf) > $@ 2>&1 && \
+	($(MAKE) -C ../.. $(PARALLEL_OPT) $(K_O_OPT) $(NO_LINT_OPT) tools/perf) > $@ 2>&1 && \
 	test -x $(KERNEL_O)/tools/perf/perf && rm -f $@ || (cat $@ ; false)
 
 make_kernelsrc_tools:
-	@echo "- make -C <kernelsrc>/tools $(PARALLEL_OPT) $(K_O_OPT) perf"
+	@echo "- make -C <kernelsrc>/tools $(PARALLEL_OPT) $(K_O_OPT) $(NO_LINT_OPT) perf"
 	$(call clean); \
-	($(MAKE) -C ../../tools $(PARALLEL_OPT) $(K_O_OPT) perf) > $@ 2>&1 && \
+	($(MAKE) -C ../../tools $(PARALLEL_OPT) $(K_O_OPT) $(NO_LINT_OPT) perf) > $@ 2>&1 && \
 	test -x $(KERNEL_O)/tools/perf/perf && rm -f $@ || (cat $@ ; false)
 
 make_libperf:
@@ -484,13 +489,13 @@ out:
 ifeq ($(REUSE_FEATURES_DUMP),1)
 $(FEATURES_DUMP_FILE):
 	$(call clean)
-	@cmd="cd $(PERF) && $(MAKE) FEATURE_DUMP_COPY=$@ $(O_OPT) feature-dump"; \
+	@cmd="cd $(PERF) && $(MAKE) $(NO_LINT_OPT) FEATURE_DUMP_COPY=$@ $(O_OPT) feature-dump"; \
 	echo "- $@: $$cmd" && echo $$cmd && \
 	( eval $$cmd ) > /dev/null 2>&1
 
 $(FEATURES_DUMP_FILE_STATIC):
 	$(call clean)
-	@cmd="cd $(PERF) && $(MAKE) FEATURE_DUMP_COPY=$@ $(O_OPT) LDFLAGS='-static' feature-dump"; \
+	@cmd="cd $(PERF) && $(MAKE) $(NO_LINT_OPT) FEATURE_DUMP_COPY=$@ $(O_OPT) LDFLAGS='-static' feature-dump"; \
 	echo "- $@: $$cmd" && echo $$cmd && \
 	( eval $$cmd ) > /dev/null 2>&1
 
-- 
2.56.1.915.g69d5ec7298-goog

