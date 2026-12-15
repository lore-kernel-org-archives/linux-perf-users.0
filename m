Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797315329;
	b=dL/0fmR57SuhU2VQauYV/i5CIH9panR28zd4qYAmLLmoLIFqb9c461SoxZjnXLe3i71G
	 54gYhDoe6vUU80KKGyoaIu/0Gwo1idReUBGiLWoQiA8TKxk1kuW6bD2GtAVgylBAs2lpM
	 3fZv8R/oUY/gmVKYzTQXqBDKkQlq474cUNYk3TRRXMYIkkzeqSrmso+/sjaTblexfgUMl
	 PcAruC2uLbpX/Chk00RfNmWvtDHt2NjK1hmA2w1dbNnndFQPrFivVnqOFx+/8wJiojxwN
	 jg0v7CCntDeLOp13ACbqXw34MDYfdlN8ep90VcHz5gbeHwVXLZ6AacpxVmDOQnSntTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=ZPey77go4XOvLinekMv+uXGWY+BkcsNBSlHtu/WQWZ8=;
	b=Cb9xIKf+O3qW9ssK7eEVsPu4P7RH8eYwiiarkTX8Ap/qAre84CFmte9ZIS8dh9juOWwr
	 jWJe9cvov9Jued+HnSAWvznpcQyesoO8xj0wNWv7ZrdATOUhvT63SFvlwgTCI5vJNvTDh
	 86ITbhEiMrSRUDkYbf4mpJrn5RVCqDK9eV70iJqM/CVOb0zE1gFSdCjWcwRoo16X+wQA5
	 RPz2LvFoXG6BKrwTQuJ9XsznAld51CsKfgoFdCZmmOwz7Yy/pwxXVajPoxNPVMkgC0HIe
	 OejckVxT3Qc6juopk85OjvJxSEUJ2dTRADhuihO7ze4e1GKLE0aIkhSqyV6wtefjzdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=orA9BfAQ;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FF16606A324
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 06:15:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FF16606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=orA9BfAQ
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3425098ae4bso943501eec.0
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 22:15:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797315328; x=1797920128; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZPey77go4XOvLinekMv+uXGWY+BkcsNBSlHtu/WQWZ8=;
        b=orA9BfAQsDvEwiR2viSq5QMHV3x93V283QlIM906bXJlOn24iNaK8WmripiQrxuvHm
         dMbtgrP9QXp2fUliRt/Z3AJmJxgZ5oYYh+bN3kuJv+04NSg8LpCvn2WcpDI5lLphNCmQ
         fJ2ClhJbV7SAyxycKvoxDSREdeejICTR3n/97voE8SEK5C2GzQAq4DxE357E3WsiiAdR
         8zneFXX6vNl2i5QjkE/bmAXNftJczEdYcf0cWteSJXKLHUuouzy9yCPEP2/uFvkrEg/Y
         tMVYi5LB6J9XyR9+WyW8G0HgFX1KIxaHTBxxogBJDYS+NKcJ2+gLwHscUlNz10sF56Fu
         5ASA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797315328; x=1797920128;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZPey77go4XOvLinekMv+uXGWY+BkcsNBSlHtu/WQWZ8=;
        b=HFsFAsGaiXorULxmmufsCY14RJS5X2M3MvaTGUz0Zhg25G8CIXxLNe7L7KTGSFm4eh
         GD2uDWoTrr0HcjbleH7WkC5aNdpaAOTAUiBw+/knmkj68zlFdbB/bbNVNcLRkGQZ3dwz
         k+vgXzRW/cc1588nv1/0QmVKdeTByYvJRjF2/RxHnWV+NRo905TimfLUphmvER/RFPus
         YGODyS3y7NgNbBojvin66kA+LevC3k5KcDoO1rhXX80Z7sjSVr8tfLT68YUr18zsNKtR
         xLblfuuhf1al+qkFsH7FnrifPeMp/P8gJpJEh3mWkp0lWEsE9xngukrCx7NucRBbdqTc
         Bm6Q==
