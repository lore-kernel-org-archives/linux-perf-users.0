Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199771;
	b=CxlP62oBuz0uxIpbx5Kr9V/8LC9KEDXXk7dO2SooOsC0pMXAMpfH5RSIKKjUaLIbwir+
	 nRvccJV9i9+lD6Ny1agnxl1Syun6hDRAiKfSAXc6zTWE+P/x7hXLlh6qCGV3ic8xprMAt
	 boLTCcj7ighaqs5TEc7BJ+5fZvfPl84n/yZ7fydV5J74jRx6JE+vOpo1uL2wEw3SsamTJ
	 eQOv4M+fEYPk47UgIp6AqtHc0OfjHU+P6hFZmxiOLNPNIPvMEt1LgF1/vQhYtTYXK3RHQ
	 1KEnYsJn1sIKIajCTewJhK58LsFH8poPVjgO0VhOMeVWsF4LPb3lvYhCmxTWwtzaXWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=jUDvagr2PAMBafD0x/vAbvQcdWpUn4PgTHIQmtSFPQ4=;
	b=AiBQx94o2gJ5XxsZSYx5Xeef9gW9UqkR1eOrQjgulnbvHBO2mPNcccvkMbCdtaFL3JsU
	 URIwaybjeikQ8/H2bE8z5pBSSvLC+1UIRPPn7Th1Josvnhs6ZAD188+ElvQwLmZnf0zKP
	 bqASXCzudx14N+tmeerW4YuF7ibm99w8ZMztVpwtk6LlKZ1/Q1A99MCP2xAGg3z5rCpGF
	 TJrdPQEfdRl95eP5kPkx81jW4YKhYMlZ8k1PivQ+9K71QZKVKBBSe+n2fhVTXT1wDCCyK
	 UgxCtI9vwNsbFKQF+HXqXdVw3zg9y4UcoNGh+Am8Jlhhd0nA5czZEtM0tAGmPM6T7Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OCakpyLz;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA66E606A6A8
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 08:22:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA66E606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OCakpyLz
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386177b0516so6500873eec.1
        for <linux-perf-users@vger.kernel.org>; Wed, 02 Dec 2026 00:22:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796199769; x=1796804569; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jUDvagr2PAMBafD0x/vAbvQcdWpUn4PgTHIQmtSFPQ4=;
        b=OCakpyLz4mxLTl7KkV49uofY58zH69fDNdJokLrohnFIMsTIlUgYoeVKunkLNbqnTq
         SMoa1kBIhhVIPzp7aZYhWTKTcoXW8bZ4DNdrgFozjbcMDbE2drgj/6XF9097bfeB27IJ
         LOSlFTDCvz3x1muy+9g8+nGmjBwpSVYOoiX5drepRjmXFwb4XZzDiob/N+H9sAE23mzb
         OWRmx/AFaZ15U2V0BxXK9JU2rEgTAHPGzPqm6fH4ViJvZlqwTn37i/VPoxJUtdlpviBl
         5M6HuU5V3m1TmBUizCS5qilQB7MhY9VDHhjtlQAgsuYlv60Uhx63JRMIrw1Im2unYha0
         fcog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199769; x=1796804569;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jUDvagr2PAMBafD0x/vAbvQcdWpUn4PgTHIQmtSFPQ4=;
        b=T9gt66Ov3XkbuqqLDlyoXd8LrazxNBg2n/feSfIvYA9cK7Wdwja3+XJvktR08zyrE+
         Y9qiqiU6d5WZxkBvFC521pO/c89Rl8gXkYTmkwzGbN9YQuXqIe2A+SZGHePBsnuDtDdK
         tQn7vldRaQZWlTufjfnJe1aEv88bwbbe3f+433P31tZ1PbTRTRmJ5YKkid1R5O4iU43K
         qbkm1yutMAHBHUwFsfA5HHNPi/F46bsInNidZswcotT/JICXsp2kqwnZfxUoTzQ1Or7L
         kE98j7GEeBcN9xZ3J92FAqxokctRBwocbs+BI99CeByQtMqM2DQT83jYo50l30k9qJgj
         l34A==
X-Forwarded-Encrypted: i=1; AL+hErGBS/Luy5q9jMdA9TJ3tSmoGRboSTPB/O5gHWA8AL/FBLeueErU2u7Xhvm4spvtV/OCGMWAPF8QuRtY7nxhs7CL@vger.kernel.org
X-Gm-Message-State: APuU4Z/M5HShW3dh0h0TSxjyJdsA0DTXasaLWCOo95KCSefqZ2CyDcdp
	OPBXMSQmomF5/qN4Fc3tF1T+0NHiMsLtFvALUmQnWyetKR6YH/Nwf1oVPIxgOf3z2f+FRohxJOt
	JdovgzzNB3w==
X-Received: from dybkz9.prod.google.com ([2002:a05:7301:1a09:b0:37a:8a0f:3aba])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:4d0c:b0:376:a6d7:8f6f
 with SMTP id 5a478bee46e88-3856ec3ec8bmr41628445eec.17.1796199768422; Wed, 02
 Dec 2026 00:22:48 -0800 (PST)
Date: Wed,  2 Dec 2026 00:21:26 -0800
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
Message-ID: <6f4a7bb26f40b4273f1ea4a21274fea4f1e80b8f.1796199085.git.irogers@google.com>
Subject: [PATCH 35/36] perf vendor events intel: Update snowridgex events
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

Re-generate snowridgex events with create_perf_json.py:

- Normalize uppercase 0X hex prefixes to lowercase 0x.
- Drop bogus Available PDIST counters text from non-precise events.
- Drop zero-valued PortMask/FCMask fields from uncore events.
- Fix counter count initialization in counter.json.

