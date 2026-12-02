Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199734;
	b=0i79Jz6EAMNFZoFWRV6+B5E7VP8f5RR/v6b/goKZac/DtU7Z0PO2Rjc+vFUN0SPLd2XT
	 icxhVJiNKldXJV7FQSm37tLaynWgVv4k8ujkuPkVNn7Axx+qjT97I6OmMLjlWpFKhdPOn
	 KoKbE5DfEAgMi2yplTrIpmfHWG/1124TPkxXEJ3HPEdN6fyTnAvw7a1iG0SoVic56zzEH
	 ZuzcrNJozS3rOqMrnC58LpTEDaPXZFRDn+bFunk2PonbuYuIOhLWVl17LfGZIXVllFk/r
	 xXk6XM8+7ZOPZq6st7GT2xErWxf06hoja7cdkJQ0tp3RAGqR6eReKPga7JWczxKgbhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=nvheMkSKNIA9V3Kttqkl0otELObuauvT8VB9PYV7JBA=;
	b=uPrc9tkY/ju9kMV3iewvzH5MisLYx8pZnU8215luHsXdSDJB88pIKP7vskFsn9sieDQa
	 ZLWw8wgmH3EIxygoJqJI3SzN9Da8si65I0RoLDw+22PgUjW+P+KotpcNU1bt6M9ktkAjy
	 1sdYrJMUsPXJ+OBSpoY8TFtuTXHUKxpSl9SyQY0PxpUaOe+iCMp2eSAMQBVheO53ezuY0
	 WJEshN++4pma3Q5g/YTffI6tXS3TODNulSTmfYvysniwkkOq+3Wz9CXEtvkwCGoDddbMd
	 ipdsUxm0A3Z6z+qAQ6jdBK6Skczfc178CGf50KIC+UIVEYO4s334jSdPGvAaP9AJ17Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F7a3zcbk;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAB69606A68E
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 08:22:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAB69606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F7a3zcbk
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-341eff9e381so18881382eec.1
        for <linux-perf-users@vger.kernel.org>; Wed, 02 Dec 2026 00:22:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796199732; x=1796804532; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nvheMkSKNIA9V3Kttqkl0otELObuauvT8VB9PYV7JBA=;
        b=F7a3zcbkC7eCEMBAcm98vhsehAtq0gSxb4uD//bOBYBhLR6AIrhZK0C8Ok9SHQbZZX
         T+fB9gIeqSmTZ/gGxeCyKbuQsPQRm9ZYDKyILp2uoYDGy3z41mdYiAbZDWY2m1XlhL1p
         SxP+QMSc/zgOnCnh3MqCJ8PGtehZYaq03+eJ5OFc2x7xsfT/qOhYL9OIQIWL3RIGwppw
         Ya5pqqYjNG+Teormfte1xoufTbd8GItT0AjM1ZQ7AQcWSpz/+TRTWpMAF0fhsEz1Pwcr
         pPJcgaFgJY+hHQUEXnzdwNFW5o0DmHRNI5+VZZ/qPdOWvVhSRV+HG9sDWhjDYNG2VLTy
         wodg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199732; x=1796804532;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nvheMkSKNIA9V3Kttqkl0otELObuauvT8VB9PYV7JBA=;
        b=LsIVninhRL1IhgjaVp7Pee4gF/5w4+FZOTpbpRNG4QNhC6qXPbmQ3OQCZboutXNNXz
         q/AJ3jWvN318hSHXntAlNnMra4lBxfLtqpbtnFKKslmOHsnPgdo45qYSTQ9DwiSuIjHa
         H/tvCUXO5p5wUTUYqOLPhLbWi+JqGe7CtuFQMG8XY7t57otqn1FbPYGo74dvBCixwyjH
         Dbpi3WX+xsAHPKxV24OwrpEi5tkGGS9+U/i1kxemH7R9KR5OZZ9xIeIw9Rj7nEHw+ESI
         tPfPyPS0/ryDFy2k7euW3CF/JSY2skPDzHOv5C5I5pSPEuM/n9ZvtoSmwMFqu8+5LE58
         pXhg==
X-Forwarded-Encrypted: i=1; AL+hErFo0P4MNZYuWLl4p3nMcWJXlvb66l4n0EfFlaQAR/O4fELLXJdsWrkbTH5+tsp6zzZaPuvrKN6wyyHvZcJ9hozH@vger.kernel.org
X-Gm-Message-State: APuU4Z+di4M8kUXFsRuQCJ928fhUcZ96G3fMe8se0c6LeydfPcItZKr0
	zeu808u0Xmpty9gz4mdR3HEow+nkvgxkxFXgx3xW5s/VXbTHCNL0jfnrTxjXsWz9jikRdZxvjaV
	1kXjJp+9naQ==
X-Received: from dycsp14.prod.google.com ([2002:a05:693c:368e:b0:37b:806f:5de2])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:6405:b0:36e:aa5c:7851
 with SMTP id 5a478bee46e88-38570355b25mr41435524eec.27.1796199731026; Wed, 02
 Dec 2026 00:22:11 -0800 (PST)
Date: Wed,  2 Dec 2026 00:21:07 -0800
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
Message-ID: <01d217766f26411cca9581101d473479f948af90.1796199085.git.irogers@google.com>
Subject: [PATCH 16/36] perf vendor events intel: Update graniterapids events
 and TMA metrics to 5.32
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
Content-Transfer-Encoding: quoted-printable

The updated TMA 5.32 metrics (TMA_Metrics-full.csv v5.3-full / 5.320-full)
were published in:

  https://github.com/intel/perfmon/commit/3f0091830d5ec3c1cac94f8c576594a3e=
fb5375f
  https://github.com/intel/perfmon/commit/e4e1b41d06c3bf197bd8e60484b43e02f=
bc20b67

Re-generate graniterapids events and metrics with create_perf_json.py:

- Fix uncore MDF unit name to "MDF_SBO" matching gnr_uncore_mdf_sbo.
- Drop bogus Available PDIST counters text from non-precise events.
- Drop zero-valued PortMask/FCMask fields from uncore events.
- Fix counter count initialization in counter.json.
- Use aggr_nr() in uncore frequency/occupancy metric expressions.
- Filter TMA Related metrics and Sample-with references to available
  events/metrics.
- Prune unused metric groups from metricgroups.json.

