Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199754;
	b=i/Y4W/gxftIHtJMckjVYSLwI34KP3lcf52R4cb+Q8Es/nJeFiR8QsJu0E9uPlPzTGR38
	 0Kg1UbMxINRZHFrmVANl9QwX5b+4v5aU11OTY0EG6n16Rttfu5zFIu+0nRCLKdrBagdAi
	 9LMgZUF1EUTDUu5OKKnOhjxgCSmeyse5RzDY9toincKfhrpdC4OS4zEj/rECUjkneTcFM
	 MNOAn25QO/0y2uekPnc2rlXVH6wCW1RE1qPYGcgpptibHVnxKhR/K9Uv54U/DwpkzTC0D
	 MpHp0WA5+A/4/rJLpcsGdnHpW7fQkF/DdXHz5h6uM8ip/Ftj0JKlYnJ8ZlYEbqq/bfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Qo4cyJFj2avWVBsAWVL0M2ie0BSclQbKTr2U5/w7LzU=;
	b=u0TvusSKhL0pmMD+xwqHz4ia1z/y4rRLfWe83mgD5lKnke1+pi10avXZC9UuKBisyYMY
	 I2WcFMHCJqpKG/K/2ucldlbkbTOVOVcRcW4YeL7Mg+EF/wgf3BbqmJKTv4svyhVsn2/ah
	 mrcd5OPeOmEod/gNMK5dGnghbTxOsOjjRWfFJeQJoWpR9YhV/PCBKIsK84QwnBCKHUOwJ
	 f628Xe8KKhZi+imLujZOzcN+foCry8VqtCjJuuNfjawL+57QU8K14DQYoAr6m9TNq1iCy
	 EAIyoOyxNkpxYNEs03lo4WVMCD13h6gFCGXDIAqkdI5ciCWrSsXEtHfKXSMPcTnu5Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="N5/Jps+p";
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B4F0606A32E
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 08:22:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B4F0606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=N5/Jps+p
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3854627c1c8so16451959eec.1
        for <linux-perf-users@vger.kernel.org>; Wed, 02 Dec 2026 00:22:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796199753; x=1796804553; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qo4cyJFj2avWVBsAWVL0M2ie0BSclQbKTr2U5/w7LzU=;
        b=N5/Jps+pvcwvGPdl8g5NnsP59cmFBokOqCnBnR3NpBK04fUJxvALtrsxcaS5iUr1wl
         UtHxZODj9GG1+JTDqw7EFia2lQ/Jtgq0WnM8ePtb8uC8DRvDyhpQFiLTu5a2ZoF1M/ep
         Wog9s58nWs+Doew8WbNaDXAf8InxXIx5rnmvRu4CbIObi18reLHdmeFyo+DULicWlfmr
         vtctJoPU4q6OQqHqz5ZAZryxUFSH1d5R5/iNuTe9QUkjEh+gAxQQ1Ad0FefqOKw+qGRx
         0704nvexaknuDqLw8X5NviW/Ox4u6VT26Yf4Zo3PYgyu+vZDS9AuVmtSvS7aKdjeNSJC
         lv6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199753; x=1796804553;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qo4cyJFj2avWVBsAWVL0M2ie0BSclQbKTr2U5/w7LzU=;
        b=eBYMXWMK1NXbQzprfOtphwZf/SEUZNSaDpKrqcWA4vlKIIw+jfQaL5tBO+pVxnME3e
         YQd7aMLoCOihqxc6Z9Pqzjf/FfbaugEosqFmLL73dqo3cssdktYRgHkPc8+LD9wjiVWp
         H4Ve2bMTweLyeVgmFhO5HFxu9Bvtqc4gKQx4uhKkM/29Yex1W7K51JnQNh4X9DAofEiq
         anSNE+7OUsbk+jXP42sKCYQWLeAoQpJ24J6uNUPaymOIk+6iDidTm9dOchRioHptaCWb
         jDQtXf3pCrfla8IRahCELu5m/hq7JBE8Ah1pgVROFz/ovWhHutlGVxt+teO2V3oPy/1x
         ztEQ==
X-Forwarded-Encrypted: i=1; AL+hErFqdIm8OlLj54vt/NjhHyq3PnCzMPkIdZEq18Zx+5Qcr4CqsqlsXf1r9/ksXL+QmT3GcyNCzmPlrLjMXJ7rVnF1@vger.kernel.org
X-Gm-Message-State: APuU4Z9XUItJ9fkXQY36YleFIb5iXCxszbDwZXNcin+yWilTcspYO15P
	Y2aHTIWh4bnWH2R2pQHCmbACXCCZt2DnfL9nnMv+c413MtI6KmUHSTxL3aAIB67wv0hNCC0drp8
	T8nsGYUP2Gg==
