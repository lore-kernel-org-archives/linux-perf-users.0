Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763112;
	b=J3WZBn66b9RpKqiR6SI+LxZdp9soytVDDvg4gsth3loiJnlMArKihh/XQegj56rldGj+
	 +whJLFRYMxjjwbyCm7zUKCkqx/8laNIG6T7IlGthT68gkiyPrAXD+4khYFzPjq3ICBUzL
	 RX7FnbbZW+y0tOrmK2zAf4OzmapoQFCnJ0NYYu8CMVofbGXUhbdkDEDBbFwwN4+GvrnVG
	 DsoE9Y5rFzRb1x+HwX9l4+pol448Z00Out6RjKJNwqifwEWDlkaBoCvBZg7poKrYasK16
	 61wqw2nfyjlQ3/VDU2MklFH70Bz0anDrb/CktZvGMlIxeRh2Cd7xj2lBl5VgsD9kMhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=/cGqKd/d/Ig8+OJCVfxDBBfCLNBLhDPkdhqnN2siSgI=;
	b=ip5UlupQdvDfMCMx1i6irpW7BnA+LF4KGZ3G/Pukoj5GfryUE0nbTaDEkERnqnO40owd
	 8bwA4iqDGBGdrnIN8UovU3EwHWBlDS9VRZV0Mb2yGwX0F2XO7kXL6U8npP6bB1595MkcD
	 EiPiWNWCg15yqU/DprgeDN0SJ+GlE3AAF+/UpPzddEd8X6zEEMuPLy8pdRegnkKW4hQGy
	 37m3qYlV7Hh5Qg8ydvfH3ulhmCC3JN9yWnTJe+wcLSuHli+xdjow49xBqX6BeB8+28142
	 UBYTcZjEt/YOAhGFmUIAXpmhLd5zQ6TOJGMgcICJQcldUI5zl6hdlu9DB86nwj18AvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DjbIb5ON;
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50E3E606A31D
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 20:51:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50E3E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DjbIb5ON
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-71acf48ae14so201978eaf.0
        for <linux-perf-users@vger.kernel.org>; Tue, 08 Dec 2026 12:51:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796763110; x=1797367910; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/cGqKd/d/Ig8+OJCVfxDBBfCLNBLhDPkdhqnN2siSgI=;
        b=DjbIb5ON3+i5BD4IK9p16tB8fXCSAdknTgxJo3QCAaxWGRdm871g78zho23QkKn+gL
         oyQuzr4trO3FnZ0Sf88R8N5oxDxPyQ7w4WBjGAtAlUXLeiJUZ7bcGu05l8BYQ9v+JhfH
         7OqlnlceJgKZ4kwulcztg7AbLXwvYUg3iq7aGoikW8dyvMhw3k8VV+oZdEMxki1vqZu5
         nE0UOjm+inN8/SipvmaN2nIn38IyPAzwqQgRuMcdRRZ1Bm2eZbIQivtWfOdkJlP+6JpR
         0r6o1GR6xaO4ryEB4RKeytevIOjRlDMLybYhPENsEztq0uVAKUWsYYQ5oDxPDtNBTi68
         i0Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796763110; x=1797367910;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/cGqKd/d/Ig8+OJCVfxDBBfCLNBLhDPkdhqnN2siSgI=;
        b=IAjaZKTSewBFHNOmL0K6ULPhVrattQlmNx3kvbQOP1bxsD/0cwI3gkeZmMhuELDltA
         IKpHtenKwdpk9pmnpiUYNAiJGQT/ZXEPIn38jCyYsxZHgeQbeA+uR/wZGZDLYMwEK2MA
         uFEGBa0UlklyVXaRzjDJ+5YRuWE/gjLGYHV8vtjQfI898O3kVQPqHjJz2VDt19eRkJoZ
         YWml+BOYozCOjD2rJ68AFKfvCu3cP4kPUxLu9DRLFlyym9NFbb+GezT/+ydXN4clYp1C
         yek05YhtZI5nbyMUE1qAkME+brEx+bo1Wq1jrnZ3GUiMnd2erjYsY+viaIHjywkLO5lK
         voyg==
X-Forwarded-Encrypted: i=1; AL+hErHGN0r8oiCtW5CZ8M4FyLg14+xsNGNucvNAa0OQKTLHeBnr01/oHwuF0/sewgS3Pw7X00wvxs64/hnnCpiO7hgS@vger.kernel.org
X-Gm-Message-State: APuU4Z+YhVIoyU0okzW5LutdXUWo6kheuwAcuU9zyEa2GeIUGWlw2UeY
	acGg0CIiToATHpmPEAl0VOdsBCbx5M9J8lfM6cukspx0RTfCM9jrinz9uwxdN5Sz/Clj7YhTJ2W
	XJ2Mt6fjFbg==
X-Received: from oohx11.prod.google.com ([2002:a05:6820:c7cb:b0:70a:c89b:d13a])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:3388:10b0:71a:f498:3054
 with SMTP id 006d021491bc7-71c29a4ace7mr410477eaf.21.1796763110157; Tue, 08
 Dec 2026 12:51:50 -0800 (PST)
Date: Tue,  8 Dec 2026 12:48:58 -0800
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
Message-ID: <20261208204900.2063768-10-irogers@google.com>
Subject: [PATCH v3 09/11] perf build: Run pmu-events tests in parallel with jevents.py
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

