Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370408;
	b=QAUZpRRGCoGEw5nrTb8u7jqstpWnxJBcWTEElDBXftkH98C7rbaex2/PNtENDX77XH1t
	 kQ+VkManHvK30hl9X6opapu0q+iTGr2Tp32N3aGMjHxj2L5UBEogvhl0TIfRUvlExA142
	 zR+A9E6ntDQVX44rjDa0+A00r2aRLQrIO/SnuPtgOyxlZgRQFbHst4SjA1RTQ4orjHVHS
	 SDgH8dv3/mEsZdb5YTjA8u54fg06YqYVf5P7zU/jPI11M5RZhAV7UK5VL7TL1L/Q1aTk2
	 UE+ytfpiIJYrz+n0xwnSN90dXyqM62QUL7WJS6ETpV+E0Rbg1cJHDa/IsmdBnqkpwvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=/+SruzVVqoizKsb0C+J3ceqPrPJgpR8Dt96dMqp6UuY=;
	b=PY40zIOZ0Zbol5LPz5r9UciCpfIwOc3Qo/yJp5vcjIdb0pwY1L8n+oOXAYOcFMEjyMmq
	 sbvnJ4bQQIMU9mhxZFBgV0cX27AFUXDZ/IkQmQw1qJe2XHCpOC/9C5tTGq/EKTA1OQF4c
	 onF+hLmHaoWvFEVzXei05n5DNGqSx7iBVnl/mKVUWm1snG8Itfe3E/Ys5VU72KtP7gomx
	 NSK2xu0ubgTivH+oe51NbjqJ72dL8RNxkrr7gZiZ8Iwq2qDbp3d0BpFu+ggETISDn2ZHr
	 Cl3Toee6iu5oAEpUAxC5Z8l5F2Ma4TJfGw6L+WkNB2q4QSCIFS3G5136lVGPh9sE8+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ogM8VbbM;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A601606A321
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 21:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A601606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ogM8VbbM
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-139b62317d0so3097165c88.0
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 13:33:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797370407; x=1797975207; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/+SruzVVqoizKsb0C+J3ceqPrPJgpR8Dt96dMqp6UuY=;
        b=ogM8VbbM6AO7AA8xTQ++zDQjkmj7uJlPvI9UgdNdZfN3w9oAb6vU9N/fpiAEOyM9BC
         gh9S0KlVzS88Y8cbhnimrUShgaMyXFUjJ8kLDUIE+kWbOaP65i8x9FQ0LXZYDzD+GTZs
         /cyDYbxU/2YMnapgmOaVV8km9hv9I16QNUI1UBTeeczBWHmUKF97Ug/BIgaJJW4gKnaJ
         CLHtfXm1i+0sdhXDRrDsylk2NPTY2Alf5DBE5HP55JXVwKuuAOdeZGwtdab+OPso5SUT
         D1VLSxBECfcQAhrXpwc8kXu4Vr/HyFskfZwZkBwsPew2cdCWqeMYGbaSpICRHfmZ7SQG
         c8Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797370407; x=1797975207;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/+SruzVVqoizKsb0C+J3ceqPrPJgpR8Dt96dMqp6UuY=;
        b=KG9IllSmf1uPsaiUUUE46VwdRp/poJwi8ouklmAGMWI0muA2jsW6DNr2MmU0FCQwQd
         k/7wEJekoVoDtEopPhfXMLX/OqvDNEblsx5xNDOqQ6bL5NaOnPemrnTtCPBS5upfFtfB
         v4dwVRoEcxKS3uY6o+GrY0tvq8qxl2apflqtiYnmf+AVtfxCzreU/1WQPM5putSz6Rfr
         lxCsvihOvLnUl/hmSOkcO0808wdBBf6U5GRqZNaTllz4WA6yBB0q0RR9zmATD8HIP9j1
         caxTZEbOMNl2Q6CP1Cve6PC4jHjt/eCzqp2XIX6Yn720CDSni5a+UTzFkcpPL8oc4Qa5
         zneA==
X-Forwarded-Encrypted: i=1; AL+hErGkS1WIQugxUEuVNckgFSQdkbvCzoJeblo7kGmkMPi7euG51ljxwIaz15CJw/BlRzuYFBxi3RuitRtfOLdx+fR9@vger.kernel.org
X-Gm-Message-State: AB4q+uHcYIwja/bmJZJES8X7UYlgHpZ4wZOVLtKwy/FEsVCq4oALmwrp
	0POjRVfp3VZyf/3QzJgO0RxCqCITEkSCgpzEByqo+JLUYOfhQ5La/RtHTExQ6FNuhsnHbq+NxSv
	805vgYcr4Ig==