X-Received: from dybto8.prod.google.com ([2002:a05:7300:f148:b0:386:c442:456c])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:1694:b0:386:9cae:abef
 with SMTP id 5a478bee46e88-38733c0c8e6mr1612010eec.36.1796199752797; Wed, 02
 Dec 2026 00:22:32 -0800 (PST)
Date: Wed,  2 Dec 2026 00:21:18 -0800
In-Reply-To: <cover.1796199085.git.irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1796199085.git.irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <a9a3757b9dfe73f0bc2941bb83058ca9aeca72b1.1796199085.git.irogers@google.com>
Subject: [PATCH 27/36] perf vendor events intel: Update novalake events
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>
Cc: Dapeng Mi <dapeng1.mi@linux.intel.com>, Zide Chen <zide.chen@intel.com>, 
	Thomas Falcon <thomas.falcon@intel.com>, Chun-Tse Shao <ctshao@google.com>, 
	Lalit Maganti <lalitmaganti@gmail.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>, 
	Sandipan Das <sandipan.das@amd.com>
Content-Type: text/plain; charset="UTF-8"

Re-generate novalake events with create_perf_json.py:

- Drop bogus Available PDIST counters text from non-precise events.
- Fix counter count initialization in counter.json.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 .../perf/pmu-events/arch/x86/novalake/counter.json |  2 +-
 .../perf/pmu-events/arch/x86/novalake/memory.json  |  3 ---
 tools/perf/pmu-events/arch/x86/novalake/other.json | 14 --------------
 3 files changed, 1 insertion(+), 18 deletions(-)

diff --git a/tools/perf/pmu-events/arch/x86/novalake/counter.json b/tools/perf/pmu-events/arch/x86/novalake/counter.json
index 0ab92c0013b6..5697f95e6911 100644
--- a/tools/perf/pmu-events/arch/x86/novalake/counter.json
+++ b/tools/perf/pmu-events/arch/x86/novalake/counter.json
@@ -17,6 +17,6 @@
     {
         "Unit": "CBOX",
         "CountersNumFixed": "0",
-        "CountersNumGeneric": 2
+        "CountersNumGeneric": "2"
     }
 ]
\ No newline at end of file
diff --git a/tools/perf/pmu-events/arch/x86/novalake/memory.json b/tools/perf/pmu-events/arch/x86/novalake/memory.json
index 8e7488a88e77..02ad16eaf444 100644
--- a/tools/perf/pmu-events/arch/x86/novalake/memory.json
+++ b/tools/perf/pmu-events/arch/x86/novalake/memory.json
@@ -328,7 +328,6 @@
         "EventName": "OMR.DEMAND_DATA_RD.L3_MISS",
         "MSRIndex": "0x3E0,0x3E1,0x3E2,0x3E3",
         "MSRValue": "0xFF03F000000001",
-        "PublicDescription": "OMR.DEMAND_DATA_RD.L3_MISS Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1",
         "Unit": "cpu_core"
@@ -340,7 +339,6 @@
         "EventName": "OMR.DEMAND_RFO.L3_MISS",
         "MSRIndex": "0x3E0,0x3E1,0x3E2,0x3E3",
         "MSRValue": "0xFF03F000000002",
-        "PublicDescription": "OMR.DEMAND_RFO.L3_MISS Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1",
         "Unit": "cpu_core"
@@ -352,7 +350,6 @@
         "EventName": "OMR.READS_TO_CORE.L3_MISS",
         "MSRIndex": "0x3E0,0x3E1,0x3E2,0x3E3",
         "MSRValue": "0xFF03F000004477",
-        "PublicDescription": "OMR.READS_TO_CORE.L3_MISS Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1",
         "Unit": "cpu_core"
diff --git a/tools/perf/pmu-events/arch/x86/novalake/other.json b/tools/perf/pmu-events/arch/x86/novalake/other.json
index 1c0d4e729e1f..fbc5d5466f88 100644
--- a/tools/perf/pmu-events/arch/x86/novalake/other.json
+++ b/tools/perf/pmu-events/arch/x86/novalake/other.json
@@ -158,7 +158,6 @@
         "EventName": "OMR.DEMAND_DATA_RD.ANY_MEMORY",
         "MSRIndex": "0x3E0,0x3E1,0x3E2,0x3E3",
         "MSRValue": "0xF5030000000001",
-        "PublicDescription": "OMR.DEMAND_DATA_RD.ANY_MEMORY Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1",
         "Unit": "cpu_core"
@@ -170,7 +169,6 @@
         "EventName": "OMR.DEMAND_DATA_RD.ANY_RESPONSE",
         "MSRIndex": "0x3E0,0x3E1,0x3E2,0x3E3",
         "MSRValue": "0x4000000000000001",
-        "PublicDescription": "OMR.DEMAND_DATA_RD.ANY_RESPONSE Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1",
         "Unit": "cpu_core"
@@ -182,7 +180,6 @@
         "EventName": "OMR.DEMAND_DATA_RD.L3_SAME_CBB.HIT",
         "MSRIndex": "0x3E0,0x3E1,0x3E2,0x3E3",
         "MSRValue": "0xED000400000001",
