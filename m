Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796956211;
	b=UAcnNL3E4AMRaZJFyg4UKURzYpNLbrJwDYnvxqgsUwpZC7IlWpIbFsvLpV04QLgbkc9T
	 PAzJCosMFXabDnUzVXk8yjaEgq7Iq81E5gBjgphYi5V3aPfkDfRVWuUXyE3iv/sKMq23C
	 6M0d6VjgcqR999YaMgLKGXKeeuHeJ/z2D9XscgI+BsSu8NPgxJAx3UfvXtT7qRdNv/sy6
	 No1GLYaboo0qH3VpPIYoExIlshhFsgFWHM/fTx9dmT4Rlkl9UvvqE5OSVvssIzeFwMrpk
	 VczS2I7tUWpK73kI5dgObND5c3F2ptZzeEa0ugYz7hwC+ph0MZbgM4XaRaPhQy+HNJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796956211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=pQChE5gpWhbOI0+s9ysA1b7NqttPg1+URQYVKrWEzuY=;
	b=GnoXjWka7fCMjLHIj222rv0AYlxx8ag0f6nfWze79XVkiXEw3XWJEXsg0E/PVMN1v2Cg
	 54Sy1KCdHn4Lq5oxWrcNqh4OwXXSCm4RtQss+2UHssdBrSIAI7aWHAF11oRnyHgacnYf3
	 BSaEjrOfcDJWhvnbwyUbydiYgaQ+rJlHx6gZ/fQkjaAtgdyUzpNvnM+ncglKCwwPcCGBz
	 6N7tSjxAdDiAG+rbv5+EUgaKoCz+kvzs3dnmCHC9ZEDAOfgX+Vuz0cr49kq9PdjeS+C89
	 3LSTGz4wVYyaxdB44OBHG1MPoz1npsh8Mpt4igz57YHX4i09hECY/uyr70ngADcGn7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=a7mqaQbR;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32D3E606A685
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 02:30:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32D3E606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=a7mqaQbR
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso474582eec.1
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 18:30:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796956209; x=1797561009; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pQChE5gpWhbOI0+s9ysA1b7NqttPg1+URQYVKrWEzuY=;
        b=a7mqaQbR++X9Qzaa3KnAOs60P2NZ/VEh83BbByYC8nMP9S/hjui7Z7lO0vOzu+lIhx
         35bTQqvLMY2V+ZvDOoHh2wPKAGiuLnRErNzIwqS0fPkzG+nH1wTNsdwHlRTRpbIEDXup
         ZPqw7bO3P2UI2jwsRz3ZTTPqiI21MvK/oehTa/dBzVX3T8mUfZJOP4OT0AS2XS9N0IMn
         XES/mAlx5BXKwP66hMRUCxYS+Mqx18JYJvbFcjY5QVjoAusgDxICpgs/O/Wqy7xjIaH+
         HuCPsEGsTHSLIDj5BtQQk6VZ8Lmu4UVxiB5naaZUWIZZ3yLdaCqEeAIxV1i2zpUxL0K1
         +k9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796956209; x=1797561009;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pQChE5gpWhbOI0+s9ysA1b7NqttPg1+URQYVKrWEzuY=;
        b=EyZAqKRYQW1jIpYLOLwX7Ie5NAzT4bfN5qufbRHOLJbZklx5+5W9tUuTLRWjIrW67u
         Vurqq4h9TtFR7uoduaLUePaYxxkA/qtS40MOirEV50ScG80BkzDuSZvP5urdTQumycgn
         kTPZjwi+JuHKCRO7mcdj+gnKzrweb6l8VDCPNu3Np5O/qBYUu/j6kV14pMUpR/QBkKos
         ll2sJ+Uk9eF+cpocZ1XMnb91M6X7qtyUj+OvHGt9+0sOL4Bxjq5Ranndf2djZU0SW6Jd
         iECAgF2NS4zFNKPHS0h283C/X72FA6EeLcB+l7drqKkaNKRRWHVIyjNefIx9RbFzF7kx
         Z6sQ==
