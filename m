Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583114;
	b=s3B+C5hH2YpKeum7gVwD8FwqKXQUf/zyOFIpAiChu1sPKpedKFiubHVhltbxZcu6xEs6
	 m5g18HCD8Fgi4KRguFGKyzy/Js8tREgtADEo993+ltfVPCZRMS/URGr2qN+WKoW+pOj8D
	 uER4CqhhApLhGIL6Y0DCl9ZB7JmX0aJrtu6tg2UzzLErNv2x5rySX8vxRqM82mb1rf+Jt
	 jkyLe3xgIbCIQOGBUmzyv1w7e7aH0gkN1bZKiVcOWNamqAEKOdpIQtlTYrcRXP8Bb0ZoJ
	 LAUdPpZCQz6HpzkmU0ADIfq14fjynTRsPaJ6eSHglt1CfRRGX1h20bzyHFsM3VWsAOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=RiQZ/KjHmd+JCl2NKIiB+66megbnLJYpZG2HNhW2Cms=;
	b=vtauLAX52PjPLofslP7EHPE9vjAACLxzFwbV0gCGAKrdnq0aQmSFgtKavFan+l7eIzXb
	 rfMJL6BJU+thnrgrymkAAx5H0MDlrdn9u67E9PWiHrdCtemOYQsxOMSEk6Ptsff4fNSdA
	 MBzUpvpsB5bBVaSee5BPGTfpyJOmCDqsNfn/3IT13NCtc0lGRSF0JkuFZojf155AsK0ZC
	 cn+OPPUAuGKXcpXImXp6jCReApX/rz6gL+yUm7xMpg3dIzWmJM3Y5TaQNO8pt7+xE1Jtp
	 dbjOdwqKgIW3Sa4e2zk03UfrfCZ7v2/NS077MZ7ksYDoDgzKOuN1ds0xbwHcAHNLTJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="EWbMp0/q";
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EF35606A334
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 18:51:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EF35606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EWbMp0/q
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-384c78aa0dbso3321525eec.0
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 10:51:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796583112; x=1797187912; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RiQZ/KjHmd+JCl2NKIiB+66megbnLJYpZG2HNhW2Cms=;
        b=EWbMp0/q9GjJVO5dFCrqaTRb1OpadeawB6K1kGSRZw/PNufjsdKdjSbY7wSRBDgc0C
         nCZ1fBCk9Um2BBZKOrcWuGGYifRYl7M+gVG2R6HBKXOtHvhbosHWjFcmlL2Fx5v6WfOP
         +L3GhRyW1FG846CLQBrJY/UhPfaxYnoPuwmFyV9hizqdNYChjZ/iBgUHZ+Em4n0+3fCs
         fVjGHuoBIj9b2+4m22oHLEqDM9yGT4Dq+WnRcVxo+q1Ub2Ts7p17YMXog8DrJ0jRr43A
         coI2bKK7cU3ADFxvZ4DzUF5Xl0opMlNq7/tcLsXU8uz6DhnifFEWKGbTJ04Fc6KY+0sT
         iZQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796583112; x=1797187912;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RiQZ/KjHmd+JCl2NKIiB+66megbnLJYpZG2HNhW2Cms=;
        b=znnWsEPZVaY2De0ZLj53+cprTitcMUE/jHwCFFH3W0zGUzUUzwtTaB13axBqz91sdb
         9E71TpkW6GFS/izY1WmEmjJjntc2/j4bflhCbo/Kto9V9QCSmY02n/Qd1ZJqVvUGnZ4T
         06MA9NsxKnSXum8Jck7AP5Enk+0q2eI8Oon9ngITk6aMZerSdmEQZQzeO+eKST4rGoDc
         o2K5PkZgKtM9KdfMAv09zLrIVS1j17UjR5G9tP38+Zg3IPOwTUCgYP5+pzqaXhKSxWuR
         IMReyN7Co4EnWUGnpfb+Mqs8EGw1Bp1BsvFhQZ3qNR5CKZTk1C8q7YrfM2zld+IX4Jsp
         eFPw==
