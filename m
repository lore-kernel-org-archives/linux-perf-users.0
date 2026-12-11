Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796956207;
	b=07kt0N6rlHaKvMNxMQu+90bYkuPw+WdehgGV6WFJuN6bmCneNZecuYUO4xjvXhWk1810
	 bzmpJ32apCtigZelqX6nu9zD+OS1siaFDHLzcGspkN7ukKvDrvrc41WhdqhdmDJCLwrMt
	 22030Ga8ZHz9sPPn0rKkPoA6RcYWa8p/ILdvtH8yhVj0x1Yy/BL9T5YCg5oBTYTorOk+2
	 EKdqUbVy5GuZFfjh3C3CnKmTyRBtyJi+M2OlByjm7PP0/xehwrMbDo5dsE0LG6ePnjiNi
	 rv6TDX3HH4xjT/pEmAeJa/ZVNRxC2yF5NJY0uZODos52+vVr4HVOEr0XDQnT0aMbNYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796956207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=/cGqKd/d/Ig8+OJCVfxDBBfCLNBLhDPkdhqnN2siSgI=;
	b=QC6YRcE2opsI8BYAfpS/RdZXBJrhnw/CXQ/LpK7j9XahXF65+ipV8YwNiti4iogyvT2h
	 BQgSXjj7+z8+v2TYmioMR3fJ8o1eWaY9kWK5rW0IbPiJOGCXcjgW02ryvrDsU9Y0e1dW0
	 2y9st/F4P9jCY4vml8Tsff7V4XQZiO0stO9qgs84Oyips6IlJ8URJEP2X+GEvTo1Oxp4J
	 bzLSwDMw6Sht/MFzClg3oYdvEm5tafM+qzVeZ5jZTlbNN+VYg5sL+gjAv3QMprxeB46Kz
	 9a3nlGTscpChGT/TQnEvU+GildcsKUgYswOUn+qwzGlsv3s62EM6PP+rHtsDULPILBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aClZWIsT;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F103606A334
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 02:30:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F103606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aClZWIsT
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-387504b29bfso14865eec.1
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 18:30:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796956205; x=1797561005; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/cGqKd/d/Ig8+OJCVfxDBBfCLNBLhDPkdhqnN2siSgI=;
        b=aClZWIsTzdt9UPcrtxFv9tNhIyxgUTKcaTYIKwDmwL6R2ZOWHe2TPY27wxNeAPS56m
         NI8RELJPoe5igfdR0s135oHCeNNT5aqIB98QxTsmxUJ5p204GfKc4ykmgfJ4fZexNiQ5
         n4hI+tI86ouUAm4/djbUXnM1A4bEVj2MIqv0y3qC3J6ywLLf+m4XrUEUKEd6RzgATLXd
         lhO8/+DUGRe3iKv+vFCzyd14yr5HyGTJF2MEeEuZKB6KaKVCVKynmiEn1OaEFSvfUwaQ
         NkSKd4az1rx0MrALpR+k8xhfBuyT5CLsQVcOUydOxnHPk90TZP+qBl6yH3P6Wm63VRlh
         MLbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796956205; x=1797561005;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/cGqKd/d/Ig8+OJCVfxDBBfCLNBLhDPkdhqnN2siSgI=;
        b=X+uMeIXGPb2LEzVD1TQnO6FFKwydOOooRpW2lzUC3SnMWOW0ht7bvgNMrMlDg5u0kp
         euQbUT07wBMsKWPJJ6bgtNiD5rPnGbSxLDZUObxRmugywmONp3gF+pBg1e+gYjy++5Pp
         h+MVa+yS33pWoTsqeJC1v+VGUWXdUZu3y0Sf731PSPGI3B0SXYXAPPJPTm1Vl2gSWPzz
         x1wcVuKzSR1eMH5wOAEaSCDXIDGtLjvtnvJTnVVa+TliUnHOocsGun2rbnmuvufacIux
         Mo77tYdrGb8X6GrWtXtZufhIyAR0MPkRL2eJIesbfLafmbDdbnjOyTeBEMAm7cOwPVNJ
         D1vA==
X-Forwarded-Encrypted: i=1; AL+hErHvKwFvuoFtjgEBknfxWol156xr8WFyGHdr44Az6q5Q+BWxXSV13oZrW9mSCjr+ltI0e6V+GqNvR+3OXPqnZjvD@vger.kernel.org
X-Gm-Message-State: AB4q+uHw+YA2I11NmLj74FzvTXlF+DhvYrO2maX8deyKTOLiEl7CjDPA
	6d1V70v3WKJN8HgXIPSSdamHzHeu37WtfIs+Kc3WN/dl4ppNsTs2uMXfnA7KC5ZkTHGJc+ztcT4
	tfu2aRi0HBA==
X-Received: from dybry4.prod.google.com ([2002:a05:7301:4d04:b0:389:e839:7f8b])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:2d06:b0:386:3817:354e
 with SMTP id 5a478bee46e88-389e35bbd31mr947160eec.9.1796956204668; Thu, 10
 Dec 2026 18:30:04 -0800 (PST)
Date: Thu, 10 Dec 2026 18:29:41 -0800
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
Message-ID: <20261211022943.4144106-10-irogers@google.com>
Subject: [PATCH v4 09/11] perf build: Run pmu-events tests in parallel with jevents.py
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
2.56.1.987.g2ec0ab4260-goog

