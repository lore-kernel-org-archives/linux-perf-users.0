Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796523142;
	b=DGE8AMaVi+xmQQ5oR5HKN7gzLnCvwiB0uF5JiQht8peOyQH/qIciUKONXo6MlS5At5e+
	 v+rUlWOvLWrB1UJ2DyD1+LgCN7fLw3a81Y4iH3bnUhxsr78mKFtVeNXgPhx50jrRp0dcz
	 3c/R9dJbMr6pWZQAYFUWsuRSlRv0U4keyz1P2m4jtZ9+JrYInYEafy711tNuGgQhTUWHx
	 KAidLcsc3Hz//9uW6SnYN6FrpWD911lU20sqXyyAiqaqs1TXChQ7rB67qTLqne7XOSs4n
	 sxXav7GrotNs/BJW14YbkLhoR4DeGln760cfJMv2WTQQT2+kBNobAMGxKBhB5UXe4pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796523142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=kt/YPnPt5Hpcg84EEtUWTQU4sx4NnEtYICJC6d+fcD8=;
	b=TOlglp7Dg6JgOkbDGGibcF8YTJ1J5GnVm9ex0fdZyqVYNK5olfZ2Dz3R6BaS1oN6SyIM
	 SZRQdrT95rZohI9h+7xlsLJ2VRo3D2Mmfg6ffuu1Av2Hnu34wjQuR2JN/EZ1phWKvHQWu
	 FvfdCOlcS591M9RBkRohMVJRfJ9cFCnzhC09j/aNUkvTaLO+fhdCkZo3y3Ha52o4rEUVL
	 k9390N+oxJMlqvf6uWDa7izoN3zbaGSJc4acZXcv7zzW9JQZzVB7DQabDyJwqEmvL38cn
	 MOZt4RER3jf+F0bSNiFnWdnTC8Dx61d9VdBwsvUaglubqlxE2U1r/Inz/4e0pVDwGGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jy0l3vAm;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA8C5606A31F
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 02:12:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA8C5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jy0l3vAm
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f08491d837so14275635ad.0
        for <linux-perf-users@vger.kernel.org>; Sat, 05 Dec 2026 18:12:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796523141; x=1797127941; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kt/YPnPt5Hpcg84EEtUWTQU4sx4NnEtYICJC6d+fcD8=;
        b=jy0l3vAm5EY3nBA199QVqYmphX+xnWXV+ltkNCv5YCChOQUYbOcC2IJx3mk1Uee5Kq
         awIrXzqIi+wR3K5NNr3e9OPw5SfgadcvqQMLFO7eWUHXDQmrzzdjLil5Pdi5RS2BKWe3
         x23tjnTfPGEdEUjPpOXgDUvF6v6kaMZBwxulzXSt8NGqijVseT59eNVHYp+ZgawcfL/+
         ZlwiEJli7c7dy8ikeHc/Cdrn5FTCBDOQu8f09GoFKCEFT8kaWHyriZnpupBJE86cdls8
         LeUNK80kWHwf8RG6BO4UHzEiUZ5NRuBlP4dXtsxno+PMrCxmL2tUFCniNDxHCYIDx6Ul
         E05A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796523141; x=1797127941;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kt/YPnPt5Hpcg84EEtUWTQU4sx4NnEtYICJC6d+fcD8=;
        b=PDsNVn7r4f/DBVzPfVT7qb0ReGtYRuGg9kugjfXrCnaqUCtocV/BJijD2+tcKJ0dWh
         dZSNTlCemZN0nAWNuo4j7UjGPcUWfqH0+TNhPAlVwjq/us2B+WpSsUpokA+3CVE4pYyC
         UYNereHA1N0I9xihir9/kcby6IfEbAMaD/lpClfGmyzxPSi9YYwWv315eOzLDl1yyeR/
         SfgGLnKYvmx57B4mIPcP/uRXHBN5U2D/XAUCe0ozEOyRsMLkZFzH8rZugJOqvkp2fOtI
         ZEp8RIhGHBlvvSr0qGFcjucpsLo5PYo34TzRfI4niN2mzYZeHjPlQ777vrsI8/MjIPTj
         H+yA==
X-Forwarded-Encrypted: i=1; AL+hErFaWTazCoQVdHriRnq72ZTgLN87RnxnrYp47rW+vbYawpe7EqTgSIewFrkao+IYF8miBc2Tw5NFV0UId+pL5bWO@vger.kernel.org
X-Gm-Message-State: AB4q+uFUBld28wIJrMrsY+okjilk6Sk/uGBH4IS+RA2ycqnRlqHlKsKV
	taDACvu9/2BXN5osLlsV/CSseGs2Wa37cEBiEay5AlgZ0hoOaWsnaICMQj4VzdwjcpdGa7Jr7Sr
	uMPJPYWJDsQ==
X-Received: from pllj14.prod.google.com ([2002:a17:902:758e:b0:2ef:e0e7:c9d1])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:4b30:b0:2ef:d9b8:469
 with SMTP id d9443c01a7336-2f1ba1433c0mr52677505ad.43.1796523141013; Sat, 05
 Dec 2026 18:12:21 -0800 (PST)
