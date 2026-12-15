Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797315321;
	b=ig1D25cL9NcJ8Cm6ZEBfR0Lm30yRgdK0eqAH/Q9qBkdNE/oBUIoWh05cpW9OaJ9MuapO
	 GJJFVIG8t/+Golv6MZWOVwJEWNmsGQs/24s4csi1sUVty4dWxOmp4+LK7pDI0BaWPHa2e
	 DnKazEgCSjj0HpxKGDpzQ10q8vSjY7qo3neF9ZwE4gSpKP89LjkaKyfi1LgcopZCubXLk
	 EynVJU4zEMjaFACQ0Df2i/UQaeLd8WKfqjJUHkk0soI/vnyEJz5oGdATJhO7uBIIeBiVH
	 zlhE/YhA3iTGEX8GRkNVLrXqIoQWPH/prvgAD2ZmzBTRcG5ebN1CryNs9mAvzlppUyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Q/NIb/bqwGLSiHHSKeo4HgM0K2rQhT7AeHVfc5ARhm4=;
	b=wkGNjao1rrpCGcpXYqhS4JKmZI4NU6P6qOfrO5RxVvvo67F9tvNnUYjfsMjO+4yNTXnr
	 kvHa3pnwCQGy0QfrepF/WjztXhnt07EeEYJJnX4ZsHhtB3z3V7eqgufoNvONkaDb9tMBP
	 iFD7/YXzU2aAqRuIqHdMk9geoR6qWqFO4tm0BAUA2u4i7Pqi0pBtyY1fqWmDMAaGd5K0T
	 eViPDDL4L4l0+WV1GuBYGOgqQYa+O3rb5EvALu2PFGNQ6yfscvuOEMxr9WYWrcqqlqrdM
	 2lFI+GIqBjrjeyDnbvB5dCH6fbdD1/d75JgjQxLUkKZnblw1lEUK92gmcqCr+mdsQ8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=caCOZEE2;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4BC5606A332
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 06:15:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4BC5606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=caCOZEE2
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4e937c5bd4fso257635b6e.2
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 22:15:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797315320; x=1797920120; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Q/NIb/bqwGLSiHHSKeo4HgM0K2rQhT7AeHVfc5ARhm4=;
        b=caCOZEE2X3rGCdSUBZryIM+hm7GX48qDfx2VYfjih1moqn4hju9SqIuyxuZm7S4zSA
         G8HZnzkTWUkv8p2FUlZTPKQvB2r9uTYD8zwT2O3bzXEoUA4A3xKmPqFopW+Hs13jZTjt
         CxJonrgbVBM9cd32UF+hS0VUxXgFm0zMhqjAYwMghhq6DreqZkDAq/LwX9abMkfzWIpH
         0WvPmSHkxX7Bgf0KEwT4pIm3/dYEJWoEJxNUYXluLyLJ3heZF6gWRNInSidnQ25pYR6r
         m/CGf/4F5pT77zMnfwd+RxyohTG/T0pI93YJE+Sgr7k6JpoCgeOKoic9PKqhFEI9jjYA
         XQ+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797315320; x=1797920120;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q/NIb/bqwGLSiHHSKeo4HgM0K2rQhT7AeHVfc5ARhm4=;
        b=M/eLGUmDsWfc73qbrrMHnVMaCmZZuA02/UJjfh6eWOsdkfl17WCocanT07Q2vvHVyQ
         UYv3jjmIMVcWavvQvm8JvX1o9S+nDYadTjlC2cBiz+77IIvc9453pId6Z4RYAPSMamt+
         UIOg2vTo/dMoAG0Jqm5VwszBX2tW31/zVTb0k5gQZM98OkDh19ohDi4v/KB1kXLVmR4l
         TWQN/ZSkbWtWd0fUEBJXhasC0Gq/GvZsBzTnRMZugAHwiwSx1tie4l0Rq4RWPPAt1K1n
         WB4gsXy0Z+3i56FiSLbIXtM7hkTgXR7fIzL9929E0NtTvdnxRL9EcQzlIyWWXO0Y3EQx
         PNRA==