Fixes: 917f63ad7580 ("perf vendor events: Update graniterapids events and a=
dd counter information")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 .../arch/x86/graniterapids/cache.json         | 35 ---------
 .../arch/x86/graniterapids/counter.json       | 12 +--
 .../arch/x86/graniterapids/gnr-metrics.json   | 69 +++++++++--------
 .../arch/x86/graniterapids/memory.json        | 19 -----
 .../arch/x86/graniterapids/metricgroups.json  |  3 -
 .../arch/x86/graniterapids/other.json         |  1 -
 .../arch/x86/graniterapids/uncore-cache.json  |  4 -
 .../arch/x86/graniterapids/uncore-cxl.json    |  1 -
 .../graniterapids/uncore-interconnect.json    | 74 +++++++++----------
 .../arch/x86/graniterapids/uncore-io.json     | 26 -------
 10 files changed, 80 insertions(+), 164 deletions(-)

diff --git a/tools/perf/pmu-events/arch/x86/graniterapids/cache.json b/tool=
s/perf/pmu-events/arch/x86/graniterapids/cache.json
index 95d6b46f3445..ca2686ee2fbb 100644
--- a/tools/perf/pmu-events/arch/x86/graniterapids/cache.json
+++ b/tools/perf/pmu-events/arch/x86/graniterapids/cache.json
@@ -677,7 +677,6 @@
         "EventName": "OCR.DEMAND_CODE_RD.ANY_RESPONSE",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x10004",
-        "PublicDescription": "Counts demand instruction fetches and L1 ins=
truction cache prefetches that have any type of response. Available PDIST c=
ounters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -688,7 +687,6 @@
         "EventName": "OCR.DEMAND_CODE_RD.L3_HIT",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x3F803C0004",
-        "PublicDescription": "Counts demand instruction fetches and L1 ins=
truction cache prefetches that hit in the L3 or were snooped from another c=
ore's caches on the same socket. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -699,7 +697,6 @@
         "EventName": "OCR.DEMAND_CODE_RD.L3_HIT.SNOOP_HITM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x10003C0004",
-        "PublicDescription": "Counts demand instruction fetches and L1 ins=
truction cache prefetches that resulted in a snoop hit a modified line in a=
nother core's caches which forwarded the data. Available PDIST counters: 0"=
,
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -710,7 +707,6 @@
         "EventName": "OCR.DEMAND_DATA_RD.ANY_RESPONSE",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x10001",
-        "PublicDescription": "Counts demand data reads that have any type =
of response. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -721,7 +717,6 @@
         "EventName": "OCR.DEMAND_DATA_RD.CXL_MEM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x703C00001",
-        "PublicDescription": "Counts demand data reads that were supplied =
by CXL MEM (Type 2 or Type 3). Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -732,7 +727,6 @@
         "EventName": "OCR.DEMAND_DATA_RD.L3_HIT",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x3F803C0001",
-        "PublicDescription": "Counts demand data reads that hit in the L3 =
or were snooped from another core's caches on the same socket. Available PD=
IST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -743,7 +737,6 @@
         "EventName": "OCR.DEMAND_DATA_RD.L3_HIT.SNOOP_HITM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x10003C0001",
-        "PublicDescription": "Counts demand data reads that resulted in a =
snoop hit a modified line in another core's caches which forwarded the data=
. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -754,7 +747,6 @@
         "EventName": "OCR.DEMAND_DATA_RD.L3_HIT.SNOOP_HIT_NO_FWD",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x4003C0001",
-        "PublicDescription": "Counts demand data reads that resulted in a =
snoop that hit in another core, which did not forward the data. Available P=
DIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -765,7 +757,6 @@
         "EventName": "OCR.DEMAND_DATA_RD.L3_HIT.SNOOP_HIT_WITH_FWD",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x8003C0001",
-        "PublicDescription": "Counts demand data reads that resulted in a =
snoop hit in another core's caches which forwarded the unmodified data to t=
he requesting core. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -776,7 +767,6 @@
         "EventName": "OCR.DEMAND_DATA_RD.LOCAL_CXL_MEM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x700C00001",
-        "PublicDescription": "Counts demand data reads that were supplied =
by CXL MEM (Type 2 and Type 3) attached to local socket. Available PDIST co=
unters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -787,7 +777,6 @@
         "EventName": "OCR.DEMAND_DATA_RD.REMOTE_CACHE.SNOOP_HITM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x1030000001",
-        "PublicDescription": "Counts demand data reads that were supplied =
by a cache on a remote socket where a snoop hit a modified line in another =
core's caches which forwarded the data. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -798,7 +787,6 @@
         "EventName": "OCR.DEMAND_DATA_RD.REMOTE_CACHE.SNOOP_HIT_WITH_FWD",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x830000001",
-        "PublicDescription": "Counts demand data reads that were supplied =
by a cache on a remote socket where a snoop hit in another core's caches wh=
ich forwarded the unmodified data to the requesting core. Available PDIST c=
ounters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -809,7 +797,6 @@
         "EventName": "OCR.DEMAND_DATA_RD.REMOTE_CXL_MEM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x703000001",
-        "PublicDescription": "Counts demand data reads that were supplied =
by CXL MEM (Type 2 or Type 3) attached to another socket. Available PDIST c=
ounters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -820,7 +807,6 @@
         "EventName": "OCR.DEMAND_DATA_RD.SNC_CACHE.HITM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x1008000001",
-        "PublicDescription": "Counts demand data reads that hit a modified=
 line in a distant L3 Cache or were snooped from a distant core's L1/L2 cac=
hes on this socket when the system is in SNC (sub-NUMA cluster) mode. Avail=
able PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -831,7 +817,6 @@
         "EventName": "OCR.DEMAND_DATA_RD.SNC_CACHE.HIT_WITH_FWD",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x808000001",
-        "PublicDescription": "Counts demand data reads that either hit a n=
on-modified line in a distant L3 Cache or were snooped from a distant core'=
s L1/L2 caches on this socket when the system is in SNC (sub-NUMA cluster) =
mode. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -842,7 +827,6 @@
         "EventName": "OCR.DEMAND_RFO.ANY_RESPONSE",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x3F3FFC0002",
-        "PublicDescription": "Counts demand reads for ownership (RFO) requ=
ests and software prefetches for exclusive ownership (PREFETCHW) that have =
any type of response. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -853,7 +837,6 @@
         "EventName": "OCR.DEMAND_RFO.CXL_MEM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x703C00002",
-        "PublicDescription": "Counts demand reads for ownership (RFO) requ=
ests and software prefetches for exclusive ownership (PREFETCHW) that were =
supplied by CXL MEM (Type 2 or Type 3). Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -864,7 +847,6 @@
         "EventName": "OCR.DEMAND_RFO.L3_HIT",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x3F803C0002",
-        "PublicDescription": "Counts demand reads for ownership (RFO) requ=
ests and software prefetches for exclusive ownership (PREFETCHW) that hit i=
n the L3 or were snooped from another core's caches on the same socket. Ava=
ilable PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -875,7 +857,6 @@
         "EventName": "OCR.DEMAND_RFO.L3_HIT.SNOOP_HITM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x10003C0002",
-        "PublicDescription": "Counts demand reads for ownership (RFO) requ=
ests and software prefetches for exclusive ownership (PREFETCHW) that resul=
ted in a snoop hit a modified line in another core's caches which forwarded=
 the data. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -886,7 +867,6 @@
         "EventName": "OCR.DEMAND_RFO.LOCAL_CXL_MEM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x700C00002",
-        "PublicDescription": "Counts demand reads for ownership (RFO) requ=
ests and software prefetches for exclusive ownership (PREFETCHW) that were =
supplied by CXL MEM (Type 2 and Type 3) attached to local socket. Available=
 PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -897,7 +877,6 @@
         "EventName": "OCR.DEMAND_RFO.REMOTE_CXL_MEM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x703000002",
-        "PublicDescription": "Counts demand reads for ownership (RFO) requ=
ests and software prefetches for exclusive ownership (PREFETCHW) that were =
supplied by CXL MEM (Type 2 or Type 3) attached to another socket. Availabl=
e PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -908,7 +887,6 @@
         "EventName": "OCR.MODIFIED_WRITE.ANY_RESPONSE",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x10808",
-        "PublicDescription": "Counts writebacks of modified cachelines and=
 streaming stores that have any type of response. Available PDIST counters:=
 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -919,7 +897,6 @@
         "EventName": "OCR.READS_TO_CORE.ANY_RESPONSE",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x3F3FFC4477",
-        "PublicDescription": "Counts all (cacheable) data read, code read =
and RFO requests including demands and prefetches to the core caches (L1 or=
 L2) that have any type of response. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -930,7 +907,6 @@
         "EventName": "OCR.READS_TO_CORE.CXL_MEM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x703C04477",
-        "PublicDescription": "Counts all (cacheable) data read, code read =
and RFO requests including demands and prefetches to the core caches (L1 or=
 L2) that were supplied by CXL MEM (Type 2 or Type 3). Available PDIST coun=
ters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -941,7 +917,6 @@
         "EventName": "OCR.READS_TO_CORE.L3_HIT",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x3F003C4477",
-        "PublicDescription": "Counts all (cacheable) data read, code read =
and RFO requests including demands and prefetches to the core caches (L1 or=
 L2) that hit in the L3 or were snooped from another core's caches on the s=
ame socket. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -952,7 +927,6 @@
         "EventName": "OCR.READS_TO_CORE.L3_HIT.SNOOP_HITM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x10003C4477",
-        "PublicDescription": "Counts all (cacheable) data read, code read =
and RFO requests including demands and prefetches to the core caches (L1 or=
 L2) that resulted in a snoop hit a modified line in another core's caches =
which forwarded the data. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -963,7 +937,6 @@
         "EventName": "OCR.READS_TO_CORE.LOCAL_CXL_MEM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x700C04477",
-        "PublicDescription": "Counts all (cacheable) data read, code read =
and RFO requests including demands and prefetches to the core caches (L1 or=
 L2) that were supplied by CXL MEM (Type 2 and Type 3) attached to local so=
cket. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -974,7 +947,6 @@
         "EventName": "OCR.READS_TO_CORE.REMOTE",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x3F33004477",
-        "PublicDescription": "Counts all (cacheable) data read, code read =
and RFO requests including demands and prefetches to the core caches (L1 or=
 L2) that were not supplied by the local socket's L1, L2, or L3 caches and =
were supplied by a remote socket. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -985,7 +957,6 @@
         "EventName": "OCR.READS_TO_CORE.REMOTE_CACHE.SNOOP_FWD",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x1830004477",
-        "PublicDescription": "Counts all (cacheable) data read, code read =
and RFO requests including demands and prefetches to the core caches (L1 or=
 L2) that were supplied by a cache on a remote socket where a snoop was sen=
t and data was returned (Modified or Not Modified). Available PDIST counter=
s: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -996,7 +967,6 @@
         "EventName": "OCR.READS_TO_CORE.REMOTE_CACHE.SNOOP_HITM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x1030004477",
-        "PublicDescription": "Counts all (cacheable) data read, code read =
and RFO requests including demands and prefetches to the core caches (L1 or=
 L2) that were supplied by a cache on a remote socket where a snoop hit a m=
odified line in another core's caches which forwarded the data. Available P=
DIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -1007,7 +977,6 @@
         "EventName": "OCR.READS_TO_CORE.REMOTE_CACHE.SNOOP_HIT_WITH_FWD",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x830004477",
-        "PublicDescription": "Counts all (cacheable) data read, code read =
and RFO requests including demands and prefetches to the core caches (L1 or=
 L2) that were supplied by a cache on a remote socket where a snoop hit in =
another core's caches which forwarded the unmodified data to the requesting=
 core. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -1018,7 +987,6 @@
         "EventName": "OCR.READS_TO_CORE.REMOTE_CXL_MEM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x703004477",
-        "PublicDescription": "Counts all (cacheable) data read, code read =
and RFO requests including demands and prefetches to the core caches (L1 or=
 L2) that were supplied by CXL MEM (Type 2 or Type 3) attached to another s=
ocket. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -1029,7 +997,6 @@
         "EventName": "OCR.READS_TO_CORE.SNC_CACHE.HITM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x1008004477",
-        "PublicDescription": "Counts all (cacheable) data read, code read =
and RFO requests including demands and prefetches to the core caches (L1 or=
 L2) that hit a modified line in a distant L3 Cache or were snooped from a =
distant core's L1/L2 caches on this socket when the system is in SNC (sub-N=
UMA cluster) mode. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -1040,7 +1007,6 @@
         "EventName": "OCR.READS_TO_CORE.SNC_CACHE.HIT_WITH_FWD",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x808004477",
-        "PublicDescription": "Counts all (cacheable) data read, code read =
and RFO requests including demands and prefetches to the core caches (L1 or=
 L2) that either hit a non-modified line in a distant L3 Cache or were snoo=
ped from a distant core's L1/L2 caches on this socket when the system is in=
 SNC (sub-NUMA cluster) mode. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -1051,7 +1017,6 @@
         "EventName": "OCR.RFO_TO_CORE.L3_HIT_M",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x1F80040022",
-        "PublicDescription": "Counts demand reads for ownership (RFO), har=
dware prefetch RFOs (which bring data to L2), and software prefetches for e=
xclusive ownership (PREFETCHW) that hit to a (M)odified cacheline in the L3=
 or snoop filter. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
diff --git a/tools/perf/pmu-events/arch/x86/graniterapids/counter.json b/to=
ols/perf/pmu-events/arch/x86/graniterapids/counter.json
index d97211a0227e..18f440dfb870 100644
--- a/tools/perf/pmu-events/arch/x86/graniterapids/counter.json
+++ b/tools/perf/pmu-events/arch/x86/graniterapids/counter.json
@@ -22,17 +22,17 @@
     {
         "Unit": "CXLCM",
         "CountersNumFixed": "0",
-        "CountersNumGeneric": 8
+        "CountersNumGeneric": "8"
     },
     {
         "Unit": "CXLDP",
         "CountersNumFixed": "0",
-        "CountersNumGeneric": 4
+        "CountersNumGeneric": "4"
     },
     {
         "Unit": "B2HOT",
         "CountersNumFixed": "0",
-        "CountersNumGeneric": 4
+        "CountersNumGeneric": "4"
     },
     {
         "Unit": "IIO",
@@ -52,12 +52,12 @@
     {
         "Unit": "B2UPI",
         "CountersNumFixed": "0",
-        "CountersNumGeneric": 4
+        "CountersNumGeneric": "4"
     },
     {
         "Unit": "B2CXL",
         "CountersNumFixed": "0",
-        "CountersNumGeneric": 4
+        "CountersNumGeneric": "4"
     },
     {
         "Unit": "UBOX",
@@ -75,7 +75,7 @@
         "CountersNumGeneric": "4"
     },
     {
-        "Unit": "MDF",
+        "Unit": "MDF_SBO",
         "CountersNumFixed": "0",
         "CountersNumGeneric": "4"
     }
diff --git a/tools/perf/pmu-events/arch/x86/graniterapids/gnr-metrics.json =
b/tools/perf/pmu-events/arch/x86/graniterapids/gnr-metrics.json
index 95e05812eb3b..e9960acac958 100644
--- a/tools/perf/pmu-events/arch/x86/graniterapids/gnr-metrics.json
+++ b/tools/perf/pmu-events/arch/x86/graniterapids/gnr-metrics.json
@@ -41,13 +41,13 @@
     },
     {
         "BriefDescription": "The average number of cores that are in cstat=
e C0 as observed by the power control unit (PCU)",
-        "MetricExpr": "UNC_P_POWER_STATE_OCCUPANCY_CORES_C0 / pcu_0@UNC_P_=
CLOCKTICKS@ * #num_packages",
+        "MetricExpr": "UNC_P_POWER_STATE_OCCUPANCY_CORES_C0 / pcu_0@UNC_P_=
CLOCKTICKS@ * aggr_nr(pcu_0@UNC_P_CLOCKTICKS@)",
         "MetricGroup": "cpu_cstate",
         "MetricName": "cpu_cstate_c0"
     },
     {
         "BriefDescription": "The average number of cores are in cstate C6 =
as observed by the power control unit (PCU)",
-        "MetricExpr": "UNC_P_POWER_STATE_OCCUPANCY_CORES_C6 / pcu_0@UNC_P_=
CLOCKTICKS@ * #num_packages",
+        "MetricExpr": "UNC_P_POWER_STATE_OCCUPANCY_CORES_C6 / pcu_0@UNC_P_=
CLOCKTICKS@ * aggr_nr(pcu_0@UNC_P_CLOCKTICKS@)",
         "MetricGroup": "cpu_cstate",
         "MetricName": "cpu_cstate_c6"
     },
