Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370425;
	b=uA6pQpq7+vc2Kbi3MWdK7fAxs4Dl2F2k4/Ov8lDvaskf99jom52joJNIVxFhkQoANJBr
	 5Si7tH3I1UrHebDPnHyggW64CYxVkMOZvpzV5zfhfg9kcJhO+jzOLkKykbJgH6NXO66po
	 JaOm9p891fzOBcySLbH8H/TA5dgM6Iy/2P7o7mU/edligtsehvL4aTWToRs4eZD7125OM
	 /n7kKCHw4n9GvMfCm4FMtIcts69vx3fyp474MzjDdlPkvHi+hMv1UGpo8Qy1fEYL7I+eZ
	 g8jI58S6vBtECS+QsHCwTnYNPP9z6SSWi3mcQ+1llMaDd52nS+6OhYk8QoiXXYn18tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=+GmZfrJopJWAAs0cu5qbYicmWKhJeDXkxefHv0+d718=;
	b=kwXOmSDQrxjG/DrTr4288+ExBaq9rqV7uRAlYcMdpge2uoIR5R3h+Cgwjul3ZBcjzgaQ
	 KyjPmzibagEg4oANRXiGuqGxRGShANDIWQ/cUGy6Wd/qzqpXjLLMYptnh1cAII0WDR/6e
	 4vlmCQOuzjvKxusLHcPdo0W1XkJ+rbeSsnIYZGIRbWvK5yQsl955ATF4hnloPbM0smaBz
	 nQ1nzYNg7dpzJAdavAtK0+RBAExhoZIYD2J9D1mu7XqS66ixO/aVVuxt5DRViFbPZINDt
	 az0UXHI8YCu1JNsIbq2cqZ8IqS6Hod4JcoN2Q5onu4Q9FiBWE/SeX67AiTjFaHX/sSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fztkuUXG;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA4A8606A321
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 21:33:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA4A8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fztkuUXG
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-8642772b78fso875643a34.1
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 13:33:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797370424; x=1797975224; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+GmZfrJopJWAAs0cu5qbYicmWKhJeDXkxefHv0+d718=;
        b=fztkuUXGpUfXjkSUjdttq1wb/2S2IaN0mNyPvzltPw6ovGRMTqR6goB8Owp60pWsua
         ww0XqdqczRa1HII8o64/fd57CT2WQugUhDiY0+q6rLEv8QThf4mfWV6jEUAqaZoY8HQp
         3WRjrqwB0VmPc2ZIpWGaAyWdrkdTmNd7ScO8AlykvPmAo7dF8/oYRXgbkKA7+cR0UZzs
         WsTdsMZL8c6CKnaw69p9USj7xAXXR6qFYTOIRK+mDJTNIULleCamrWtVYS23HnQIeoys
         cZxl5E7mVFLwvCqeadPaz65uPaRfniM8yYyoB8MIl5gViX650peYcJ2wlPNq04ZF03cQ
         qh0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797370424; x=1797975224;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+GmZfrJopJWAAs0cu5qbYicmWKhJeDXkxefHv0+d718=;
        b=1KF4qka+D25vhy4VNpG1XW9FGiligkVSNg/yU3BPuHj7iUtGrhTXt/ejHoIIkFAQxp
         x/RQChhpYtEMhZ/0hdluYLHNjF0ke/pyCJcc9hmbH7g771ZrM+klLZWJp7UwRtPOPvk7
         ZX2fH55AuBlXVXp0QKjWqGXSQXBMrEpMsTQF228wl4HshC5EbDcalBtH518fkLv3xmdV
         HFcXXnzpiHvnmChUEQH8mpFjXMdR9xOe6iGRDYnM/4QiD18dqN02J0gJETBd+CgJPsYB
         QWnSxYEUBRieazHoWFQB+A2ntR4HrHTQU+GbUL2ZzjvlaSJ8BQD3lJPkBv8sBlN5kZfl
         IWZA==