X-Forwarded-Encrypted: i=1; AL+hErHMVHsZQa9zCqGetBYeoC6sXZ20K/5tNZ/Nf3QFwomtibltihrMmUmFmvube+UAyKvjdpLrS75S2002l5Tw+cyc@vger.kernel.org
X-Gm-Message-State: APuU4Z/Bq82c8su5BvEhJnKtWJ35y8ZRe+sbaJyHsxdyoDaDDNp/dhNT
	f36Qz2Qpvko0P/xj+5hT3He7VbwwFhy/WCVr8Bhh9sJ0i2Rc0BjYBcnIfZXlzZWTi/z3Z/pwZEP
	Fv5dxCQXIjA==
X-Received: from dlgt17-n1.prod.google.com ([2002:a05:701a:cbd1:10b0:199:f7f6:16f2])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:430a:b0:1b6:1917:4c98
 with SMTP id a92af1059eb24-1b7860037f6mr545628c88.11.1797315328081; Mon, 14
 Dec 2026 22:15:28 -0800 (PST)
Date: Mon, 14 Dec 2026 22:14:54 -0800
In-Reply-To: <cover.1797314884.git.irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1797314884.git.irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <df1b2d43233d0f0695ce61d03ece1f269dc3aabe.1797314884.git.irogers@google.com>
Subject: [PATCH 07/10] perf vendor events intel: Update meteorlake events from
 1.23 to 1.24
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
Content-Transfer-Encoding: quoted-printable

The updated events were published in:

  https://github.com/intel/perfmon/commit/6cda009e1c96eae767437f246b0ff1da8=
d0922f9

Re-generate meteorlake events with create_perf_json.py:

- Add cpu_atom MEM_BOUND_STALLS_IFETCH.LLC_MISS_OTHERMOD and cpu_core
  MEM_TRANS_RETIRED.LOAD_LATENCY{,_GT_2} events.
- Update SQ_MISC.BUS_LOCK SampleAfterValue and fix typo in
  MACHINE_CLEARS.MEMORY_ORDERING description.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/pmu-events/arch/x86/mapfile.csv    |  2 +-
 .../pmu-events/arch/x86/meteorlake/cache.json | 11 +++++++-
 .../arch/x86/meteorlake/memory.json           | 27 ++++++++++++++++++-
 3 files changed, 37 insertions(+), 3 deletions(-)

diff --git a/tools/perf/pmu-events/arch/x86/mapfile.csv b/tools/perf/pmu-ev=
ents/arch/x86/mapfile.csv
index 274af5be1b8a..55a7f4bec439 100644
--- a/tools/perf/pmu-events/arch/x86/mapfile.csv
+++ b/tools/perf/pmu-events/arch/x86/mapfile.csv
@@ -24,7 +24,7 @@ GenuineIntel-6-3E,v24,ivytown,core
 GenuineIntel-6-2D,v24,jaketown,core
 GenuineIntel-6-(57|85),v16,knightslanding,core
 GenuineIntel-6-BD,v1.28,lunarlake,core
-GenuineIntel-6-(AA|AC|B5),v1.23,meteorlake,core
+GenuineIntel-6-(AA|AC|B5),v1.24,meteorlake,core
 GenuineIntel-6-1[AEF],v4,nehalemep,core
 GenuineIntel-6-2E,v4,nehalemex,core
 GenuineIntel-18-[13],v1.05,novalake,core
diff --git a/tools/perf/pmu-events/arch/x86/meteorlake/cache.json b/tools/p=
erf/pmu-events/arch/x86/meteorlake/cache.json
index b40a3cb0dbe6..f296fe7941c4 100644
--- a/tools/perf/pmu-events/arch/x86/meteorlake/cache.json
+++ b/tools/perf/pmu-events/arch/x86/meteorlake/cache.json
@@ -558,6 +558,15 @@
         "UMask": "0x50",
         "Unit": "cpu_atom"
     },