X-Forwarded-Encrypted: i=1; AL+hErHUkZUNDOFX8e9WTFywASz1RrkdAAOiVciSL9mvNxJf5B0buf8DRFxNQ/AG5iOsFEZk/s1DnxF/PDTXa6TKHwKL@vger.kernel.org
X-Gm-Message-State: APuU4Z8FkCCrzeMthbsYV7cdPSgN6Zk2r5gGmECEq9sihoQiCDaM8wQr
	oOyuY35VPyD6qwW6uBrQFXUmoMp5NPGQrDzCRY8WzyR46cWx08ZpIhIkUvLLF7phVmMr7YCgn24
	ZAivlEpSB3Q==
X-Received: from oibmo29-n1.prod.google.com ([2002:a05:6809:71d:10b0:539:5d2c:f2f2])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:50a7:b0:53b:1d13:dffd
 with SMTP id 5614622812f47-57fed872541mr9982250b6e.7.1797315319624; Mon, 14
 Dec 2026 22:15:19 -0800 (PST)
Date: Mon, 14 Dec 2026 22:14:50 -0800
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
Message-ID: <42624ed5825daf9419dd22045c7192a68b05d120.1797314884.git.irogers@google.com>
Subject: [PATCH 03/10] perf vendor events intel: Update arrowlake events from
 1.21 to 1.23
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

  https://github.com/intel/perfmon/commit/d48a1daf2ce6870a878e96d839b002804=
f52b9a6
  https://github.com/intel/perfmon/commit/c5dc7b20372f90fa5356d8594012c6a28=
5db6417

Re-generate arrowlake events with create_perf_json.py:

- Add cpu_atom/cpu_lowpower MEM_BOUND_STALLS_IFETCH.* and
  MEM_BOUND_STALLS_LOAD.LLC_MISS_OTHERMOD events, cpu_core
  MEM_TRANS_RETIRED.LOAD_LATENCY{,_GT_2} and VEC_DISPATCHED.V0..V3
  events, and cpu_atom BR_INST_RETIRED.{FAR_BRANCH,TAKEN}.
- Deprecate cpu_core L1D.REPLACEMENT and update ARITH.IDIV_ACTIVE
  and MACHINE_CLEARS.MEMORY_ORDERING descriptions and
  SQ_MISC.BUS_LOCK SampleAfterValue.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 .../pmu-events/arch/x86/arrowlake/cache.json  | 69 ++++++++++++++++++-
 .../pmu-events/arch/x86/arrowlake/memory.json | 27 +++++++-
 .../arch/x86/arrowlake/pipeline.json          | 40 ++++++++++-
 tools/perf/pmu-events/arch/x86/mapfile.csv    |  2 +-
 4 files changed, 131 insertions(+), 7 deletions(-)

diff --git a/tools/perf/pmu-events/arch/x86/arrowlake/cache.json b/tools/pe=
rf/pmu-events/arch/x86/arrowlake/cache.json
index f3970fac461d..299dc35427e4 100644
--- a/tools/perf/pmu-events/arch/x86/arrowlake/cache.json
+++ b/tools/perf/pmu-events/arch/x86/arrowlake/cache.json
@@ -58,11 +58,11 @@
         "Unit": "cpu_core"
     },
     {
-        "BriefDescription": "Cachelines replaced into the L0 and L1 d-cach=
e. Successful replacements only (not blocked) and exclude WB-miss case",
+        "BriefDescription": "This event is deprecated.",
         "Counter": "0,1,2,3,4,5,6,7,8,9",
+        "Deprecated": "1",
         "EventCode": "0x51",
         "EventName": "L1D.REPLACEMENT",
-        "PublicDescription": "Counts cachelines replaced into the L0 and L=
1 d-cache.",
         "SampleAfterValue": "1000003",
         "UMask": "0x5",
         "Unit": "cpu_core"
@@ -704,6 +704,15 @@
         "UMask": "0x7e",
         "Unit": "cpu_atom"
     },