X-Received: from dldyr7-n1.prod.google.com ([2002:a05:701b:4507:10b0:1b5:a9b3:6bcc])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:28d:10b0:1b2:6cba:7f48
 with SMTP id a92af1059eb24-1b8ee7af078mr33960c88.31.1797370406708; Tue, 15
 Dec 2026 13:33:26 -0800 (PST)
Date: Tue, 15 Dec 2026 13:32:23 -0800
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
Message-ID: <9f863a6d09133caec9ac605ac6d992d424cc229e.1797367001.git.irogers@google.com>
Subject: [PATCH v2 04/11] perf vendor events intel: Update clearwaterforest
 events from 1.04 to 1.05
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

  https://github.com/intel/perfmon/commit/1f7b71e2c5ac6138954535789256d0f89=
577a926

Re-generate clearwaterforest events with create_perf_json.py:

- Add MEM_BOUND_STALLS_IFETCH.{ALL,L2_HIT,L2_MISS,LLC_HIT,
  LLC_MISS_OTHERMOD}, MEM_BOUND_STALLS_LOAD.{ALL,L2_MISS,LLC_MISS}
  and BR_INST_RETIRED.{FAR_BRANCH,TAKEN} events.
- Update the existing MEM_BOUND_STALLS_LOAD.* descriptions to note
  the 1023 cycle limit per stall occurrence.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 .../arch/x86/clearwaterforest/cache.json      | 78 +++++++++++++++++--
 .../arch/x86/clearwaterforest/pipeline.json   | 18 +++++
 tools/perf/pmu-events/arch/x86/mapfile.csv    |  2 +-
 3 files changed, 91 insertions(+), 7 deletions(-)

