Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618001;
	b=41oOc48CmYISmfAao8kPPff+2DkjSqxsNhH9OBE0wfV3dCfmaqHk/zCrSi2yrnZeVIPT
	 ebjzlj5aKI0HZBrG+oCZUApl0JONVm2JuY7P9In3S8Mt8aGhmHaWaUqcJN698cXomvy2e
	 25U958oLA6TvnBr8x/24GJs8seXIgQF1pz581w01F0P1yHDw0VViYg/LOdZP4BjlCYrXp
	 REEQQjXzEkzot+xQqYZfhwSZVZ7G0ghh3P/pzaT8niau1aUnHZk6znfMboU7s0IfK53na
	 cqWSJGHYAIIF+fKxixYK94F5Vz8S9p6M6Ur3YOKTxHRMEV5wboeC4kywKwb1I9N7HSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=KXth5nHOUGkCzvmYDHrAkobmLw/C/RwhTXSqtSOi33Q=;
	b=uWjDS3PzFnRGmNJNoTqCJTJNeUyGbeqMeA+v9SrGpQnRpvMmAH8GQzaVW+hJdclmv15n
	 03zbW2Os8xgmciWe8mNJQpFkjCBF4Li7LWNNan/bFpyNc/mWx+GBLS2z32/Fa7MiXpKK/
	 YSReWeYnbL/y4NcJhpx/uotPpOpB0ATRA2zKaw8J9rLGfjM+qxhIiX9b3v1VOG+Sdpyzf
	 svo4euz0d1p6ZkEX+7fNK5klp4YVK2di5U1MMkkaxsvmQuBWCE9TReDD3X3Ed1f3/FRnz
	 2/uZoZxCQJqblVfjqUFuQpW1VMPDTG+m210oPtFk6IO6VOuFYtEjtQJXaQyYoKoiPfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YzmSP5W7;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A32BB606A337
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 04:33:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A32BB606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YzmSP5W7
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33713e5e6daso4748086eec.0
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 20:33:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796618000; x=1797222800; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KXth5nHOUGkCzvmYDHrAkobmLw/C/RwhTXSqtSOi33Q=;
        b=YzmSP5W7PbvoFFE+YfbV5b47dhVgBlMNv4JsTxjvMJB2aO7H5NEcnADngYvkOzyMhZ
         EaJi5mt9b6OBsDiSOo21YSvsjbRl5fAt1UTeGlWQM7QQSYZGx7bbRkQXWvng/S3/ffli
         w7dMGrsbU9ZyRNUB7y0ULGfUvGkP/OUrgkcnnib/BV8P/XVZhegRC9SI3vEqAW+1RSzz
         OYB3U7ziRp56SZo2YuCdKLXPn9GM2zPzL81ItmafKat7KX1OLsDL++8qnUTTsayYtzB2
         HVELv5UaopllWp68PTA0YkaBVV+3k3PYsEx0Qd7bquyQyhm4jJLib1o9kADuvG+rs9jm
         PQdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618000; x=1797222800;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KXth5nHOUGkCzvmYDHrAkobmLw/C/RwhTXSqtSOi33Q=;
        b=CWfDItmFf2qM9WyYjaNPvlSAcuCDgEwPFNxSTWCbLUAyyPuMDGtfdMzoJ5T9YDUA1C
         ct4yFc6+IVAaA5PptiRDqPTrFRr3c+HA8rN/bHqtzp5B7XD4TMlAvvV5o5ugdc4gSZIO
         GwgkZlpoov/3IrgTbcPA6VBLYjPmp3JdewgcDkBpu3i4HnLgx+hO4VJkOFDAq0skjDtE
         O99R5sCYb7mTbH75yvnH5pqveFI8UcMCx2NdrtfAXuH5rO5iJk2kHmQipCvM1EuNM7P8
         BIFF9FC+8emkHykqxrtBSNOTpKXWjhqLEgAqBpqSsWlRhEMnJrSGR7EZEUh1gs5PdShj
         bSdQ==