Fixes: 9146af441315 ("perf vendor events intel: Rename tremontx to snowridg=
ex")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 .../pmu-events/arch/x86/snowridgex/cache.json | 261 ++++++------------
 .../arch/x86/snowridgex/counter.json          |   2 +-
 .../arch/x86/snowridgex/memory.json           | 171 ++++--------
 .../pmu-events/arch/x86/snowridgex/other.json |  30 +-
 .../arch/x86/snowridgex/uncore-io.json        |   2 -
 5 files changed, 155 insertions(+), 311 deletions(-)

diff --git a/tools/perf/pmu-events/arch/x86/snowridgex/cache.json b/tools/p=
erf/pmu-events/arch/x86/snowridgex/cache.json
index 3410caf8a57a..c9cc89a8e03c 100644
--- a/tools/perf/pmu-events/arch/x86/snowridgex/cache.json
+++ b/tools/perf/pmu-events/arch/x86/snowridgex/cache.json
@@ -311,264 +311,240 @@
     {
         "BriefDescription": "Counts all code reads that were supplied by t=
he L3 cache.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.ALL_CODE_RD.L3_HIT",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x1F803C0044",
-        "PublicDescription": "Counts all code reads that were supplied by =
the L3 cache. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts all code reads that were supplied by t=
he L3 cache where a snoop was sent, the snoop hit, and modified data was fo=
rwarded.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.ALL_CODE_RD.L3_HIT.SNOOP_HITM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x10003C0044",
-        "PublicDescription": "Counts all code reads that were supplied by =
the L3 cache where a snoop was sent, the snoop hit, and modified data was f=
orwarded. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts all code reads that were supplied by t=
he L3 cache where a snoop was sent, the snoop hit, but no data was forwarde=
d.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.ALL_CODE_RD.L3_HIT.SNOOP_HIT_NO_FWD",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x4003C0044",
-        "PublicDescription": "Counts all code reads that were supplied by =
the L3 cache where a snoop was sent, the snoop hit, but no data was forward=
ed. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts all code reads that were supplied by t=
he L3 cache where a snoop was sent, the snoop hit, and non-modified data wa=
s forwarded.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.ALL_CODE_RD.L3_HIT.SNOOP_HIT_WITH_FWD",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x8003C0044",
-        "PublicDescription": "Counts all code reads that were supplied by =
the L3 cache where a snoop was sent, the snoop hit, and non-modified data w=
as forwarded. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts all code reads that were supplied by t=
he L3 cache where a snoop was sent but the snoop missed.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.ALL_CODE_RD.L3_HIT.SNOOP_MISS",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x2003C0044",
-        "PublicDescription": "Counts all code reads that were supplied by =
the L3 cache where a snoop was sent but the snoop missed. Available PDIST c=
ounters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts all code reads that were supplied by t=
he L3 cache where no snoop was needed to satisfy the request.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.ALL_CODE_RD.L3_HIT.SNOOP_NOT_NEEDED",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x1003C0044",
-        "PublicDescription": "Counts all code reads that were supplied by =
the L3 cache where no snoop was needed to satisfy the request. Available PD=
IST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts modified writebacks from L1 cache and =
L2 cache that have any type of response.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.COREWB_M.ANY_RESPONSE",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x3000000010000",
-        "PublicDescription": "Counts modified writebacks from L1 cache and=
 L2 cache that have any type of response. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts modified writebacks from L1 cache and =
L2 cache that were supplied by the L3 cache.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.COREWB_M.L3_HIT",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x3001F803C0000",
-        "PublicDescription": "Counts modified writebacks from L1 cache and=
 L2 cache that were supplied by the L3 cache. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts modified writebacks from L1 cache and =
L2 cache that have an outstanding request. Returns the number of cycles unt=
il the response is received (i.e. XQ to XQ latency).",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.COREWB_M.OUTSTANDING",
         "MSRIndex": "0x1a6",
         "MSRValue": "0x8003000000000000",
-        "PublicDescription": "Counts modified writebacks from L1 cache and=
 L2 cache that have an outstanding request. Returns the number of cycles un=
til the response is received (i.e. XQ to XQ latency). Available PDIST count=
ers: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts demand instruction fetches and L1 inst=
ruction cache prefetches that have any type of response.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.DEMAND_CODE_RD.ANY_RESPONSE",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x10004",
-        "PublicDescription": "Counts demand instruction fetches and L1 ins=
truction cache prefetches that have any type of response. Available PDIST c=
ounters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts demand instruction fetches and L1 inst=
ruction cache prefetches that were supplied by the L3 cache.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.DEMAND_CODE_RD.L3_HIT",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x1F803C0004",
-        "PublicDescription": "Counts demand instruction fetches and L1 ins=
truction cache prefetches that were supplied by the L3 cache. Available PDI=
ST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts demand instruction fetches and L1 inst=
ruction cache prefetches that were supplied by the L3 cache where a snoop w=
as sent, the snoop hit, and modified data was forwarded.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.DEMAND_CODE_RD.L3_HIT.SNOOP_HITM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x10003C0004",
-        "PublicDescription": "Counts demand instruction fetches and L1 ins=
truction cache prefetches that were supplied by the L3 cache where a snoop =
was sent, the snoop hit, and modified data was forwarded. Available PDIST c=
ounters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts demand instruction fetches and L1 inst=
ruction cache prefetches that were supplied by the L3 cache where a snoop w=
as sent, the snoop hit, but no data was forwarded.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.DEMAND_CODE_RD.L3_HIT.SNOOP_HIT_NO_FWD",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x4003C0004",
-        "PublicDescription": "Counts demand instruction fetches and L1 ins=
truction cache prefetches that were supplied by the L3 cache where a snoop =
was sent, the snoop hit, but no data was forwarded. Available PDIST counter=
s: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts demand instruction fetches and L1 inst=
ruction cache prefetches that were supplied by the L3 cache where a snoop w=
as sent, the snoop hit, and non-modified data was forwarded.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.DEMAND_CODE_RD.L3_HIT.SNOOP_HIT_WITH_FWD",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x8003C0004",
-        "PublicDescription": "Counts demand instruction fetches and L1 ins=
truction cache prefetches that were supplied by the L3 cache where a snoop =
was sent, the snoop hit, and non-modified data was forwarded. Available PDI=
ST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts demand instruction fetches and L1 inst=
ruction cache prefetches that were supplied by the L3 cache where a snoop w=
as sent but the snoop missed.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.DEMAND_CODE_RD.L3_HIT.SNOOP_MISS",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x2003C0004",
-        "PublicDescription": "Counts demand instruction fetches and L1 ins=
truction cache prefetches that were supplied by the L3 cache where a snoop =
was sent but the snoop missed. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts demand instruction fetches and L1 inst=
ruction cache prefetches that were supplied by the L3 cache where no snoop =
was needed to satisfy the request.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.DEMAND_CODE_RD.L3_HIT.SNOOP_NOT_NEEDED",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x1003C0004",
-        "PublicDescription": "Counts demand instruction fetches and L1 ins=
truction cache prefetches that were supplied by the L3 cache where no snoop=
 was needed to satisfy the request. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts cacheable demand data reads, L1 data c=
ache hardware prefetches and software prefetches (except PREFETCHW) that ha=
ve any type of response.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.DEMAND_DATA_AND_L1PF_RD.ANY_RESPONSE",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x10001",
-        "PublicDescription": "Counts cacheable demand data reads, L1 data =
cache hardware prefetches and software prefetches (except PREFETCHW) that h=
ave any type of response. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts cacheable demand data reads, L1 data c=
ache hardware prefetches and software prefetches (except PREFETCHW) that we=
re supplied by the L3 cache.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.DEMAND_DATA_AND_L1PF_RD.L3_HIT",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x1F803C0001",
-        "PublicDescription": "Counts cacheable demand data reads, L1 data =
cache hardware prefetches and software prefetches (except PREFETCHW) that w=
ere supplied by the L3 cache. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts cacheable demand data reads, L1 data c=
ache hardware prefetches and software prefetches (except PREFETCHW) that we=
re supplied by the L3 cache where a snoop was sent, the snoop hit, and modi=
fied data was forwarded.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.DEMAND_DATA_AND_L1PF_RD.L3_HIT.SNOOP_HITM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x10003C0001",
-        "PublicDescription": "Counts cacheable demand data reads, L1 data =
cache hardware prefetches and software prefetches (except PREFETCHW) that w=
ere supplied by the L3 cache where a snoop was sent, the snoop hit, and mod=
ified data was forwarded. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts cacheable demand data reads, L1 data c=
ache hardware prefetches and software prefetches (except PREFETCHW) that we=
re supplied by the L3 cache where a snoop was sent, the snoop hit, but no d=
ata was forwarded.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.DEMAND_DATA_AND_L1PF_RD.L3_HIT.SNOOP_HIT_NO_FWD"=
,
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x4003C0001",
-        "PublicDescription": "Counts cacheable demand data reads, L1 data =
cache hardware prefetches and software prefetches (except PREFETCHW) that w=
ere supplied by the L3 cache where a snoop was sent, the snoop hit, but no =
data was forwarded. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts cacheable demand data reads, L1 data c=
ache hardware prefetches and software prefetches (except PREFETCHW) that we=
re supplied by the L3 cache where a snoop was sent, the snoop hit, and non-=
modified data was forwarded.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.DEMAND_DATA_AND_L1PF_RD.L3_HIT.SNOOP_HIT_WITH_FW=
D",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x8003C0001",
-        "PublicDescription": "Counts cacheable demand data reads, L1 data =
cache hardware prefetches and software prefetches (except PREFETCHW) that w=
ere supplied by the L3 cache where a snoop was sent, the snoop hit, and non=
-modified data was forwarded. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts cacheable demand data reads, L1 data c=
ache hardware prefetches and software prefetches (except PREFETCHW) that we=
re supplied by the L3 cache where a snoop was sent but the snoop missed.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.DEMAND_DATA_AND_L1PF_RD.L3_HIT.SNOOP_MISS",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x2003C0001",
-        "PublicDescription": "Counts cacheable demand data reads, L1 data =
cache hardware prefetches and software prefetches (except PREFETCHW) that w=
ere supplied by the L3 cache where a snoop was sent but the snoop missed. A=
vailable PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts cacheable demand data reads, L1 data c=
ache hardware prefetches and software prefetches (except PREFETCHW) that we=
re supplied by the L3 cache where no snoop was needed to satisfy the reques=
t.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.DEMAND_DATA_AND_L1PF_RD.L3_HIT.SNOOP_NOT_NEEDED"=
,
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x1003C0001",
-        "PublicDescription": "Counts cacheable demand data reads, L1 data =
cache hardware prefetches and software prefetches (except PREFETCHW) that w=
ere supplied by the L3 cache where no snoop was needed to satisfy the reque=
st. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts cacheable demand data reads, L1 data c=
ache hardware prefetches and software prefetches (except PREFETCHW) that ha=
ve an outstanding request. Returns the number of cycles until the response =
is received (i.e. XQ to XQ latency).",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.DEMAND_DATA_AND_L1PF_RD.OUTSTANDING",
         "MSRIndex": "0x1a6",
         "MSRValue": "0x8000000000000001",
-        "PublicDescription": "Counts cacheable demand data reads, L1 data =
cache hardware prefetches and software prefetches (except PREFETCHW) that h=
ave an outstanding request. Returns the number of cycles until the response=
 is received (i.e. XQ to XQ latency). Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -576,11 +552,10 @@
         "BriefDescription": "This event is deprecated. Refer to new event =
OCR.DEMAND_DATA_AND_L1PF_RD.ANY_RESPONSE",
         "Counter": "0,1,2,3",
         "Deprecated": "1",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.DEMAND_DATA_RD.ANY_RESPONSE",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x10001",
-        "PublicDescription": "This event is deprecated. Refer to new event=
 OCR.DEMAND_DATA_AND_L1PF_RD.ANY_RESPONSE Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -588,11 +563,10 @@
         "BriefDescription": "This event is deprecated. Refer to new event =
OCR.DEMAND_DATA_AND_L1PF_RD.L3_HIT",
         "Counter": "0,1,2,3",
         "Deprecated": "1",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.DEMAND_DATA_RD.L3_HIT",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x1F803C0001",
-        "PublicDescription": "This event is deprecated. Refer to new event=
 OCR.DEMAND_DATA_AND_L1PF_RD.L3_HIT Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -600,11 +574,10 @@
         "BriefDescription": "This event is deprecated. Refer to new event =
OCR.DEMAND_DATA_AND_L1PF_RD.L3_HIT.SNOOP_HITM",
         "Counter": "0,1,2,3",
         "Deprecated": "1",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.DEMAND_DATA_RD.L3_HIT.SNOOP_HITM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x10003C0001",
-        "PublicDescription": "This event is deprecated. Refer to new event=
 OCR.DEMAND_DATA_AND_L1PF_RD.L3_HIT.SNOOP_HITM Available PDIST counters: 0"=
,
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -612,11 +585,10 @@
         "BriefDescription": "This event is deprecated. Refer to new event =
OCR.DEMAND_DATA_AND_L1PF_RD.L3_HIT.SNOOP_HIT_NO_FWD",
         "Counter": "0,1,2,3",
         "Deprecated": "1",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.DEMAND_DATA_RD.L3_HIT.SNOOP_HIT_NO_FWD",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x4003C0001",
-        "PublicDescription": "This event is deprecated. Refer to new event=
 OCR.DEMAND_DATA_AND_L1PF_RD.L3_HIT.SNOOP_HIT_NO_FWD Available PDIST counte=
rs: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -624,11 +596,10 @@
         "BriefDescription": "This event is deprecated. Refer to new event =
OCR.DEMAND_DATA_AND_L1PF_RD.L3_HIT.SNOOP_HIT_WITH_FWD",
         "Counter": "0,1,2,3",
         "Deprecated": "1",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.DEMAND_DATA_RD.L3_HIT.SNOOP_HIT_WITH_FWD",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x8003C0001",
-        "PublicDescription": "This event is deprecated. Refer to new event=
 OCR.DEMAND_DATA_AND_L1PF_RD.L3_HIT.SNOOP_HIT_WITH_FWD Available PDIST coun=
ters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -636,11 +607,10 @@
         "BriefDescription": "This event is deprecated. Refer to new event =
OCR.DEMAND_DATA_AND_L1PF_RD.L3_HIT.SNOOP_MISS",
         "Counter": "0,1,2,3",
         "Deprecated": "1",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.DEMAND_DATA_RD.L3_HIT.SNOOP_MISS",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x2003C0001",
-        "PublicDescription": "This event is deprecated. Refer to new event=
 OCR.DEMAND_DATA_AND_L1PF_RD.L3_HIT.SNOOP_MISS Available PDIST counters: 0"=
,
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -648,11 +618,10 @@
         "BriefDescription": "This event is deprecated. Refer to new event =
OCR.DEMAND_DATA_AND_L1PF_RD.L3_HIT.SNOOP_NOT_NEEDED",
         "Counter": "0,1,2,3",
         "Deprecated": "1",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.DEMAND_DATA_RD.L3_HIT.SNOOP_NOT_NEEDED",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x1003C0001",
-        "PublicDescription": "This event is deprecated. Refer to new event=
 OCR.DEMAND_DATA_AND_L1PF_RD.L3_HIT.SNOOP_NOT_NEEDED Available PDIST counte=
rs: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -660,616 +629,560 @@
         "BriefDescription": "This event is deprecated. Refer to new event =
OCR.DEMAND_DATA_AND_L1PF_RD.OUTSTANDING",
         "Counter": "0,1,2,3",
         "Deprecated": "1",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.DEMAND_DATA_RD.OUTSTANDING",
         "MSRIndex": "0x1a6",
         "MSRValue": "0x8000000000000001",
-        "PublicDescription": "This event is deprecated. Refer to new event=
 OCR.DEMAND_DATA_AND_L1PF_RD.OUTSTANDING Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts demand reads for ownership (RFO) and s=
oftware prefetches for exclusive ownership (PREFETCHW) that have any type o=
f response.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.DEMAND_RFO.ANY_RESPONSE",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x10002",
-        "PublicDescription": "Counts demand reads for ownership (RFO) and =
software prefetches for exclusive ownership (PREFETCHW) that have any type =
of response. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts demand reads for ownership (RFO) and s=
oftware prefetches for exclusive ownership (PREFETCHW) that were supplied b=
y the L3 cache.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.DEMAND_RFO.L3_HIT",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x1F803C0002",
-        "PublicDescription": "Counts demand reads for ownership (RFO) and =
software prefetches for exclusive ownership (PREFETCHW) that were supplied =
by the L3 cache. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts demand reads for ownership (RFO) and s=
oftware prefetches for exclusive ownership (PREFETCHW) that were supplied b=
y the L3 cache where a snoop was sent, the snoop hit, and modified data was=
 forwarded.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.DEMAND_RFO.L3_HIT.SNOOP_HITM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x10003C0002",
-        "PublicDescription": "Counts demand reads for ownership (RFO) and =
software prefetches for exclusive ownership (PREFETCHW) that were supplied =
by the L3 cache where a snoop was sent, the snoop hit, and modified data wa=
s forwarded. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts demand reads for ownership (RFO) and s=
oftware prefetches for exclusive ownership (PREFETCHW) that were supplied b=
y the L3 cache where a snoop was sent, the snoop hit, but no data was forwa=
rded.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.DEMAND_RFO.L3_HIT.SNOOP_HIT_NO_FWD",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x4003C0002",
-        "PublicDescription": "Counts demand reads for ownership (RFO) and =
software prefetches for exclusive ownership (PREFETCHW) that were supplied =
by the L3 cache where a snoop was sent, the snoop hit, but no data was forw=
arded. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts demand reads for ownership (RFO) and s=
oftware prefetches for exclusive ownership (PREFETCHW) that were supplied b=
y the L3 cache where a snoop was sent, the snoop hit, and non-modified data=
 was forwarded.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.DEMAND_RFO.L3_HIT.SNOOP_HIT_WITH_FWD",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x8003C0002",
-        "PublicDescription": "Counts demand reads for ownership (RFO) and =
software prefetches for exclusive ownership (PREFETCHW) that were supplied =
by the L3 cache where a snoop was sent, the snoop hit, and non-modified dat=
a was forwarded. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts demand reads for ownership (RFO) and s=
oftware prefetches for exclusive ownership (PREFETCHW) that were supplied b=
y the L3 cache where a snoop was sent but the snoop missed.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.DEMAND_RFO.L3_HIT.SNOOP_MISS",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x2003C0002",
-        "PublicDescription": "Counts demand reads for ownership (RFO) and =
software prefetches for exclusive ownership (PREFETCHW) that were supplied =
by the L3 cache where a snoop was sent but the snoop missed. Available PDIS=
T counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts demand reads for ownership (RFO) and s=
oftware prefetches for exclusive ownership (PREFETCHW) that were supplied b=
y the L3 cache where no snoop was needed to satisfy the request.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.DEMAND_RFO.L3_HIT.SNOOP_NOT_NEEDED",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x1003C0002",
-        "PublicDescription": "Counts demand reads for ownership (RFO) and =
software prefetches for exclusive ownership (PREFETCHW) that were supplied =
by the L3 cache where no snoop was needed to satisfy the request. Available=
 PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts demand reads for ownership (RFO) and s=
oftware prefetches for exclusive ownership (PREFETCHW) that have an outstan=
ding request. Returns the number of cycles until the response is received (=
i.e. XQ to XQ latency).",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.DEMAND_RFO.OUTSTANDING",
         "MSRIndex": "0x1a6",
         "MSRValue": "0x8000000000000002",
-        "PublicDescription": "Counts demand reads for ownership (RFO) and =
software prefetches for exclusive ownership (PREFETCHW) that have an outsta=
nding request. Returns the number of cycles until the response is received =
(i.e. XQ to XQ latency). Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts streaming stores which modify a full 6=
4 byte cacheline that were supplied by the L3 cache.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.FULL_STREAMING_WR.L3_HIT",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x801F803C0000",
-        "PublicDescription": "Counts streaming stores which modify a full =
64 byte cacheline that were supplied by the L3 cache. Available PDIST count=
ers: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts L1 data cache hardware prefetches and =
software prefetches (except PREFETCHW and PFRFO) that have any type of resp=
onse.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.HWPF_L1D_AND_SWPF.ANY_RESPONSE",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x10400",
-        "PublicDescription": "Counts L1 data cache hardware prefetches and=
 software prefetches (except PREFETCHW and PFRFO) that have any type of res=
ponse. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts L1 data cache hardware prefetches and =
software prefetches (except PREFETCHW and PFRFO) that were supplied by the =
L3 cache where a snoop was sent, the snoop hit, and modified data was forwa=
rded.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.HWPF_L1D_AND_SWPF.L3_HIT.SNOOP_HITM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x10003C0400",
-        "PublicDescription": "Counts L1 data cache hardware prefetches and=
 software prefetches (except PREFETCHW and PFRFO) that were supplied by the=
 L3 cache where a snoop was sent, the snoop hit, and modified data was forw=
arded. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts L2 cache hardware prefetch code reads =
(written to the L2 cache only) that have any type of response.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.HWPF_L2_CODE_RD.ANY_RESPONSE",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x10040",
-        "PublicDescription": "Counts L2 cache hardware prefetch code reads=
 (written to the L2 cache only) that have any type of response. Available P=
DIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts L2 cache hardware prefetch code reads =
(written to the L2 cache only) that were supplied by the L3 cache.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.HWPF_L2_CODE_RD.L3_HIT",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x1F803C0040",
-        "PublicDescription": "Counts L2 cache hardware prefetch code reads=
 (written to the L2 cache only) that were supplied by the L3 cache. Availab=
le PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts L2 cache hardware prefetch code reads =
(written to the L2 cache only) that were supplied by the L3 cache where a s=
noop was sent, the snoop hit, and modified data was forwarded.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.HWPF_L2_CODE_RD.L3_HIT.SNOOP_HITM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x10003C0040",
-        "PublicDescription": "Counts L2 cache hardware prefetch code reads=
 (written to the L2 cache only) that were supplied by the L3 cache where a =
snoop was sent, the snoop hit, and modified data was forwarded. Available P=
DIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts L2 cache hardware prefetch code reads =
(written to the L2 cache only) that were supplied by the L3 cache where a s=
noop was sent, the snoop hit, but no data was forwarded.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.HWPF_L2_CODE_RD.L3_HIT.SNOOP_HIT_NO_FWD",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x4003C0040",
-        "PublicDescription": "Counts L2 cache hardware prefetch code reads=
 (written to the L2 cache only) that were supplied by the L3 cache where a =
snoop was sent, the snoop hit, but no data was forwarded. Available PDIST c=
ounters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts L2 cache hardware prefetch code reads =
(written to the L2 cache only) that were supplied by the L3 cache where a s=
noop was sent, the snoop hit, and non-modified data was forwarded.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.HWPF_L2_CODE_RD.L3_HIT.SNOOP_HIT_WITH_FWD",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x8003C0040",
-        "PublicDescription": "Counts L2 cache hardware prefetch code reads=
 (written to the L2 cache only) that were supplied by the L3 cache where a =
snoop was sent, the snoop hit, and non-modified data was forwarded. Availab=
le PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts L2 cache hardware prefetch code reads =
(written to the L2 cache only) that were supplied by the L3 cache where a s=
noop was sent but the snoop missed.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.HWPF_L2_CODE_RD.L3_HIT.SNOOP_MISS",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x2003C0040",
-        "PublicDescription": "Counts L2 cache hardware prefetch code reads=
 (written to the L2 cache only) that were supplied by the L3 cache where a =
snoop was sent but the snoop missed. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts L2 cache hardware prefetch code reads =
(written to the L2 cache only) that were supplied by the L3 cache where no =
snoop was needed to satisfy the request.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.HWPF_L2_CODE_RD.L3_HIT.SNOOP_NOT_NEEDED",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x1003C0040",
-        "PublicDescription": "Counts L2 cache hardware prefetch code reads=
 (written to the L2 cache only) that were supplied by the L3 cache where no=
 snoop was needed to satisfy the request. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts L2 cache hardware prefetch code reads =
(written to the L2 cache only) that have an outstanding request. Returns th=
e number of cycles until the response is received (i.e. XQ to XQ latency)."=
,
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.HWPF_L2_CODE_RD.OUTSTANDING",
         "MSRIndex": "0x1a6",
         "MSRValue": "0x8000000000000040",
-        "PublicDescription": "Counts L2 cache hardware prefetch code reads=
 (written to the L2 cache only) that have an outstanding request. Returns t=
he number of cycles until the response is received (i.e. XQ to XQ latency).=
 Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts L2 cache hardware prefetch data reads =
(written to the L2 cache only) that have any type of response.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.HWPF_L2_DATA_RD.ANY_RESPONSE",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x10010",
-        "PublicDescription": "Counts L2 cache hardware prefetch data reads=
 (written to the L2 cache only) that have any type of response. Available P=
DIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts L2 cache hardware prefetch data reads =
(written to the L2 cache only) that were supplied by the L3 cache.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.HWPF_L2_DATA_RD.L3_HIT",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x1F803C0010",
-        "PublicDescription": "Counts L2 cache hardware prefetch data reads=
 (written to the L2 cache only) that were supplied by the L3 cache. Availab=
le PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts L2 cache hardware prefetch data reads =
(written to the L2 cache only) that were supplied by the L3 cache where a s=
noop was sent, the snoop hit, and modified data was forwarded.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.HWPF_L2_DATA_RD.L3_HIT.SNOOP_HITM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x10003C0010",
-        "PublicDescription": "Counts L2 cache hardware prefetch data reads=
 (written to the L2 cache only) that were supplied by the L3 cache where a =
snoop was sent, the snoop hit, and modified data was forwarded. Available P=
DIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts L2 cache hardware prefetch data reads =
(written to the L2 cache only) that were supplied by the L3 cache where a s=
noop was sent, the snoop hit, but no data was forwarded.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.HWPF_L2_DATA_RD.L3_HIT.SNOOP_HIT_NO_FWD",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x4003C0010",
-        "PublicDescription": "Counts L2 cache hardware prefetch data reads=
 (written to the L2 cache only) that were supplied by the L3 cache where a =
snoop was sent, the snoop hit, but no data was forwarded. Available PDIST c=
ounters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts L2 cache hardware prefetch data reads =
(written to the L2 cache only) that were supplied by the L3 cache where a s=
noop was sent, the snoop hit, and non-modified data was forwarded.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.HWPF_L2_DATA_RD.L3_HIT.SNOOP_HIT_WITH_FWD",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x8003C0010",
-        "PublicDescription": "Counts L2 cache hardware prefetch data reads=
 (written to the L2 cache only) that were supplied by the L3 cache where a =
snoop was sent, the snoop hit, and non-modified data was forwarded. Availab=
le PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts L2 cache hardware prefetch data reads =
(written to the L2 cache only) that were supplied by the L3 cache where a s=
noop was sent but the snoop missed.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.HWPF_L2_DATA_RD.L3_HIT.SNOOP_MISS",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x2003C0010",
-        "PublicDescription": "Counts L2 cache hardware prefetch data reads=
 (written to the L2 cache only) that were supplied by the L3 cache where a =
snoop was sent but the snoop missed. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts L2 cache hardware prefetch data reads =
(written to the L2 cache only) that were supplied by the L3 cache where no =
snoop was needed to satisfy the request.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.HWPF_L2_DATA_RD.L3_HIT.SNOOP_NOT_NEEDED",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x1003C0010",
-        "PublicDescription": "Counts L2 cache hardware prefetch data reads=
 (written to the L2 cache only) that were supplied by the L3 cache where no=
 snoop was needed to satisfy the request. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts L2 cache hardware prefetch RFOs (writt=
en to the L2 cache only) that have any type of response.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.HWPF_L2_RFO.ANY_RESPONSE",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x10020",
-        "PublicDescription": "Counts L2 cache hardware prefetch RFOs (writ=
ten to the L2 cache only) that have any type of response. Available PDIST c=
ounters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts L2 cache hardware prefetch RFOs (writt=
en to the L2 cache only) that were supplied by the L3 cache.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.HWPF_L2_RFO.L3_HIT",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x1F803C0020",
-        "PublicDescription": "Counts L2 cache hardware prefetch RFOs (writ=
ten to the L2 cache only) that were supplied by the L3 cache. Available PDI=
ST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts L2 cache hardware prefetch RFOs (writt=
en to the L2 cache only) that were supplied by the L3 cache where a snoop w=
as sent, the snoop hit, and modified data was forwarded.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.HWPF_L2_RFO.L3_HIT.SNOOP_HITM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x10003C0020",
-        "PublicDescription": "Counts L2 cache hardware prefetch RFOs (writ=
ten to the L2 cache only) that were supplied by the L3 cache where a snoop =
was sent, the snoop hit, and modified data was forwarded. Available PDIST c=
ounters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts L2 cache hardware prefetch RFOs (writt=
en to the L2 cache only) that were supplied by the L3 cache where a snoop w=
as sent, the snoop hit, but no data was forwarded.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.HWPF_L2_RFO.L3_HIT.SNOOP_HIT_NO_FWD",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x4003C0020",
-        "PublicDescription": "Counts L2 cache hardware prefetch RFOs (writ=
ten to the L2 cache only) that were supplied by the L3 cache where a snoop =
was sent, the snoop hit, but no data was forwarded. Available PDIST counter=
s: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts L2 cache hardware prefetch RFOs (writt=
en to the L2 cache only) that were supplied by the L3 cache where a snoop w=
as sent, the snoop hit, and non-modified data was forwarded.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.HWPF_L2_RFO.L3_HIT.SNOOP_HIT_WITH_FWD",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x8003C0020",
-        "PublicDescription": "Counts L2 cache hardware prefetch RFOs (writ=
ten to the L2 cache only) that were supplied by the L3 cache where a snoop =
was sent, the snoop hit, and non-modified data was forwarded. Available PDI=
ST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts L2 cache hardware prefetch RFOs (writt=
en to the L2 cache only) that were supplied by the L3 cache where a snoop w=
as sent but the snoop missed.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.HWPF_L2_RFO.L3_HIT.SNOOP_MISS",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x2003C0020",
-        "PublicDescription": "Counts L2 cache hardware prefetch RFOs (writ=
ten to the L2 cache only) that were supplied by the L3 cache where a snoop =
was sent but the snoop missed. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts L2 cache hardware prefetch RFOs (writt=
en to the L2 cache only) that were supplied by the L3 cache where no snoop =
was needed to satisfy the request.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.HWPF_L2_RFO.L3_HIT.SNOOP_NOT_NEEDED",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x1003C0020",
-        "PublicDescription": "Counts L2 cache hardware prefetch RFOs (writ=
ten to the L2 cache only) that were supplied by the L3 cache where no snoop=
 was needed to satisfy the request. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts L2 cache hardware prefetch RFOs (writt=
en to the L2 cache only) that have an outstanding request. Returns the numb=
er of cycles until the response is received (i.e. XQ to XQ latency).",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.HWPF_L2_RFO.OUTSTANDING",
         "MSRIndex": "0x1a6",
         "MSRValue": "0x8000000000000020",