diff --git a/tools/perf/pmu-events/arch/x86/clearwaterforest/cache.json b/t=
ools/perf/pmu-events/arch/x86/clearwaterforest/cache.json
index c7c43b108022..7e2e9696f08f 100644
--- a/tools/perf/pmu-events/arch/x86/clearwaterforest/cache.json
+++ b/tools/perf/pmu-events/arch/x86/clearwaterforest/cache.json
@@ -154,7 +154,57 @@
         "UMask": "0x4f"
     },
     {
-        "BriefDescription": "Counts the number of cycles the core is stall=
ed due to a demand load which hit in the L2 cache.",
+        "BriefDescription": "Counts the number of unhalted cycles when the=
 core is stalled due to an instruction cache or TLB miss. Limited to a cycl=
e count of 1023 per stall occurrence.",
+        "Counter": "0,1,2,3,4,5,6,7",
+        "EventCode": "0x35",
+        "EventName": "MEM_BOUND_STALLS_IFETCH.ALL",
+        "SampleAfterValue": "1000003",
+        "UMask": "0x7f"
+    },
+    {
+        "BriefDescription": "Counts the number of cycles the core is stall=
ed due to an instruction cache or TLB miss which hit in the L2 cache. Limit=
ed to a cycle count of 1023 per stall occurrence.",
+        "Counter": "0,1,2,3,4,5,6,7",
+        "EventCode": "0x35",
+        "EventName": "MEM_BOUND_STALLS_IFETCH.L2_HIT",
+        "PublicDescription": "Counts the number of cycles the core is stal=
led due to an instruction cache or Translation Lookaside Buffer (TLB) miss =
which hit in the L2 cache.",
+        "SampleAfterValue": "1000003",
+        "UMask": "0x1"
+    },
+    {
+        "BriefDescription": "Counts the number of cycles the core is stall=
ed due to an instruction cache or TLB miss which missed the L2 cache. Limit=
ed to a cycle count of 1023 per stall occurrence.",
+        "Counter": "0,1,2,3,4,5,6,7",
+        "EventCode": "0x35",
+        "EventName": "MEM_BOUND_STALLS_IFETCH.L2_MISS",
+        "SampleAfterValue": "1000003",
+        "UMask": "0x7e"
+    },
+    {
+        "BriefDescription": "Counts the number of unhalted cycles when the=
 core is stalled due to an icache or itlb miss which hit in the LLC. Limite=
d to a cycle count of 1023 per stall occurrence.",
+        "Counter": "0,1,2,3,4,5,6,7",
+        "EventCode": "0x35",
+        "EventName": "MEM_BOUND_STALLS_IFETCH.LLC_HIT",
+        "SampleAfterValue": "1000003",
+        "UMask": "0x6"
+    },
+    {
+        "BriefDescription": "Counts the number of unhalted cycles when the=
 core is stalled due to an icache or itlb which missed all the caches, a sn=
oop was required, and hits in another core or module on same die.  Another =
core provides the data with a fwd, no fwd, or hitM. Limited to a cycle coun=
t of 1023 per stall occurrence.",
+        "Counter": "0,1,2,3,4,5,6,7",
+        "EventCode": "0x35",
+        "EventName": "MEM_BOUND_STALLS_IFETCH.LLC_MISS_OTHERMOD",
+        "PublicDescription": "Counts the number of unhalted cycles when th=
e core is stalled due to an icache or itlb which missed all the caches, a s=
noop was required, and hits in other core or module on same die.  Another c=
ore provides the data with a fwd, no fwd, or hitM.",
+        "SampleAfterValue": "1000003",
+        "UMask": "0x8"
+    },
+    {
+        "BriefDescription": "Counts the number of unhalted cycles when the=
 core is stalled due to an L1 demand load miss. Limited to a cycle count of=
 1023 per stall occurrence.",
+        "Counter": "0,1,2,3,4,5,6,7",
+        "EventCode": "0x34",
+        "EventName": "MEM_BOUND_STALLS_LOAD.ALL",
+        "SampleAfterValue": "1000003",
+        "UMask": "0x7f"
+    },
+    {
+        "BriefDescription": "Counts the number of cycles the core is stall=
ed due to a demand load which hit in the L2 cache. Limited to a cycle count=
 of 1023 per stall occurrence.",
         "Counter": "0,1,2,3,4,5,6,7",
         "EventCode": "0x34",
         "EventName": "MEM_BOUND_STALLS_LOAD.L2_HIT",
@@ -163,7 +213,15 @@
         "UMask": "0x1"
     },
     {
-        "BriefDescription": "Counts the number of unhalted cycles when the=
 core is stalled due to a demand load miss which hit in the LLC.",
+        "BriefDescription": "Counts the number of cycles the core is stall=
ed due to a demand load which missed the L2 cache. Limited to a cycle count=
 of 1023 per stall occurrence.",
+        "Counter": "0,1,2,3,4,5,6,7",
+        "EventCode": "0x34",
+        "EventName": "MEM_BOUND_STALLS_LOAD.L2_MISS",
+        "SampleAfterValue": "1000003",
+        "UMask": "0x7e"
+    },
+    {
+        "BriefDescription": "Counts the number of unhalted cycles when the=
 core is stalled due to a demand load miss which hit in the LLC. Limited to=
 a cycle count of 1023 per stall occurrence.",
         "Counter": "0,1,2,3,4,5,6,7",
         "EventCode": "0x34",
         "EventName": "MEM_BOUND_STALLS_LOAD.LLC_HIT",
@@ -171,7 +229,7 @@
         "UMask": "0x6"
     },
     {
-        "BriefDescription": "Counts the number of unhalted cycles when the=
 core is stalled due to a demand load miss which hit in the LLC, no snoop w=
as required. LLC provided data.",
+        "BriefDescription": "Counts the number of unhalted cycles when the=
 core is stalled due to a demand load miss which hit in the LLC, no snoop w=
as required. LLC provided data. Limited to a cycle count of 1023 per stall =
occurrence.",
         "Counter": "0,1,2,3,4,5,6,7",
         "EventCode": "0x34",
         "EventName": "MEM_BOUND_STALLS_LOAD.LLC_HIT_NOSNOOP",
@@ -179,7 +237,7 @@
         "UMask": "0x2"
     },
     {
-        "BriefDescription": "Counts the number of unhalted cycles when the=
 core is stalled due to a demand load miss which hit in the LLC, a snoop wa=
s required, the snoop misses  or the snoop hits but no fwd. LLC provides th=
e data.",
+        "BriefDescription": "Counts the number of unhalted cycles when the=
 core is stalled due to a demand load miss which hit in the LLC, a snoop wa=
s required, the snoop misses  or the snoop hits but no fwd. LLC provides th=
e data. Limited to a cycle count of 1023 per stall occurrence.",
         "Counter": "0,1,2,3,4,5,6,7",
         "EventCode": "0x34",
         "EventName": "MEM_BOUND_STALLS_LOAD.LLC_HIT_SNOOP",
@@ -187,7 +245,15 @@
         "UMask": "0x4"
     },
     {
-        "BriefDescription": "Counts the number of unhalted cycles when the=
 core is stalled due to a demand load miss which missed all the caches.  DR=
AM, MMIO or other LOCAL memory type provides the data.",
+        "BriefDescription": "Counts the number of unhalted cycles when the=
 core is stalled due to a demand load miss which missed all the local cache=
s. Limited to a cycle count of 1023 per stall occurrence.",
+        "Counter": "0,1,2,3,4,5,6,7",
+        "EventCode": "0x34",
+        "EventName": "MEM_BOUND_STALLS_LOAD.LLC_MISS",
+        "SampleAfterValue": "1000003",
+        "UMask": "0x38"
+    },
+    {
+        "BriefDescription": "Counts the number of unhalted cycles when the=
 core is stalled due to a demand load miss which missed all the caches.  DR=
AM, MMIO or other LOCAL memory type provides the data. Limited to a cycle c=
ount of 1023 per stall occurrence.",
         "Counter": "0,1,2,3,4,5,6,7",
         "EventCode": "0x34",
         "EventName": "MEM_BOUND_STALLS_LOAD.LLC_MISS_LOCALMEM",
@@ -195,7 +261,7 @@
         "UMask": "0x10"
     },
     {
-        "BriefDescription": "Counts the number of unhalted cycles when the=
 core is stalled due to a demand load miss which missed all the caches, a s=
noop was required, and hits in other core or module on same die.  Another c=
ore provides the data with a fwd, no fwd, or hitM.",
+        "BriefDescription": "Counts the number of unhalted cycles when the=
 core is stalled due to a demand load miss which missed all the caches, a s=
noop was required, and hits in other core or module on same die.  Another c=
ore provides the data with a fwd, no fwd, or hitM. Limited to a cycle count=
 of 1023 per stall occurrence.",
         "Counter": "0,1,2,3,4,5,6,7",
         "EventCode": "0x34",
         "EventName": "MEM_BOUND_STALLS_LOAD.LLC_MISS_OTHERMOD",
diff --git a/tools/perf/pmu-events/arch/x86/clearwaterforest/pipeline.json =
b/tools/perf/pmu-events/arch/x86/clearwaterforest/pipeline.json
index 6cea91277d5c..6bf4750e6ef0 100644
--- a/tools/perf/pmu-events/arch/x86/clearwaterforest/pipeline.json
+++ b/tools/perf/pmu-events/arch/x86/clearwaterforest/pipeline.json
@@ -106,6 +106,15 @@
         "SampleAfterValue": "1000003",
         "UMask": "0x2"
     },
