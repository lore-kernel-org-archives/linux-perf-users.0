Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796788789;
	b=WEVv8GAzZEHT1J6IMnqMHpgI6r4zH87GXhMXwK2jwaVHrgwiw+tJTy/+s22bDMWU3BR+
	 4j6ZzLTqaSdwD+tCL9QxrKpWC+fEk4facX//FzGE9FI12j7rW2kgXm1GSFnnIQJxd9XQq
	 J/BTi/RbUeFKabI097mrJWQKgryJbKQx4jVHUE0bcKYeDwBZTiYyRHJZQZTr4VioRSviE
	 zLnmJPEBFgi2GvGwTyPzZFuL+8KzoYVSbXMwZMYsx25TlNmWQ/J24A/+bgYtal1JHgQ0c
	 afiM7kW32Hs8jRjP9vyllCvmdTK7xPVG8qc1tEDbw7dwmA/rgZQ+udddjwBGQJNhsnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796788789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=1t9E3YRQQdxOUDloLKXDxmO0S9CMRlOw5uoEV/p/+j0=;
	b=LcZp0frQR5ckv9A2QsLL85FxBoN2QwhlrwiYBVFYLG/aPedna6WRhFZl9h3ZHFgOidHE
	 HgHIPUriApaKDfg5WK1GlBIGOMaF/fAHVvEfOG47+L4VCXjKS1E+9E0RwgNJpd+62Qds7
	 +hyStylxG3AJXorHwciZuAsDyNwizn9/p/1Kf6/CtZgrfop2UA2G2llb+71bW33L7cikT
	 moMZljd6m2j5EJzNx/AjujQQYlujAEZEdeJmluqF0B2OqVujAhiGHrU9SDTVtLAsvYsZw
	 LrsEo+r4n8PAITEj3wfVeCFVrjHY/lPqB7+b+1cr8YfjMrjxqz1j/S4disLrA2UpYfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JPX6lFb2;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDD1F606A681
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 03:59:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDD1F606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JPX6lFb2
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386c3309469so1046754eec.0
        for <linux-perf-users@vger.kernel.org>; Tue, 08 Dec 2026 19:59:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796788788; x=1797393588; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1t9E3YRQQdxOUDloLKXDxmO0S9CMRlOw5uoEV/p/+j0=;
        b=JPX6lFb2XsMGq1H5E7RHEuTfLzh8d7dM1Ak69twS1kG80GXrx22m4q9WOgijwM38wN
         X74+em8A7yDB/AXflZrUn2aX4SH1lhJv3zCpyyExWlZeIN5z1tlOHY8arNqX5EClCDvu
         BYDBrtvaSTSjZ/KXwNwz6J9tRcnXGvEB9Ja0N05YBWnevhHeHvf1gqQR5jNEI4MYaKf5
         BwiOgjIOozqFxas0cvnadERKHhyaQhgJ6SzuCkswUbYAyxRfaqPWUUiCiVk+QEe/WWOJ
         y3CTslU4OWLkczKkh8r9TzBi8RLfa5pXWw5vO3Z0FlC+k+9auYx7b1pLO0fkA43OvEP7
         Y3lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796788788; x=1797393588;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1t9E3YRQQdxOUDloLKXDxmO0S9CMRlOw5uoEV/p/+j0=;
        b=fPhWkB5h5w2wG/MMabQb/sFzW4l8A0xyyDqaezFTnahB8VbhvPrLO2D8sxEnXmLoZw
         ytp7t44RWoGz1VjQiVMyR7oOj3JcPaP45CLOfJwGdLEkjYUo6m4f8HWoMd/4jsXJm0oV
         wCslpKIKZi1Zw/YPHB4jP4oj20/eDSXsBlcS8yQQ0R+PCS9d/5iANxwg0lfz0ie4Nm4Q
         +ekbb4ekR3oJo2w8agxICTv3weTRws3R7fI6oPaTsCbn1WT/cNDvCOccYbtM9yrjNNet
         G8oulnJ0WjPP6mQk8E6cZz9DpNZ1eL3r0Twa51zE8V9dCtMVnaaknp8TmaJbH+0hpQ0h
         QDyg==
X-Forwarded-Encrypted: i=1; AL+hErFjwmxzknRuuqJfWlRXok42cJ++VWolEIdYnbg5ZgEfxtATqL2iTc7lI0nOjVt8puYJ+A28mkxcx0fe0DHWbvPZ@vger.kernel.org
X-Gm-Message-State: AB4q+uHL6e7HG/JZGvA0wDLbkRq16Wizmq/eXFd2YXGy7pMCtg1/k9OX
	pI13RITM6YqwoFTS1HFVUvzM54fMXTGdcK8NtcBpxaSMz2h//wCpjd2V4BHt5V2qBX84UvR7TYF
	zIRa1CpHqOg==
X-Received: from dybhm3.prod.google.com ([2002:a05:7301:2783:b0:386:33c7:a7cb])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:2a9a:b0:382:f0d4:1e77
 with SMTP id 5a478bee46e88-389bc3a3717mr1266458eec.36.1796788787544; Tue, 08
 Dec 2026 19:59:47 -0800 (PST)
Date: Tue,  8 Dec 2026 19:59:27 -0800
In-Reply-To: <20261209035943.18788-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208215047.2349040-1-irogers@google.com> <20261209035943.18788-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209035943.18788-2-irogers@google.com>
Subject: [PATCH v2 01/16] perf pmus: Don't skip core PMUs as duplicates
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

