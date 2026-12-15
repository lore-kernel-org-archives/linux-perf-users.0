Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797315323;
	b=mNQFoWFnAAw6rkhgPo/MRZO+zAycuHurymFDv9Sz5zTBooWWv7cbms2qHG5xRLbVPc7z
	 Fb0upwaI7uv0NHFtamvMXqYdIu+gYjvmGbh3W+7JSTdDOMjwe6xyzUqHDkSPb1cuqIBkI
	 9TtLV9Cdp2c2rgkkLitEZg6oGKr34D63hHbYnlahAQedBEiL9JrJNGQ2StQ7vKyg3C3bR
	 ExaPPRIL8Ld7ELI+9fwpjcEE3jsS5RUSuGZJzo2xDA3XTmOM5nTOxxxdpPbjwlMG1+NnI
	 jp4ERrRc+oI4cbUJVN4pZPFzRq8W/Eghzty07RNLccXMo6pho6dNhE6OMcrcKsG53dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315323;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Z9fka+ebX24BMgBfaVHWQxd9JHriivTQ8kdu9vaJRTU=;
	b=Fc67LNJgsjinfdNUDZ2luBNTnKqT7ACOmX6cXlXoWw8QQwK5z6TKVrv4UAhjfVik/4Yw
	 hqH61jX1Czs7ZwHHRw7PrnfEHlu6z2sxAlBnjF75v9aoeLAygyNrQ2xhatZckZR4P38cE
	 HXLcjYy0QSY6idEk4JXFYXSCXI9Pq0UmwnQEMH+uQlOdrdVJUgwViSrhgKozOET4JgzDc
	 9FnE/TrkZzq9zqS8gpi3QJmN/hT/Ffbc0w0aO7V946FIgLTg8UaeSgRadZxcLahiPGcba
	 sKevhCkpJissIgbX8oNQBuwaoEOL+hiF1C4T/aVX8C7su6Dcw3qKQZJwv8c/Cs/zwqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U1XXi6RB;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05D39606A322
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 06:15:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05D39606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U1XXi6RB
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d6036854so910871c88.1
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 22:15:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797315322; x=1797920122; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Z9fka+ebX24BMgBfaVHWQxd9JHriivTQ8kdu9vaJRTU=;
        b=U1XXi6RBVXSPGFW3+R2qp46x2QktK75QAVSW/jNfGGpjvnKC5DDgrdYNiOCuJg628d
         clzuRu5YHSuW89TVIALIRqzBsuLTEuD2yXBA+j4p7XkpEDN+wRozispbwjYAT+P9Z2aY
         gSQgXcaXQXvJCZPfdUWzYbtGjq4mv0Mf+2byQSfmm7xNkFgD9w1Fi0Ap0slgmnbv9UU7
         2SvLr0hjAPKPGmXfO39Y+uXPy1h+2a7rYBQCS6ea4FuiRkvOXwF5FpouYjs9PSQqQVxl
         a7HJDt7C+zL1mt3YnGsuAtumnd/YJsYcHNSpWAKoMFN8k+is0g8uPoe+PItTTcfVFuiS
         9Vcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797315322; x=1797920122;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z9fka+ebX24BMgBfaVHWQxd9JHriivTQ8kdu9vaJRTU=;
        b=cd6Sg0TN8pYl3NhXgV8vCTJyTnqxOKXo4G9E8QB+iQTbZ5s1RgDbX69v8K3FehA7s8
         cq7uKYXCqUUqS++tVzhcobuT2Y4ftC+GFdnuEHtRcaJqrYrIYACLDJXZBCeBmC7X4NoV
         AOLtQih9cypVEX7ehBb5rTCVBExNNEP+r/h+p8804hXQNFIaMJtlRmujjY1GKMS23QYN
         vGtd72pIjThr2SaBxvmPGR/l4M+0/Pm6jJIqaVeAqvh6ZDVDdEqgsQXag6paPVpJ7W5k
         hTWTQEiz2cMckEBTSYBay1h9V4WPIm5MLqQEHlniPqMXbX6F3CKZtlWbxAHPPBFsh472
         HcvQ==
X-Forwarded-Encrypted: i=1; AL+hErH3kCLm91o2/8vaYNeNPg5E84Q24BKnZD43MyEOLIcm68CHiBtk6GR4GwfmVjqgerFWlVo14PHzUiPvr4nBeNb5@vger.kernel.org
X-Gm-Message-State: APuU4Z+v/0Fx1ZjF41TaJ4pwHDpxOh81jR+03CMN9UsauMfuDe0L+Me1
	KIdBUzNHNfAu2Xjsfgl6gJMrTgSafu1xvM7JK6BVm/O2n9HkltU/UoLRwyUtBmkzL1WHobLhJQS
	QVsFRPIqLuQ==
X-Received: from dleb20-n1.prod.google.com ([2002:a05:701b:4254:10b0:1b6:1fc3:df7d])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:b160:20b0:1b6:2f11:662
 with SMTP id a92af1059eb24-1b62f110d92mr5760986c88.2.1797315321528; Mon, 14
 Dec 2026 22:15:21 -0800 (PST)
Date: Mon, 14 Dec 2026 22:14:51 -0800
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
Message-ID: <497f84a400cb70dae3f29223377a1909400081d8.1797314884.git.irogers@google.com>
Subject: [PATCH 04/10] perf vendor events intel: Update clearwaterforest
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

- Add MEM_BOUND_STALLS_IFETCH.*, MEM_BOUND_STALLS_LOAD.{L2_MISS,LLC_MISS},
  and BR_INST_RETIRED.{FAR_BRANCH,TAKEN} events.
- Update MEM_BOUND_STALLS_LOAD.* descriptions to note the 1023-cycle
  per-stall-occurrence limit.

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
2.56.1.987.g2ec0ab4260-goog