-        "PublicDescription": "Counts L2 cache hardware prefetch RFOs (writ=
ten to the L2 cache only) that have an outstanding request. Returns the num=
ber of cycles until the response is received (i.e. XQ to XQ latency). Avail=
able PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts modified writebacks from L1 cache that=
 miss the L2 cache that have any type of response.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.L1WB_M.ANY_RESPONSE",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x1000000010000",
-        "PublicDescription": "Counts modified writebacks from L1 cache tha=
t miss the L2 cache that have any type of response. Available PDIST counter=
s: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts modified writebacks from L1 cache that=
 miss the L2 cache that were supplied by the L3 cache.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.L1WB_M.L3_HIT",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x1001F803C0000",
-        "PublicDescription": "Counts modified writebacks from L1 cache tha=
t miss the L2 cache that were supplied by the L3 cache. Available PDIST cou=
nters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts modified writeBacks from L2 cache that=
 miss the L3 cache that have any type of response.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.L2WB_M.ANY_RESPONSE",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x2000000010000",
-        "PublicDescription": "Counts modified writeBacks from L2 cache tha=
t miss the L3 cache that have any type of response. Available PDIST counter=
s: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts modified writeBacks from L2 cache that=
 miss the L3 cache that were supplied by the L3 cache.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.L2WB_M.L3_HIT",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x2001F803C0000",
