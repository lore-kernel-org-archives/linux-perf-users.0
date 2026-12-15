Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378523;
	b=Ca+9uxshn4yeMfBgRh1FcF3BrX5aPIhgW6LUTVh7NgzpOX2HeugC4LZ2xyt/I7AXGPfL
	 j05zZjaBi2jE+LquQEdG9qXeZ7g4XKJ5ljLc8DhhhiRp8OA7RPSW8wXR1XEBdt4CxfbeC
	 Y6jnvLEFN8vLm1yYe2hv/IJqNCAKz/LaoxL5ZM02Cjz+kqmidz5qPZY1RKAZDKzHo+Tl6
	 aMDgQf+H7Q9M0ihKhJbMh9aK1a0bP9q7oBo83LBPOFu1SsIQM1ZpptlZeO9iArmvADGf9
	 ZadkFUuf1cV6Pf27TrNsTVdlirt7sbPy9HGkMO6Kj88Ww9av3/D2O5eEMY+amTHHpoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Tp8nU5vQ+FM7FiatfOoKtQLdHdHnMlgDmzONZnKVU+g=;
	b=CQAbit/+ngzY23/UDx/EcIW4N4bb2oMg6FYh+m3mdHXsUnYUuboEx33e8i3el719ouCP
	 eNHHmzghDU+VplXkKQQAlDAbU5iyCxMWR8kl8N/ZhUitbx/G1bZuIdKse4wvmcH9u5lFB
	 OZ5+gXHA0OwonYcgdy/eDoOxfUCQ48jeuDePBiMGH0Zkm1thsTngOAgHvhaNphlaLVcgD
	 jSFPL8IeNzuFtYpLfh6aVBoYyVs9ySBqELTHTzCc4s1fUK6pkO3NxPiPCHUazOcTB0Dm5
	 Ea1I794ZwKjOX5WdkDcuQSRWidGl1lQvA4tdnJEVuRHu+Om14OTZB27ZSnRvpOzqfOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=C+Au6Y9d;
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF8BF606A32D
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 23:48:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF8BF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=C+Au6Y9d
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-71b793871dcso2272751eaf.2
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 15:48:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797378521; x=1797983321; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tp8nU5vQ+FM7FiatfOoKtQLdHdHnMlgDmzONZnKVU+g=;
        b=C+Au6Y9dQgthQFLNmlMs57eJcpL/oGMM3adXeK8E64Zs70TbfMiFV4lw/dqTDZ8CXn
         IoVKKzL/pH9gMOhvumd4Rye0lPhG35QTdLAlRoX1klGIWt9rDanACMb4CD0qR99q4Ao3
         kyM2Qvtv/XEoE9IZ3ic+0Il7r5sM5dmQ+lnTM/JJ94VyK/mZ89C/2Op/xGP0EuOcisLF
         F9hmemT0W+5B2+HVimThpQgDc9LPb9jFIceXZH0sxBLAPFXq87zbZ9VVy7u136klYXDc
         pcQ7cHPPruf7EXpax48gBrJpIp/WHo5YLc4MmPmKRTIMCLdarX0KrQgcpqtAo/Go+Gc8
         jY7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378521; x=1797983321;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tp8nU5vQ+FM7FiatfOoKtQLdHdHnMlgDmzONZnKVU+g=;
        b=vd/UIrTgTSKo6H7uPNaW+37gkjwAAk3pF5kgZcexIfJUxUmyGkSe4SKuIYwJHujVYL
         iDx6hj4kC4AXG71kx1CZm4v2y1ncqTKEn7d9n16beqHVXZjk7VGAAVfdmmhNdM6ZP1QC
         KO6UwDw8/FNB0UBvFjaXXktRUgIqG4g/YC1+JDrDaJIh8leeDSIAjJcoYepMCYmFzLBE
         fI49Kr1HI64JhDMqgTvD/cktA0Ev4Vw+pI2MUXg1n/NO1LnJc8FJvx9ctB4aOERf8J/h
         GnNX+GQTi3PyAXjN01K4da2qFpSsItO1ExW2fucgabXIKHpfXvkdIct766tie2FlRixw
         y77w==
X-Forwarded-Encrypted: i=1; AL+hErF2P2ng50v6znvBuyJWehPAAQ9cNnJcw+yu1ys9bHqsDNa2fCvBg5Gb91T+JFaPDWmzdg5Af2QJ57MqdkTVojWb@vger.kernel.org
X-Gm-Message-State: AB4q+uHsj2l562lxjTUCZsX+mXN6jIt9Stwo1Wxm7xWQFuqZnXal5M2f
	QjOnwEqyCUgqibuVrN9fnwTNdbAm660a+aLFTRxHW5ZCLSftm6e6hRlAPAFEHerut8J0VhPdsv0
	etXLpWn7MbA==
X-Received: from oadxh6-n1.prod.google.com ([2002:a05:6871:ed06:10b0:4a7:c9:bf73])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:c90:b0:70e:1dd8:6695
 with SMTP id 006d021491bc7-71fefe5e6c5mr320145eaf.37.1797378521257; Tue, 15
 Dec 2026 15:48:41 -0800 (PST)
Date: Tue, 15 Dec 2026 15:48:18 -0800
In-Reply-To: <20261215234834.2625121-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261215234834.2625121-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261215234834.2625121-2-irogers@google.com>
Subject: [PATCH v5 01/16] perf pmus: Don't skip core PMUs as duplicates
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

Fixes: 3241d46f5f54 ("perf pmus: Sort/merge/aggregate PMUs like mrvl_ddr_pmu")
Signed-off-by: Ian Rogers <irogers@google.com>
Reviewed-by: James Clark <james.clark@linaro.org>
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
2.98.0.rc1.278.g4ba0cf19fe-goog