+    {
+        "BriefDescription": "Counts the number of far branch instructions =
retired, includes far jump, far call and return, and interrupt call and ret=
urn.",
+        "Counter": "0,1,2,3,4,5,6,7",
+        "EventCode": "0xc4",
+        "EventName": "BR_INST_RETIRED.FAR_BRANCH",
+        "PublicDescription": "Counts the number of far branch instructions=
 retired, includes far jump, far call and return, and interrupt call and re=
turn. Available PDIST counters: 0,1",
+        "SampleAfterValue": "1000003",
+        "UMask": "0x100"
+    },
     {
         "BriefDescription": "Counts the number of near CALL branch instruc=
tions retired.",
         "Counter": "0,1,2,3,4,5,6,7",
@@ -246,6 +255,15 @@
         "SampleAfterValue": "1000003",
         "UMask": "0xfb"
     },
+    {
+        "BriefDescription": "Counts the total number of taken branch instr=
uctions retired",
+        "Counter": "0,1,2,3,4,5,6,7",
+        "EventCode": "0xc4",
+        "EventName": "BR_INST_RETIRED.TAKEN",
+        "PublicDescription": "Counts the total number of taken branch inst=
ructions retired Available PDIST counters: 0,1",
+        "SampleAfterValue": "1000003",
+        "UMask": "0x1fb"
+    },
     {
         "BriefDescription": "Counts the total number of mispredicted branc=
h instructions retired for all branch types.",
         "Counter": "0,1,2,3,4,5,6,7",
diff --git a/tools/perf/pmu-events/arch/x86/mapfile.csv b/tools/perf/pmu-ev=
ents/arch/x86/mapfile.csv
index 824782920802..2c959c4da261 100644
--- a/tools/perf/pmu-events/arch/x86/mapfile.csv
+++ b/tools/perf/pmu-events/arch/x86/mapfile.csv
@@ -7,7 +7,7 @@ GenuineIntel-6-(3D|47),v30,broadwell,core
 GenuineIntel-6-56,v12,broadwellde,core
 GenuineIntel-6-4F,v23,broadwellx,core
 GenuineIntel-6-55-[56789ABCDEF],v1.25,cascadelakex,core
-GenuineIntel-6-DD,v1.04,clearwaterforest,core
+GenuineIntel-6-DD,v1.05,clearwaterforest,core
 GenuineIntel-19-1,v1.00,diamondrapids,core
 GenuineIntel-6-9[6C],v1.05,elkhartlake,core
 GenuineIntel-6-CF,v1.26,emeraldrapids,core
--=20
2.98.0.rc1.278.g4ba0cf19fe-goog