-        "PublicDescription": "OMR.DEMAND_DATA_RD.L3_SAME_CBB.HIT Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1",
         "Unit": "cpu_core"
@@ -194,7 +191,6 @@
         "EventName": "OMR.DEMAND_DATA_RD.L3_SAME_CBB.HIT.SNP_HIT_NO_FWD",
         "MSRIndex": "0x3E0,0x3E1,0x3E2,0x3E3",
         "MSRValue": "0x4D000400000001",
-        "PublicDescription": "OMR.DEMAND_DATA_RD.L3_SAME_CBB.HIT.SNP_HIT_NO_FWD Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1",
         "Unit": "cpu_core"
@@ -206,7 +202,6 @@
         "EventName": "OMR.DEMAND_DATA_RD.L3_SAME_CBB.HITESF",
         "MSRIndex": "0x3E0,0x3E1,0x3E2,0x3E3",
         "MSRValue": "0xE5000400000001",
-        "PublicDescription": "OMR.DEMAND_DATA_RD.L3_SAME_CBB.HITESF Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1",
         "Unit": "cpu_core"
@@ -218,7 +213,6 @@
         "EventName": "OMR.DEMAND_DATA_RD.L3_SAME_CBB.HITM",
         "MSRIndex": "0x3E0,0x3E1,0x3E2,0x3E3",
         "MSRValue": "0xE9000400000001",
-        "PublicDescription": "OMR.DEMAND_DATA_RD.L3_SAME_CBB.HITM Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1",
         "Unit": "cpu_core"
@@ -230,7 +224,6 @@
         "EventName": "OMR.DEMAND_DATA_RD.MEM_REGION_0",
         "MSRIndex": "0x3E0,0x3E1,0x3E2,0x3E3",
         "MSRValue": "0xF5010000000001",
-        "PublicDescription": "OMR.DEMAND_DATA_RD.MEM_REGION_0 Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1",
         "Unit": "cpu_core"
@@ -242,7 +235,6 @@
         "EventName": "OMR.DEMAND_DATA_RD.MEM_REGION_1",
         "MSRIndex": "0x3E0,0x3E1,0x3E2,0x3E3",
         "MSRValue": "0xF5020000000001",
-        "PublicDescription": "OMR.DEMAND_DATA_RD.MEM_REGION_1 Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1",
         "Unit": "cpu_core"
@@ -254,7 +246,6 @@
         "EventName": "OMR.DEMAND_RFO.ANY_RESPONSE",
         "MSRIndex": "0x3E0,0x3E1,0x3E2,0x3E3",
         "MSRValue": "0x4000000000000002",
-        "PublicDescription": "OMR.DEMAND_RFO.ANY_RESPONSE Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1",
         "Unit": "cpu_core"
@@ -266,7 +257,6 @@
         "EventName": "OMR.DEMAND_RFO.L3_SAME_CBB.HITM",
         "MSRIndex": "0x3E0,0x3E1,0x3E2,0x3E3",
         "MSRValue": "0xE9000400000002",
-        "PublicDescription": "OMR.DEMAND_RFO.L3_SAME_CBB.HITM Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1",
         "Unit": "cpu_core"
@@ -278,7 +268,6 @@
         "EventName": "OMR.MODIFIED_WRITE.ANY_RESPONSE",
         "MSRIndex": "0x3E0,0x3E1,0x3E2,0x3E3",
         "MSRValue": "0x4000000000000808",
-        "PublicDescription": "OMR.MODIFIED_WRITE.ANY_RESPONSE Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1",
         "Unit": "cpu_core"
@@ -290,7 +279,6 @@
         "EventName": "OMR.READS_TO_CORE.ANY_MEMORY",
         "MSRIndex": "0x3E0,0x3E1,0x3E2,0x3E3",
         "MSRValue": "0xF5030000004477",
-        "PublicDescription": "OMR.READS_TO_CORE.ANY_MEMORY Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1",
         "Unit": "cpu_core"
@@ -302,7 +290,6 @@
         "EventName": "OMR.READS_TO_CORE.ANY_RESPONSE",
         "MSRIndex": "0x3E0,0x3E1,0x3E2,0x3E3",
         "MSRValue": "0x4000000000004477",
-        "PublicDescription": "OMR.READS_TO_CORE.ANY_RESPONSE Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1",
         "Unit": "cpu_core"
@@ -314,7 +301,6 @@
         "EventName": "OMR.STREAMING_WR.ANY_RESPONSE",
         "MSRIndex": "0x3E0,0x3E1,0x3E2,0x3E3",
         "MSRValue": "0x4000000000000800",
-        "PublicDescription": "OMR.STREAMING_WR.ANY_RESPONSE Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1",
         "Unit": "cpu_core"
-- 
2.56.1.915.g69d5ec7298-goog