@@ -230,25 +230,25 @@
     },
     {
         "BriefDescription": "Average latency of a last level cache (LLC) d=
emand data read miss (read memory access) in nano seconds",
-        "MetricExpr": "1e9 * (UNC_CHA_TOR_OCCUPANCY.IA_MISS_DRD / UNC_CHA_=
TOR_INSERTS.IA_MISS_DRD) / (UNC_CHA_CLOCKTICKS / (source_count(UNC_CHA_TOR_=
OCCUPANCY.IA_MISS_DRD) * #num_packages)) * duration_time",
+        "MetricExpr": "1e9 * (UNC_CHA_TOR_OCCUPANCY.IA_MISS_DRD / UNC_CHA_=
TOR_INSERTS.IA_MISS_DRD) / (UNC_CHA_CLOCKTICKS / aggr_nr(UNC_CHA_TOR_OCCUPA=
NCY.IA_MISS_DRD)) * duration_time",
         "MetricName": "llc_demand_data_read_miss_latency",
         "ScaleUnit": "1ns"
     },
     {
         "BriefDescription": "Average latency of a last level cache (LLC) d=
emand data read miss (read memory access) addressed to local memory in nano=
 seconds",
-        "MetricExpr": "1e9 * (UNC_CHA_TOR_OCCUPANCY.IA_MISS_DRD_LOCAL / UN=
C_CHA_TOR_INSERTS.IA_MISS_DRD_LOCAL) / (UNC_CHA_CLOCKTICKS / (source_count(=
UNC_CHA_TOR_OCCUPANCY.IA_MISS_DRD_LOCAL) * #num_packages)) * duration_time"=
,
+        "MetricExpr": "1e9 * (UNC_CHA_TOR_OCCUPANCY.IA_MISS_DRD_LOCAL / UN=
C_CHA_TOR_INSERTS.IA_MISS_DRD_LOCAL) / (UNC_CHA_CLOCKTICKS / aggr_nr(UNC_CH=
A_TOR_OCCUPANCY.IA_MISS_DRD_LOCAL)) * duration_time",
         "MetricName": "llc_demand_data_read_miss_latency_for_local_request=
s",
         "ScaleUnit": "1ns"
     },
     {
         "BriefDescription": "Average latency of a last level cache (LLC) d=
emand data read miss (read memory access) addressed to remote memory in nan=
o seconds",
-        "MetricExpr": "1e9 * (UNC_CHA_TOR_OCCUPANCY.IA_MISS_DRD_REMOTE / U=
NC_CHA_TOR_INSERTS.IA_MISS_DRD_REMOTE) / (UNC_CHA_CLOCKTICKS / (source_coun=
t(UNC_CHA_TOR_OCCUPANCY.IA_MISS_DRD_REMOTE) * #num_packages)) * duration_ti=
me",
+        "MetricExpr": "1e9 * (UNC_CHA_TOR_OCCUPANCY.IA_MISS_DRD_REMOTE / U=
NC_CHA_TOR_INSERTS.IA_MISS_DRD_REMOTE) / (UNC_CHA_CLOCKTICKS / aggr_nr(UNC_=
CHA_TOR_OCCUPANCY.IA_MISS_DRD_REMOTE)) * duration_time",
         "MetricName": "llc_demand_data_read_miss_latency_for_remote_reques=
ts",
         "ScaleUnit": "1ns"
     },
     {
         "BriefDescription": "Average latency of a last level cache (LLC) d=
emand data read miss (read memory access) addressed to DRAM in nano seconds=
",
-        "MetricExpr": "1e9 * (UNC_CHA_TOR_OCCUPANCY.IA_MISS_DRD_DDR / UNC_=
CHA_TOR_INSERTS.IA_MISS_DRD_DDR) / (UNC_CHA_CLOCKTICKS / (source_count(UNC_=
CHA_TOR_OCCUPANCY.IA_MISS_DRD_DDR) * #num_packages)) * duration_time",
+        "MetricExpr": "1e9 * (UNC_CHA_TOR_OCCUPANCY.IA_MISS_DRD_DDR / UNC_=
CHA_TOR_INSERTS.IA_MISS_DRD_DDR) / (UNC_CHA_CLOCKTICKS / aggr_nr(UNC_CHA_TO=
R_OCCUPANCY.IA_MISS_DRD_DDR)) * duration_time",
         "MetricName": "llc_demand_data_read_miss_to_dram_latency",
         "ScaleUnit": "1ns"
     },
@@ -448,7 +448,7 @@
         "MetricGroup": "BvCB;Cor;tma_issueComp",
         "MetricName": "tma_bottleneck_compute_bound_est",
         "MetricThreshold": "tma_bottleneck_compute_bound_est > 20",
-        "PublicDescription": "Total pipeline cost when the execution is co=
mpute-bound - an estimation. Covers Core Bound when High ILP as well as whe=
n long-latency execution units are busy. Related metrics: "
+        "PublicDescription": "Total pipeline cost when the execution is co=
mpute-bound - an estimation. Covers Core Bound when High ILP as well as whe=
n long-latency execution units are busy."
     },
     {
         "BriefDescription": "Total pipeline cost of external Memory- or Ca=
che-Bandwidth related bottlenecks",
@@ -456,7 +456,7 @@
         "MetricGroup": "BvMB;Mem;MemoryBW;Offcore;tma_issueBW",
         "MetricName": "tma_bottleneck_data_cache_memory_bandwidth",
         "MetricThreshold": "tma_bottleneck_data_cache_memory_bandwidth > 2=
0",
-        "PublicDescription": "Total pipeline cost of external Memory- or C=
ache-Bandwidth related bottlenecks. Related metrics: tma_fb_full, tma_info_=
system_dram_bw_use, tma_mem_bandwidth, tma_sq_full, tma_uc_bound"
+        "PublicDescription": "Total pipeline cost of external Memory- or C=
ache-Bandwidth related bottlenecks. Related metrics: tma_fb_full, tma_info_=
system_dram_bw_use, tma_mem_bandwidth, tma_sq_full"
     },
     {
         "BriefDescription": "Total pipeline cost of external Memory- or Ca=
che-Latency related bottlenecks",
@@ -746,7 +746,7 @@
         "MetricGroup": "BvMB;MemoryBW;TopdownL4;tma_L4_group;tma_issueBW;t=
ma_issueSL;tma_issueSmSt;tma_l1_bound_group",
         "MetricName": "tma_fb_full",
         "MetricThreshold": "tma_fb_full > 0.3",
-        "PublicDescription": "This metric does a *rough estimation* of how=
 often L1D Fill Buffer unavailability limited additional L1D miss memory ac=
cess requests to proceed. The higher the metric value; the deeper the memor=
y hierarchy level the misses are satisfied from (metric values >1 are valid=
). Often it hints on approaching bandwidth limits (to L2 cache; L3 cache or=
 external memory). Related metrics: tma_bottleneck_data_cache_memory_bandwi=
dth, tma_info_system_dram_bw_use, tma_mem_bandwidth, tma_sq_full, tma_store=
_latency, tma_streaming_stores, tma_uc_bound",
+        "PublicDescription": "This metric does a *rough estimation* of how=
 often L1D Fill Buffer unavailability limited additional L1D miss memory ac=
cess requests to proceed. The higher the metric value; the deeper the memor=
y hierarchy level the misses are satisfied from (metric values >1 are valid=
). Often it hints on approaching bandwidth limits (to L2 cache; L3 cache or=
 external memory). Related metrics: tma_bottleneck_data_cache_memory_bandwi=
dth, tma_info_system_dram_bw_use, tma_mem_bandwidth, tma_sq_full, tma_store=
_latency, tma_streaming_stores",
         "ScaleUnit": "100%"
     },
     {
@@ -786,7 +786,7 @@
         "MetricGroup": "HPC;TopdownL3;tma_L3_group;tma_light_operations_gr=
oup",
         "MetricName": "tma_fp_arith",
         "MetricThreshold": "tma_fp_arith > 0.2 & tma_light_operations > 0.=
6",
-        "PublicDescription": "This metric represents overall arithmetic fl=
oating-point (FP) operations fraction the CPU has executed (retired). Note =
this metric's value may exceed its parent due to use of \"Uops\" CountDomai=
n and FMA double-counting.",
+        "PublicDescription": "This metric represents overall arithmetic fl=
oating-point (FP) operations fraction the CPU has executed (retired). Note =
this metric's value may exceed its parent due to use of \"Uops\" CountDomai=
n and FMA double-counting prior to NVL.",
         "ScaleUnit": "100%"
     },
     {
@@ -812,7 +812,7 @@
         "MetricGroup": "Compute;Flops;TopdownL4;tma_L4_group;tma_fp_arith_=
group;tma_issue2P",
         "MetricName": "tma_fp_scalar",
         "MetricThreshold": "tma_fp_scalar > 0.1 & (tma_fp_arith > 0.2 & tm=
a_light_operations > 0.6)",
-        "PublicDescription": "This metric approximates arithmetic floating=
-point (FP) scalar uops fraction the CPU has retired. May overcount due to =
FMA double counting. Related metrics: tma_fp_vector, tma_fp_vector_128b, tm=
a_fp_vector_256b, tma_fp_vector_512b, tma_int_vector_128b, tma_int_vector_2=
56b, tma_port_0, tma_port_1, tma_port_5, tma_port_6, tma_ports_utilized_2",
+        "PublicDescription": "This metric approximates arithmetic floating=
-point (FP) scalar uops fraction the CPU has retired. May overcount due to =
FMA double counting prior to NVL. Related metrics: tma_fp_vector, tma_fp_ve=
ctor_128b, tma_fp_vector_256b, tma_fp_vector_512b, tma_int_vector_128b, tma=
_int_vector_256b, tma_port_0, tma_port_1, tma_port_6, tma_ports_utilized_2"=
,
         "ScaleUnit": "100%"
     },
     {
@@ -821,7 +821,7 @@
         "MetricGroup": "Compute;Flops;TopdownL4;tma_L4_group;tma_fp_arith_=
group;tma_issue2P",
         "MetricName": "tma_fp_vector",
         "MetricThreshold": "tma_fp_vector > 0.1 & (tma_fp_arith > 0.2 & tm=
a_light_operations > 0.6)",
-        "PublicDescription": "This metric approximates arithmetic floating=
-point (FP) vector uops fraction the CPU has retired aggregated across all =
vector widths. May overcount due to FMA double counting. Related metrics: t=
ma_fp_scalar, tma_fp_vector_128b, tma_fp_vector_256b, tma_fp_vector_512b, t=
ma_int_vector_128b, tma_int_vector_256b, tma_port_0, tma_port_1, tma_port_5=
, tma_port_6, tma_ports_utilized_2",
+        "PublicDescription": "This metric approximates arithmetic floating=
-point (FP) vector uops fraction the CPU has retired aggregated across all =
vector widths. May overcount due to FMA double counting prior to NVL. Relat=
ed metrics: tma_fp_scalar, tma_fp_vector_128b, tma_fp_vector_256b, tma_fp_v=
ector_512b, tma_int_vector_128b, tma_int_vector_256b, tma_port_0, tma_port_=
1, tma_port_6, tma_ports_utilized_2",
         "ScaleUnit": "100%"
     },
     {
@@ -830,7 +830,7 @@
         "MetricGroup": "Compute;Flops;TopdownL5;tma_L5_group;tma_fp_vector=
_group;tma_issue2P",
         "MetricName": "tma_fp_vector_128b",
         "MetricThreshold": "tma_fp_vector_128b > 0.1 & (tma_fp_vector > 0.=
1 & (tma_fp_arith > 0.2 & tma_light_operations > 0.6))",
-        "PublicDescription": "This metric approximates arithmetic FP vecto=
r uops fraction the CPU has retired for 128-bit wide vectors. May overcount=
 due to FMA double counting prior to LNL. Related metrics: tma_fp_scalar, t=
