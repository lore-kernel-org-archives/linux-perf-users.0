Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796584912;
	b=sw3mTcdswH02c3jd6CQitSokqVW7PLu9HbUHx+CXwRNlx0DKYq2MtTJWOcajqqwxGqV2
	 0XmriInSy7PRj6uX8/RLiDP0BmCfkey8up+ln+rgOA3oLRtubWZiA8gHGqPaKjj4tnkf8
	 TRmQDxcaTlfF7cgkhOA+YHLWKeqAMEZVgIkX3Xq6BgPpGB1ADFQ52sgsGx8qRSlEIrtD+
	 scoSx5J1UnrQe2DebLAiY5h7OYpEH7ERIKOTeJFfMLUyUOWBtKNygTa8Ak5zZvlWS/dFW
	 lR+2K6Vs+hyzzfcFHBt/D2deAP/nv1PmIUtPh1fk70L3SZwJJ704QMifsO8MtukTRXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796584912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=fOBcMYuLawUbTYDSRk4eXtElCi/Mv6tDEe5arANc0Cs=;
	b=jkXalxgA9KgNYcL/2kh9n+BmLfvAlqd2SRKfd1ESpLXsTRemGaUvBtzte91ddPxC9T8V
	 AGAqIC204znaFHX0kckbdFbBS4p9BWAePZbxRSdNNQTcurnnA9nzsfbvAnGtJCKWkO1fg
	 6Z7yaGTpdGuAIGc5ZdPLsUCHSYv1LKICmcr5rAzZIIGwzYPwrTUX3XWt/jf17sMbsSz0V
	 atM1M1LHqg4mihKyvrk1Mg2Tp6NshZ/JR0gofSZnytIeCIYNKlJ81YLKvUbGW5ZqRewkj
	 LPmCSpyYvL7RxJnVpNYjvm5vXjsGlXIO49zZineGXy1vPHVesFkeiE5wdlLLnvpacNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=STgidNcP;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E822F606A332
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 19:21:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E822F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=STgidNcP
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38355b03cb8so1538420eec.0
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 11:21:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796584911; x=1797189711; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fOBcMYuLawUbTYDSRk4eXtElCi/Mv6tDEe5arANc0Cs=;
        b=STgidNcPyUnLqL5pEeE3G9q9hse2C8yxPIOPqDp+FiGON6myG7+PmLB5twGF0rdAvQ
         43ZLhPHhGsZMrBYwUZm5owCffAxqYjwy+iYAg8Npt0Xf6Gp7f9OiA1q/asQ2skCMborA
         QXfOK1SBu9mHmWX7XTmUXWWbV0O8kzy0V8ABpDGl4dBMcVgRy3iR8+jVGaa3Hvnhs1U0
         wDEUYDDWcCNABVfjv9MwHILBbe/kYXv+G9rRqgrRBEfywg52CxQDFcIXerwHZYbKuXRL
         3rVM2BLF5vYeyyQDQ88ZyULFXODBLm0nblxiDRp4YvIPfW3Aah18N/5jnThQ9DBd7/0N
         Ucog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796584911; x=1797189711;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fOBcMYuLawUbTYDSRk4eXtElCi/Mv6tDEe5arANc0Cs=;
        b=nHp1zLORkjELXRXdo3pVWka+IIP+lMO8w2ooYrsX+1c/WIr/Jv224AB6Jm2ZsADzRR
         Tf6zNadIuRC+vkGVzgZJBQhZdIQMXNlHkymjU/OLaHS9fiUrCDA7OEh8KTtQHJPB5QqE
         QFf+3tIzslie2/D8tiD+fICRB47KsEnFn1fQWneUUYXoQIRumw4876seZ31aZU/2DNhc
         Vkysc2DXgAZcVnSQE/ZEofe0SdyP//oxUDp80MuJdNvdkZEeurSdePKac23cDpJWVaQa
         jYyCH7x+gabTyQd5bGD/RMjEFpnjcfsDw2ookXoduudq4oEDoeBf0hCQi/o960KThjB6
         XKIg==
X-Forwarded-Encrypted: i=1; AL+hErFI7JYL7Gfp0L9zBjw6r98aefxslxHH2PZN5ZAKqs8Oykc7f2Lf6zf1SSiaIF5uFES/HuMqdKxvuju4uujAjscY@vger.kernel.org
X-Gm-Message-State: AB4q+uGrFz4TdthQxZ2quUpIZGTmY/V9mfTQGouwp3KPuCFv7vEFrqYb
	HJTkokzira7v1fCvEjTpj201lWMoXUA/Z8607w+L0mKS6aYKo7L6AjBHBkdat/5tWYBrKAuIM90
	r5dFX1cIlvA==
X-Received: from dyblf37.prod.google.com ([2002:a05:7301:a25:b0:387:3061:2f14])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:881b:10b0:381:6ac8:ef2e
 with SMTP id 5a478bee46e88-3875219ff2fmr8561944eec.25.1796584910744; Sun, 06
 Dec 2026 11:21:50 -0800 (PST)
Date: Sun,  6 Dec 2026 11:21:09 -0800
In-Reply-To: <20261206192116.139444-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206192116.139444-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206192116.139444-8-irogers@google.com>
Subject: [PATCH 07/13] perf test: Lower mlock budget skip messages to pr_debug3
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jakub Brnak <jbrnak@redhat.com>, 
	Veronika Molnarova <vmolnaro@redhat.com>, Michael Petlan <mpetlan@redhat.com>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

When running "perf test -v" as root (or with CAP_IPC_LOCK /
perf_event_paranoid <= -1), printing "Not taking turns using the perf
mlock budget: nothing can exhaust it" at pr_debug() level adds noise to
-v output without being actionable.

Lower the mlock budget skip messages in perf_test__setup_mlock_budget()
from pr_debug() to pr_debug3() so they are only shown at -vvv.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/builtin-test.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/tools/perf/tests/builtin-test.c b/tools/perf/tests/builtin-test.c
index f88e4ad8a319..c416d21fa235 100644
--- a/tools/perf/tests/builtin-test.c
+++ b/tools/perf/tests/builtin-test.c
@@ -2306,7 +2306,7 @@ static void perf_test__setup_mlock_budget(struct test_suite **suites, int argc,
 
 	/* Nothing can be denied the budget, nothing to take turns for. */
 	if (!perf_test__mlock_budget_exhaustible()) {
-		pr_debug("Not taking turns using the perf mlock budget: nothing can exhaust it\n");
+		pr_debug3("Not taking turns using the perf mlock budget: nothing can exhaust it\n");
 		return;
 	}
 
@@ -2332,7 +2332,7 @@ static void perf_test__setup_mlock_budget(struct test_suite **suites, int argc,
 	if (!mutex_init_pshared_robust(&mlock_budget->lock)) {
 		munmap(mlock_budget, size);
 		mlock_budget = NULL;
-		pr_debug("Not taking turns using the perf mlock budget\n");
+		pr_debug3("Not taking turns using the perf mlock budget\n");
 	}
 }
 
-- 
2.56.1.915.g69d5ec7298-goog