+    {
+        "BriefDescription": "Counts the number of cycles the core is stall=
ed due to an instruction cache or TLB miss which missed in the L2 cache.",
+        "Counter": "0,1,2,3,4,5,6,7",
+        "EventCode": "0x35",
+        "EventName": "MEM_BOUND_STALLS_IFETCH.L2_MISS",
+        "SampleAfterValue": "1000003",
+        "UMask": "0x7e",
+        "Unit": "cpu_lowpower"
+    },
     {
         "BriefDescription": "Counts the number of unhalted cycles when the=
 core is stalled due to an icache or itlb miss which hit in the LLC.",
         "Counter": "0,1,2,3,4,5,6,7",
@@ -713,6 +722,33 @@
         "UMask": "0x6",
         "Unit": "cpu_atom"
     },
+    {
+        "BriefDescription": "Counts the number of unhalted cycles when the=
 core is stalled due to an ICACHE or ITLB miss which missed all the caches.=
 If the core has access to an L3 cache, an LLC miss refers to an L3 cache m=
iss, otherwise it is an L2 cache miss.",
+        "Counter": "0,1,2,3,4,5,6,7",
+        "EventCode": "0x35",
+        "EventName": "MEM_BOUND_STALLS_IFETCH.LLC_MISS",
+        "SampleAfterValue": "1000003",
+        "UMask": "0x78",
+        "Unit": "cpu_lowpower"
+    },
+    {
+        "BriefDescription": "Counts the number of unhalted cycles when the=
 core is stalled due to an icache or itlb which missed all the caches, a sn=
oop was required, and hits in other core or module on same die.  Another co=
re provides the data with a fwd, no fwd, or hitM.",
+        "Counter": "0,1,2,3,4,5,6,7",
+        "EventCode": "0x35",
+        "EventName": "MEM_BOUND_STALLS_IFETCH.LLC_MISS_OTHERMOD",
+        "SampleAfterValue": "1000003",
+        "UMask": "0x8",
+        "Unit": "cpu_atom"
+    },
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
+        "Unit": "cpu_lowpower"
+    },
     {
         "BriefDescription": "Counts the number of unhalted cycles when the=
 core is stalled due to an L1 demand load miss.",
         "Counter": "0,1,2,3,4,5,6,7",
@@ -832,6 +868,24 @@
         "UMask": "0x50",
         "Unit": "cpu_lowpower"
     },
+    {
+        "BriefDescription": "Counts the number of unhalted cycles when the=
 core is stalled due to a demand load miss which missed all the caches, a s=
noop was required, and hits in other core or module on same die.  Another c=
ore provides the data with a fwd, no fwd, or hitM.",
+        "Counter": "0,1,2,3,4,5,6,7",
+        "EventCode": "0x34",
+        "EventName": "MEM_BOUND_STALLS_LOAD.LLC_MISS_OTHERMOD",
+        "SampleAfterValue": "1000003",
+        "UMask": "0x8",
+        "Unit": "cpu_atom"
+    },
+    {
+        "BriefDescription": "Counts the number of unhalted cycles when the=
 core is stalled due to a demand load miss which missed all the caches, a s=
noop was required, and hits in other core or module on the same die. Anothe=
r core provides the data with a FWD, NO_FWD, or HITM. If the core has acces=
s to an L3 cache, an LLC miss refers to an L3 cache miss, otherwise it is a=
n L2 cache miss.",
+        "Counter": "0,1,2,3,4,5,6,7",
+        "EventCode": "0x34",
+        "EventName": "MEM_BOUND_STALLS_LOAD.LLC_MISS_OTHERMOD",
+        "SampleAfterValue": "1000003",
+        "UMask": "0x8",
+        "Unit": "cpu_lowpower"
+    },
     {
         "BriefDescription": "Counts the number of unhalted cycles when the=
 core is stalled to a store buffer full condition",
         "Counter": "0,1,2,3,4,5,6,7",
@@ -1174,6 +1228,15 @@
         "UMask": "0x8",
         "Unit": "cpu_atom"
     },