ma_fp_vector, tma_fp_vector_256b, tma_fp_vector_512b, tma_int_vector_128b, =
tma_int_vector_256b, tma_port_0, tma_port_1, tma_port_5, tma_port_6, tma_po=
rts_utilized_2",
+        "PublicDescription": "This metric approximates arithmetic FP vecto=
r uops fraction the CPU has retired for 128-bit wide vectors. May overcount=
 due to FMA double counting prior to NVL. Related metrics: tma_fp_scalar, t=
ma_fp_vector, tma_fp_vector_256b, tma_fp_vector_512b, tma_int_vector_128b, =
tma_int_vector_256b, tma_port_0, tma_port_1, tma_port_6, tma_ports_utilized=
_2",
         "ScaleUnit": "100%"
     },
     {
@@ -839,7 +839,7 @@
         "MetricGroup": "Compute;Flops;TopdownL5;tma_L5_group;tma_fp_vector=
_group;tma_issue2P",
         "MetricName": "tma_fp_vector_256b",
         "MetricThreshold": "tma_fp_vector_256b > 0.1 & (tma_fp_vector > 0.=
1 & (tma_fp_arith > 0.2 & tma_light_operations > 0.6))",
-        "PublicDescription": "This metric approximates arithmetic FP vecto=
r uops fraction the CPU has retired for 256-bit wide vectors. May overcount=
 due to FMA double counting prior to LNL. Related metrics: tma_fp_scalar, t=
ma_fp_vector, tma_fp_vector_128b, tma_fp_vector_512b, tma_int_vector_128b, =
tma_int_vector_256b, tma_port_0, tma_port_1, tma_port_5, tma_port_6, tma_po=
rts_utilized_2",
+        "PublicDescription": "This metric approximates arithmetic FP vecto=
r uops fraction the CPU has retired for 256-bit wide vectors. May overcount=
 due to FMA double counting prior to NVL. Related metrics: tma_fp_scalar, t=
ma_fp_vector, tma_fp_vector_128b, tma_fp_vector_512b, tma_int_vector_128b, =
tma_int_vector_256b, tma_port_0, tma_port_1, tma_port_6, tma_ports_utilized=
_2",
         "ScaleUnit": "100%"
     },
     {
@@ -848,7 +848,7 @@
         "MetricGroup": "Compute;Flops;TopdownL5;tma_L5_group;tma_fp_vector=
_group;tma_issue2P",
         "MetricName": "tma_fp_vector_512b",
         "MetricThreshold": "tma_fp_vector_512b > 0.1 & (tma_fp_vector > 0.=
1 & (tma_fp_arith > 0.2 & tma_light_operations > 0.6))",
-        "PublicDescription": "This metric approximates arithmetic FP vecto=
r uops fraction the CPU has retired for 512-bit wide vectors. May overcount=
 due to FMA double counting. Related metrics: tma_fp_scalar, tma_fp_vector,=
 tma_fp_vector_128b, tma_fp_vector_256b, tma_int_vector_128b, tma_int_vecto=
r_256b, tma_port_0, tma_port_1, tma_port_5, tma_port_6, tma_ports_utilized_=
2",
+        "PublicDescription": "This metric approximates arithmetic FP vecto=
r uops fraction the CPU has retired for 512-bit wide vectors. May overcount=
 due to FMA double counting prior to NVL. Related metrics: tma_fp_scalar, t=
ma_fp_vector, tma_fp_vector_128b, tma_fp_vector_256b, tma_int_vector_128b, =
tma_int_vector_256b, tma_port_0, tma_port_1, tma_port_6, tma_ports_utilized=
_2",
         "ScaleUnit": "100%"
     },
     {
@@ -979,12 +979,11 @@
         "PublicDescription": "Total pipeline cost of DSB (uop cache) misse=
s - subset of the Instruction_Fetch_BW Bottleneck. Related metrics: tma_dsb=
_switches, tma_fetch_bandwidth, tma_info_botlnk_l2_dsb_bandwidth, tma_info_=
frontend_dsb_coverage, tma_info_inst_mix_iptb, tma_lcp"
     },
     {
-        "BriefDescription": "Total pipeline cost of Instruction Cache miss=
es - subset of the Big_Code Bottleneck",
+        "BriefDescription": "Total pipeline cost of Instruction Cache miss=
es - subset of the Big_Code Bottleneck.",
         "MetricExpr": "100 * (tma_fetch_latency * tma_icache_misses / (tma=
_branch_resteers + tma_dsb_switches + tma_icache_misses + tma_itlb_misses +=
 tma_lcp + tma_ms_switches))",
         "MetricGroup": "Fed;FetchLat;IcMiss;tma_issueFL",
         "MetricName": "tma_info_botlnk_l2_ic_misses",
-        "MetricThreshold": "tma_info_botlnk_l2_ic_misses > 5",
-        "PublicDescription": "Total pipeline cost of Instruction Cache mis=
ses - subset of the Big_Code Bottleneck. Related metrics: "
+        "MetricThreshold": "tma_info_botlnk_l2_ic_misses > 5"
     },
     {
         "BriefDescription": "Fraction of branches that are CALL or RET",
@@ -1469,14 +1468,14 @@
         "MetricExpr": "64 * OCR.READS_TO_CORE.DRAM / 1e9 / tma_info_system=
_time",
         "MetricGroup": "HPC;Mem;MemoryBW;Offcore;Server",
         "MetricName": "tma_info_memory_soc_r2c_dram_bw",
-        "PublicDescription": "Average DRAM BW for Reads-to-Core (R2C) cove=
ring for memory attached to local- and remote-socket. See R2C_Offcore_BW."
+        "PublicDescription": "Average DRAM BW for Reads-to-Core (R2C) cove=
ring for memory attached to local- and remote-socket. See R2C_Offmodule_BW.=
"
     },
     {
         "BriefDescription": "Average L3-cache miss BW for Reads-to-Core (R=
2C)",
         "MetricExpr": "64 * OCR.READS_TO_CORE.L3_MISS / 1e9 / tma_info_sys=
tem_time",
         "MetricGroup": "HPC;Mem;MemoryBW;Offcore;Server",
         "MetricName": "tma_info_memory_soc_r2c_l3m_bw",
-        "PublicDescription": "Average L3-cache miss BW for Reads-to-Core (=
R2C). This covering going to DRAM or other memory off-chip memory tears. Se=
e R2C_Offcore_BW."
+        "PublicDescription": "Average L3-cache miss BW for Reads-to-Core (=
R2C). This covering going to DRAM or other memory off-chip memory tears. Se=
e R2C_Offmodule_BW."
     },
     {
         "BriefDescription": "Average Off-core access BW for Reads-to-Core =
(R2C)",
@@ -1605,7 +1604,7 @@
         "MetricExpr": "64 * (UNC_M_CAS_COUNT_SCH0.RD + UNC_M_CAS_COUNT_SCH=
1.RD + UNC_M_CAS_COUNT_SCH0.WR + UNC_M_CAS_COUNT_SCH1.WR) / 1e9 / tma_info_=
system_time",
         "MetricGroup": "HPC;MemOffcore;MemoryBW;SoC;tma_issueBW",
         "MetricName": "tma_info_system_dram_bw_use",
-        "PublicDescription": "Average external Memory Bandwidth Use for re=
ads and writes [GB / sec]. Related metrics: tma_bottleneck_data_cache_memor=
y_bandwidth, tma_fb_full, tma_mem_bandwidth, tma_sq_full, tma_uc_bound"
+        "PublicDescription": "Average external Memory Bandwidth Use for re=
ads and writes [GB / sec]. Related metrics: tma_bottleneck_data_cache_memor=
y_bandwidth, tma_fb_full, tma_mem_bandwidth, tma_sq_full"
     },
     {
         "BriefDescription": "Giga Floating Point Operations Per Second",
@@ -1700,6 +1699,12 @@
         "MetricGroup": "Power",
         "MetricName": "tma_info_system_turbo_utilization"
     },