-        "PublicDescription": "Counts modified writeBacks from L2 cache tha=
t miss the L3 cache that were supplied by the L3 cache. Available PDIST cou=
nters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts streaming stores which modify only par=
t of a 64 byte cacheline that were supplied by the L3 cache.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.PARTIAL_STREAMING_WR.L3_HIT",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x401F803C0000",
-        "PublicDescription": "Counts streaming stores which modify only pa=
rt of a 64 byte cacheline that were supplied by the L3 cache. Available PDI=
ST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts all data read, code read and RFO reque=
sts including demands and prefetches to the core caches (L1 or L2) that hav=
e any type of response.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.READS_TO_CORE.ANY_RESPONSE",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x10477",
-        "PublicDescription": "Counts all data read, code read and RFO requ=
ests including demands and prefetches to the core caches (L1 or L2) that ha=
ve any type of response. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts all data read, code read and RFO reque=
sts including demands and prefetches to the core caches (L1 or L2) that wer=
e supplied by the L3 cache.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.READS_TO_CORE.L3_HIT",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x1F803C0477",
-        "PublicDescription": "Counts all data read, code read and RFO requ=
ests including demands and prefetches to the core caches (L1 or L2) that we=
re supplied by the L3 cache. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts all data read, code read and RFO reque=
sts including demands and prefetches to the core caches (L1 or L2) that wer=
e supplied by the L3 cache where a snoop was sent, the snoop hit, and modif=
ied data was forwarded.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.READS_TO_CORE.L3_HIT.SNOOP_HITM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x10003C0477",
-        "PublicDescription": "Counts all data read, code read and RFO requ=
ests including demands and prefetches to the core caches (L1 or L2) that we=
re supplied by the L3 cache where a snoop was sent, the snoop hit, and modi=
fied data was forwarded. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts all data read, code read and RFO reque=
sts including demands and prefetches to the core caches (L1 or L2) that wer=
e supplied by the L3 cache where a snoop was sent, the snoop hit, but no da=
ta was forwarded.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.READS_TO_CORE.L3_HIT.SNOOP_HIT_NO_FWD",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x4003C0477",
-        "PublicDescription": "Counts all data read, code read and RFO requ=
ests including demands and prefetches to the core caches (L1 or L2) that we=
re supplied by the L3 cache where a snoop was sent, the snoop hit, but no d=
ata was forwarded. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts all data read, code read and RFO reque=
sts including demands and prefetches to the core caches (L1 or L2) that wer=
e supplied by the L3 cache where a snoop was sent, the snoop hit, and non-m=
odified data was forwarded.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.READS_TO_CORE.L3_HIT.SNOOP_HIT_WITH_FWD",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x8003C0477",
-        "PublicDescription": "Counts all data read, code read and RFO requ=
ests including demands and prefetches to the core caches (L1 or L2) that we=
re supplied by the L3 cache where a snoop was sent, the snoop hit, and non-=
modified data was forwarded. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts all data read, code read and RFO reque=
sts including demands and prefetches to the core caches (L1 or L2) that wer=
e supplied by the L3 cache where a snoop was sent but the snoop missed.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.READS_TO_CORE.L3_HIT.SNOOP_MISS",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x2003C0477",
-        "PublicDescription": "Counts all data read, code read and RFO requ=
ests including demands and prefetches to the core caches (L1 or L2) that we=
re supplied by the L3 cache where a snoop was sent but the snoop missed. Av=
ailable PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts all data read, code read and RFO reque=
sts including demands and prefetches to the core caches (L1 or L2) that wer=
e supplied by the L3 cache where no snoop was needed to satisfy the request=
.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.READS_TO_CORE.L3_HIT.SNOOP_NOT_NEEDED",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x1003C0477",
-        "PublicDescription": "Counts all data read, code read and RFO requ=
ests including demands and prefetches to the core caches (L1 or L2) that we=
re supplied by the L3 cache where no snoop was needed to satisfy the reques=
t. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts all data read, code read and RFO reque=
sts including demands and prefetches to the core caches (L1 or L2) that hav=
e an outstanding request. Returns the number of cycles until the response i=
s received (i.e. XQ to XQ latency).",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.READS_TO_CORE.OUTSTANDING",
         "MSRIndex": "0x1a6",
         "MSRValue": "0x8000000000000477",
