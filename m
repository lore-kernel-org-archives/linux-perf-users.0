Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796523135;
	b=AYwJHqg+0HVUJdrKsR00BOFbiqvAIzXG2NBs4GfrcddPCzzxKYgmCj7TjWa+oBBWb0KA
	 tUrcSfffo8cl2+EUN01BZ1BnV3nSYBO9IftPa2IYG93hzHBOHS92GbW7YWBfwWJvaUfGX
	 gRylKlibGYSXM4Htj1JGu05yTzx05j8WXybY3WeY8kJibQXUwiXDzIm2klMyU1TqMYN7W
	 CnHkEKWp/f/AfcYNoVZVoNjLVJHMNFSx32gEet9T79kO11z3VX0FkpKPvdGC9QFNDJqyp
	 5TP26sTeZqiEgpxJgMPz8QIFjCegbPo4fGistfod5Y2aZcdia3nmgWpFXsFp/OsvHiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796523135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=XoGAaz0W54kYn4AcXeVL/lllBjp549iPx3N2q4fLcK4=;
	b=aw87fxWqNRNzewb/ANVFwFouowtHukuoDkME9rDseMEErBopuSWCWfHSVbxtloxW043z
	 K6IIGqt50MGvjHf/mTcSeN4+dnD/nyCdthkJR+Qv+Qmj42M7KqYAJI1a73yj5SGc1ST3a
	 SpHsmk0A3A9RhnSdPnRbWa06gmjaFUj69tkoEAq+0M0SgMWOj1mIqDOYD//C03nZJnr2h
	 OqFnTZVwCLTk5XtzcFyVg13YQpGOutzbqtCtpr5C0QdjAZm5JX4GMr7tk8wfSFzsuWzLm
	 0AQjU1ZRr2kPnWqb1yLUaahWGVMCRFqR5aBybR52O54qBNBWSTDNU4sNuYzX5CKKOZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GaNJcbq7;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6A9F606A322
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 02:12:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6A9F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GaNJcbq7
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1383723dfddso3474485c88.0
        for <linux-perf-users@vger.kernel.org>; Sat, 05 Dec 2026 18:12:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796523134; x=1797127934; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XoGAaz0W54kYn4AcXeVL/lllBjp549iPx3N2q4fLcK4=;
        b=GaNJcbq7y9drAjQqkCasBuEGuk5kNZ4XYDfRwZKbw05AAEeFaS19Pp1hD2nTljwJHw
         nLUbKOnhrX07+5aGng7bgXegjwigCPxHUZOidAO/0lekxhcTmJwVCz2MEDpgip0fgTRc
         xAJZkmdnDtohdMFsKHfvSM6ftT4PA9SlfddrMQ5t+hEAovPqjWWC5pyXvI0Drl81uCyn
         mcltHEqCeaE5dWGvzJjdhoju0JiqOvE0SuKfR6e0hUXYL6qsmxManoii8dJPDPKy09Nv
         7m/YR5u8ZZBgKb8NBd1Zk4GJhj3LXhnzsKq9/GzI5oHUlA26Eiut/DU32pDMn0jNLj4n
         9P/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796523134; x=1797127934;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XoGAaz0W54kYn4AcXeVL/lllBjp549iPx3N2q4fLcK4=;
        b=eBhNzyLzv8q3qPPYJOPLZUAOoUqIhBj+7f8wReUDDi1HAWzDRI35cGdqmfU83pOoCw
         fLGoYTz+EdWAIRTonehcecVLh8rcrZr8+nF0o8qdYN5M7wSd7Ydc9FymeIpyJWAKIGlS
         pxy7LTnaam/T9B8NgZGGS7JjCoFDP8hNxzyuUB0VE6jEW53Nm6VVOIFDVUhaA1vIucwf
         9eHQrA7h+T78YR6Q7SehtftExeVZkO2DeMJ+hmvmpCxJ5oiMn0g/TYzjoe0uWU0Pc647
         EkBNKg/eZ49BbbLb/7y4oLTR/pMwI0WS3BS9zJf00/ZRICpAG+0hPmAEMSUl1gxuT9VL
         t4kA==
X-Forwarded-Encrypted: i=1; AL+hErEtnbaxtAdxyo2bMZK2K5hL8XBd76XqfXAe12An/9gHKyfdlJ+dIFD+ffgqqQSUQHVMw5u2Sbeqh63Yeei688eP@vger.kernel.org
X-Gm-Message-State: AB4q+uFZvSY1O2YObN2lNUH14ci79TyOB4bDbo9cZVP215ZWv6UwfH4L
	yveblRmX0RmMZgk5dbMUpZR+Sw/GeRxYnoTNDYDXN7XiGWGsFEHLscNQ46YbY9p3xWmld//Nuzl
	zBo9s3ZFmQw==
X-Received: from dybnq7.prod.google.com ([2002:a05:7300:e507:b0:351:4a2a:1ece])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:b590:b0:387:435c:c225
 with SMTP id 5a478bee46e88-38752149c19mr9220760eec.24.1796523133605; Sat, 05
 Dec 2026 18:12:13 -0800 (PST)
Date: Sat,  5 Dec 2026 18:11:45 -0800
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
Message-ID: <20261206021147.3036701-7-irogers@google.com>
Subject: [PATCH 6/8] perf build: Run pmu-events tests in parallel with jevents.py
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
index c0f6855a17c9..1bcb88e8b0e5 100644
--- a/tools/perf/pmu-events/Build
+++ b/tools/perf/pmu-events/Build
@@ -220,13 +220,14 @@ $(EMPTY_PMU_EVENTS_TEST_LOG): $(EMPTY_PMU_EVENTS_C) $(TEST_EMPTY_PMU_EVENTS_C)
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