+    {
+        "BriefDescription": "Measured Average Uncore Frequency for the SoC=
 [GHz] - CBB frequency",
+        "MetricExpr": "tma_info_system_socket_clks / 1e9 / tma_info_system=
_time",
+        "MetricGroup": "SoC",
+        "MetricName": "tma_info_system_uncore_frequency"
+    },
     {
         "BriefDescription": "Cross-socket Ultra Path Interconnect (UPI) da=
ta transmit bandwidth for data only [MB / sec]",
         "MetricExpr": "UNC_UPI_TxL_FLITS.ALL_DATA * 64 / 9 / 1e6",
@@ -1780,7 +1785,7 @@
         "MetricGroup": "Compute;IntVector;Pipeline;TopdownL4;tma_L4_group;=
tma_int_operations_group;tma_issue2P",
         "MetricName": "tma_int_vector_128b",
         "MetricThreshold": "tma_int_vector_128b > 0.1 & (tma_int_operation=
s > 0.1 & tma_light_operations > 0.6)",
-        "PublicDescription": "This metric represents 128-bit vector Intege=
r ADD/SUB/SAD or VNNI (Vector Neural Network Instructions) uops fraction th=
e CPU has retired. Related metrics: tma_fp_scalar, tma_fp_vector, tma_fp_ve=
ctor_128b, tma_fp_vector_256b, tma_fp_vector_512b, tma_int_vector_256b, tma=
_port_0, tma_port_1, tma_port_5, tma_port_6, tma_ports_utilized_2",
+        "PublicDescription": "This metric represents 128-bit vector Intege=
r ADD/SUB/SAD or VNNI (Vector Neural Network Instructions) uops fraction th=
e CPU has retired. Related metrics: tma_fp_scalar, tma_fp_vector, tma_fp_ve=
ctor_128b, tma_fp_vector_256b, tma_fp_vector_512b, tma_int_vector_256b, tma=
_port_0, tma_port_1, tma_port_6, tma_ports_utilized_2",
         "ScaleUnit": "100%"
     },
     {
@@ -1789,7 +1794,7 @@
         "MetricGroup": "Compute;IntVector;Pipeline;TopdownL4;tma_L4_group;=
tma_int_operations_group;tma_issue2P",
         "MetricName": "tma_int_vector_256b",
         "MetricThreshold": "tma_int_vector_256b > 0.1 & (tma_int_operation=
s > 0.1 & tma_light_operations > 0.6)",
-        "PublicDescription": "This metric represents 256-bit vector Intege=
r ADD/SUB/SAD/MUL or VNNI (Vector Neural Network Instructions) uops fractio=
n the CPU has retired. Related metrics: tma_fp_scalar, tma_fp_vector, tma_f=
p_vector_128b, tma_fp_vector_256b, tma_fp_vector_512b, tma_int_vector_128b,=
 tma_port_0, tma_port_1, tma_port_5, tma_port_6, tma_ports_utilized_2",
+        "PublicDescription": "This metric represents 256-bit vector Intege=
r ADD/SUB/SAD/MUL or VNNI (Vector Neural Network Instructions) uops fractio=
n the CPU has retired. Related metrics: tma_fp_scalar, tma_fp_vector, tma_f=
p_vector_128b, tma_fp_vector_256b, tma_fp_vector_512b, tma_int_vector_128b,=
 tma_port_0, tma_port_1, tma_port_6, tma_ports_utilized_2",
         "ScaleUnit": "100%"
     },
     {
@@ -1936,7 +1941,7 @@
     {
         "BriefDescription": "This metric estimates fraction of cycles whil=
e the memory subsystem was handling loads from local memory",
         "MetricExpr": "MEM_LOAD_L3_MISS_RETIRED.LOCAL_DRAM * MEM_LOAD_L3_M=
ISS_RETIRED.LOCAL_DRAM:R * (1 + MEM_LOAD_RETIRED.FB_HIT / MEM_LOAD_RETIRED.=
L1_MISS / 2) / tma_info_thread_clks",
-        "MetricGroup": "Server;TopdownL5;tma_L5_group;tma_mem_latency_grou=
p",
+        "MetricGroup": "TopdownL5;tma_L5_group;tma_mem_latency_group",
         "MetricName": "tma_local_mem",
         "MetricThreshold": "tma_local_mem > 0.1 & (tma_mem_latency > 0.1 &=
 (tma_l3_miss_bound > 0.1 & (tma_memory_bound > 0.2 & tma_backend_bound > 0=
.2)))",
         "PublicDescription": "This metric estimates fraction of cycles whi=
le the memory subsystem was handling loads from local memory. Caching will =
improve the latency and increase performance. Sample with: MEM_LOAD_L3_MISS=
_RETIRED.LOCAL_DRAM",
@@ -1977,7 +1982,7 @@
         "MetricGroup": "BvMB;MemoryBW;Offcore;TopdownL4;tma_L4_group;tma_i=
ssueBW;tma_l3_miss_bound_group",
         "MetricName": "tma_mem_bandwidth",
         "MetricThreshold": "tma_mem_bandwidth > 0.2 & (tma_l3_miss_bound >=
 0.1 & (tma_memory_bound > 0.2 & tma_backend_bound > 0.2))",
-        "PublicDescription": "This metric estimates fraction of cycles whe=
re the core's performance was likely hurt due to approaching bandwidth limi=
ts of external memory - DRAM ([SPR-HBM] and/or HBM).  The underlying heuris=
tic assumes that a similar off-core traffic is generated by all IA cores. T=
his metric does not aggregate non-data-read requests by this logical proces=
sor; requests from other IA Logical Processors/Physical Cores/sockets; or o=
ther non-IA devices like GPU; hence the maximum external memory bandwidth l=
imits may or may not be approached when this metric is flagged (see Uncore =
counters for that). Related metrics: tma_bottleneck_data_cache_memory_bandw=
idth, tma_fb_full, tma_info_system_dram_bw_use, tma_sq_full, tma_uc_bound",
+        "PublicDescription": "This metric estimates fraction of cycles whe=
re the core's performance was likely hurt due to approaching bandwidth limi=
ts of external memory - DRAM ([SPR-HBM] and/or HBM).  The underlying heuris=
tic assumes that a similar off-core traffic is generated by all IA cores. T=
his metric does not aggregate non-data-read requests by this logical proces=
sor; requests from other IA Logical Processors/Physical Cores/sockets; or o=
ther non-IA devices like GPU; hence the maximum external memory bandwidth l=
imits may or may not be approached when this metric is flagged (see Uncore =
counters for that). Related metrics: tma_bottleneck_data_cache_memory_bandw=
idth, tma_fb_full, tma_info_system_dram_bw_use, tma_sq_full",
         "ScaleUnit": "100%"
     },
     {
@@ -2128,7 +2133,7 @@
         "MetricGroup": "Compute;TopdownL6;tma_L6_group;tma_alu_op_utilizat=
ion_group;tma_issue2P",
         "MetricName": "tma_port_0",
         "MetricThreshold": "tma_port_0 > 0.6",
-        "PublicDescription": "This metric represents Core fraction of cycl=
es CPU dispatched uops on execution port 0 ([SNB+] ALU; [HSW+] ALU and 2nd =
branch). Sample with: UOPS_DISPATCHED.PORT_0. Related metrics: tma_fp_scala=
r, tma_fp_vector, tma_fp_vector_128b, tma_fp_vector_256b, tma_fp_vector_512=
b, tma_int_vector_128b, tma_int_vector_256b, tma_port_1, tma_port_5, tma_po=
rt_6, tma_ports_utilized_2",
+        "PublicDescription": "This metric represents Core fraction of cycl=
es CPU dispatched uops on execution port 0 ([SNB+] ALU; [HSW+] ALU and 2nd =
branch). Sample with: UOPS_DISPATCHED.PORT_0. Related metrics: tma_fp_scala=
r, tma_fp_vector, tma_fp_vector_128b, tma_fp_vector_256b, tma_fp_vector_512=
b, tma_int_vector_128b, tma_int_vector_256b, tma_port_1, tma_port_6, tma_po=
rts_utilized_2",
         "ScaleUnit": "100%"
     },
     {
@@ -2137,7 +2142,7 @@
         "MetricGroup": "TopdownL6;tma_L6_group;tma_alu_op_utilization_grou=
p;tma_issue2P",
         "MetricName": "tma_port_1",
         "MetricThreshold": "tma_port_1 > 0.6",
-        "PublicDescription": "This metric represents Core fraction of cycl=
es CPU dispatched uops on execution port 1 (ALU). Sample with: UOPS_DISPATC=
HED.PORT_1. Related metrics: tma_fp_scalar, tma_fp_vector, tma_fp_vector_12=
8b, tma_fp_vector_256b, tma_fp_vector_512b, tma_int_vector_128b, tma_int_ve=
ctor_256b, tma_port_0, tma_port_5, tma_port_6, tma_ports_utilized_2",
+        "PublicDescription": "This metric represents Core fraction of cycl=
es CPU dispatched uops on execution port 1 (ALU). Sample with: UOPS_DISPATC=
HED.PORT_1. Related metrics: tma_fp_scalar, tma_fp_vector, tma_fp_vector_12=
8b, tma_fp_vector_256b, tma_fp_vector_512b, tma_int_vector_128b, tma_int_ve=
ctor_256b, tma_port_0, tma_port_6, tma_ports_utilized_2",
         "ScaleUnit": "100%"
     },
     {
@@ -2146,7 +2151,7 @@
         "MetricGroup": "TopdownL6;tma_L6_group;tma_alu_op_utilization_grou=
p;tma_issue2P",
         "MetricName": "tma_port_6",
         "MetricThreshold": "tma_port_6 > 0.6",
-        "PublicDescription": "This metric represents Core fraction of cycl=
es CPU dispatched uops on execution port 6 ([HSW+] Primary Branch and simpl=
e ALU). Sample with: UOPS_DISPATCHED.PORT_1. Related metrics: tma_fp_scalar=
, tma_fp_vector, tma_fp_vector_128b, tma_fp_vector_256b, tma_fp_vector_512b=
, tma_int_vector_128b, tma_int_vector_256b, tma_port_0, tma_port_1, tma_por=
t_5, tma_ports_utilized_2",
+        "PublicDescription": "This metric represents Core fraction of cycl=
es CPU dispatched uops on execution port 6 ([HSW+] Primary Branch and simpl=
e ALU). Sample with: UOPS_DISPATCHED.PORT_1. Related metrics: tma_fp_scalar=
, tma_fp_vector, tma_fp_vector_128b, tma_fp_vector_256b, tma_fp_vector_512b=
, tma_int_vector_128b, tma_int_vector_256b, tma_port_0, tma_port_1, tma_por=
ts_utilized_2",
         "ScaleUnit": "100%"
     },
     {
@@ -2185,7 +2190,7 @@
         "MetricGroup": "PortsUtil;TopdownL4;tma_L4_group;tma_issue2P;tma_p=
orts_utilization_group",
         "MetricName": "tma_ports_utilized_2",
         "MetricThreshold": "tma_ports_utilized_2 > 0.15 & (tma_ports_utili=
zation > 0.15 & (tma_core_bound > 0.1 & tma_backend_bound > 0.2))",
-        "PublicDescription": "This metric represents fraction of cycles CP=
U executed total of 2 uops per cycle on all execution ports (Logical Proces=
sor cycles since ICL, Physical Core cycles otherwise).  Loop Vectorization =
-most compilers feature auto-Vectorization options today- reduces pressure =
on the execution ports as multiple elements are calculated with same uop. S=
ample with: EXE_ACTIVITY.2_PORTS_UTIL. Related metrics: tma_fp_scalar, tma_=
fp_vector, tma_fp_vector_128b, tma_fp_vector_256b, tma_fp_vector_512b, tma_=
int_vector_128b, tma_int_vector_256b, tma_port_0, tma_port_1, tma_port_5, t=
ma_port_6",
+        "PublicDescription": "This metric represents fraction of cycles CP=
U executed total of 2 uops per cycle on all execution ports (Logical Proces=
sor cycles since ICL, Physical Core cycles otherwise).  Loop Vectorization =
-most compilers feature auto-Vectorization options today- reduces pressure =
on the execution ports as multiple elements are calculated with same uop. S=
ample with: EXE_ACTIVITY.2_PORTS_UTIL. Related metrics: tma_fp_scalar, tma_=
fp_vector, tma_fp_vector_128b, tma_fp_vector_256b, tma_fp_vector_512b, tma_=
int_vector_128b, tma_int_vector_256b, tma_port_0, tma_port_1, tma_port_6",
         "ScaleUnit": "100%"
     },
     {
@@ -2276,7 +2281,7 @@
         "MetricGroup": "TopdownL4;tma_L4_group;tma_issueSpSt;tma_store_bou=
nd_group",
         "MetricName": "tma_split_stores",
         "MetricThreshold": "tma_split_stores > 0.2 & (tma_store_bound > 0.=
2 & (tma_memory_bound > 0.2 & tma_backend_bound > 0.2))",
-        "PublicDescription": "This metric represents rate of split store a=
ccesses.  Consider aligning your data to the 64-byte cache line granularity=
. Sample with: MEM_INST_RETIRED.SPLIT_STORES_PS. Related metrics: tma_port_=
4",
+        "PublicDescription": "This metric represents rate of split store a=
ccesses.  Consider aligning your data to the 64-byte cache line granularity=
. Sample with: MEM_INST_RETIRED.SPLIT_STORES_PS",
         "ScaleUnit": "100%"
     },
     {
@@ -2285,7 +2290,7 @@
         "MetricGroup": "BvMB;MemoryBW;Offcore;TopdownL4;tma_L4_group;tma_i=
ssueBW;tma_l3_bound_group",
         "MetricName": "tma_sq_full",
         "MetricThreshold": "tma_sq_full > 0.3 & (tma_l3_bound > 0.05 & (tm=
a_memory_bound > 0.2 & tma_backend_bound > 0.2))",
-        "PublicDescription": "This metric measures fraction of cycles wher=
e the Super Queue (SQ) was full taking into account all request-types and b=
oth hardware SMT threads (Logical Processors). Related metrics: tma_bottlen=
eck_data_cache_memory_bandwidth, tma_fb_full, tma_info_system_dram_bw_use, =
tma_mem_bandwidth, tma_uc_bound",
+        "PublicDescription": "This metric measures fraction of cycles wher=
e the Super Queue (SQ) was full taking into account all request-types and b=
oth hardware SMT threads (Logical Processors). Related metrics: tma_bottlen=
eck_data_cache_memory_bandwidth, tma_fb_full, tma_info_system_dram_bw_use, =
tma_mem_bandwidth",
         "ScaleUnit": "100%"
     },
     {
@@ -2393,7 +2398,7 @@
     },
     {
         "BriefDescription": "Uncore operating frequency in GHz",
-        "MetricExpr": "UNC_CHA_CLOCKTICKS / (source_count(UNC_CHA_CLOCKTIC=
KS) * #num_packages) / 1e9 / duration_time",
+        "MetricExpr": "UNC_CHA_CLOCKTICKS / aggr_nr(UNC_CHA_CLOCKTICKS) / =
1e9 / duration_time",
         "MetricName": "uncore_frequency",
         "ScaleUnit": "1GHz"
     },