Date: Sat,  5 Dec 2026 18:11:47 -0800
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
Message-ID: <20261206021147.3036701-9-irogers@google.com>
Subject: [PATCH 8/8] perf tests make: Only run shellcheck, mypy and pylint in
 pure builds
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
make_with_gtk4, make_static, make_kernelsrc and make_kernelsrc_tools).
This keeps full linter coverage once in out-of-tree builds (make_pure_O,
exercised by build-test and build-test-tarball) and once in in-tree
builds (make_pure), while eliminating redundant linter runs and version
probing across all other configurations.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/make | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/tools/perf/tests/make b/tools/perf/tests/make
index 491a0813b630..dbb6407d0506 100644
--- a/tools/perf/tests/make
+++ b/tools/perf/tests/make
@@ -394,11 +394,16 @@ MAKEFLAGS := --no-print-directory
 
 clean := @(cd $(PERF); $(MAKE_F) -s $(O_OPT) clean >/dev/null && $(MAKE) -s $(O_OPT) -C ../build clean >/dev/null)
 
+# Only run shellcheck, mypy and pylint in the pure build so build-test doesn't
+# repeat identical static checks on every build configuration.
+NO_LINT_OPT := NO_SHELLCHECK=1 NO_MYPY=1 NO_PYLINT=1
+lint_opt = $(if $(filter make_pure make_pure_O,$1),,$(NO_LINT_OPT))
+
 $(run):
 	$(call clean)
 	+@TMP_DEST=$$(mktemp -d); \
 	trap 'rm -rf $@ $$TMP_DEST; exit 130' INT TERM; \
-	cmd="cd $(PERF) && $(MAKE_F) $($@) $(PARALLEL_OPT) $(O_OPT) DESTDIR=$$TMP_DEST"; \
+	cmd="cd $(PERF) && $(MAKE_F) $($@) $(call lint_opt,$@) $(PARALLEL_OPT) $(O_OPT) DESTDIR=$$TMP_DEST"; \
 	printf "%*.*s: %s\n" $(max_width) $(max_width) "$@" "$$cmd" && echo $$cmd > $@ && \
 	( eval $$cmd ) >> $@ 2>&1; \
 	echo "  test: $(call test,$@)" >> $@ 2>&1; \
@@ -409,7 +414,7 @@ make_with_gtk4:
 	$(call clean)
 	+@TMP_DEST=$$(mktemp -d); \
 	trap 'rm -rf $@ $$TMP_DEST; exit 130' INT TERM; \
-	cmd="cd $(PERF) && $(MAKE_F) $($@) $(PARALLEL_OPT) $(O_OPT) DESTDIR=$$TMP_DEST"; \
+	cmd="cd $(PERF) && $(MAKE_F) $($@) $(NO_LINT_OPT) $(PARALLEL_OPT) $(O_OPT) DESTDIR=$$TMP_DEST"; \
 	printf "%*.*s: %s\n" $(max_width) $(max_width) "$@" "$$cmd" && echo $$cmd > $@ && \
 	( eval $$cmd ) >> $@ 2>&1; \
 	echo "  test: $(call test,$@)" >> $@ 2>&1; \
@@ -420,7 +425,7 @@ make_static:
 	$(call clean)
 	+@TMP_DEST=$$(mktemp -d); \
 	trap 'rm -rf $@ $$TMP_DEST; exit 130' INT TERM; \
-	cmd="cd $(PERF) && $(MAKE_F) $($@) $(PARALLEL_OPT) $(O_OPT) DESTDIR=$$TMP_DEST"; \
+	cmd="cd $(PERF) && $(MAKE_F) $($@) $(NO_LINT_OPT) $(PARALLEL_OPT) $(O_OPT) DESTDIR=$$TMP_DEST"; \
 	printf "%*.*s: %s\n" $(max_width) $(max_width) "$@" "$$cmd" && echo $$cmd > $@ && \
 	( eval $$cmd ) >> $@ 2>&1; \
 	echo "  test: $(call test,$@)" >> $@ 2>&1; \
@@ -434,7 +439,7 @@ endif
 	+@TMP_O=$$(mktemp -d); \
 	TMP_DEST=$$(mktemp -d); \
 	trap 'rm -rf $@ $$TMP_O $$TMP_DEST; exit 130' INT TERM; \
-	cmd="cd $(PERF) && $(MAKE_F) $($(patsubst %_O,%,$@)) $(PARALLEL_OPT) O=$$TMP_O DESTDIR=$$TMP_DEST"; \
+	cmd="cd $(PERF) && $(MAKE_F) $($(patsubst %_O,%,$@)) $(call lint_opt,$@) $(PARALLEL_OPT) O=$$TMP_O DESTDIR=$$TMP_DEST"; \
 	printf "%*.*s: %s\n" $(max_width) $(max_width) "$@" "$$cmd" && echo $$cmd > $@ && \
 	( eval $$cmd ) >> $@ 2>&1 && \
 	echo "  test: $(call test_O,$@)" >> $@ 2>&1; \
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
-- 
2.56.1.915.g69d5ec7298-goog

