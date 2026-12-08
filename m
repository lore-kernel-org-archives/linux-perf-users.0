Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796766653;
	b=O0KspOjn/esDbl9kswAzZggrLyoUgV9cdXrIWpIHdnu3B2u4jE2iAQsibgH278FtGFHi
	 tzbLZTyjx1BYTuzX+aRBv3cVfTsI4IPR0C5lS7NqhLNZk0r41OeOfg+51Td5B1X81242g
	 Gj2sw+cqkBu6Gre18zOreneu6ohln2Wva7ftxwPl9oXDdtq7xtmLpTmuGiGaSmNb6BNTW
	 nCIJMHUQOeDCcCTHFGAS3Uu9k5MEwuZZUI7PrmSnFCnjulLRljI5pUuTzv/9VZnfpsDP+
	 IIgNPbbKbeBd7qcUDvqhatT30om6kfSYi2eokjJ4TQ4eERyKgzvyNnuAaiUgTi+fOVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796766653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=1t9E3YRQQdxOUDloLKXDxmO0S9CMRlOw5uoEV/p/+j0=;
	b=YYSU6MKAX3pmUdpy3ycAeIY+r6x9SRvpsS31wFu4XqrROjAJYg3BBn999qr7ui3zHw3b
	 kWaTJu4aBD+2VUOO1HJsGEh2NuwD9HmOc/+SQixwvp1JOC6WkeersTeHOKaM/dxKgclDL
	 X6ieV1X2PBs2OLUa+f9XIq2lJjJYFEsfvDxd94hI16GidMBzuQtJOxGa1xnEGIM6zLxEw
	 kBqAI/Oeoz02xe0xaP1Y894Z+GUXpYm6PfbdSndFA7QlrLiXsGL0n2TsHL0yLdeo21RMP
	 hhCmuEDR3kpTHA4b95DOK0LXR5GN42AP8gFB0dPgjoV7L/SZAMDii7Csjce+XyJl+oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c5qHHtl8;
	arc=none smtp.remote-ip=209.85.210.72
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73B45606A334
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 21:50:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73B45606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c5qHHtl8
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-8615cc92488so353654a34.2
        for <linux-perf-users@vger.kernel.org>; Tue, 08 Dec 2026 13:50:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796766652; x=1797371452; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1t9E3YRQQdxOUDloLKXDxmO0S9CMRlOw5uoEV/p/+j0=;
        b=c5qHHtl8MNjdJJy+Jq16aYQYum3ZDT745V3kDFKuAmK019cNFTfMsbVjVZIRIp1vpa
         2YqJ3Wih95J5Yxq5nAOlLEKVICIbf5k7yiHBOaRr/CsPjsXLqeMNaKGK++W1oVHacd00
         4iVqc8Wj5zRpSgs0WqMZ6GeqYXkbPf/cXOUV2quM9KLO3tDtqPY6oaDbf2E9QNjdYHwT
         PUbOcfQby8BsBZu9Yy0fNFVFRQdsYAqDJYb7ybjOJ2FlCH5WhDCvPvyb3F7AFCoarbi6
         vN5ZlETJrU03UApeZKlynFDN/AZOpWssJ1Kr39KOVh71meC9gQZhTVK6Pa0gSPV5RgIu
         F1aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796766652; x=1797371452;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1t9E3YRQQdxOUDloLKXDxmO0S9CMRlOw5uoEV/p/+j0=;
        b=MrN6pBLdS+xunAFxhQt+2LaGnJhPFzd7rSiAER78MeFeFming5scUiw3VnyJksNKfQ
         NO+KxGcGVOvmuiS9swr4zYdip2wDyYqNlbyvQP1hE16HKNm0mE0Y3UQ7HNiIIOUeKyOC
         nlaaOFV8vVxpGVJyYGJ51aXzBoMIkrA5Ez0BR2AitMJguejC1RxyTjU4AZSmPBHztlt8
         9O4vvpp6V8+bwyXIwnSC6+CeOtSNPaB5fkSvV4IGo59E5od+KY8l5rzNaWomHFyeIzLJ
         XlgzEoOXNoUUEJP8mOYzshRpbyd3VQIj7zBJvr+rQtDsciPqLHg1iOYv/Bm0kwYpywRY
         ISpg==
X-Forwarded-Encrypted: i=1; AL+hErGJWXPEPCH8pv4y0FbYo4zUpXKUNDUfb1gIkAaB5r2atYcSw77ybDAOqCS0mNGCu1V2rl9YBJAu4IH/LBN/LoNm@vger.kernel.org
X-Gm-Message-State: APuU4Z8hhJEGYjT2yYT26S4xWO1C0LfgCkTV8ZXUlyuT39I7ZNzjTKYf
	bsSYgU9Gecr4XikpEk6IsXs2MSzdYRlB2VrLC+cY0NnQSjIHcWue4Rb0XhBxNiTjsXx7xb7wha+
	e/Xl0sjymWw==
X-Received: from otox1.prod.google.com ([2002:a05:6830:c1:b0:862:83e6:985e])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6830:b15:b0:862:bb04:b557
 with SMTP id 46e09a7af769-8643c48413dmr499280a34.8.1796766652088; Tue, 08 Dec
 2026 13:50:52 -0800 (PST)
Date: Tue,  8 Dec 2026 13:50:32 -0800
In-Reply-To: <20261208215047.2349040-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208215047.2349040-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208215047.2349040-2-irogers@google.com>
Subject: [PATCH v1 01/16] perf pmus: Don't skip core PMUs as duplicates
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: John Garry <john.garry@linux.dev>, Leo Yan <leo.yan@arm.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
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
2.56.1.987.g2ec0ab4260-goog

