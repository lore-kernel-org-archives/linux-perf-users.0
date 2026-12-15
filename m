Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370403;
	b=uF92DaIEKqCAHKyxQRGWgGLTAmjtuC883mD9iyo90d+7RpvCLnX8oxozw02OhViSquY2
	 1EG76mK6ucRunyC76UIQuSJKha6TSPjKgh4FsQG3QvvoPNGAf+j98iK1ylYj0RFvx1laC
	 lD7Z/EeGh2tVOaKvilUXXnActaBtNS8Tj1LuYaD3RFmwnv1IUFMSrhMZucDtGOlzPj/x9
	 mjSUws4BD3H8+sEXRz90YxeeOYPyNwcCK3Vnhvf5viyVJf3dINwhqRIqItG6EAIinu9E6
	 Ye9mmyFXMuM0Xn86ir8ZemYSUKMYOS0wJOPP2wjuemu1q5LYTVHbqpp1Y7lmYg4Fyuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=7OTOKuA1t2MebdLZ0urgtIFNhFXeli92uxfE6jjlCxI=;
	b=EdPG8FdVLdpWOsTPvLk86MVwpW1k1CaqewxKOgB0DizcWpRMgc2E5Uy+SQIHqzMwLuqo
	 mHskcu8cN/VOhrWiSiEU3M3UjlsW9AJwtU2VggvjnFmJkhC/+PxRMQM2WHclCIGYcLN5o
	 sJGVbKt5y3n4O1CvxyNDkB4VlLD+OJuBjv0RGYvMm0n7c5//Zg8SH5tFSSbRcqYcdmLA6
	 z70zFcC3M/HLpXTbMY/B/vrdq+QGbXe5xBvhRKcw77ctX2NwQj1Q0iwmX3xhBJYRzTGkc
	 RGtXdjIaLnnHJA1pAaSkh2GGrRdoEj2Xve6QWUgirPujfOZwfAfp4j/4xJCEPwbMNmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=adUXiHHh;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 405EC606A326
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 21:33:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 405EC606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=adUXiHHh
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-375bac6bd21so1276905eec.0
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 13:33:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797370402; x=1797975202; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7OTOKuA1t2MebdLZ0urgtIFNhFXeli92uxfE6jjlCxI=;
        b=adUXiHHhoQx4AKSPqHUXqdwQmb3ubzcCtCFc8xcX7+fKs5qNEDG/IjjxHXOn66xnWe
         SyOyPC4JC9BDbj046M11E2lartI/bqnH3WYyNpbfgG6m19DwFFR3HeI8ioGE5J4E4GoN
         Gm4ztV9CujOAF+medrtOMllWyVf+VECPI5tOy7TZj+bX0Z061enYOtAnQjjpMTjwQlDI
         KqbOV3rUlNrZDcgg4ITk+r4y7OYpEDY7fM19/6ng2nKRa+fGmaJH7ZgCNR8TSpH6oNIG
         IyEZzbkuRs3pIxKRZCTiV0IrCyRPRFz9EAe3pNaC4+C1gNHdzrP2XSuSX7H/zmoMY1YR
         X8xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797370402; x=1797975202;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7OTOKuA1t2MebdLZ0urgtIFNhFXeli92uxfE6jjlCxI=;
        b=sTRUPlIGzFUQvCK02+/Ivr8pxK9ZtcX+svZNEzYCE5de6igj9Y9QLFxoEF+XALBDJD
         KY/fIUyIRH6TDBWRkfID5izy72f4ymfP/qLEFpIyStVyqHrao1bsJdf9QPh6C0sQzXPN
         rFssNvo7Fy0cxOQzImnwwDVUiVVZE/F28S/DUYi1Sul2n+bS/NDQTa3OV3bnnvXlWakq
         OwbolsiPW2vte5dvEDDuH4qfhchpV6ZnxiT8JVB2xIptwtofZLhu1cXBbv0UQVkFUU5M
         K/elHijEafo+oODNouWObWgLm4lT4sRJ/IWSpKLv5q8sm3/Zfpqj60qrZHNRm7pnOtwt
         ZenQ==
X-Forwarded-Encrypted: i=1; AL+hErE61/PKv/E8pT7YN4BsExS9zkkaGyjFCzMxbMdvDdSfC3VzLKrEi3Tww/biaCRJzJAEwBtBf6lLmQX0u/8K0689@vger.kernel.org
X-Gm-Message-State: AB4q+uEbYdnYsIIw/YspHN8l09uqYoWmYpxdF2NC970T+7PNus1rRsCQ
	jLlzoWmhdv5rh3Ce8CftKdVfZZ9y4EtdXmk3QlcrAtb3SFjAga5eqKOOXX2pN1jeE0MaZjbiscY
	6wcBsSOH+gw==
X-Received: from dybmb43.prod.google.com ([2002:a05:7301:192b:b0:387:429e:8e56])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:e9d6:10b0:386:bd8:7abb
 with SMTP id 5a478bee46e88-38a3ec64c08mr4319312eec.11.1797370401943; Tue, 15
 Dec 2026 13:33:21 -0800 (PST)
Date: Tue, 15 Dec 2026 13:32:22 -0800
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
Message-ID: <dce99385bf42bb0ac8f42c7db1e0318f4b0fd0d3.1797367001.git.irogers@google.com>
Subject: [PATCH v2 03/11] perf vendor events intel: Update arrowlake events
 from 1.21 to 1.23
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

- Add cpu_lowpower MEM_BOUND_STALLS_IFETCH.{L2_MISS,LLC_MISS},
  cpu_atom and cpu_lowpower MEM_BOUND_STALLS_IFETCH.LLC_MISS_OTHERMOD
  and MEM_BOUND_STALLS_LOAD.LLC_MISS_OTHERMOD, and cpu_lowpower
  MEM_LOAD_UOPS_MISC_RETIRED.L3_HIT_SNOOP_HITM events.
- Add cpu_core MEM_TRANS_RETIRED.LOAD_LATENCY{,_GT_2} and
  VEC_DISPATCHED.V0..V3 events.
- Deprecate cpu_core L1D.REPLACEMENT, update the cpu_core
  SQ_MISC.BUS_LOCK SampleAfterValue, and update the ARITH.IDIV_ACTIVE
  and MACHINE_CLEARS.MEMORY_ORDERING descriptions.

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
2.98.0.rc1.278.g4ba0cf19fe-goog

