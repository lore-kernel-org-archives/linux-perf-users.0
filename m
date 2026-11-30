Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796078622;
	b=MUmao47Z/Ij+QN+7b1Bs4cN+0Qcft/6kfYcHHAIIrs7dxZX7OvP9Jl+kvx1xlmLoJclo
	 /DZfuPTZrX86iPzoKDRnSnESQngwta6tvg9AArpzOjMDmTQrnib3dHyr5Drw2hoyVQDX4
	 vqjIPjfEUHMrYOoAlu8DONROPdBTbYaOBstB7nvAqPmVYaWbDiJWR43fafDw8knc/IZpw
	 XgWKXhBtKmDHl+ZTWOP/4gZ4tMAQhz0ExcUXdY9HkofRvVmFYnOV4wD7XCyb4aB351Rl9
	 jmsaX9ppX7YZymgERt21NdlVgOsDFVl99DOwBa3wvHhq6OBQtiJdbmC1n7FsV3Fyfwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796078622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=i/C/AHoe0DnO4qrXm/P/OYE39CRJwLMccuwLr8KjW4s=;
	b=cUU0a+eHs4oKlLIpkEn127BwHNXEpDNGmpEj8FmawSI+qTPyOsOd3cihs2XCq2KnFsYx
	 grxkYjls4v4IWaoMRM0/DY0v7pBB3nl8DFI6XvkyR5YrRUIslneQD1Z7KuYHLsTL8uD2L
	 seGfUONsU5VX+SvAorsIkqUNdO+0ztfqKNiO/I8HwSdZQ24dtYWYrrqu0LhScQN/6JbLF
	 AoIYEKwspHMLX3xv8rVfr/IEibcvBtxPyqltyLqcg2VqznaJD8dd5ja4W9kOwyiITpFqX
	 o7hSVU40y9o5cPkWB47LlTY9QKsI7BFmNRmjhYYn1CLaC+Y1ENqapJ0V1cEWeLVYPeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pQZl951o;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 478B2606A334
	for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 22:43:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 478B2606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pQZl951o
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-341eff9e381so16074905eec.1
        for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 14:43:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796078621; x=1796683421; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i/C/AHoe0DnO4qrXm/P/OYE39CRJwLMccuwLr8KjW4s=;
        b=pQZl951o86zFw+/TCubh+YzrdRFe4qJq4FgtIiov9NWdnb7HrlS7xzsoUz4Mm9+veR
         B0FSvbWIUEJfAMGJdoKjsM4MFgLjCO59UM0Z7ExWXNRsV34LCmMRF/VAuz7fWq5x1NbH
         Kb6D9KLU2+gAt7iFbHHUCUze15Guhd5mJsCb9S7wi8lRTmZY02rTPtAyEcLsnPg9vZa/
         /NZ9euC8FUtqBD9U9/qPp/Hd1t/CKQrExRa976gX501Cj3HUwKI+oFw7IokxSctkhTRH
         Um7to+S1i7ELREDRtM6OMEMcX1yuuyt6AdEChnW5U7NgDLLDXdF0p4egQ/u046eNPW8B
         h1KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796078621; x=1796683421;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i/C/AHoe0DnO4qrXm/P/OYE39CRJwLMccuwLr8KjW4s=;
        b=B2V3pnuVhlfpB9FPRAtXHtCsgWIKwht2y9bTFkJsUcOQnJFYC0s0XJJ0cpHuxmZzpu
         uMOG5fcDHynO5v2MSTRfiuVkujkylAUXxTkKpi52+WWPLwldpPWTddJsPxiHqSqWANvm
         08XMsdHzEumBLa3a6qqeW1uY8CbVYy0eH6mH7MOYqnnGUtsQUNsyw0QB5HaaHSepMUmF
         5Y6uCBUsHea20liK968y+ziAVlGeAspRIw/ESP8wpGb3fmXQw0w5vNW7rQhzI0NWB8W8
         yqI93YoR2Qk1A5fYgvltEfV6YF9ogjaVL4ycLoCWBq4Ci+SkAuDeRFOurd1GqpmqLpsb
         nMQw==