-        "PublicDescription": "Counts all data read, code read and RFO requ=
ests including demands and prefetches to the core caches (L1 or L2) that ha=
ve an outstanding request. Returns the number of cycles until the response =
is received (i.e. XQ to XQ latency). Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts streaming stores that were supplied by=
 the L3 cache.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.STREAMING_WR.L3_HIT",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x1F803C0800",
-        "PublicDescription": "Counts streaming stores that were supplied b=
y the L3 cache. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts uncached memory reads that were suppli=
ed by the L3 cache.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.UC_RD.L3_HIT",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x101F803C0000",
-        "PublicDescription": "Counts uncached memory reads that were suppl=
ied by the L3 cache. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts uncached memory reads that were suppli=
ed by the L3 cache where a snoop was sent, the snoop hit, and modified data=
 was forwarded.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.UC_RD.L3_HIT.SNOOP_HITM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x1010003C0000",
-        "PublicDescription": "Counts uncached memory reads that were suppl=
ied by the L3 cache where a snoop was sent, the snoop hit, and modified dat=
a was forwarded. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts uncached memory reads that were suppli=
ed by the L3 cache where a snoop was sent, the snoop hit, but no data was f=
orwarded.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.UC_RD.L3_HIT.SNOOP_HIT_NO_FWD",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x1004003C0000",
-        "PublicDescription": "Counts uncached memory reads that were suppl=
ied by the L3 cache where a snoop was sent, the snoop hit, but no data was =
forwarded. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts uncached memory reads that were suppli=
ed by the L3 cache where a snoop was sent, the snoop hit, and non-modified =
data was forwarded.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.UC_RD.L3_HIT.SNOOP_HIT_WITH_FWD",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x1008003C0000",
-        "PublicDescription": "Counts uncached memory reads that were suppl=
ied by the L3 cache where a snoop was sent, the snoop hit, and non-modified=
 data was forwarded. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts uncached memory reads that were suppli=