+    {
+        "BriefDescription": "Counts the number of load ops retired that hi=
t in the L3 cache in which a snoop was required and modified data was forwa=
rded.",
+        "Counter": "0,1,2,3,4,5,6,7",
+        "EventCode": "0xd4",
+        "EventName": "MEM_LOAD_UOPS_MISC_RETIRED.L3_HIT_SNOOP_HITM",
+        "SampleAfterValue": "1000003",
+        "UMask": "0x8",
+        "Unit": "cpu_lowpower"
+    },
     {
         "BriefDescription": "Counts the number of retired load ops with an=
 unknown source",
         "Counter": "0,1,2,3,4,5,6,7",
@@ -2108,7 +2171,7 @@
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
diff --git a/tools/perf/pmu-events/arch/x86/arrowlake/memory.json b/tools/p=
erf/pmu-events/arch/x86/arrowlake/memory.json
index aa426277dd23..75a47d58d913 100644
--- a/tools/perf/pmu-events/arch/x86/arrowlake/memory.json
+++ b/tools/perf/pmu-events/arch/x86/arrowlake/memory.json
@@ -214,7 +214,7 @@
         "Counter": "0,1,2,3,4,5,6,7,8,9",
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
@@ -237,6 +237,18 @@
         "UMask": "0x82",
         "Unit": "cpu_atom"
     },
+    {
+        "BriefDescription": "Counts randomly selected loads when the laten=
cy from first dispatch to completion is greater than any number of cycles."=
,
+        "Counter": "2,3,4,5,6,7,8,9",
+        "Data_LA": "1",
+        "EventCode": "0xcd",
+        "EventName": "MEM_TRANS_RETIRED.LOAD_LATENCY",
+        "MSRIndex": "0x3F6",
+        "PublicDescription": "Counts randomly selected loads when the late=
ncy from first dispatch to completion is greater than any number of cycles.=
  Reported latency may be longer than just the memory latency.",
+        "SampleAfterValue": "100003",
+        "UMask": "0x1",
+        "Unit": "cpu_core"
+    },
     {
         "BriefDescription": "Counts randomly selected loads when the laten=
cy from first dispatch to completion is greater than 1024 cycles.",
         "Counter": "2,3,4,5,6,7,8,9",
@@ -276,6 +288,19 @@
         "UMask": "0x1",
         "Unit": "cpu_core"
     },