X-Forwarded-Encrypted: i=1; AL+hErFHxh+KiqRD2hnhfhTdUtbVgXGkoQejyI6QdCYctJhPIsWP3UCGWQnchOVAdL88JQqDLPneB19vjt+OxmxczpVF@vger.kernel.org
X-Gm-Message-State: AB4q+uHJsD8lbLWEEP2u7rAYUzo6Fc+PmbYSpRmYG2PdxALSMB+zYMv+
	iBIlT5xzkIjiwhhZJ8n6yehw20OhUd8qKy7yefrQDWLl5XHWghFMkTeh/LlFnk3s1uFWExGpkTU
	0H/Rgf2uShg==
X-Received: from dyaa15.prod.google.com ([2002:a05:693c:40cf:b0:387:4e93:f418])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:7fa3:b0:389:cc60:a569
 with SMTP id 5a478bee46e88-389e34e188dmr1071132eec.3.1796956208866; Thu, 10
 Dec 2026 18:30:08 -0800 (PST)
Date: Thu, 10 Dec 2026 18:29:43 -0800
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
Message-ID: <20261211022943.4144106-12-irogers@google.com>
Subject: [PATCH v4 11/11] perf tests make: Only run shellcheck, mypy and
 pylint in pure builds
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

Pass NO_SHELLCHECK=1 NO_MYPY=1 NO_PYLINT=1 to every perf build target
in tools/perf/tests/make except make_pure and make_pure_O (including
make_with_gtk4, make_static, tarpkg via perf-targz-src-pkg,
make_kernelsrc, make_kernelsrc_tools, and the auxiliary
python_perf_target, clean, and feature-dump sub-makes). This keeps full
linter coverage once in out-of-tree builds (make_pure_O, exercised by
build-test and build-test-tarball) and once in in-tree builds
(make_pure), while eliminating redundant linter runs and version
probing across all other configurations.

Also chain '&&' from ( eval $$cmd ) through echo into $(call test,$@)
and $(call test_O,$@) specifically for make_pure and make_pure_O.
Previously those recipes ended with a semicolon before the post-build
test, discarding a non-zero exit status from make when $(OUTPUT)perf
had already linked before a linter target failed. Keeping the semicolon
for other targets preserves the existing behavior for targets such as
make_doc and make_doc_O whose make command currently exits non-zero.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/make               | 40 +++++++++++++++++------------
 tools/perf/tests/perf-targz-src-pkg |  2 +-
 2 files changed, 25 insertions(+), 17 deletions(-)

diff --git a/tools/perf/tests/make b/tools/perf/tests/make
index 491a0813b630..18878132c095 100644
--- a/tools/perf/tests/make
+++ b/tools/perf/tests/make
@@ -64,8 +64,16 @@ else
 lib = lib
 endif
 
+# Only run shellcheck, mypy and pylint in the pure build so build-test doesn't
+# repeat identical static checks on every build configuration. Chain '&&' on
+# the pure targets so a linter failure after perf links still fails the test,
+# without breaking targets like make_doc that ignore make's exit status.
+NO_LINT_OPT := NO_SHELLCHECK=1 NO_MYPY=1 NO_PYLINT=1
+lint_opt = $(if $(filter make_pure make_pure_O,$1),,$(NO_LINT_OPT))
+cmd_sep = $(if $(filter make_pure make_pure_O,$1),&&,;)
+
 has = $(shell which $1 2>/dev/null)
-python_perf_so := $(shell $(MAKE) python_perf_target|grep "Target is:"|awk '{print $$3}')
+python_perf_so := $(shell $(MAKE) $(NO_LINT_OPT) python_perf_target|grep "Target is:"|awk '{print $$3}')
 BPF_GCC ?= bpf-gcc
 
 # standard single make variable specified
@@ -392,16 +400,16 @@ endif
 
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
+	( eval $$cmd ) >> $@ 2>&1 $(call cmd_sep,$@) \
+	echo "  test: $(call test,$@)" >> $@ 2>&1 $(call cmd_sep,$@) \
 	$(call test,$@) && \
 	rm -rf $@ $$TMP_DEST || (cat $@ ; false)
 
@@ -409,7 +417,7 @@ make_with_gtk4:
 	$(call clean)
 	+@TMP_DEST=$$(mktemp -d); \
 	trap 'rm -rf $@ $$TMP_DEST; exit 130' INT TERM; \