+    {
+        "BriefDescription": "Counts the number of unhalted cycles when the=
 core is stalled due to an ICACHE or ITLB which missed all the caches, a sn=
oop was required, and hits in other core or module on the same die. Another=
 core provides the data with a FWD, NO_FWD, or HITM. If the core has access=
 to an L3 cache, an LLC miss refers to an L3 cache miss, otherwise it is an=
 L2 cache miss.",
+        "Counter": "0,1,2,3,4,5,6,7",
+        "EventCode": "0x35",
+        "EventName": "MEM_BOUND_STALLS_IFETCH.LLC_MISS_OTHERMOD",
+        "SampleAfterValue": "1000003",
+        "UMask": "0x8",
+        "Unit": "cpu_atom"
+    },
     {
         "BriefDescription": "Counts the number of unhalted cycles when the=
 core is stalled due to an L1 demand load miss.",
         "Counter": "0,1,2,3,4,5,6,7",
@@ -1656,7 +1665,7 @@
         "EventCode": "0x2c",
         "EventName": "SQ_MISC.BUS_LOCK",
         "PublicDescription": "Counts the more expensive bus lock needed to=
 enforce cache coherency for certain memory accesses that need to be done a=
tomically.  Can be created by issuing an atomic instruction (via the LOCK p=
refix) which causes a cache line split or accesses uncacheable memory.",
-        "SampleAfterValue": "100003",
+        "SampleAfterValue": "503",
         "UMask": "0x10",
         "Unit": "cpu_core"
     },
diff --git a/tools/perf/pmu-events/arch/x86/meteorlake/memory.json b/tools/=
perf/pmu-events/arch/x86/meteorlake/memory.json
index ca2f298e00e2..b46aa0c52037 100644
--- a/tools/perf/pmu-events/arch/x86/meteorlake/memory.json
+++ b/tools/perf/pmu-events/arch/x86/meteorlake/memory.json
@@ -152,7 +152,7 @@
         "Counter": "0,1,2,3,4,5,6,7",
         "EventCode": "0xc3",
         "EventName": "MACHINE_CLEARS.MEMORY_ORDERING",
-        "PublicDescription": "Counts the number of Machine Clears detected=
 dye to memory ordering. Memory Ordering Machine Clears may apply when a me=
mory read may not conform to the memory ordering rules of the x86 architect=
ure",
+        "PublicDescription": "Counts the number of Machine Clears detected=
 due to memory ordering. Memory Ordering Machine Clears may apply when a me=
mory read may not conform to the memory ordering rules of the x86 architect=
ure",
         "SampleAfterValue": "100003",
         "UMask": "0x2",
         "Unit": "cpu_core"
@@ -199,6 +199,18 @@
         "UMask": "0x9",
         "Unit": "cpu_core"
     },
+    {
+        "BriefDescription": "Counts randomly selected loads when the laten=
cy from first dispatch to completion is greater than any number of cycles."=
,
+        "Counter": "1,2,3,4,5,6,7",
+        "Data_LA": "1",
+        "EventCode": "0xcd",
+        "EventName": "MEM_TRANS_RETIRED.LOAD_LATENCY",
+        "MSRIndex": "0x3F6",
+        "PublicDescription": "Counts randomly selected loads when the late=
ncy from first dispatch to completion is greater than any number of cycles.=
  Reported latency may be longer than just the memory latency. Available PD=
IST counters: 0",
+        "SampleAfterValue": "100003",
+        "UMask": "0x1",
+        "Unit": "cpu_core"
+    },
     {
         "BriefDescription": "Counts randomly selected loads when the laten=
cy from first dispatch to completion is greater than 1024 cycles.",
         "Counter": "1,2,3,4,5,6,7",
@@ -238,6 +250,19 @@
         "UMask": "0x1",
         "Unit": "cpu_core"
     },
+    {
+        "BriefDescription": "Counts randomly selected loads when the laten=
cy from first dispatch to completion is greater than 2 cycles.",
+        "Counter": "1,2,3,4,5,6,7",
+        "Data_LA": "1",
+        "EventCode": "0xcd",
+        "EventName": "MEM_TRANS_RETIRED.LOAD_LATENCY_GT_2",
+        "MSRIndex": "0x3F6",
+        "MSRValue": "0x2",
+        "PublicDescription": "Counts randomly selected loads when the late=
ncy from first dispatch to completion is greater than 2 cycles.  Reported l=
atency may be longer than just the memory latency. Available PDIST counters=
: 0",
+        "SampleAfterValue": "100003",
+        "UMask": "0x1",
+        "Unit": "cpu_core"
+    },
     {
         "BriefDescription": "Counts randomly selected loads when the laten=
cy from first dispatch to completion is greater than 2048 cycles.",
         "Counter": "1,2,3,4,5,6,7",
--=20
2.56.1.987.g2ec0ab4260-goog