ed by the L3 cache where a snoop was sent but the snoop missed.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.UC_RD.L3_HIT.SNOOP_MISS",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x1002003C0000",
-        "PublicDescription": "Counts uncached memory reads that were suppl=
ied by the L3 cache where a snoop was sent but the snoop missed. Available =
PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts uncached memory reads that were suppli=
ed by the L3 cache where no snoop was needed to satisfy the request.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.UC_RD.L3_HIT.SNOOP_NOT_NEEDED",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x1001003C0000",
-        "PublicDescription": "Counts uncached memory reads that were suppl=
ied by the L3 cache where no snoop was needed to satisfy the request. Avail=
able PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts uncached memory writes that were suppl=
ied by the L3 cache.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.UC_WR.L3_HIT",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x201F803C0000",
-        "PublicDescription": "Counts uncached memory writes that were supp=
lied by the L3 cache. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
diff --git a/tools/perf/pmu-events/arch/x86/snowridgex/counter.json b/tools=
/perf/pmu-events/arch/x86/snowridgex/counter.json
index 5ae30dc3c1ac..eab0cbbdd502 100644
--- a/tools/perf/pmu-events/arch/x86/snowridgex/counter.json
+++ b/tools/perf/pmu-events/arch/x86/snowridgex/counter.json
@@ -41,7 +41,7 @@
     },
     {
         "Unit": "UBOX",
-        "CountersNumFixed": 1,
+        "CountersNumFixed": "1",
         "CountersNumGeneric": "2"
     }
 ]
\ No newline at end of file
diff --git a/tools/perf/pmu-events/arch/x86/snowridgex/memory.json b/tools/=
perf/pmu-events/arch/x86/snowridgex/memory.json
index 417cd78fc048..0370c41ef7f1 100644
--- a/tools/perf/pmu-events/arch/x86/snowridgex/memory.json
+++ b/tools/perf/pmu-events/arch/x86/snowridgex/memory.json
@@ -30,154 +30,140 @@
     {
         "BriefDescription": "Counts all code reads that were supplied by D=
RAM.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.ALL_CODE_RD.DRAM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x184000044",
-        "PublicDescription": "Counts all code reads that were supplied by =
DRAM. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts all code reads that were not supplied =
by the L3 cache.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.ALL_CODE_RD.L3_MISS",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x2184000044",
-        "PublicDescription": "Counts all code reads that were not supplied=
 by the L3 cache. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts all code reads that were not supplied =
by the L3 cache.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.ALL_CODE_RD.L3_MISS_LOCAL",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x2184000044",
-        "PublicDescription": "Counts all code reads that were not supplied=
 by the L3 cache. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts all code reads that were supplied by D=
RAM.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.ALL_CODE_RD.LOCAL_DRAM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x184000044",
-        "PublicDescription": "Counts all code reads that were supplied by =
DRAM. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts modified writebacks from L1 cache and =
L2 cache that were not supplied by the L3 cache.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.COREWB_M.L3_MISS",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x3002184000000",
-        "PublicDescription": "Counts modified writebacks from L1 cache and=
 L2 cache that were not supplied by the L3 cache. Available PDIST counters:=
 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts modified writebacks from L1 cache and =
L2 cache that were not supplied by the L3 cache.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.COREWB_M.L3_MISS_LOCAL",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x3002184000000",
-        "PublicDescription": "Counts modified writebacks from L1 cache and=
 L2 cache that were not supplied by the L3 cache. Available PDIST counters:=
 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts demand instruction fetches and L1 inst=
ruction cache prefetches that were supplied by DRAM.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.DEMAND_CODE_RD.DRAM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x184000004",
-        "PublicDescription": "Counts demand instruction fetches and L1 ins=
truction cache prefetches that were supplied by DRAM. Available PDIST count=
ers: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts demand instruction fetches and L1 inst=
ruction cache prefetches that were not supplied by the L3 cache.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.DEMAND_CODE_RD.L3_MISS",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x2184000004",
-        "PublicDescription": "Counts demand instruction fetches and L1 ins=
truction cache prefetches that were not supplied by the L3 cache. Available=
 PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts demand instruction fetches and L1 inst=
ruction cache prefetches that were not supplied by the L3 cache.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.DEMAND_CODE_RD.L3_MISS_LOCAL",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x2184000004",
-        "PublicDescription": "Counts demand instruction fetches and L1 ins=
truction cache prefetches that were not supplied by the L3 cache. Available=
 PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts demand instruction fetches and L1 inst=
ruction cache prefetches that were supplied by DRAM.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.DEMAND_CODE_RD.LOCAL_DRAM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x184000004",
-        "PublicDescription": "Counts demand instruction fetches and L1 ins=
truction cache prefetches that were supplied by DRAM. Available PDIST count=
ers: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts cacheable demand data reads, L1 data c=
ache hardware prefetches and software prefetches (except PREFETCHW) that we=
re supplied by DRAM.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.DEMAND_DATA_AND_L1PF_RD.DRAM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x184000001",
-        "PublicDescription": "Counts cacheable demand data reads, L1 data =
cache hardware prefetches and software prefetches (except PREFETCHW) that w=
ere supplied by DRAM. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts cacheable demand data reads, L1 data c=
ache hardware prefetches and software prefetches (except PREFETCHW) that we=
re not supplied by the L3 cache.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.DEMAND_DATA_AND_L1PF_RD.L3_MISS",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x2184000001",
-        "PublicDescription": "Counts cacheable demand data reads, L1 data =
cache hardware prefetches and software prefetches (except PREFETCHW) that w=
ere not supplied by the L3 cache. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts cacheable demand data reads, L1 data c=
ache hardware prefetches and software prefetches (except PREFETCHW) that we=
re not supplied by the L3 cache.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.DEMAND_DATA_AND_L1PF_RD.L3_MISS_LOCAL",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x2184000001",
-        "PublicDescription": "Counts cacheable demand data reads, L1 data =
cache hardware prefetches and software prefetches (except PREFETCHW) that w=
ere not supplied by the L3 cache. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts cacheable demand data reads, L1 data c=
ache hardware prefetches and software prefetches (except PREFETCHW) that we=
re supplied by DRAM.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.DEMAND_DATA_AND_L1PF_RD.LOCAL_DRAM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x184000001",
-        "PublicDescription": "Counts cacheable demand data reads, L1 data =
cache hardware prefetches and software prefetches (except PREFETCHW) that w=
ere supplied by DRAM. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -185,11 +171,10 @@
         "BriefDescription": "This event is deprecated. Refer to new event =
OCR.DEMAND_DATA_AND_L1PF_RD.DRAM",
         "Counter": "0,1,2,3",
         "Deprecated": "1",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.DEMAND_DATA_RD.DRAM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x184000001",
-        "PublicDescription": "This event is deprecated. Refer to new event=
 OCR.DEMAND_DATA_AND_L1PF_RD.DRAM Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -197,11 +182,10 @@
         "BriefDescription": "This event is deprecated. Refer to new event =
OCR.DEMAND_DATA_AND_L1PF_RD.L3_MISS",
         "Counter": "0,1,2,3",
         "Deprecated": "1",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.DEMAND_DATA_RD.L3_MISS",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x2184000001",
-        "PublicDescription": "This event is deprecated. Refer to new event=
 OCR.DEMAND_DATA_AND_L1PF_RD.L3_MISS Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -209,11 +193,10 @@
         "BriefDescription": "This event is deprecated. Refer to new event =
OCR.DEMAND_DATA_AND_L1PF_RD.L3_MISS_LOCAL",
         "Counter": "0,1,2,3",
         "Deprecated": "1",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.DEMAND_DATA_RD.L3_MISS_LOCAL",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x2184000001",
-        "PublicDescription": "This event is deprecated. Refer to new event=
 OCR.DEMAND_DATA_AND_L1PF_RD.L3_MISS_LOCAL Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -221,440 +204,400 @@
         "BriefDescription": "This event is deprecated. Refer to new event =
OCR.DEMAND_DATA_AND_L1PF_RD.LOCAL_DRAM",
         "Counter": "0,1,2,3",
         "Deprecated": "1",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.DEMAND_DATA_RD.LOCAL_DRAM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x184000001",
-        "PublicDescription": "This event is deprecated. Refer to new event=
 OCR.DEMAND_DATA_AND_L1PF_RD.LOCAL_DRAM Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts demand reads for ownership (RFO) and s=
oftware prefetches for exclusive ownership (PREFETCHW) that were supplied b=
y DRAM.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.DEMAND_RFO.DRAM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x184000002",
-        "PublicDescription": "Counts demand reads for ownership (RFO) and =
software prefetches for exclusive ownership (PREFETCHW) that were supplied =
by DRAM. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts demand reads for ownership (RFO) and s=
oftware prefetches for exclusive ownership (PREFETCHW) that were not suppli=
ed by the L3 cache.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.DEMAND_RFO.L3_MISS",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x2184000002",
-        "PublicDescription": "Counts demand reads for ownership (RFO) and =
software prefetches for exclusive ownership (PREFETCHW) that were not suppl=
ied by the L3 cache. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts demand reads for ownership (RFO) and s=
oftware prefetches for exclusive ownership (PREFETCHW) that were not suppli=
ed by the L3 cache.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.DEMAND_RFO.L3_MISS_LOCAL",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x2184000002",
-        "PublicDescription": "Counts demand reads for ownership (RFO) and =
software prefetches for exclusive ownership (PREFETCHW) that were not suppl=
ied by the L3 cache. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts demand reads for ownership (RFO) and s=
oftware prefetches for exclusive ownership (PREFETCHW) that were supplied b=
y DRAM.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.DEMAND_RFO.LOCAL_DRAM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x184000002",
-        "PublicDescription": "Counts demand reads for ownership (RFO) and =
software prefetches for exclusive ownership (PREFETCHW) that were supplied =
by DRAM. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts streaming stores which modify a full 6=
4 byte cacheline that were not supplied by the L3 cache.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.FULL_STREAMING_WR.L3_MISS",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x802184000000",
-        "PublicDescription": "Counts streaming stores which modify a full =
64 byte cacheline that were not supplied by the L3 cache. Available PDIST c=
ounters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts streaming stores which modify a full 6=
4 byte cacheline that were not supplied by the L3 cache.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.FULL_STREAMING_WR.L3_MISS_LOCAL",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x802184000000",
-        "PublicDescription": "Counts streaming stores which modify a full =
64 byte cacheline that were not supplied by the L3 cache. Available PDIST c=
ounters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts L2 cache hardware prefetch code reads =
(written to the L2 cache only) that were supplied by DRAM.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.HWPF_L2_CODE_RD.DRAM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x184000040",
-        "PublicDescription": "Counts L2 cache hardware prefetch code reads=
 (written to the L2 cache only) that were supplied by DRAM. Available PDIST=
 counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts L2 cache hardware prefetch code reads =
(written to the L2 cache only) that were not supplied by the L3 cache.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.HWPF_L2_CODE_RD.L3_MISS",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x2184000040",
-        "PublicDescription": "Counts L2 cache hardware prefetch code reads=
 (written to the L2 cache only) that were not supplied by the L3 cache. Ava=
ilable PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts L2 cache hardware prefetch code reads =
(written to the L2 cache only) that were not supplied by the L3 cache.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.HWPF_L2_CODE_RD.L3_MISS_LOCAL",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x2184000040",
-        "PublicDescription": "Counts L2 cache hardware prefetch code reads=
 (written to the L2 cache only) that were not supplied by the L3 cache. Ava=
ilable PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts L2 cache hardware prefetch code reads =
(written to the L2 cache only) that were supplied by DRAM.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.HWPF_L2_CODE_RD.LOCAL_DRAM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x184000040",
-        "PublicDescription": "Counts L2 cache hardware prefetch code reads=
 (written to the L2 cache only) that were supplied by DRAM. Available PDIST=
 counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts L2 cache hardware prefetch data reads =
(written to the L2 cache only) that were supplied by DRAM.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.HWPF_L2_DATA_RD.DRAM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x184000010",
-        "PublicDescription": "Counts L2 cache hardware prefetch data reads=
 (written to the L2 cache only) that were supplied by DRAM. Available PDIST=
 counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts L2 cache hardware prefetch data reads =
(written to the L2 cache only) that were not supplied by the L3 cache.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.HWPF_L2_DATA_RD.L3_MISS",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x2184000010",
-        "PublicDescription": "Counts L2 cache hardware prefetch data reads=
 (written to the L2 cache only) that were not supplied by the L3 cache. Ava=
ilable PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts L2 cache hardware prefetch data reads =
(written to the L2 cache only) that were not supplied by the L3 cache.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.HWPF_L2_DATA_RD.L3_MISS_LOCAL",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x2184000010",
-        "PublicDescription": "Counts L2 cache hardware prefetch data reads=
 (written to the L2 cache only) that were not supplied by the L3 cache. Ava=
ilable PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts L2 cache hardware prefetch data reads =
(written to the L2 cache only) that were supplied by DRAM.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.HWPF_L2_DATA_RD.LOCAL_DRAM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x184000010",
-        "PublicDescription": "Counts L2 cache hardware prefetch data reads=
 (written to the L2 cache only) that were supplied by DRAM. Available PDIST=
 counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts L2 cache hardware prefetch RFOs (writt=
en to the L2 cache only) that were supplied by DRAM.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.HWPF_L2_RFO.DRAM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x184000020",
-        "PublicDescription": "Counts L2 cache hardware prefetch RFOs (writ=
ten to the L2 cache only) that were supplied by DRAM. Available PDIST count=
ers: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts L2 cache hardware prefetch RFOs (writt=
en to the L2 cache only) that were not supplied by the L3 cache.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.HWPF_L2_RFO.L3_MISS",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x2184000020",
-        "PublicDescription": "Counts L2 cache hardware prefetch RFOs (writ=
ten to the L2 cache only) that were not supplied by the L3 cache. Available=
 PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts L2 cache hardware prefetch RFOs (writt=
en to the L2 cache only) that were not supplied by the L3 cache.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.HWPF_L2_RFO.L3_MISS_LOCAL",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x2184000020",
-        "PublicDescription": "Counts L2 cache hardware prefetch RFOs (writ=
ten to the L2 cache only) that were not supplied by the L3 cache. Available=
 PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts L2 cache hardware prefetch RFOs (writt=
en to the L2 cache only) that were supplied by DRAM.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.HWPF_L2_RFO.LOCAL_DRAM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x184000020",
-        "PublicDescription": "Counts L2 cache hardware prefetch RFOs (writ=
ten to the L2 cache only) that were supplied by DRAM. Available PDIST count=
ers: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts modified writebacks from L1 cache that=
 miss the L2 cache that were not supplied by the L3 cache.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.L1WB_M.L3_MISS",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x1002184000000",