X-Gm-Message-State: AB4q+uEH1GLz8LFoqZ8uBwqUKYonDAOAUZEfIrxDxobTIKFxSNS6doML
	/IH0OZjSr97gMvoJt0v6kXUdRe9z991AHF1Ii3aSGASJjv986kyTK0LHYZ1b9U5WlQfF5tewQWQ
	Tu/cM/1UXCg==
X-Received: from dycqz9.prod.google.com ([2002:a05:7301:df49:b0:381:935d:2548])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:65cf:b0:36d:4560:dd38
 with SMTP id 5a478bee46e88-3875220da8fmr9082070eec.37.1796617999449; Sun, 06
 Dec 2026 20:33:19 -0800 (PST)
Date: Sun,  6 Dec 2026 20:32:44 -0800
In-Reply-To: <20261207043316.1158103-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207043316.1158103-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207043316.1158103-2-irogers@google.com>
Subject: [PATCH v4 01/32] perf pmus: Don't skip core PMUs as duplicates
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

perf_pmus__scan_skip_duplicates() skips a PMU whose name, without a
numeric suffix, matches the previous PMU's. This is intended for uncore
PMUs, such as uncore_cha_0 and uncore_cha_1, that have the same events.
The check was also applied to core PMUs, but core PMUs of heterogeneous
systems may differ only by such a suffix while having different events.
For example, ARM ACPI systems with two kinds of core name their PMUs
armv8_pmuv3_0 and armv8_pmuv3_1, and devicetree systems may name them
armv8_cortex_a53 and armv8_cortex_a57 where "a53" and "a57" are hex
suffixes. Only the first core PMU was listed by "perf list" and the
events of the other core PMUs were missing.

Before, on such a system, "perf list" and "perf list --unit=<pmu>" only
showed the events of the first core PMU, the scan having skipped the
others. After, the events of every core PMU are shown, as on Intel
hybrid systems with cpu_core and cpu_atom PMUs. Uncore PMU deduplication
is unchanged and pmu_deduped_name_len() already avoided removing the
suffix of core PMU names when printing events. Similarly avoid removing
the suffix of core PMU names in the raw event encodings that "perf list"
shows for each PMU, so that each core PMU's encoding is shown with its
own name.

Fixes: cd4e1efbbc40 ("perf pmus: Skip duplicate PMUs and don't print list suffix by default")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/pmus.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/tools/perf/util/pmus.c b/tools/perf/util/pmus.c
index 8d3238fd23f1..03d79ec5037f 100644
--- a/tools/perf/util/pmus.c
+++ b/tools/perf/util/pmus.c
@@ -488,15 +488,14 @@ static struct perf_pmu *perf_pmus__scan_skip_duplicates(struct perf_pmu *pmu)
 		last_pmu_name_len = pmu_name_len_no_suffix(pmu->name ?: "");
 
 	if (use_core_pmus) {
-		list_for_each_entry_continue(pmu, &core_pmus, list) {
-			int pmu_name_len = pmu_name_len_no_suffix(pmu->name ?: "");
-
-			if (last_pmu_name_len == pmu_name_len &&
-			    !strncmp(last_pmu_name, pmu->name ?: "", pmu_name_len))
-				continue;
-
+		/*
+		 * Core PMUs, such as armv8_cortex_a53 and armv8_cortex_a57,
+		 * may differ only by a suffix but have different events, so
+		 * they are never duplicates.
+		 */
+		list_for_each_entry_continue(pmu, &core_pmus, list)
 			return pmu;
-		}
+
 		pmu = NULL;
 		pmu = list_prepare_entry(pmu, &other_pmus, list);
 	}
@@ -785,7 +784,9 @@ void perf_pmus__print_raw_pmu_events(const struct print_callbacks *print_cb, voi
 			.long_string = STRBUF_INIT,
 			.num_formats = 0,
 		};
-		int len = pmu_name_len_no_suffix(pmu->name);
+		/* Core PMUs aren't duplicates so keep their suffix. */
+		int len = pmu->is_core ? (int)strlen(pmu->name)
+				       : (int)pmu_name_len_no_suffix(pmu->name);
 		const char *desc = "(see 'man perf-list' or 'man perf-record' on how to encode it)";
 
 		if (!pmu->is_core)
-- 
2.56.1.915.g69d5ec7298-goog