X-Forwarded-Encrypted: i=1; AL+hErE+uE8jF7WL0WDMs3IRgC1lPsNn2MIW29i4qxDgbq80cFI50Z2Rut2zYe2DMqZC5gj7DoOeWQa7NcpyLp0sbzoT@vger.kernel.org
X-Gm-Message-State: APuU4Z8HF2R4VeDSDBvt6aiqAN7I37nDRg0sUXUl8SQWtD32wpsjNxzE
	dVGfxRJEfLS9nY0JI4OZRRyf4KpKZhRgFynSHD9nNep5EMTZQQpo9Odq6lXiIoKGwJ1OZqyBSlq
	FpUL/B0LgiA==
X-Received: from dli25-n1.prod.google.com ([2002:a05:7022:299:10b0:184:6cc9:b13c])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:2044:20b0:1b5:4401:9d69
 with SMTP id a92af1059eb24-1b5d70f9600mr8313123c88.25.1796583112040; Sun, 06
 Dec 2026 10:51:52 -0800 (PST)
Date: Sun,  6 Dec 2026 10:51:21 -0800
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
Message-ID: <20261206185123.4143797-8-irogers@google.com>
Subject: [PATCH v2 7/9] perf build: Run pmu-events tests in parallel with jevents.py
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Currently $(EMPTY_PMU_EVENTS_TEST_LOG) and $(METRIC_TEST_LOG) are
prerequisites of $(PMU_EVENTS_C), forcing jevents.py (and subsequent C
compilation of pmu-events.c and pmu-events-string.c) to wait for the
test-empty-pmu-events.c generation and diff check to complete first.

Move $(EMPTY_PMU_EVENTS_TEST_LOG) and $(METRIC_TEST_LOG) onto
$(OUTPUT)pmu-events/pmu-events-in.o instead so the tests run in parallel
with jevents.py and C compilation while still gating the pmu-events
link step.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/pmu-events/Build | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/tools/perf/pmu-events/Build b/tools/perf/pmu-events/Build
index 227b02ff0bb4..8bcf7223ed73 100644
--- a/tools/perf/pmu-events/Build
+++ b/tools/perf/pmu-events/Build
@@ -233,13 +233,14 @@ $(EMPTY_PMU_EVENTS_TEST_LOG): $(EMPTY_PMU_EVENTS_C) $(TEST_EMPTY_PMU_EVENTS_C)
 	$(call rule_mkdir)
 	$(Q)$(call echo-cmd,test)diff -u $^ 2> $@ || (cat $@ && false)
 
-# Dependencies for jevents.py
+# Dependencies for jevents.py. Test logs run in parallel with jevents.py and
+# C compilation, gating pmu-events-in.o instead of pmu-events.c.
 JEVENTS_DEPS := $(SRC_JSON) $(GEN_JSON) $(JEVENTS_SRC_MANIFEST) $(JEVENTS_GEN_MANIFEST) \
-		$(JEVENTS_PY) $(METRIC_PY) $(EMPTY_PMU_EVENTS_TEST_LOG) $(METRIC_TEST_LOG) \
-		$(JEVENTS_FLAGS_FILE)
+		$(JEVENTS_PY) $(METRIC_PY) $(JEVENTS_FLAGS_FILE)
 
-# Finally, the rule to build pmu-events.c using jevents.py. All test
-# and inputs are dependencies.
+$(OUTPUT)pmu-events/pmu-events-in.o: $(EMPTY_PMU_EVENTS_TEST_LOG) $(METRIC_TEST_LOG)
+
+# Finally, the rule to build pmu-events.c using jevents.py.
 $(PMU_EVENTS_C): $(JEVENTS_DEPS)
 	$(call rule_mkdir)
 	$(Q)$(call echo-cmd,gen)$(PYTHON) $(JEVENTS_PY) --compress=$(JEVENTS_COMPRESS_ARG) \
-- 
2.56.1.915.g69d5ec7298-goog