-        "PublicDescription": "Counts modified writebacks from L1 cache tha=
t miss the L2 cache that were not supplied by the L3 cache. Available PDIST=
 counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts modified writebacks from L1 cache that=
 miss the L2 cache that were not supplied by the L3 cache.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.L1WB_M.L3_MISS_LOCAL",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x1002184000000",
-        "PublicDescription": "Counts modified writebacks from L1 cache tha=
t miss the L2 cache that were not supplied by the L3 cache. Available PDIST=
 counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts modified writeBacks from L2 cache that=
 miss the L3 cache that were not supplied by the L3 cache.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.L2WB_M.L3_MISS",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x2002184000000",
-        "PublicDescription": "Counts modified writeBacks from L2 cache tha=
t miss the L3 cache that were not supplied by the L3 cache. Available PDIST=
 counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts modified writeBacks from L2 cache that=
 miss the L3 cache that were not supplied by the L3 cache.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.L2WB_M.L3_MISS_LOCAL",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x2002184000000",
-        "PublicDescription": "Counts modified writeBacks from L2 cache tha=
t miss the L3 cache that were not supplied by the L3 cache. Available PDIST=
 counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts miscellaneous requests, such as I/O ac=
cesses, that were not supplied by the L3 cache.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.OTHER.L3_MISS",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x2184008000",
-        "PublicDescription": "Counts miscellaneous requests, such as I/O a=
ccesses, that were not supplied by the L3 cache. Available PDIST counters: =
0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts miscellaneous requests, such as I/O ac=
cesses, that were not supplied by the L3 cache.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.OTHER.L3_MISS_LOCAL",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x2184008000",
-        "PublicDescription": "Counts miscellaneous requests, such as I/O a=
ccesses, that were not supplied by the L3 cache. Available PDIST counters: =
0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts streaming stores which modify only par=
t of a 64 byte cacheline that were not supplied by the L3 cache.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.PARTIAL_STREAMING_WR.L3_MISS",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x402184000000",
-        "PublicDescription": "Counts streaming stores which modify only pa=
rt of a 64 byte cacheline that were not supplied by the L3 cache. Available=
 PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts streaming stores which modify only par=
t of a 64 byte cacheline that were not supplied by the L3 cache.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.PARTIAL_STREAMING_WR.L3_MISS_LOCAL",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x402184000000",
-        "PublicDescription": "Counts streaming stores which modify only pa=
rt of a 64 byte cacheline that were not supplied by the L3 cache. Available=
 PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts all hardware and software prefetches t=