-	cmd="cd $(PERF) && $(MAKE_F) $($@) $(PARALLEL_OPT) $(O_OPT) DESTDIR=$$TMP_DEST"; \
+	cmd="cd $(PERF) && $(MAKE_F) $($@) $(NO_LINT_OPT) $(PARALLEL_OPT) $(O_OPT) DESTDIR=$$TMP_DEST"; \
 	printf "%*.*s: %s\n" $(max_width) $(max_width) "$@" "$$cmd" && echo $$cmd > $@ && \
 	( eval $$cmd ) >> $@ 2>&1; \
 	echo "  test: $(call test,$@)" >> $@ 2>&1; \
@@ -420,7 +428,7 @@ make_static:
 	$(call clean)
 	+@TMP_DEST=$$(mktemp -d); \
 	trap 'rm -rf $@ $$TMP_DEST; exit 130' INT TERM; \
-	cmd="cd $(PERF) && $(MAKE_F) $($@) $(PARALLEL_OPT) $(O_OPT) DESTDIR=$$TMP_DEST"; \
+	cmd="cd $(PERF) && $(MAKE_F) $($@) $(NO_LINT_OPT) $(PARALLEL_OPT) $(O_OPT) DESTDIR=$$TMP_DEST"; \
 	printf "%*.*s: %s\n" $(max_width) $(max_width) "$@" "$$cmd" && echo $$cmd > $@ && \
 	( eval $$cmd ) >> $@ 2>&1; \
 	echo "  test: $(call test,$@)" >> $@ 2>&1; \
@@ -434,15 +442,15 @@ endif
 	+@TMP_O=$$(mktemp -d); \
 	TMP_DEST=$$(mktemp -d); \
 	trap 'rm -rf $@ $$TMP_O $$TMP_DEST; exit 130' INT TERM; \
-	cmd="cd $(PERF) && $(MAKE_F) $($(patsubst %_O,%,$@)) $(PARALLEL_OPT) O=$$TMP_O DESTDIR=$$TMP_DEST"; \
+	cmd="cd $(PERF) && $(MAKE_F) $($(patsubst %_O,%,$@)) $(call lint_opt,$@) $(PARALLEL_OPT) O=$$TMP_O DESTDIR=$$TMP_DEST"; \
 	printf "%*.*s: %s\n" $(max_width) $(max_width) "$@" "$$cmd" && echo $$cmd > $@ && \
 	( eval $$cmd ) >> $@ 2>&1 && \
-	echo "  test: $(call test_O,$@)" >> $@ 2>&1; \
+	echo "  test: $(call test_O,$@)" >> $@ 2>&1 $(call cmd_sep,$@) \
 	$(call test_O,$@) && \
 	rm -rf $@ $$TMP_O $$TMP_DEST || (cat $@ ; false)
 
 tarpkg:
-	@cmd="$(PERF)/tests/perf-targz-src-pkg $(PERF)"; \
+	@cmd="$(PERF)/tests/perf-targz-src-pkg $(PERF) $(NO_LINT_OPT)"; \
 	echo "- $@: $$cmd" && echo $$cmd > $@ && \
 	( eval $$cmd ) >> $@ 2>&1 && \
 	rm -f $@
@@ -453,15 +461,15 @@ ifneq ($(O),)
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
@@ -484,13 +492,13 @@ out:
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
 
diff --git a/tools/perf/tests/perf-targz-src-pkg b/tools/perf/tests/perf-targz-src-pkg
index 52a90e6bd8af..a7f38b081280 100755
--- a/tools/perf/tests/perf-targz-src-pkg
+++ b/tools/perf/tests/perf-targz-src-pkg
@@ -17,7 +17,7 @@ TMP_DEST=$(mktemp -d)
 tar xf ${TARBALL} -C $TMP_DEST
 rm -f ${TARBALL}
 cd - > /dev/null
-make -C $TMP_DEST/perf*/tools/perf
+make -C "$TMP_DEST"/perf*/tools/perf "${@:2}"
 RC=$?
 rm -rf ${TMP_DEST}
 exit $RC
-- 
2.56.1.987.g2ec0ab4260-goog