X-Forwarded-Encrypted: i=1; AL+hErFR3c3kraQwhLrbCCEkhelSBlrvrTLuHv+c8pqToeKCrAr7b/VSMGYT5KEya+gO9xX6VBq8U3OFuJYu0HuD0Cnk@vger.kernel.org
X-Gm-Message-State: AB4q+uGuyER7W65ODMIq3z7BqFCAIbfgF2V3zGC+ieut6HuijJF6EC5w
	S0s+i2oQQWSNQ8iyEnI1WKGWMx+frpPPRoZ+GalRYQpn2CNzSX8BG2ACvINBRDvSfFWmWv/dfE5
	rq/3lkAvbMQ==
X-Received: from jaqa7.prod.google.com ([2002:a05:6638:187:b0:624:57b0:1408])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:c748:b0:71b:8658:f0a9
 with SMTP id 006d021491bc7-71ff5ce98abmr24440eaf.64.1797370423617; Tue, 15
 Dec 2026 13:33:43 -0800 (PST)
Date: Tue, 15 Dec 2026 13:32:28 -0800
In-Reply-To: <cover.1797367001.git.irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1797367001.git.irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <d1aecb034096bc62552466fc17933daa270ac01a.1797367001.git.irogers@google.com>
Subject: [PATCH v2 09/11] perf vendor events intel: Update novalake events
 from 1.05 to 1.06
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Dapeng Mi <dapeng1.mi@linux.intel.com>, Zide Chen <zide.chen@intel.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>
Cc: Thomas Falcon <thomas.falcon@intel.com>, Perry Taylor <perry.taylor@intel.com>, 
	Ed Baker <edward.baker@intel.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

The updated events were published in:

  https://github.com/intel/perfmon/commit/7ed0e4838fa7adc3fccb2ab13091d476ea4b25ac

Re-generate novalake events with create_perf_json.py:

- Deprecate cpu_core L1D.REPLACEMENT.
- Update the cpu_core ARITH.IDIV_ACTIVE and cpu_atom UOPS_RETIRED.MS
  descriptions.
- Only list PDIST counters the MEM_TRANS_RETIRED.LOAD_LATENCY* events
  can be scheduled on, dropping counters outside the event's Counter
  list from the "Available PDIST counters" text.

Fixes: 42a93c514e04 ("perf vendor events intel: Add novalake v1.00 events")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/pmu-events/arch/x86/mapfile.csv    |  2 +-
 .../pmu-events/arch/x86/novalake/cache.json   |  4 ++--
 .../pmu-events/arch/x86/novalake/memory.json  | 24 +++++++++----------
 .../arch/x86/novalake/pipeline.json           |  5 ++--
 4 files changed, 18 insertions(+), 17 deletions(-)

diff --git a/tools/perf/pmu-events/arch/x86/mapfile.csv b/tools/perf/pmu-events/arch/x86/mapfile.csv
index 55a7f4bec439..f19227366946 100644
--- a/tools/perf/pmu-events/arch/x86/mapfile.csv
+++ b/tools/perf/pmu-events/arch/x86/mapfile.csv
@@ -27,7 +27,7 @@ GenuineIntel-6-BD,v1.28,lunarlake,core
 GenuineIntel-6-(AA|AC|B5),v1.24,meteorlake,core
 GenuineIntel-6-1[AEF],v4,nehalemep,core
 GenuineIntel-6-2E,v4,nehalemex,core
-GenuineIntel-18-[13],v1.05,novalake,core
+GenuineIntel-18-[13],v1.06,novalake,core
 GenuineIntel-6-(CC|D5|E5),v1.08,pantherlake,core
 GenuineIntel-6-A7,v1.06,rocketlake,core
 GenuineIntel-6-2A,v19,sandybridge,core