hat were not supplied by the L3 cache.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.PREFETCHES.L3_MISS",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x2184000470",
-        "PublicDescription": "Counts all hardware and software prefetches =
that were not supplied by the L3 cache. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts all data read, code read and RFO reque=
sts including demands and prefetches to the core caches (L1 or L2) that wer=
e supplied by DRAM.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.READS_TO_CORE.DRAM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x184000477",
-        "PublicDescription": "Counts all data read, code read and RFO requ=
ests including demands and prefetches to the core caches (L1 or L2) that we=
re supplied by DRAM. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts all data read, code read and RFO reque=
sts including demands and prefetches to the core caches (L1 or L2) that wer=
e not supplied by the L3 cache.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.READS_TO_CORE.L3_MISS",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x2184000477",
-        "PublicDescription": "Counts all data read, code read and RFO requ=
ests including demands and prefetches to the core caches (L1 or L2) that we=
re not supplied by the L3 cache. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts all data read, code read and RFO reque=
sts including demands and prefetches to the core caches (L1 or L2) that wer=
e not supplied by the L3 cache.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.READS_TO_CORE.L3_MISS_LOCAL",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x2184000477",
-        "PublicDescription": "Counts all data read, code read and RFO requ=
ests including demands and prefetches to the core caches (L1 or L2) that we=
re not supplied by the L3 cache. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts all data read, code read and RFO reque=
sts including demands and prefetches to the core caches (L1 or L2) that wer=
e supplied by DRAM.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.READS_TO_CORE.LOCAL_DRAM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x184000477",
-        "PublicDescription": "Counts all data read, code read and RFO requ=
ests including demands and prefetches to the core caches (L1 or L2) that we=
re supplied by DRAM. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts streaming stores that were not supplie=
d by the L3 cache.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.STREAMING_WR.L3_MISS",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x2184000800",
-        "PublicDescription": "Counts streaming stores that were not suppli=
ed by the L3 cache. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts streaming stores that were not supplie=
d by the L3 cache.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.STREAMING_WR.L3_MISS_LOCAL",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x2184000800",
-        "PublicDescription": "Counts streaming stores that were not suppli=
ed by the L3 cache. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts uncached memory reads that were suppli=
ed by DRAM.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.UC_RD.DRAM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x100184000000",
-        "PublicDescription": "Counts uncached memory reads that were suppl=
ied by DRAM. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts uncached memory reads that were not su=
pplied by the L3 cache.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.UC_RD.L3_MISS",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x102184000000",
-        "PublicDescription": "Counts uncached memory reads that were not s=
upplied by the L3 cache. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts uncached memory reads that were not su=
pplied by the L3 cache.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.UC_RD.L3_MISS_LOCAL",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x102184000000",
-        "PublicDescription": "Counts uncached memory reads that were not s=
upplied by the L3 cache. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts uncached memory reads that were suppli=
ed by DRAM.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.UC_RD.LOCAL_DRAM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x100184000000",
-        "PublicDescription": "Counts uncached memory reads that were suppl=
ied by DRAM. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts uncached memory writes that were not s=
upplied by the L3 cache.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.UC_WR.L3_MISS",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x202184000000",
-        "PublicDescription": "Counts uncached memory writes that were not =
supplied by the L3 cache. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts uncached memory writes that were not s=
upplied by the L3 cache.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.UC_WR.L3_MISS_LOCAL",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x202184000000",
-        "PublicDescription": "Counts uncached memory writes that were not =
supplied by the L3 cache. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     }
diff --git a/tools/perf/pmu-events/arch/x86/snowridgex/other.json b/tools/p=
erf/pmu-events/arch/x86/snowridgex/other.json
index 2cdc6b64f31d..4c0cf612f34b 100644
--- a/tools/perf/pmu-events/arch/x86/snowridgex/other.json
+++ b/tools/perf/pmu-events/arch/x86/snowridgex/other.json
@@ -109,110 +109,100 @@
     {
         "BriefDescription": "Counts all code reads that have any type of r=
esponse.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.ALL_CODE_RD.ANY_RESPONSE",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x10044",
-        "PublicDescription": "Counts all code reads that have any type of =
response. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts all code reads that have an outstandin=
g request. Returns the number of cycles until the response is received (i.e=
. XQ to XQ latency).",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.ALL_CODE_RD.OUTSTANDING",
         "MSRIndex": "0x1a6",
         "MSRValue": "0x8000000000000044",
-        "PublicDescription": "Counts all code reads that have an outstandi=
ng request. Returns the number of cycles until the response is received (i.=
e. XQ to XQ latency). Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts streaming stores which modify a full 6=
4 byte cacheline that have any type of response.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.FULL_STREAMING_WR.ANY_RESPONSE",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x800000010000",
-        "PublicDescription": "Counts streaming stores which modify a full =
64 byte cacheline that have any type of response. Available PDIST counters:=
 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts miscellaneous requests, such as I/O ac=
cesses, that have any type of response.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.OTHER.ANY_RESPONSE",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x18000",
-        "PublicDescription": "Counts miscellaneous requests, such as I/O a=
ccesses, that have any type of response. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts streaming stores which modify only par=
t of a 64 byte cacheline that have any type of response.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.PARTIAL_STREAMING_WR.ANY_RESPONSE",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x400000010000",
-        "PublicDescription": "Counts streaming stores which modify only pa=
rt of a 64 byte cacheline that have any type of response. Available PDIST c=
ounters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts all hardware and software prefetches t=
hat have any type of response.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.PREFETCHES.ANY_RESPONSE",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x10470",
-        "PublicDescription": "Counts all hardware and software prefetches =
that have any type of response. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts streaming stores that have any type of=
 response.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.STREAMING_WR.ANY_RESPONSE",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x10800",
-        "PublicDescription": "Counts streaming stores that have any type o=
f response. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts uncached memory reads that have any ty=
pe of response.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.UC_RD.ANY_RESPONSE",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x100000010000",
-        "PublicDescription": "Counts uncached memory reads that have any t=
ype of response. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts uncached memory reads that have an out=
standing request. Returns the number of cycles until the response is receiv=
ed (i.e. XQ to XQ latency).",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.UC_RD.OUTSTANDING",
         "MSRIndex": "0x1a6",
         "MSRValue": "0x8000100000000000",
-        "PublicDescription": "Counts uncached memory reads that have an ou=
tstanding request. Returns the number of cycles until the response is recei=
ved (i.e. XQ to XQ latency). Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
     {
         "BriefDescription": "Counts uncached memory writes that have any t=
ype of response.",
         "Counter": "0,1,2,3",
-        "EventCode": "0XB7",
+        "EventCode": "0xB7",
         "EventName": "OCR.UC_WR.ANY_RESPONSE",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x200000010000",
-        "PublicDescription": "Counts uncached memory writes that have any =
type of response. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     }
diff --git a/tools/perf/pmu-events/arch/x86/snowridgex/uncore-io.json b/too=
ls/perf/pmu-events/arch/x86/snowridgex/uncore-io.json
index dff3c5a9f0d7..cfd03328bbcb 100644
--- a/tools/perf/pmu-events/arch/x86/snowridgex/uncore-io.json
+++ b/tools/perf/pmu-events/arch/x86/snowridgex/uncore-io.json
@@ -9,7 +9,6 @@
         "MetricExpr": "UNC_IIO_DATA_REQ_OF_CPU.MEM_READ.PART0 + UNC_IIO_DA=
TA_REQ_OF_CPU.MEM_READ.PART1 + UNC_IIO_DATA_REQ_OF_CPU.MEM_READ.PART2 + UNC=
_IIO_DATA_REQ_OF_CPU.MEM_READ.PART3",
         "MetricName": "LLC_MISSES.PCIE_READ",
         "PerPkg": "1",
-        "PortMask": "0x01",
         "PublicDescription": "Data requested of the CPU : Card reading fro=
m DRAM : Number of DWs (4 bytes) the card requests of the main die.    Incl=
udes all requests initiated by the Card, including reads and writes. : x16 =
card plugged in to Lane 0/1/2/3, Or x8 card plugged in to Lane 0/1, Or x4 c=
ard is plugged in to slot 0",
         "ScaleUnit": "4Bytes",
         "UMask": "0x4",
@@ -25,7 +24,6 @@
         "MetricExpr": "UNC_IIO_DATA_REQ_OF_CPU.MEM_WRITE.PART0 + UNC_IIO_D=
ATA_REQ_OF_CPU.MEM_WRITE.PART1 + UNC_IIO_DATA_REQ_OF_CPU.MEM_WRITE.PART2 + =
UNC_IIO_DATA_REQ_OF_CPU.MEM_WRITE.PART3",
         "MetricName": "LLC_MISSES.PCIE_WRITE",
         "PerPkg": "1",
-        "PortMask": "0x01",
         "PublicDescription": "Data requested of the CPU : Card writing to =
DRAM : Number of DWs (4 bytes) the card requests of the main die.    Includ=
es all requests initiated by the Card, including reads and writes. : x16 ca=
rd plugged in to Lane 0/1/2/3, Or x8 card plugged in to Lane 0/1, Or x4 car=
d is plugged in to slot 0",
         "ScaleUnit": "4Bytes",
         "UMask": "0x1",
--=20
2.56.1.915.g69d5ec7298-goog