+    {
+        "BriefDescription": "Counts randomly selected loads when the laten=
cy from first dispatch to completion is greater than 2 cycles.",
+        "Counter": "2,3,4,5,6,7,8,9",
+        "Data_LA": "1",
+        "EventCode": "0xcd",
+        "EventName": "MEM_TRANS_RETIRED.LOAD_LATENCY_GT_2",
+        "MSRIndex": "0x3F6",
+        "MSRValue": "0x2",
+        "PublicDescription": "Counts randomly selected loads when the late=
ncy from first dispatch to completion is greater than 2 cycles.  Reported l=
atency may be longer than just the memory latency.",
+        "SampleAfterValue": "100003",
+        "UMask": "0x1",
+        "Unit": "cpu_core"
+    },
     {
         "BriefDescription": "Counts randomly selected loads when the laten=
cy from first dispatch to completion is greater than 2048 cycles.",
         "Counter": "2,3,4,5,6,7,8,9",
diff --git a/tools/perf/pmu-events/arch/x86/arrowlake/pipeline.json b/tools=
/perf/pmu-events/arch/x86/arrowlake/pipeline.json
index 4533ca6e1461..3af03a9666ea 100644
--- a/tools/perf/pmu-events/arch/x86/arrowlake/pipeline.json
+++ b/tools/perf/pmu-events/arch/x86/arrowlake/pipeline.json
@@ -41,12 +41,12 @@
         "Unit": "cpu_atom"
     },
     {
-        "BriefDescription": "Cycles when integer divide unit is busy execu=
ting divide or square root operations.",
+        "BriefDescription": "Cycles when integer divide unit is busy execu=
ting divide operations.",
         "Counter": "0,1,2,3,4,5,6,7,8,9",
         "CounterMask": "1",
         "EventCode": "0xb0",
         "EventName": "ARITH.IDIV_ACTIVE",
-        "PublicDescription": "Counts cycles when divide unit is busy execu=
ting divide or square root operations. Accounts for integer operations only=
.",
+        "PublicDescription": "Counts cycles when divide unit is busy execu=
ting divide operations. Accounts for integer operations only.",
         "SampleAfterValue": "1000003",
         "UMask": "0x8",
         "Unit": "cpu_core"
@@ -3039,5 +3039,41 @@
         "SampleAfterValue": "2000003",
         "UMask": "0x2",
         "Unit": "cpu_lowpower"
+    },
+    {
+        "BriefDescription": "Counts number of vector uops dispatched on VE=
C0",
+        "Counter": "0,1,2,3,4,5,6,7,8,9",
+        "EventCode": "0xb4",
+        "EventName": "VEC_DISPATCHED.V0",
+        "SampleAfterValue": "1000003",
+        "UMask": "0x1",
+        "Unit": "cpu_core"
+    },
+    {
+        "BriefDescription": "Counts number of vector uops dispatched on VE=
C1",
+        "Counter": "0,1,2,3,4,5,6,7,8,9",
+        "EventCode": "0xb4",
+        "EventName": "VEC_DISPATCHED.V1",
+        "SampleAfterValue": "1000003",
+        "UMask": "0x2",
+        "Unit": "cpu_core"
+    },
+    {
+        "BriefDescription": "Counts number of vector uops dispatched on VE=
C2",
+        "Counter": "0,1,2,3,4,5,6,7,8,9",
+        "EventCode": "0xb4",
+        "EventName": "VEC_DISPATCHED.V2",
+        "SampleAfterValue": "1000003",
+        "UMask": "0x4",
+        "Unit": "cpu_core"
+    },
+    {
+        "BriefDescription": "Counts number of vector uops dispatched on VE=
C3",
+        "Counter": "0,1,2,3,4,5,6,7,8,9",
+        "EventCode": "0xb4",
+        "EventName": "VEC_DISPATCHED.V3",
+        "SampleAfterValue": "1000003",
+        "UMask": "0x8",
+        "Unit": "cpu_core"
     }
 ]
diff --git a/tools/perf/pmu-events/arch/x86/mapfile.csv b/tools/perf/pmu-ev=
ents/arch/x86/mapfile.csv
index 83d55c0e7d61..824782920802 100644
--- a/tools/perf/pmu-events/arch/x86/mapfile.csv
+++ b/tools/perf/pmu-events/arch/x86/mapfile.csv
@@ -1,7 +1,7 @@
 Family-model,Version,Filename,EventType
 GenuineIntel-6-(97|9A|B7|BA|BF),v1.42,alderlake,core
 GenuineIntel-6-BE,v1.42,alderlaken,core
-GenuineIntel-6-C[56],v1.21,arrowlake,core
+GenuineIntel-6-C[56],v1.23,arrowlake,core
 GenuineIntel-6-(1C|26|27|35|36),v5,bonnell,core
 GenuineIntel-6-(3D|47),v30,broadwell,core
 GenuineIntel-6-56,v12,broadwellde,core
--=20
2.56.1.987.g2ec0ab4260-goog