X-Forwarded-Encrypted: i=1; AL+hErFAEts4BSA4JPw6UrDeZJ0JacKriPXIitZqDr7ueq7g61WzKfYnSG757fAvP9YwOEnv5AvvcGMq3dw7ZDP1eQlc@vger.kernel.org
X-Gm-Message-State: APuU4Z8rq+rD5YeB0rsXiGSt4Q6uecRIsdYxO4FDCGF5vT7Z/aoCo5E1
	09Hk01EBTXJ/y8CyFzycIpzkrlt/NQwx0VThKcw8YWpkeXuGXiNbIRORTjdI6Yq4mO6hppC05OA
	Ppd/UodK7ag==
X-Received: from dleb3-n2.prod.google.com ([2002:a05:701b:4243:20b0:189:931c:18ef])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:1587:b0:1b5:a243:198a
 with SMTP id a92af1059eb24-1b5a24319bamr11963132c88.18.1796078621195; Mon, 30
 Nov 2026 14:43:41 -0800 (PST)
Date: Mon, 30 Nov 2026 14:43:30 -0800
In-Reply-To: <20261130224332.79575-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130224332.79575-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130224332.79575-3-irogers@google.com>
Subject: [PATCH v2 2/4] perf stat: Skip per-pkg secondary CPUs after computing deltas
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Ian Rogers <irogers@google.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In process_counter_values(), when check_per_pkg() sets skip = true for a
secondary CPU in an already-counted package/die, count was pointed at a
local 'static struct perf_counts_values zero' before calling
evsel__compute_deltas() and falling through into ps->aggr aggregation.

This caused multiple bugs:
1. evsel__compute_deltas() saves *count into evsel->prev_raw_counts and
   subtracts the previous interval's raw counts from *count in place. If
   a CPU had non-zero counts in an earlier interval and is later skipped,
   subtracting tmp from zero underflows the static zero struct in place
   (corrupting all subsequent skipped CPUs for the remainder of the perf
   stat run) and overwrites prev_raw_counts for that CPU with zeros.
2. In non-global aggregation modes (such as --per-socket or --per-die),
   falling through with zero (ena == 0 and run == 0) into ps->aggr makes
   evsel__count_has_error() return true for non-cgroup events, wiping out
   the package count accumulated from the first CPU, marking ps_aggr as
   failed (<not counted>), and inflating ps_aggr->nr with skipped CPUs.
3. Calling check_per_pkg() before evsel__compute_deltas() checked
   cumulative rather than per-interval ena/run, so in interval mode a CPU
   that ran in an earlier interval could mark the package used even when
   idle during the current interval.

Remove the static zero struct, compute interval deltas on the real CPU
counter values before calling check_per_pkg(), and return 0 immediately
when skip is true.

Fixes: 779d0b997e07 ("perf stat: Add support for per-pkg counters")
Fixes: f976bc6b6bfc ("perf stat: Aggregate events using evsel->stats->aggr")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/stat.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/tools/perf/util/stat.c b/tools/perf/util/stat.c
index 6da3dbbde0e2..2f3dce698d1f 100644
--- a/tools/perf/util/stat.c
+++ b/tools/perf/util/stat.c
@@ -398,19 +398,18 @@ process_counter_values(struct perf_stat_config *config, struct evsel *evsel,
 		       struct perf_counts_values *count)
 {
 	struct perf_stat_evsel *ps = evsel->stats;
-	static struct perf_counts_values zero;
 	bool skip = false;
 
+	if (!evsel->snapshot)
+		evsel__compute_deltas(evsel, cpu_map_idx, thread, count);
+
 	if (check_per_pkg(evsel, count, cpu_map_idx, &skip)) {
 		pr_err("failed to read per-pkg counter\n");
 		return -1;
 	}
-
 	if (skip)
-		count = &zero;
+		return 0;
 
-	if (!evsel->snapshot)
-		evsel__compute_deltas(evsel, cpu_map_idx, thread, count);
 	perf_counts_values__scale(count, config->scale, NULL);
 
 	if (config->aggr_mode == AGGR_THREAD) {
-- 
2.56.1.839.g22a8290db9-goog