diff --git a/tools/perf/pmu-events/arch/x86/novalake/cache.json b/tools/perf/pmu-events/arch/x86/novalake/cache.json
index 808858f1871e..079ac99f6348 100644
--- a/tools/perf/pmu-events/arch/x86/novalake/cache.json
+++ b/tools/perf/pmu-events/arch/x86/novalake/cache.json
@@ -29,11 +29,11 @@
         "Unit": "cpu_core"
     },
     {
-        "BriefDescription": "Cachelines replaced into the L0 and L1 d-cache. Successful replacements only (not blocked) and exclude WB-miss case",
+        "BriefDescription": "This event is deprecated.",
         "Counter": "0,1,2,3,4,5,6,7",
+        "Deprecated": "1",
         "EventCode": "0x51",
         "EventName": "L1D.REPLACEMENT",
-        "PublicDescription": "Counts cachelines replaced into the L0 and L1 d-cache.",
         "SampleAfterValue": "1000003",
         "UMask": "0x5",
         "Unit": "cpu_core"
diff --git a/tools/perf/pmu-events/arch/x86/novalake/memory.json b/tools/perf/pmu-events/arch/x86/novalake/memory.json
index 02ad16eaf444..442f364bab65 100644
--- a/tools/perf/pmu-events/arch/x86/novalake/memory.json
+++ b/tools/perf/pmu-events/arch/x86/novalake/memory.json
@@ -162,7 +162,7 @@
         "EventCode": "0xcd",
         "EventName": "MEM_TRANS_RETIRED.LOAD_LATENCY_GT",
         "MSRIndex": "0x3F6",
-        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than any number of cycles.  Reported latency may be longer than just the memory latency. Available PDIST counters: 0,1",
+        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than any number of cycles.  Reported latency may be longer than just the memory latency.",
         "SampleAfterValue": "100003",
         "UMask": "0x1",
         "Unit": "cpu_core"
@@ -175,7 +175,7 @@
         "EventName": "MEM_TRANS_RETIRED.LOAD_LATENCY_GT_1024",
         "MSRIndex": "0x3F6",
         "MSRValue": "0x400",
-        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 1024 cycles.  Reported latency may be longer than just the memory latency. Available PDIST counters: 0,1",
+        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 1024 cycles.  Reported latency may be longer than just the memory latency.",
         "SampleAfterValue": "53",
         "UMask": "0x1",
         "Unit": "cpu_core"
@@ -188,7 +188,7 @@
         "EventName": "MEM_TRANS_RETIRED.LOAD_LATENCY_GT_128",
         "MSRIndex": "0x3F6",
         "MSRValue": "0x80",
-        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 128 cycles.  Reported latency may be longer than just the memory latency. Available PDIST counters: 0,1",
+        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 128 cycles.  Reported latency may be longer than just the memory latency.",
         "SampleAfterValue": "1009",
         "UMask": "0x1",
         "Unit": "cpu_core"
@@ -201,7 +201,7 @@
         "EventName": "MEM_TRANS_RETIRED.LOAD_LATENCY_GT_16",
         "MSRIndex": "0x3F6",
         "MSRValue": "0x10",
-        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 16 cycles.  Reported latency may be longer than just the memory latency. Available PDIST counters: 0,1",
+        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 16 cycles.  Reported latency may be longer than just the memory latency.",
         "SampleAfterValue": "20011",
         "UMask": "0x1",
         "Unit": "cpu_core"
@@ -214,7 +214,7 @@
         "EventName": "MEM_TRANS_RETIRED.LOAD_LATENCY_GT_2",
         "MSRIndex": "0x3F6",
         "MSRValue": "0x2",
-        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 2 cycles.  Reported latency may be longer than just the memory latency. Available PDIST counters: 0,1",
+        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 2 cycles.  Reported latency may be longer than just the memory latency.",
         "SampleAfterValue": "100003",
         "UMask": "0x1",
         "Unit": "cpu_core"
@@ -227,7 +227,7 @@
         "EventName": "MEM_TRANS_RETIRED.LOAD_LATENCY_GT_2048",
         "MSRIndex": "0x3F6",
         "MSRValue": "0x800",
-        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 2048 cycles.  Reported latency may be longer than just the memory latency. Available PDIST counters: 0,1",
+        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 2048 cycles.  Reported latency may be longer than just the memory latency.",
         "SampleAfterValue": "23",
         "UMask": "0x1",
         "Unit": "cpu_core"
@@ -240,7 +240,7 @@
         "EventName": "MEM_TRANS_RETIRED.LOAD_LATENCY_GT_256",
         "MSRIndex": "0x3F6",
         "MSRValue": "0x100",
-        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 256 cycles.  Reported latency may be longer than just the memory latency. Available PDIST counters: 0,1",
+        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 256 cycles.  Reported latency may be longer than just the memory latency.",
         "SampleAfterValue": "503",
         "UMask": "0x1",
         "Unit": "cpu_core"
@@ -253,7 +253,7 @@
         "EventName": "MEM_TRANS_RETIRED.LOAD_LATENCY_GT_32",
         "MSRIndex": "0x3F6",
         "MSRValue": "0x20",
-        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 32 cycles.  Reported latency may be longer than just the memory latency. Available PDIST counters: 0,1",
+        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 32 cycles.  Reported latency may be longer than just the memory latency.",
         "SampleAfterValue": "100007",
         "UMask": "0x1",
         "Unit": "cpu_core"
@@ -266,7 +266,7 @@
         "EventName": "MEM_TRANS_RETIRED.LOAD_LATENCY_GT_4",
         "MSRIndex": "0x3F6",
         "MSRValue": "0x4",
-        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 4 cycles.  Reported latency may be longer than just the memory latency. Available PDIST counters: 0,1",
+        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 4 cycles.  Reported latency may be longer than just the memory latency.",
         "SampleAfterValue": "100003",
         "UMask": "0x1",
         "Unit": "cpu_core"
@@ -279,7 +279,7 @@
         "EventName": "MEM_TRANS_RETIRED.LOAD_LATENCY_GT_512",
         "MSRIndex": "0x3F6",
         "MSRValue": "0x200",
-        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 512 cycles.  Reported latency may be longer than just the memory latency. Available PDIST counters: 0,1",
+        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 512 cycles.  Reported latency may be longer than just the memory latency.",
         "SampleAfterValue": "101",
         "UMask": "0x1",
         "Unit": "cpu_core"
@@ -292,7 +292,7 @@
         "EventName": "MEM_TRANS_RETIRED.LOAD_LATENCY_GT_64",
         "MSRIndex": "0x3F6",
         "MSRValue": "0x40",
-        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 64 cycles.  Reported latency may be longer than just the memory latency. Available PDIST counters: 0,1",
+        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 64 cycles.  Reported latency may be longer than just the memory latency.",
         "SampleAfterValue": "2003",
         "UMask": "0x1",
         "Unit": "cpu_core"
@@ -305,7 +305,7 @@
         "EventName": "MEM_TRANS_RETIRED.LOAD_LATENCY_GT_8",
         "MSRIndex": "0x3F6",
         "MSRValue": "0x8",
-        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 8 cycles.  Reported latency may be longer than just the memory latency. Available PDIST counters: 0,1",
+        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 8 cycles.  Reported latency may be longer than just the memory latency.",
         "SampleAfterValue": "50021",
         "UMask": "0x1",
         "Unit": "cpu_core"
diff --git a/tools/perf/pmu-events/arch/x86/novalake/pipeline.json b/tools/perf/pmu-events/arch/x86/novalake/pipeline.json
index 382d08f79416..9b0dbe677683 100644
--- a/tools/perf/pmu-events/arch/x86/novalake/pipeline.json
+++ b/tools/perf/pmu-events/arch/x86/novalake/pipeline.json
@@ -31,12 +31,12 @@
         "Unit": "cpu_atom"
     },
     {
-        "BriefDescription": "Cycles when integer divide unit is busy executing divide or square root operations.",
+        "BriefDescription": "Cycles when integer divide unit is busy executing divide operations.",
         "Counter": "0,1,2,3,4,5,6,7",
         "CounterMask": "1",
         "EventCode": "0xb0",
         "EventName": "ARITH.IDIV_ACTIVE",
-        "PublicDescription": "Counts cycles when divide unit is busy executing divide or square root operations. Accounts for integer operations only.",
+        "PublicDescription": "Counts cycles when divide unit is busy executing divide operations. Accounts for integer operations only.",
         "SampleAfterValue": "1000003",
         "UMask": "0x8",
         "Unit": "cpu_core"
@@ -2413,6 +2413,7 @@
         "Data_LA": "1",
         "EventCode": "0xc2",
         "EventName": "UOPS_RETIRED.MS",
+        "PublicDescription": "Counts the number of uops that are from the complex flows issued by the micro-sequencer (MS).  This includes uops from flows due to complex instructions, faults, assists, and inserted flows. Available PDIST counters: 0,1",
         "SampleAfterValue": "1000003",
         "UMask": "0x4",
         "Unit": "cpu_atom"
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