diff --git a/tools/perf/pmu-events/arch/x86/graniterapids/memory.json b/too=
ls/perf/pmu-events/arch/x86/graniterapids/memory.json
index 96f40390becf..b3e43be07eda 100644
--- a/tools/perf/pmu-events/arch/x86/graniterapids/memory.json
+++ b/tools/perf/pmu-events/arch/x86/graniterapids/memory.json
@@ -201,7 +201,6 @@
         "EventName": "OCR.DEMAND_CODE_RD.DRAM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x73C000004",
-        "PublicDescription": "Counts demand instruction fetches and L1 ins=
truction cache prefetches that were supplied by DRAM. Available PDIST count=
ers: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -212,7 +211,6 @@
         "EventName": "OCR.DEMAND_CODE_RD.L3_MISS",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x3FBFC00004",
-        "PublicDescription": "Counts demand instruction fetches and L1 ins=
truction cache prefetches that were not supplied by the local socket's L1, =
L2, or L3 caches. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -223,7 +221,6 @@
         "EventName": "OCR.DEMAND_CODE_RD.LOCAL_DRAM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x104000004",
-        "PublicDescription": "Counts demand instruction fetches and L1 ins=
truction cache prefetches that were supplied by DRAM attached to this socke=
t, unless in Sub NUMA Cluster(SNC) Mode.  In SNC Mode counts only those DRA=
M accesses that are controlled by the close SNC Cluster. Available PDIST co=
unters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -234,7 +231,6 @@
         "EventName": "OCR.DEMAND_DATA_RD.DRAM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x73C000001",
-        "PublicDescription": "Counts demand data reads that were supplied =
by DRAM. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -245,7 +241,6 @@
         "EventName": "OCR.DEMAND_DATA_RD.L3_MISS",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x3FBFC00001",
-        "PublicDescription": "Counts demand data reads that were not suppl=
ied by the local socket's L1, L2, or L3 caches. Available PDIST counters: 0=
",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -256,7 +251,6 @@
         "EventName": "OCR.DEMAND_DATA_RD.LOCAL_DRAM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x104000001",
-        "PublicDescription": "Counts demand data reads that were supplied =
by DRAM attached to this socket, unless in Sub NUMA Cluster(SNC) Mode.  In =
SNC Mode counts only those DRAM accesses that are controlled by the close S=
NC Cluster. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -267,7 +261,6 @@
         "EventName": "OCR.DEMAND_DATA_RD.REMOTE_DRAM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x730000001",
-        "PublicDescription": "Counts demand data reads that were supplied =
by DRAM attached to another socket. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -278,7 +271,6 @@
         "EventName": "OCR.DEMAND_RFO.DRAM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x73C000002",
-        "PublicDescription": "Counts demand reads for ownership (RFO) requ=
ests and software prefetches for exclusive ownership (PREFETCHW) that were =
supplied by DRAM. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -289,7 +281,6 @@
         "EventName": "OCR.DEMAND_RFO.L3_MISS",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x3F3FC00002",
-        "PublicDescription": "Counts demand reads for ownership (RFO) requ=
ests and software prefetches for exclusive ownership (PREFETCHW) that were =
not supplied by the local socket's L1, L2, or L3 caches. Available PDIST co=
unters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -300,7 +291,6 @@
         "EventName": "OCR.DEMAND_RFO.LOCAL_DRAM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x104000002",
-        "PublicDescription": "Counts demand reads for ownership (RFO) requ=
ests and software prefetches for exclusive ownership (PREFETCHW) that were =
supplied by DRAM attached to this socket, unless in Sub NUMA Cluster(SNC) M=
ode.  In SNC Mode counts only those DRAM accesses that are controlled by th=
e close SNC Cluster. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -311,7 +301,6 @@
         "EventName": "OCR.READS_TO_CORE.DRAM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x73C004477",
-        "PublicDescription": "Counts all (cacheable) data read, code read =
and RFO requests including demands and prefetches to the core caches (L1 or=
 L2) that were supplied by DRAM. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -322,7 +311,6 @@
         "EventName": "OCR.READS_TO_CORE.L3_MISS",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x3F3FC04477",
-        "PublicDescription": "Counts all (cacheable) data read, code read =
and RFO requests including demands and prefetches to the core caches (L1 or=
 L2) that were not supplied by the local socket's L1, L2, or L3 caches. Ava=
ilable PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -333,7 +321,6 @@
         "EventName": "OCR.READS_TO_CORE.L3_MISS_LOCAL",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x3F04C04477",
-        "PublicDescription": "Counts all (cacheable) data read, code read =
and RFO requests including demands and prefetches to the core caches (L1 or=
 L2) that were not supplied by the local socket's L1, L2, or L3 caches and =
the cacheline is homed locally. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -344,7 +331,6 @@
         "EventName": "OCR.READS_TO_CORE.L3_MISS_LOCAL_SOCKET",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x70CC04477",
-        "PublicDescription": "Counts all (cacheable) data read, code read =
and RFO requests including demands and prefetches to the core caches (L1 or=
 L2) that missed the L3 Cache and were supplied by the local socket (DRAM o=
r PMM), whether or not in Sub NUMA Cluster(SNC) Mode.  In SNC Mode counts P=
MM or DRAM accesses that are controlled by the close or distant SNC Cluster=
.  It does not count misses to the L3 which go to Local CXL Type 2 Memory o=
r Local Non DRAM. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -355,7 +341,6 @@
         "EventName": "OCR.READS_TO_CORE.LOCAL_DRAM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x104004477",
-        "PublicDescription": "Counts all (cacheable) data read, code read =
and RFO requests including demands and prefetches to the core caches (L1 or=
 L2) that were supplied by DRAM attached to this socket, unless in Sub NUMA=
 Cluster(SNC) Mode.  In SNC Mode counts only those DRAM accesses that are c=
ontrolled by the close SNC Cluster. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -366,7 +351,6 @@
         "EventName": "OCR.READS_TO_CORE.LOCAL_SOCKET_DRAM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x70C004477",
-        "PublicDescription": "Counts all (cacheable) data read, code read =
and RFO requests including demands and prefetches to the core caches (L1 or=
 L2) that were supplied by DRAM attached to this socket, whether or not in =
Sub NUMA Cluster(SNC) Mode.  In SNC Mode counts DRAM accesses that are cont=
rolled by the close or distant SNC Cluster. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -377,7 +361,6 @@
         "EventName": "OCR.READS_TO_CORE.REMOTE_DRAM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x730004477",
-        "PublicDescription": "Counts all (cacheable) data read, code read =
and RFO requests including demands and prefetches to the core caches (L1 or=
 L2) that were supplied by DRAM attached to another socket. Available PDIST=
 counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -388,7 +371,6 @@
         "EventName": "OCR.READS_TO_CORE.REMOTE_MEMORY",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x733004477",
-        "PublicDescription": "Counts all (cacheable) data read, code read =
and RFO requests including demands and prefetches to the core caches (L1 or=
 L2) that were supplied by DRAM or PMM attached to another socket. Availabl=
e PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -399,7 +381,6 @@
         "EventName": "OCR.WRITE_ESTIMATE.MEMORY",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0xFBFF80822",
-        "PublicDescription": "Counts Demand RFOs, ItoM's, PREFECTHW's, Har=
dware RFO Prefetches to the L1/L2 and Streaming stores that likely resulted=
 in a store to Memory (DRAM or PMM) Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
diff --git a/tools/perf/pmu-events/arch/x86/graniterapids/metricgroups.json=
 b/tools/perf/pmu-events/arch/x86/graniterapids/metricgroups.json
index b5f601991e9d..d22d8cdcbd1e 100644
--- a/tools/perf/pmu-events/arch/x86/graniterapids/metricgroups.json
+++ b/tools/perf/pmu-events/arch/x86/graniterapids/metricgroups.json
@@ -39,7 +39,6 @@
     "IntVector": "Grouping from Top-down Microarchitecture Analysis Metric=
s spreadsheet",
     "IoBW": "Grouping from Top-down Microarchitecture Analysis Metrics spr=
eadsheet",
     "L2Evicts": "Grouping from Top-down Microarchitecture Analysis Metrics=
 spreadsheet",
-    "LSD": "Grouping from Top-down Microarchitecture Analysis Metrics spre=
adsheet",
     "LockCont": "Grouping from Top-down Microarchitecture Analysis Metrics=
 spreadsheet",
     "MachineClears": "Grouping from Top-down Microarchitecture Analysis Me=
trics spreadsheet",
     "Machine_Clears": "Grouping from Top-down Microarchitecture Analysis M=
etrics spreadsheet",
@@ -125,7 +124,6 @@
     "tma_l3_bound_group": "Metrics contributing to tma_l3_bound category",
     "tma_l3_miss_bound_group": "Metrics contributing to tma_l3_miss_bound =
category",
     "tma_light_operations_group": "Metrics contributing to tma_light_opera=
tions category",
-    "tma_load_op_utilization_group": "Metrics contributing to tma_load_op_=
utilization category",
     "tma_load_stlb_miss_group": "Metrics contributing to tma_load_stlb_mis=
s category",
     "tma_machine_clears_group": "Metrics contributing to tma_machine_clear=
s category",
     "tma_mem_bandwidth_group": "Metrics contributing to tma_mem_bandwidth =
category",
@@ -140,6 +138,5 @@
     "tma_retiring_group": "Metrics contributing to tma_retiring category",
     "tma_serializing_operation_group": "Metrics contributing to tma_serial=
izing_operation category",
     "tma_store_bound_group": "Metrics contributing to tma_store_bound cate=
gory",
-    "tma_store_op_utilization_group": "Metrics contributing to tma_store_o=
p_utilization category",
     "tma_store_stlb_miss_group": "Metrics contributing to tma_store_stlb_m=
iss category"
 }
diff --git a/tools/perf/pmu-events/arch/x86/graniterapids/other.json b/tool=
s/perf/pmu-events/arch/x86/graniterapids/other.json
index 9173b9e3df9a..e054529bb25d 100644
--- a/tools/perf/pmu-events/arch/x86/graniterapids/other.json
+++ b/tools/perf/pmu-events/arch/x86/graniterapids/other.json
@@ -57,7 +57,6 @@
         "EventName": "OCR.STREAMING_WR.ANY_RESPONSE",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x10800",
-        "PublicDescription": "Counts streaming stores that have any type o=
f response. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
diff --git a/tools/perf/pmu-events/arch/x86/graniterapids/uncore-cache.json=
 b/tools/perf/pmu-events/arch/x86/graniterapids/uncore-cache.json
index 899f4534db74..31d9eb403bc7 100644
--- a/tools/perf/pmu-events/arch/x86/graniterapids/uncore-cache.json
+++ b/tools/perf/pmu-events/arch/x86/graniterapids/uncore-cache.json
@@ -5,7 +5,6 @@
         "EventCode": "0x01",
         "EventName": "UNC_CHACMS_CLOCKTICKS",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "PublicDescription": "UNC_CHACMS_CLOCKTICKS",
         "Unit": "CHACMS"
     },
@@ -15,7 +14,6 @@
         "EventCode": "0x35",
         "EventName": "UNC_CHACMS_DISTRESS_ASSERTED",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "Unit": "CHACMS"
     },
     {
@@ -25,7 +23,6 @@
         "EventName": "UNC_CHACMS_RING_SRC_THRTL",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "Unit": "CHACMS"
     },
     {
@@ -83,7 +80,6 @@
         "EventCode": "0x59",
         "EventName": "UNC_CHA_DISTRESS_ASSERTED.DPT_ANY",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x3",
         "Unit": "CHA"
     },
diff --git a/tools/perf/pmu-events/arch/x86/graniterapids/uncore-cxl.json b=
/tools/perf/pmu-events/arch/x86/graniterapids/uncore-cxl.json
index 43e094c233cc..15764d155d04 100644
--- a/tools/perf/pmu-events/arch/x86/graniterapids/uncore-cxl.json
+++ b/tools/perf/pmu-events/arch/x86/graniterapids/uncore-cxl.json
@@ -5,7 +5,6 @@
         "EventCode": "0x01",
         "EventName": "UNC_B2CXL_CLOCKTICKS",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "Unit": "B2CXL"
     },
     {
diff --git a/tools/perf/pmu-events/arch/x86/graniterapids/uncore-interconne=
ct.json b/tools/perf/pmu-events/arch/x86/graniterapids/uncore-interconnect.=
json
index 4dbf9b8481cd..12ec76e52707 100644
--- a/tools/perf/pmu-events/arch/x86/graniterapids/uncore-interconnect.json
+++ b/tools/perf/pmu-events/arch/x86/graniterapids/uncore-interconnect.json
@@ -913,7 +913,7 @@
         "EventCode": "0x01",
         "EventName": "UNC_MDF_CLOCKTICKS",
         "PerPkg": "1",
-        "Unit": "MDF"
+        "Unit": "MDF_SBO"
     },
     {
         "BriefDescription": "Number of packets bypassing the ingress queue=
",
@@ -923,7 +923,7 @@
         "Experimental": "1",
         "PerPkg": "1",
         "UMask": "0x1",
-        "Unit": "MDF"
+        "Unit": "MDF_SBO"
     },
     {
         "BriefDescription": "Number of packets bypassing the ingress queue=
",
@@ -933,7 +933,7 @@
         "Experimental": "1",
         "PerPkg": "1",
         "UMask": "0x10",
-        "Unit": "MDF"
+        "Unit": "MDF_SBO"
     },
     {
         "BriefDescription": "Number of packets bypassing the ingress queue=
",
@@ -943,7 +943,7 @@
         "Experimental": "1",
         "PerPkg": "1",
         "UMask": "0x2",
-        "Unit": "MDF"
+        "Unit": "MDF_SBO"
     },
     {
         "BriefDescription": "Number of packets bypassing the ingress queue=
",
@@ -953,7 +953,7 @@
         "Experimental": "1",
         "PerPkg": "1",
         "UMask": "0x4",
-        "Unit": "MDF"
+        "Unit": "MDF_SBO"
     },
     {
         "BriefDescription": "Number of packets bypassing the ingress queue=
",
@@ -963,7 +963,7 @@
         "Experimental": "1",
         "PerPkg": "1",
         "UMask": "0x20",
-        "Unit": "MDF"
+        "Unit": "MDF_SBO"
     },
     {
         "BriefDescription": "Number of packets bypassing the ingress queue=
",
@@ -973,7 +973,7 @@
         "Experimental": "1",
         "PerPkg": "1",
         "UMask": "0x8",
-        "Unit": "MDF"
+        "Unit": "MDF_SBO"
     },
     {
         "BriefDescription": "Number of allocations into the Ingress  used =
to queue up requests from the mesh (AD_BNC)",
@@ -983,7 +983,7 @@
         "Experimental": "1",
         "PerPkg": "1",
         "UMask": "0x1",
-        "Unit": "MDF"
+        "Unit": "MDF_SBO"
     },
     {
         "BriefDescription": "Number of allocations into the Ingress  used =
to queue up requests from the mesh (AD)",
@@ -993,7 +993,7 @@
         "Experimental": "1",
         "PerPkg": "1",
         "UMask": "0x10",
-        "Unit": "MDF"
+        "Unit": "MDF_SBO"
     },
     {
         "BriefDescription": "Number of allocations into the Ingress  used =
to queue up requests from the mesh (AK)",
@@ -1003,7 +1003,7 @@
         "Experimental": "1",
         "PerPkg": "1",
         "UMask": "0x2",
-        "Unit": "MDF"
+        "Unit": "MDF_SBO"
     },
     {
         "BriefDescription": "Number of allocations into the Ingress  used =
to queue up requests from the mesh (BL_BNC)",
@@ -1013,7 +1013,7 @@
         "Experimental": "1",
         "PerPkg": "1",
         "UMask": "0x4",
-        "Unit": "MDF"
+        "Unit": "MDF_SBO"
     },
     {
         "BriefDescription": "Number of allocations into the Ingress  used =
to queue up requests from the mesh (BL_CRD)",
@@ -1023,7 +1023,7 @@
         "Experimental": "1",
         "PerPkg": "1",
         "UMask": "0x20",
-        "Unit": "MDF"
+        "Unit": "MDF_SBO"
     },
     {
         "BriefDescription": "Number of allocations into the Ingress  used =
to queue up requests from the mesh (IV)",
@@ -1033,7 +1033,7 @@
         "Experimental": "1",
         "PerPkg": "1",
         "UMask": "0x8",
-        "Unit": "MDF"
+        "Unit": "MDF_SBO"
     },
     {
         "BriefDescription": "Occupancy counts for the Ingress buffer",
@@ -1043,7 +1043,7 @@
         "Experimental": "1",
         "PerPkg": "1",
         "UMask": "0x1",
-        "Unit": "MDF"
+        "Unit": "MDF_SBO"
     },
     {
         "BriefDescription": "Occupancy counts for the Ingress buffer",
@@ -1053,7 +1053,7 @@
         "Experimental": "1",
         "PerPkg": "1",
         "UMask": "0x10",
-        "Unit": "MDF"
+        "Unit": "MDF_SBO"
     },
     {
         "BriefDescription": "Occupancy counts for the Ingress buffer",
@@ -1063,7 +1063,7 @@
         "Experimental": "1",
         "PerPkg": "1",
         "UMask": "0x2",
-        "Unit": "MDF"
+        "Unit": "MDF_SBO"
     },
     {
         "BriefDescription": "Occupancy counts for the Ingress buffer",
@@ -1073,7 +1073,7 @@
         "Experimental": "1",
         "PerPkg": "1",
         "UMask": "0x4",
-        "Unit": "MDF"
+        "Unit": "MDF_SBO"
     },
     {
         "BriefDescription": "Occupancy counts for the Ingress buffer",
@@ -1083,7 +1083,7 @@
         "Experimental": "1",
         "PerPkg": "1",
         "UMask": "0x20",
-        "Unit": "MDF"
+        "Unit": "MDF_SBO"
     },
     {
         "BriefDescription": "Occupancy counts for the Ingress buffer",
@@ -1093,7 +1093,7 @@
         "Experimental": "1",
         "PerPkg": "1",
         "UMask": "0x8",
-        "Unit": "MDF"
+        "Unit": "MDF_SBO"
     },
     {
         "BriefDescription": "Egress bypasses for AD_BNC",
@@ -1103,7 +1103,7 @@
         "Experimental": "1",
         "PerPkg": "1",
         "UMask": "0x1",
-        "Unit": "MDF"
+        "Unit": "MDF_SBO"
     },
     {
         "BriefDescription": "Egress bypasses for AD_CRD",
@@ -1113,7 +1113,7 @@
         "Experimental": "1",
         "PerPkg": "1",
         "UMask": "0x10",
-        "Unit": "MDF"
+        "Unit": "MDF_SBO"
     },
     {
         "BriefDescription": "Egress bypasses for AK",
@@ -1123,7 +1123,7 @@
         "Experimental": "1",
         "PerPkg": "1",
         "UMask": "0x2",
-        "Unit": "MDF"
+        "Unit": "MDF_SBO"
     },
     {
         "BriefDescription": "Egress bypasses for BL_BNC",
@@ -1133,7 +1133,7 @@
         "Experimental": "1",
         "PerPkg": "1",
         "UMask": "0x4",
-        "Unit": "MDF"
+        "Unit": "MDF_SBO"
     },
     {
         "BriefDescription": "Egress bypasses for BL_CRD",
@@ -1143,7 +1143,7 @@
         "Experimental": "1",
         "PerPkg": "1",
         "UMask": "0x20",
-        "Unit": "MDF"
+        "Unit": "MDF_SBO"
     },
     {
         "BriefDescription": "Egress bypasses for IV",
@@ -1153,7 +1153,7 @@
         "Experimental": "1",
         "PerPkg": "1",
         "UMask": "0x8",
-        "Unit": "MDF"
+        "Unit": "MDF_SBO"
     },
     {
         "BriefDescription": "Number of egress inserts for AD_BNC",
@@ -1163,7 +1163,7 @@
         "Experimental": "1",
         "PerPkg": "1",
         "UMask": "0x1",
-        "Unit": "MDF"
+        "Unit": "MDF_SBO"
     },
     {
         "BriefDescription": "Number of egress inserts for AD_CRD",
@@ -1173,7 +1173,7 @@
         "Experimental": "1",
         "PerPkg": "1",
         "UMask": "0x10",
-        "Unit": "MDF"
+        "Unit": "MDF_SBO"
     },
     {
         "BriefDescription": "Number of egress inserts for AK",
@@ -1183,7 +1183,7 @@
         "Experimental": "1",
         "PerPkg": "1",
         "UMask": "0x2",
-        "Unit": "MDF"
+        "Unit": "MDF_SBO"
     },
     {
         "BriefDescription": "Number of egress inserts for BL_BNC",
@@ -1193,7 +1193,7 @@
         "Experimental": "1",
         "PerPkg": "1",
         "UMask": "0x4",
-        "Unit": "MDF"
+        "Unit": "MDF_SBO"
     },
     {
         "BriefDescription": "Number of egress inserts for BL_CRD",
@@ -1203,7 +1203,7 @@
         "Experimental": "1",
         "PerPkg": "1",
         "UMask": "0x20",
-        "Unit": "MDF"
+        "Unit": "MDF_SBO"
     },
     {
         "BriefDescription": "Number of egress inserts for IV",
@@ -1213,7 +1213,7 @@
         "Experimental": "1",
         "PerPkg": "1",
         "UMask": "0x8",
-        "Unit": "MDF"
+        "Unit": "MDF_SBO"
     },
     {
         "BriefDescription": "Egress occupancy for AD_BNC",
@@ -1223,7 +1223,7 @@
         "Experimental": "1",
         "PerPkg": "1",
         "UMask": "0x1",
-        "Unit": "MDF"
+        "Unit": "MDF_SBO"
     },
     {
         "BriefDescription": "Egress occupancy for AD_CRD",
@@ -1233,7 +1233,7 @@
         "Experimental": "1",
         "PerPkg": "1",
         "UMask": "0x10",
-        "Unit": "MDF"
+        "Unit": "MDF_SBO"
     },
     {
         "BriefDescription": "Egress occupancy for AK",
@@ -1243,7 +1243,7 @@
         "Experimental": "1",
         "PerPkg": "1",
         "UMask": "0x2",
-        "Unit": "MDF"
+        "Unit": "MDF_SBO"
     },
     {
         "BriefDescription": "Egress occupancy for BL_BNC",
@@ -1253,7 +1253,7 @@
         "Experimental": "1",
         "PerPkg": "1",
         "UMask": "0x4",
-        "Unit": "MDF"
+        "Unit": "MDF_SBO"
     },
     {
         "BriefDescription": "Egress occupancy for BL_CRD",
@@ -1263,7 +1263,7 @@
         "Experimental": "1",
         "PerPkg": "1",
         "UMask": "0x20",
-        "Unit": "MDF"
+        "Unit": "MDF_SBO"
     },
     {
         "BriefDescription": "Egress occupancy for IV",
@@ -1273,7 +1273,7 @@
         "Experimental": "1",
         "PerPkg": "1",
         "UMask": "0x8",
-        "Unit": "MDF"
+        "Unit": "MDF_SBO"
     },
     {
         "BriefDescription": "Number of UPI LL clock cycles while the event=
 is enabled",
diff --git a/tools/perf/pmu-events/arch/x86/graniterapids/uncore-io.json b/=
tools/perf/pmu-events/arch/x86/graniterapids/uncore-io.json
index 0e56bbed4d65..cba16a02bb13 100644
--- a/tools/perf/pmu-events/arch/x86/graniterapids/uncore-io.json
+++ b/tools/perf/pmu-events/arch/x86/graniterapids/uncore-io.json
@@ -5,7 +5,6 @@
         "EventCode": "0x01",
         "EventName": "UNC_IIO_CLOCKTICKS",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "Unit": "IIO"
     },
     {
@@ -875,7 +874,6 @@
         "EventName": "UNC_IIO_IOMMU0.1G_HITS",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x10",
         "Unit": "IIO"
     },
@@ -886,7 +884,6 @@
         "EventName": "UNC_IIO_IOMMU0.2M_HITS",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x8",
         "Unit": "IIO"
     },
@@ -897,7 +894,6 @@
         "EventName": "UNC_IIO_IOMMU0.4K_HITS",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x4",
         "Unit": "IIO"
     },
@@ -908,7 +904,6 @@
         "EventName": "UNC_IIO_IOMMU0.ALL_LOOKUPS",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x2",
         "Unit": "IIO"
     },
@@ -919,7 +914,6 @@
         "EventName": "UNC_IIO_IOMMU0.CTXT_CACHE_HITS",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x80",
         "Unit": "IIO"
     },
@@ -930,7 +924,6 @@
         "EventName": "UNC_IIO_IOMMU0.CTXT_CACHE_LOOKUPS",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x40",
         "Unit": "IIO"
     },
@@ -941,7 +934,6 @@
         "EventName": "UNC_IIO_IOMMU0.FIRST_LOOKUPS",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x1",
         "Unit": "IIO"
     },
@@ -952,7 +944,6 @@
         "EventName": "UNC_IIO_IOMMU0.MISSES",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x20",
         "Unit": "IIO"
     },
@@ -963,7 +954,6 @@
         "EventName": "UNC_IIO_IOMMU1.NUM_MEM_ACCESSES",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0xc0",
         "Unit": "IIO"
     },
@@ -974,7 +964,6 @@
         "EventName": "UNC_IIO_IOMMU1.NUM_MEM_ACCESSES_HIGH",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x80",
         "Unit": "IIO"
     },
@@ -985,7 +974,6 @@
         "EventName": "UNC_IIO_IOMMU1.NUM_MEM_ACCESSES_LOW",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x40",
         "Unit": "IIO"
     },
@@ -996,7 +984,6 @@
         "EventName": "UNC_IIO_IOMMU1.SLPWC_1G_HITS",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x4",
         "Unit": "IIO"
     },
@@ -1007,7 +994,6 @@
         "EventName": "UNC_IIO_IOMMU1.SLPWC_256T_HITS",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x10",
         "Unit": "IIO"
     },
@@ -1018,7 +1004,6 @@
         "EventName": "UNC_IIO_IOMMU1.SLPWC_2M_HITS",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x2",
         "Unit": "IIO"
     },
@@ -1029,7 +1014,6 @@
         "EventName": "UNC_IIO_IOMMU1.SLPWC_512G_HITS",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x8",
         "Unit": "IIO"
     },
@@ -1040,7 +1024,6 @@
         "EventName": "UNC_IIO_IOMMU1.SLPWC_CACHE_FILLS",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x20",
         "Unit": "IIO"
     },
@@ -1051,7 +1034,6 @@
         "EventName": "UNC_IIO_IOMMU1.SLPWC_CACHE_LOOKUPS",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x1",
         "Unit": "IIO"
     },
@@ -1062,7 +1044,6 @@
         "EventName": "UNC_IIO_IOMMU3.CYC_PWT_FULL",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x2",
         "Unit": "IIO"
     },
@@ -1073,7 +1054,6 @@
         "EventName": "UNC_IIO_IOMMU3.INT_CACHE_HITS",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x80",
         "Unit": "IIO"
     },
@@ -1084,7 +1064,6 @@
         "EventName": "UNC_IIO_IOMMU3.INT_CACHE_LOOKUPS",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x40",
         "Unit": "IIO"
     },
@@ -1095,7 +1074,6 @@
         "EventName": "UNC_IIO_IOMMU3.NUM_INVAL_CTXT_CACHE",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x8",
         "Unit": "IIO"
     },
@@ -1106,7 +1084,6 @@
         "EventName": "UNC_IIO_IOMMU3.NUM_INVAL_INT_CACHE",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x20",
         "Unit": "IIO"
     },
@@ -1117,7 +1094,6 @@
         "EventName": "UNC_IIO_IOMMU3.NUM_INVAL_IOTLB",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x4",
         "Unit": "IIO"
     },
@@ -1128,7 +1104,6 @@
         "EventName": "UNC_IIO_IOMMU3.NUM_INVAL_PASID_CACHE",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x10",
         "Unit": "IIO"
     },
@@ -1343,7 +1318,6 @@
         "EventName": "UNC_IIO_PWT_OCCUPANCY",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "Unit": "IIO"
     },
     {
--=20
2.56.1.915.g69d5ec7298-goog

