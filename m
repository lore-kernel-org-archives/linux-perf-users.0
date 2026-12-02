Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199730;
	b=clatPwfI3EiG5zxwXgdKwckcHxZ7XL0jlbOmSDx4Hl7xxyRj6E/jLFBgD11p1KO46yBv
	 pg079uRu+UthxZA+Aix+V9fuY1u6TqtwviOqnd3tY0IKxCCX2ZmcRu5dUgIiVOb8NhZdc
	 4u9qZ0yKA8yAt34xrxAf77JYLPYBnZzKMjNwqoMjMLpsQbaRgJWpjsSuKZaPWTPaBfz0Z
	 6y4tKgzHxOzEFfQAeF5tqUiIervoflhK9+YTCyL6STUET5Xkfzny1oMbi4VD6ZYcpN6sk
	 sHPxKkjMhVpm9y+N2XRi2yS3SfVVVQUG4A0LzCRTYm5ugEGEyC71E9j4+VR814QSIdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=sPlHAZKGsIqIewThCG+6/dhLHHLqzUbboWgmMna4TYo=;
	b=aQj+8LXgqmAKbXy0hk+Z/Uy7DOyN3w2RNxP1CeAlT3qjECnGrhBgfNmt/IS2PaeVWXre
	 jH6eAYSOSemMchwRg5ngX2rs1HcEtKGQPqcr3Xy3pqRiKRPs18R6tUQUG48lGKcV3xBH0
	 CstlSof4UdEiE4CFwjLES/Mn/Sj1WEI5x46vThNh3GBaPhObxLj5hHXYLaiKxPnsStaKX
	 lxXYz1JRp2ZKCvfFh6fzaU6JGcZ/7yZpoDClYb8LaeVlymYyZuB5tzCdDSwJYzzLsyvCk
	 HYIl282hmN4kW1T3bPzFvdxrHEAJsycyr0VuoCMRdHmJvN097RgmU3arrlSQ6/FrfiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=k5lrsqK1;
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF494606A322
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 08:22:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF494606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=k5lrsqK1
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b59dfe467eso3324971c88.1
        for <linux-perf-users@vger.kernel.org>; Wed, 02 Dec 2026 00:22:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796199728; x=1796804528; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sPlHAZKGsIqIewThCG+6/dhLHHLqzUbboWgmMna4TYo=;
        b=k5lrsqK1JYtKe7NyCi1/RjArFH2nk12MmwYenXatPbbOGTogWCtuigoZFfzFZi+yPw
         4qqsrYmX4dOZfSn7T+lUyymO4bry8a/ibepK3ggYfplH9I7MrVEcsxW3ki1alAM9irKW
         6OblNdLFb9c/j4JpLvgWWmlG7tT69lde3Npc3ZFPt9eNEdx5eZlzSrKG118KByVxUZv3
         mkKtKWH/8tB3XrZ4CWFr83y4wsA+x4Jvx24m5wSyIn1Nj/0+qozD3JfZYOInt13rzdOd
         FdJM/HriubitA9u2Tbrg7qvxF/dF2KvGFQhOxFtIgA80/AF9ra82WjrS1JyY8iZJoqqx
         BnpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199728; x=1796804528;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sPlHAZKGsIqIewThCG+6/dhLHHLqzUbboWgmMna4TYo=;
        b=owAnchK1v6QO+J+2bU9TzBJh4tskgoYvgh4g5VCah+pmINJYRDNog+CZ/gTgHllFUs
         X/12XwhXH/ktdXQKlwK7SOIjOUH+GqiEbBw5EwXYK13Hhu+KUdBUyVR3We6dDvZjaMwd
         X/JqLUoiqznhvwsGvp/Or0paUgotWYfhJvuxnKuyVrYkHKud9OUjSXbQE2ysF76G33ab
         wcewJ2+gnY7wGNp9T6gnlfO2oRpDVCiDvhFhMPRqxA1/WxBRy6lh4jweDefGk++3xktf
         msEF0ITBWehR6MKvF3CrW3osXmRdGWmthq7xoT6j8Nbz09XBHq7yJ0wSEtwbl8mZFqhD
         R7BA==
X-Forwarded-Encrypted: i=1; AL+hErEX5ShbGTCGYeCtIEQywSncBH7R/mIZNNhHUKI5ZVwVGs+RtSCqD8xPndLrf/Yb7+diOucQAIWIW8jpiILG11wA@vger.kernel.org
X-Gm-Message-State: APuU4Z9ikuCd5KO2wwbZszGqR0bPY4fFImoQayn9C7fvDp2z5Y5rLhy9
	nfvqe0LqJN1ZhjAz0Lk/bXl9hAcAEonVgq7AX2j9LXRejwZijaHu2YSBpHXsFlGS2JeNUX+FK4n
	sNt2DKRBLTg==
X-Received: from dli3-n1.prod.google.com ([2002:a05:7022:283:10b0:1b5:b9d1:d71a])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:4586:10b0:1a3:9936:d11e
 with SMTP id a92af1059eb24-1b558384bf2mr36657213c88.41.1796199727091; Wed, 02
 Dec 2026 00:22:07 -0800 (PST)
Date: Wed,  2 Dec 2026 00:21:05 -0800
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
Message-ID: <010f40ae4def2f0283b5c6af1104e277a0f2ec1d.1796199085.git.irogers@google.com>
Subject: [PATCH 14/36] perf vendor events intel: Update emeraldrapids events
 to 1.26 and TMA metrics to 5.32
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

The updated events were published in:

  https://github.com/intel/perfmon/commit/aa31284d94ce5cad8a61372d63655ac1b=
6a4754c

The updated TMA 5.32 metrics (TMA_Metrics-full.csv v5.3-full / 5.320-full)
were published in:

  https://github.com/intel/perfmon/commit/3f0091830d5ec3c1cac94f8c576594a3e=
fb5375f
  https://github.com/intel/perfmon/commit/e4e1b41d06c3bf197bd8e60484b43e02f=
bc20b67

Re-generate emeraldrapids events and metrics with create_perf_json.py:

- Drop bogus Available PDIST counters text from non-precise events.
- Drop zero-valued PortMask/FCMask fields from uncore events.
- Use aggr_nr() in uncore frequency/occupancy metric expressions.
- Filter TMA Related metrics and Sample-with references to available
  events/metrics.
- Prune unused metric groups from metricgroups.json.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 .../arch/x86/emeraldrapids/cache.json         | 38 --------
 .../arch/x86/emeraldrapids/emr-metrics.json   | 75 ++++++++--------
 .../arch/x86/emeraldrapids/memory.json        | 29 +-----
 .../arch/x86/emeraldrapids/metricgroups.json  |  3 -
 .../arch/x86/emeraldrapids/other.json         |  1 -
 .../arch/x86/emeraldrapids/uncore-cache.json  | 51 +++--------
 .../emeraldrapids/uncore-interconnect.json    | 62 +++++++------
 .../arch/x86/emeraldrapids/uncore-io.json     | 70 ++++++++-------
 .../arch/x86/emeraldrapids/uncore-memory.json | 90 -------------------
 tools/perf/pmu-events/arch/x86/mapfile.csv    |  2 +-
 10 files changed, 121 insertions(+), 300 deletions(-)

diff --git a/tools/perf/pmu-events/arch/x86/emeraldrapids/cache.json b/tool=
s/perf/pmu-events/arch/x86/emeraldrapids/cache.json
index fc1be5b2bff2..bb7223e79a03 100644
--- a/tools/perf/pmu-events/arch/x86/emeraldrapids/cache.json
+++ b/tools/perf/pmu-events/arch/x86/emeraldrapids/cache.json
@@ -668,7 +668,6 @@
         "EventName": "OCR.DEMAND_CODE_RD.ANY_RESPONSE",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x10004",
-        "PublicDescription": "Counts demand instruction fetches and L1 ins=
truction cache prefetches that have any type of response. Available PDIST c=
ounters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -679,7 +678,6 @@
         "EventName": "OCR.DEMAND_CODE_RD.L3_HIT",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x3F803C0004",
-        "PublicDescription": "Counts demand instruction fetches and L1 ins=
truction cache prefetches that hit in the L3 or were snooped from another c=
ore's caches on the same socket. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -690,7 +688,6 @@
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
@@ -701,7 +698,6 @@
         "EventName": "OCR.DEMAND_CODE_RD.SNC_CACHE.HITM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x1008000004",
-        "PublicDescription": "Counts demand instruction fetches and L1 ins=
truction cache prefetches that hit a modified line in a distant L3 Cache or=
 were snooped from a distant core's L1/L2 caches on this socket when the sy=
stem is in SNC (sub-NUMA cluster) mode. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -712,7 +708,6 @@
         "EventName": "OCR.DEMAND_CODE_RD.SNC_CACHE.HIT_WITH_FWD",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x808000004",
-        "PublicDescription": "Counts demand instruction fetches and L1 ins=
truction cache prefetches that either hit a non-modified line in a distant =
L3 Cache or were snooped from a distant core's L1/L2 caches on this socket =
when the system is in SNC (sub-NUMA cluster) mode. Available PDIST counters=
: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -723,7 +718,6 @@
         "EventName": "OCR.DEMAND_DATA_RD.ANY_RESPONSE",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x10001",
-        "PublicDescription": "Counts demand data reads that have any type =
of response. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -734,7 +728,6 @@
         "EventName": "OCR.DEMAND_DATA_RD.L3_HIT",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x3F803C0001",
-        "PublicDescription": "Counts demand data reads that hit in the L3 =
or were snooped from another core's caches on the same socket. Available PD=
IST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -745,7 +738,6 @@
         "EventName": "OCR.DEMAND_DATA_RD.L3_HIT.SNOOP_HITM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x10003C0001",
-        "PublicDescription": "Counts demand data reads that resulted in a =
snoop hit a modified line in another core's caches which forwarded the data=
. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -756,7 +748,6 @@
         "EventName": "OCR.DEMAND_DATA_RD.L3_HIT.SNOOP_HIT_NO_FWD",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x4003C0001",
-        "PublicDescription": "Counts demand data reads that resulted in a =
snoop that hit in another core, which did not forward the data. Available P=
DIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -767,7 +758,6 @@
         "EventName": "OCR.DEMAND_DATA_RD.L3_HIT.SNOOP_HIT_WITH_FWD",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x8003C0001",
-        "PublicDescription": "Counts demand data reads that resulted in a =
snoop hit in another core's caches which forwarded the unmodified data to t=
he requesting core. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -778,7 +768,6 @@
         "EventName": "OCR.DEMAND_DATA_RD.REMOTE_CACHE.SNOOP_HITM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x1030000001",
-        "PublicDescription": "Counts demand data reads that were supplied =
by a cache on a remote socket where a snoop hit a modified line in another =
core's caches which forwarded the data. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -789,7 +778,6 @@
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
@@ -800,7 +788,6 @@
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
@@ -811,7 +798,6 @@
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
@@ -822,7 +808,6 @@
         "EventName": "OCR.DEMAND_RFO.ANY_RESPONSE",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x3F3FFC0002",
-        "PublicDescription": "Counts demand reads for ownership (RFO) requ=
ests and software prefetches for exclusive ownership (PREFETCHW) that have =
any type of response. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -833,7 +818,6 @@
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
@@ -844,7 +828,6 @@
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
@@ -855,7 +838,6 @@
         "EventName": "OCR.DEMAND_RFO.SNC_CACHE.HITM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x1008000002",
-        "PublicDescription": "Counts demand reads for ownership (RFO) requ=
ests and software prefetches for exclusive ownership (PREFETCHW) that hit a=
 modified line in a distant L3 Cache or were snooped from a distant core's =
L1/L2 caches on this socket when the system is in SNC (sub-NUMA cluster) mo=
de. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -866,7 +848,6 @@
         "EventName": "OCR.DEMAND_RFO.SNC_CACHE.HIT_WITH_FWD",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x808000002",
-        "PublicDescription": "Counts demand reads for ownership (RFO) requ=
ests and software prefetches for exclusive ownership (PREFETCHW) that eithe=
r hit a non-modified line in a distant L3 Cache or were snooped from a dist=
ant core's L1/L2 caches on this socket when the system is in SNC (sub-NUMA =
cluster) mode. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -877,7 +858,6 @@
         "EventName": "OCR.HWPF_L1D.ANY_RESPONSE",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x10400",
-        "PublicDescription": "Counts data load hardware prefetch requests =
to the L1 data cache that have any type of response. Available PDIST counte=
rs: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -888,7 +868,6 @@
         "EventName": "OCR.HWPF_L2.ANY_RESPONSE",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x10070",
-        "PublicDescription": "Counts hardware prefetches (which bring data=
 to L2) that have any type of response. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -899,7 +878,6 @@
         "EventName": "OCR.HWPF_L3.ANY_RESPONSE",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x12380",
-        "PublicDescription": "Counts hardware prefetches to the L3 only th=
at have any type of response. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -910,7 +888,6 @@
         "EventName": "OCR.HWPF_L3.L3_HIT",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x80082380",
-        "PublicDescription": "Counts hardware prefetches to the L3 only th=
at hit in the L3 or were snooped from another core's caches on the same soc=
ket. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -921,7 +898,6 @@
         "EventName": "OCR.HWPF_L3.REMOTE",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x90002380",
-        "PublicDescription": "Counts hardware prefetches to the L3 only th=
at were not supplied by the local socket's L1, L2, or L3 caches and the cac=
heline was homed in a remote socket. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -932,7 +908,6 @@
         "EventName": "OCR.MODIFIED_WRITE.ANY_RESPONSE",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x10808",
-        "PublicDescription": "Counts writebacks of modified cachelines and=
 streaming stores that have any type of response. Available PDIST counters:=
 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -943,7 +918,6 @@
         "EventName": "OCR.READS_TO_CORE.ANY_RESPONSE",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x3F3FFC4477",
-        "PublicDescription": "Counts all (cacheable) data read, code read =
and RFO requests including demands and prefetches to the core caches (L1 or=
 L2) that have any type of response. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -954,7 +928,6 @@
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
@@ -965,7 +938,6 @@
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
@@ -976,7 +948,6 @@
         "EventName": "OCR.READS_TO_CORE.L3_HIT.SNOOP_HIT_NO_FWD",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x4003C4477",
-        "PublicDescription": "Counts all (cacheable) data read, code read =
and RFO requests including demands and prefetches to the core caches (L1 or=
 L2) that resulted in a snoop that hit in another core, which did not forwa=
rd the data. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -987,7 +958,6 @@
         "EventName": "OCR.READS_TO_CORE.L3_HIT.SNOOP_HIT_WITH_FWD",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x8003C4477",
-        "PublicDescription": "Counts all (cacheable) data read, code read =
and RFO requests including demands and prefetches to the core caches (L1 or=
 L2) that resulted in a snoop hit in another core's caches which forwarded =
the unmodified data to the requesting core. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -998,7 +968,6 @@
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
@@ -1009,7 +978,6 @@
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
@@ -1020,7 +988,6 @@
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
@@ -1031,7 +998,6 @@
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
@@ -1042,7 +1008,6 @@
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
@@ -1053,7 +1018,6 @@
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
@@ -1064,7 +1028,6 @@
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
@@ -1075,7 +1038,6 @@
         "EventName": "OCR.STREAMING_WR.L3_HIT",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x80080800",
-        "PublicDescription": "Counts streaming stores that hit in the L3 o=
r were snooped from another core's caches on the same socket. Available PDI=
ST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
diff --git a/tools/perf/pmu-events/arch/x86/emeraldrapids/emr-metrics.json =
b/tools/perf/pmu-events/arch/x86/emeraldrapids/emr-metrics.json
index e00e32e71691..e0f9086dc945 100644
--- a/tools/perf/pmu-events/arch/x86/emeraldrapids/emr-metrics.json
+++ b/tools/perf/pmu-events/arch/x86/emeraldrapids/emr-metrics.json
@@ -41,13 +41,13 @@
     },
     {
         "BriefDescription": "The average number of cores that are in cstat=
e C0 as observed by the power control unit (PCU)",
-        "MetricExpr": "UNC_P_POWER_STATE_OCCUPANCY_CORES_C0 / UNC_P_CLOCKT=
ICKS * #num_packages",
+        "MetricExpr": "UNC_P_POWER_STATE_OCCUPANCY_CORES_C0 / UNC_P_CLOCKT=
ICKS * aggr_nr(UNC_P_CLOCKTICKS)",
         "MetricGroup": "cpu_cstate",
         "MetricName": "cpu_cstate_c0"
     },
     {
         "BriefDescription": "The average number of cores are in cstate C6 =
as observed by the power control unit (PCU)",
-        "MetricExpr": "UNC_P_POWER_STATE_OCCUPANCY_CORES_C6 / UNC_P_CLOCKT=
ICKS * #num_packages",
+        "MetricExpr": "UNC_P_POWER_STATE_OCCUPANCY_CORES_C6 / UNC_P_CLOCKT=
ICKS * aggr_nr(UNC_P_CLOCKTICKS)",
         "MetricGroup": "cpu_cstate",
         "MetricName": "cpu_cstate_c6"
     },
@@ -232,25 +232,25 @@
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
@@ -435,7 +435,7 @@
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
@@ -443,7 +443,7 @@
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
@@ -549,7 +549,7 @@
         "MetricGroup": "TopdownL4;tma_L4_group;tma_microcode_sequencer_gro=
up",
         "MetricName": "tma_cisc",
         "MetricThreshold": "tma_cisc > 0.1 & (tma_microcode_sequencer > 0.=
05 & tma_heavy_operations > 0.1)",
-        "PublicDescription": "This metric estimates fraction of cycles the=
 CPU retired uops originated from CISC (complex instruction set computer) i=
nstruction. A CISC instruction has multiple uops that are required to perfo=
rm the instruction's functionality as in the case of read-modify-write as a=
n example. Since these instructions require multiple uops they may or may n=
ot imply sub-optimal use of machine resources.",
+        "PublicDescription": "This metric estimates fraction of cycles the=
 CPU retired uops originated from CISC (complex instruction set computer) i=
nstruction. A CISC instruction has multiple uops that are required to perfo=
rm the instruction's functionality as in the case of read-modify-write as a=
n example. Since these instructions require multiple uops they may or may n=
ot imply sub-optimal use of machine resources. Sample with: FRONTEND_RETIRE=
D.MS_FLOWS",
         "ScaleUnit": "100%"
     },
     {
@@ -654,7 +654,7 @@
         "MetricGroup": "BvCB;TopdownL3;tma_L3_group;tma_core_bound_group",
         "MetricName": "tma_divider",
         "MetricThreshold": "tma_divider > 0.2 & (tma_core_bound > 0.1 & tm=
a_backend_bound > 0.2)",
-        "PublicDescription": "This metric represents fraction of cycles wh=
ere the Divider unit was active. Divide and square root instructions are pe=
rformed by the Divider unit and can take considerably longer latency than i=
nteger or Floating Point addition; subtraction; or multiplication. Sample w=
ith: ARITH.DIV_ACTIVE",
+        "PublicDescription": "This metric represents fraction of cycles wh=
ere the Divider unit was active. Divide and square root instructions are pe=
rformed by the Divider unit and can take considerably longer latency than i=
nteger or Floating Point addition; subtraction; or multiplication. Sample w=
ith: ARITH.DIVIDER_ACTIVE",
         "ScaleUnit": "100%"
     },
     {
@@ -708,7 +708,7 @@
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
@@ -748,7 +748,7 @@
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
@@ -774,7 +774,7 @@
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
@@ -783,7 +783,7 @@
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
@@ -792,7 +792,7 @@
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
@@ -801,7 +801,7 @@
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
@@ -810,7 +810,7 @@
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
@@ -925,12 +925,11 @@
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
@@ -1395,14 +1394,14 @@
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
@@ -1517,7 +1516,7 @@
         "MetricExpr": "64 * (UNC_M_CAS_COUNT.RD + UNC_M_CAS_COUNT.WR) / 1e=
9 / tma_info_system_time",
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
@@ -1619,6 +1618,12 @@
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
@@ -1699,7 +1704,7 @@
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
@@ -1708,7 +1713,7 @@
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
@@ -1855,7 +1860,7 @@
     {
         "BriefDescription": "This metric estimates fraction of cycles whil=
e the memory subsystem was handling loads from local memory",
         "MetricExpr": "72 * tma_info_system_core_frequency * MEM_LOAD_L3_M=
ISS_RETIRED.LOCAL_DRAM * (1 + MEM_LOAD_RETIRED.FB_HIT / MEM_LOAD_RETIRED.L1=
_MISS / 2) / tma_info_thread_clks",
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
@@ -1896,7 +1901,7 @@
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
@@ -1985,7 +1990,7 @@
         "MetricGroup": "FetchLat;MicroSeq;TopdownL3;tma_L3_group;tma_fetch=
_latency_group;tma_issueMC;tma_issueMS;tma_issueMV;tma_issueSO",
         "MetricName": "tma_ms_switches",
         "MetricThreshold": "tma_ms_switches > 0.05 & (tma_fetch_latency > =
0.1 & tma_frontend_bound > 0.15)",
-        "PublicDescription": "This metric estimates the fraction of cycles=
 when the CPU was stalled due to switches of uop delivery to the Microcode =
Sequencer (MS). Commonly used instructions are optimized for delivery by th=
e DSB (decoded i-cache) or MITE (legacy instruction decode) pipelines. Cert=
ain operations cannot be handled natively by the execution pipeline; and mu=
st be performed by microcode (small programs injected into the execution st=
ream). Switching to the MS too often can negatively impact performance. The=
 MS is designated to deliver long uop flows required by CISC instructions l=
ike CPUID; or uncommon conditions like Floating Point Assists when dealing =
with Denormals. Sample with: IDQ.MS_SWITCHES. Related metrics: tma_bottlene=
ck_irregular_overhead, tma_clears_resteers, tma_info_inst_mix_vectormixpki,=
 tma_l1_bound, tma_machine_clears, tma_microcode_sequencer, tma_mixing_vect=
ors, tma_serializing_operation",
+        "PublicDescription": "This metric estimates the fraction of cycles=
 when the CPU was stalled due to switches of uop delivery to the Microcode =
Sequencer (MS). Commonly used instructions are optimized for delivery by th=
e DSB (decoded i-cache) or MITE (legacy instruction decode) pipelines. Cert=
ain operations cannot be handled natively by the execution pipeline; and mu=
st be performed by microcode (small programs injected into the execution st=
ream). Switching to the MS too often can negatively impact performance. The=
 MS is designated to deliver long uop flows required by CISC instructions l=
ike CPUID; or uncommon conditions like Floating Point Assists when dealing =
with Denormals. Sample with: FRONTEND_RETIRED.MS_FLOWS. Related metrics: tm=
a_bottleneck_irregular_overhead, tma_clears_resteers, tma_info_inst_mix_vec=
tormixpki, tma_l1_bound, tma_machine_clears, tma_microcode_sequencer, tma_m=
ixing_vectors, tma_serializing_operation",
         "ScaleUnit": "100%"
     },
     {
@@ -2047,7 +2052,7 @@
         "MetricGroup": "Compute;TopdownL6;tma_L6_group;tma_alu_op_utilizat=
ion_group;tma_issue2P",
         "MetricName": "tma_port_0",
         "MetricThreshold": "tma_port_0 > 0.6",
-        "PublicDescription": "This metric represents Core fraction of cycl=
es CPU dispatched uops on execution port 0 ([SNB+] ALU; [HSW+] ALU and 2nd =
branch). Related metrics: tma_fp_scalar, tma_fp_vector, tma_fp_vector_128b,=
 tma_fp_vector_256b, tma_fp_vector_512b, tma_int_vector_128b, tma_int_vecto=
r_256b, tma_port_1, tma_port_5, tma_port_6, tma_ports_utilized_2",
+        "PublicDescription": "This metric represents Core fraction of cycl=
es CPU dispatched uops on execution port 0 ([SNB+] ALU; [HSW+] ALU and 2nd =
branch). Sample with: UOPS_DISPATCHED.PORT_0. Related metrics: tma_fp_scala=
r, tma_fp_vector, tma_fp_vector_128b, tma_fp_vector_256b, tma_fp_vector_512=
b, tma_int_vector_128b, tma_int_vector_256b, tma_port_1, tma_port_6, tma_po=
rts_utilized_2",
         "ScaleUnit": "100%"
     },
     {
@@ -2056,7 +2061,7 @@
         "MetricGroup": "TopdownL6;tma_L6_group;tma_alu_op_utilization_grou=
p;tma_issue2P",
         "MetricName": "tma_port_1",
         "MetricThreshold": "tma_port_1 > 0.6",
-        "PublicDescription": "This metric represents Core fraction of cycl=
es CPU dispatched uops on execution port 1 (ALU). Related metrics: tma_fp_s=
calar, tma_fp_vector, tma_fp_vector_128b, tma_fp_vector_256b, tma_fp_vector=
_512b, tma_int_vector_128b, tma_int_vector_256b, tma_port_0, tma_port_5, tm=
a_port_6, tma_ports_utilized_2",
+        "PublicDescription": "This metric represents Core fraction of cycl=
es CPU dispatched uops on execution port 1 (ALU). Sample with: UOPS_DISPATC=
HED.PORT_1. Related metrics: tma_fp_scalar, tma_fp_vector, tma_fp_vector_12=
8b, tma_fp_vector_256b, tma_fp_vector_512b, tma_int_vector_128b, tma_int_ve=
ctor_256b, tma_port_0, tma_port_6, tma_ports_utilized_2",
         "ScaleUnit": "100%"
     },
     {
@@ -2065,7 +2070,7 @@
         "MetricGroup": "TopdownL6;tma_L6_group;tma_alu_op_utilization_grou=
p;tma_issue2P",
         "MetricName": "tma_port_6",
         "MetricThreshold": "tma_port_6 > 0.6",
-        "PublicDescription": "This metric represents Core fraction of cycl=
es CPU dispatched uops on execution port 6 ([HSW+] Primary Branch and simpl=
e ALU). Related metrics: tma_fp_scalar, tma_fp_vector, tma_fp_vector_128b, =
tma_fp_vector_256b, tma_fp_vector_512b, tma_int_vector_128b, tma_int_vector=
_256b, tma_port_0, tma_port_1, tma_port_5, tma_ports_utilized_2",
+        "PublicDescription": "This metric represents Core fraction of cycl=
es CPU dispatched uops on execution port 6 ([HSW+] Primary Branch and simpl=
e ALU). Sample with: UOPS_DISPATCHED.PORT_1. Related metrics: tma_fp_scalar=
, tma_fp_vector, tma_fp_vector_128b, tma_fp_vector_256b, tma_fp_vector_512b=
, tma_int_vector_128b, tma_int_vector_256b, tma_port_0, tma_port_1, tma_por=
ts_utilized_2",
         "ScaleUnit": "100%"
     },
     {
@@ -2104,7 +2109,7 @@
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
@@ -2187,7 +2192,7 @@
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
@@ -2196,7 +2201,7 @@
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
@@ -2304,7 +2309,7 @@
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
diff --git a/tools/perf/pmu-events/arch/x86/emeraldrapids/memory.json b/too=
ls/perf/pmu-events/arch/x86/emeraldrapids/memory.json
index 93effd1d69a2..a1147ae89f2a 100644
--- a/tools/perf/pmu-events/arch/x86/emeraldrapids/memory.json
+++ b/tools/perf/pmu-events/arch/x86/emeraldrapids/memory.json
@@ -13,7 +13,7 @@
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
         "UMask": "0x2"
     },
@@ -215,7 +215,6 @@
         "EventName": "OCR.DEMAND_CODE_RD.DRAM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x73C000004",
-        "PublicDescription": "Counts demand instruction fetches and L1 ins=
truction cache prefetches that were supplied by DRAM. Available PDIST count=
ers: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -226,7 +225,6 @@
         "EventName": "OCR.DEMAND_CODE_RD.L3_MISS",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x3FBFC00004",
-        "PublicDescription": "Counts demand instruction fetches and L1 ins=
truction cache prefetches that were not supplied by the local socket's L1, =
L2, or L3 caches. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -237,7 +235,6 @@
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
@@ -248,7 +245,6 @@
         "EventName": "OCR.DEMAND_CODE_RD.SNC_DRAM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x708000004",
-        "PublicDescription": "Counts demand instruction fetches and L1 ins=
truction cache prefetches that were supplied by DRAM on a distant memory co=
ntroller of this socket when the system is in SNC (sub-NUMA cluster) mode. =
Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -259,7 +255,6 @@
         "EventName": "OCR.DEMAND_DATA_RD.DRAM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x73C000001",
-        "PublicDescription": "Counts demand data reads that were supplied =
by DRAM. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -270,7 +265,6 @@
         "EventName": "OCR.DEMAND_DATA_RD.L3_MISS",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x3FBFC00001",
-        "PublicDescription": "Counts demand data reads that were not suppl=
ied by the local socket's L1, L2, or L3 caches. Available PDIST counters: 0=
",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -281,7 +275,6 @@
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
@@ -292,7 +285,6 @@
         "EventName": "OCR.DEMAND_DATA_RD.REMOTE_DRAM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x730000001",
-        "PublicDescription": "Counts demand data reads that were supplied =
by DRAM attached to another socket. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -303,7 +295,6 @@
         "EventName": "OCR.DEMAND_DATA_RD.SNC_DRAM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x708000001",
-        "PublicDescription": "Counts demand data reads that were supplied =
by DRAM on a distant memory controller of this socket when the system is in=
 SNC (sub-NUMA cluster) mode. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -314,7 +305,6 @@
         "EventName": "OCR.DEMAND_RFO.DRAM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x73C000002",
-        "PublicDescription": "Counts demand reads for ownership (RFO) requ=
ests and software prefetches for exclusive ownership (PREFETCHW) that were =
supplied by DRAM. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -325,7 +315,6 @@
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
@@ -336,7 +325,6 @@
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
@@ -347,7 +335,6 @@
         "EventName": "OCR.DEMAND_RFO.SNC_DRAM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x708000002",
-        "PublicDescription": "Counts demand reads for ownership (RFO) requ=
ests and software prefetches for exclusive ownership (PREFETCHW) that were =
supplied by DRAM on a distant memory controller of this socket when the sys=
tem is in SNC (sub-NUMA cluster) mode. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -358,7 +345,6 @@
         "EventName": "OCR.HWPF_L3.L3_MISS",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x94002380",
-        "PublicDescription": "Counts hardware prefetches to the L3 only th=
at missed the local socket's L1, L2, and L3 caches. Available PDIST counter=
s: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -369,7 +355,6 @@
         "EventName": "OCR.HWPF_L3.L3_MISS_LOCAL",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x84002380",
-        "PublicDescription": "Counts hardware prefetches to the L3 only th=
at were not supplied by the local socket's L1, L2, or L3 caches and the cac=
heline is homed locally. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -380,7 +365,6 @@
         "EventName": "OCR.READS_TO_CORE.DRAM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x73C004477",
-        "PublicDescription": "Counts all (cacheable) data read, code read =
and RFO requests including demands and prefetches to the core caches (L1 or=
 L2) that were supplied by DRAM. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -391,7 +375,6 @@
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
@@ -402,7 +385,6 @@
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
@@ -413,7 +395,6 @@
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
@@ -424,7 +405,6 @@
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
@@ -435,7 +415,6 @@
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
@@ -446,7 +425,6 @@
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
@@ -457,7 +435,6 @@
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
@@ -468,7 +445,6 @@
         "EventName": "OCR.READS_TO_CORE.SNC_DRAM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x708004477",
-        "PublicDescription": "Counts all (cacheable) data read, code read =
and RFO requests including demands and prefetches to the core caches (L1 or=
 L2) that were supplied by DRAM on a distant memory controller of this sock=
et when the system is in SNC (sub-NUMA cluster) mode. Available PDIST count=
ers: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -479,7 +455,6 @@
         "EventName": "OCR.STREAMING_WR.L3_MISS",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x94000800",
-        "PublicDescription": "Counts streaming stores that missed the loca=
l socket's L1, L2, and L3 caches. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -490,7 +465,6 @@
         "EventName": "OCR.STREAMING_WR.L3_MISS_LOCAL",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x84000800",
-        "PublicDescription": "Counts streaming stores that were not suppli=
ed by the local socket's L1, L2, or L3 caches and the cacheline is homed lo=
cally. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -501,7 +475,6 @@
         "EventName": "OCR.WRITE_ESTIMATE.MEMORY",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0xFBFF80822",
-        "PublicDescription": "Counts Demand RFOs, ItoM's, PREFECTHW's, Har=
dware RFO Prefetches to the L1/L2 and Streaming stores that likely resulted=
 in a store to Memory (DRAM or PMM) Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
diff --git a/tools/perf/pmu-events/arch/x86/emeraldrapids/metricgroups.json=
 b/tools/perf/pmu-events/arch/x86/emeraldrapids/metricgroups.json
index b5f601991e9d..d22d8cdcbd1e 100644
--- a/tools/perf/pmu-events/arch/x86/emeraldrapids/metricgroups.json
+++ b/tools/perf/pmu-events/arch/x86/emeraldrapids/metricgroups.json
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
diff --git a/tools/perf/pmu-events/arch/x86/emeraldrapids/other.json b/tool=
s/perf/pmu-events/arch/x86/emeraldrapids/other.json
index 4ded9b0499c3..41b14406f3a8 100644
--- a/tools/perf/pmu-events/arch/x86/emeraldrapids/other.json
+++ b/tools/perf/pmu-events/arch/x86/emeraldrapids/other.json
@@ -48,7 +48,6 @@
         "EventName": "OCR.STREAMING_WR.ANY_RESPONSE",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x10800",
-        "PublicDescription": "Counts streaming stores that have any type o=
f response. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
diff --git a/tools/perf/pmu-events/arch/x86/emeraldrapids/uncore-cache.json=
 b/tools/perf/pmu-events/arch/x86/emeraldrapids/uncore-cache.json
index 8549ab2cb7ae..f1409d53fe53 100644
--- a/tools/perf/pmu-events/arch/x86/emeraldrapids/uncore-cache.json
+++ b/tools/perf/pmu-events/arch/x86/emeraldrapids/uncore-cache.json
@@ -322,6 +322,17 @@
         "UMask": "0x8",
         "Unit": "CHA"
     },
+    {
+        "BriefDescription": "Distress signal asserted : Vertical",
+        "Counter": "0,1,2,3",
+        "EventCode": "0xaf",
+        "EventName": "UNC_CHA_DISTRESS_ASSERTED.VERT",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "Distress signal asserted : Vertical : Counts=
 the number of cycles either the local or incoming distress signals are ass=
erted. : If IRQ egress is full, then agents will throttle outgoing AD IDI t=
ransactions",
+        "UMask": "0x1",
+        "Unit": "CHA"
+    },
     {
         "BriefDescription": "Egress Blocking due to Ordering requirements =
: Down",
         "Counter": "0,1,2,3",
@@ -3896,7 +3907,6 @@
         "EventName": "UNC_CHA_TOR_INSERTS.IA_HIT_CXL_ACC_LOCAL",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x10c0008101",
         "Unit": "CHA"
     },
@@ -4170,7 +4180,6 @@
         "EventName": "UNC_CHA_TOR_INSERTS.IA_MISS_CXL_ACC_LOCAL",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x10c0008201",
         "Unit": "CHA"
     },
@@ -4222,7 +4231,6 @@
         "EventName": "UNC_CHA_TOR_INSERTS.IA_MISS_DRD_CXL_ACC_LOCAL",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x10c8168201",
         "Unit": "CHA"
     },
@@ -4233,7 +4241,6 @@
         "EventName": "UNC_CHA_TOR_INSERTS.IA_MISS_DRD_CXL_EXP_LOCAL",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x20c8168201",
         "Unit": "CHA"
     },
@@ -4295,7 +4302,6 @@
         "EventName": "UNC_CHA_TOR_INSERTS.IA_MISS_DRD_OPT_CXL_ACC_LOCAL",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x10c8268201",
         "Unit": "CHA"
     },
@@ -4317,7 +4323,6 @@
         "EventName": "UNC_CHA_TOR_INSERTS.IA_MISS_DRD_OPT_PREF_CXL_ACC_LOC=
AL",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x10c8a68201",
         "Unit": "CHA"
     },
@@ -4358,7 +4363,6 @@
         "EventName": "UNC_CHA_TOR_INSERTS.IA_MISS_DRD_PREF_CXL_ACC_LOCAL",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x10c8968201",
         "Unit": "CHA"
     },
@@ -4369,7 +4373,6 @@
         "EventName": "UNC_CHA_TOR_INSERTS.IA_MISS_DRD_PREF_CXL_EXP_LOCAL",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x20c8968201",
         "Unit": "CHA"
     },
@@ -4548,7 +4551,6 @@
         "EventName": "UNC_CHA_TOR_INSERTS.IA_MISS_LLCPREFDATA_CXL_ACC_LOCA=
L",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x10ccd68201",
         "Unit": "CHA"
     },
@@ -4559,7 +4561,6 @@
         "EventName": "UNC_CHA_TOR_INSERTS.IA_MISS_LLCPREFDATA_CXL_EXP_LOCA=
L",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x20ccd68201",
         "Unit": "CHA"
     },
@@ -4590,7 +4591,6 @@
         "EventName": "UNC_CHA_TOR_INSERTS.IA_MISS_LLCPREFRFO_CXL_ACC_LOCAL=
",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x10c8868201",
         "Unit": "CHA"
     },
@@ -4601,7 +4601,6 @@
         "EventName": "UNC_CHA_TOR_INSERTS.IA_MISS_LLCPREFRFO_CXL_EXP_LOCAL=
",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x20c8868201",
         "Unit": "CHA"
     },
@@ -4730,7 +4729,6 @@
         "EventName": "UNC_CHA_TOR_INSERTS.IA_MISS_RFO_CXL_ACC_LOCAL",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x10c8068201",
         "Unit": "CHA"
     },
@@ -4741,7 +4739,6 @@
         "EventName": "UNC_CHA_TOR_INSERTS.IA_MISS_RFO_CXL_EXP_LOCAL",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x20c8068201",
         "Unit": "CHA"
     },
@@ -4782,7 +4779,6 @@
         "EventName": "UNC_CHA_TOR_INSERTS.IA_MISS_RFO_PREF_CXL_ACC_LOCAL",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x10ccc68201",
         "Unit": "CHA"
     },
@@ -4793,7 +4789,6 @@
         "EventName": "UNC_CHA_TOR_INSERTS.IA_MISS_RFO_PREF_CXL_EXP_LOCAL",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x20ccc68201",
         "Unit": "CHA"
     },
@@ -5689,9 +5684,7 @@
         "EventCode": "0x36",
         "EventName": "UNC_CHA_TOR_OCCUPANCY.IA_DRDPTE",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "PublicDescription": "TOR Occupancy : DRdPte issued by iA Cores du=
e to a page walk : For each cycle, this event accumulates the number of val=
id entries in the TOR that match qualifications specified by the subevent. =
    Does not include addressless requests such as locks and interrupts.",
         "UMask": "0xc837ff01",
         "Unit": "CHA"
@@ -5775,7 +5768,6 @@
         "EventName": "UNC_CHA_TOR_OCCUPANCY.IA_HIT_CXL_ACC_LOCAL",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x10c0008101",
         "Unit": "CHA"
     },
@@ -5795,9 +5787,7 @@
         "EventCode": "0x36",
         "EventName": "UNC_CHA_TOR_OCCUPANCY.IA_HIT_DRDPTE",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "PublicDescription": "TOR Occupancy : DRdPte issued by iA Cores du=
e to a page walk that hit the LLC : For each cycle, this event accumulates =
the number of valid entries in the TOR that match qualifications specified =
by the subevent.     Does not include addressless requests such as locks an=
d interrupts.",
         "UMask": "0xc837fd01",
         "Unit": "CHA"
@@ -6052,7 +6042,6 @@
         "EventName": "UNC_CHA_TOR_OCCUPANCY.IA_MISS_CXL_ACC_LOCAL",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x10c0008201",
         "Unit": "CHA"
     },
@@ -6082,9 +6071,7 @@
         "EventCode": "0x36",
         "EventName": "UNC_CHA_TOR_OCCUPANCY.IA_MISS_DRDPTE",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "PublicDescription": "TOR Occupancy : DRdPte issued by iA Cores du=
e to a page walk that missed the LLC : For each cycle, this event accumulat=
es the number of valid entries in the TOR that match qualifications specifi=
ed by the subevent.     Does not include addressless requests such as locks=
 and interrupts.",
         "UMask": "0xc837fe01",
         "Unit": "CHA"
@@ -6106,7 +6093,6 @@
         "EventName": "UNC_CHA_TOR_OCCUPANCY.IA_MISS_DRD_CXL_ACC_LOCAL",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x10c8168201",
         "Unit": "CHA"
     },
@@ -6117,7 +6103,6 @@
         "EventName": "UNC_CHA_TOR_OCCUPANCY.IA_MISS_DRD_CXL_EXP_LOCAL",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x20c8168201",
         "Unit": "CHA"
     },
@@ -6179,7 +6164,6 @@
         "EventName": "UNC_CHA_TOR_OCCUPANCY.IA_MISS_DRD_OPT_CXL_ACC_LOCAL"=
,
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x10c8268201",
         "Unit": "CHA"
     },
@@ -6201,7 +6185,6 @@
         "EventName": "UNC_CHA_TOR_OCCUPANCY.IA_MISS_DRD_OPT_PREF_CXL_ACC_L=
OCAL",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x10c8a68201",
         "Unit": "CHA"
     },
@@ -6242,7 +6225,6 @@
         "EventName": "UNC_CHA_TOR_OCCUPANCY.IA_MISS_DRD_PREF_CXL_ACC_LOCAL=
",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x10c8968201",
         "Unit": "CHA"
     },
@@ -6253,7 +6235,6 @@
         "EventName": "UNC_CHA_TOR_OCCUPANCY.IA_MISS_DRD_PREF_CXL_EXP_LOCAL=
",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x20c8968201",
         "Unit": "CHA"
     },
@@ -6433,7 +6414,6 @@
         "EventName": "UNC_CHA_TOR_OCCUPANCY.IA_MISS_LLCPREFDATA_CXL_ACC_LO=
CAL",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x10ccd68201",
         "Unit": "CHA"
     },
@@ -6444,7 +6424,6 @@
         "EventName": "UNC_CHA_TOR_OCCUPANCY.IA_MISS_LLCPREFDATA_CXL_EXP_LO=
CAL",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x20ccd68201",
         "Unit": "CHA"
     },
@@ -6475,7 +6454,6 @@
         "EventName": "UNC_CHA_TOR_OCCUPANCY.IA_MISS_LLCPREFRFO_CXL_ACC_LOC=
AL",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x10c8868201",
         "Unit": "CHA"
     },
@@ -6486,7 +6464,6 @@
         "EventName": "UNC_CHA_TOR_OCCUPANCY.IA_MISS_LLCPREFRFO_CXL_EXP_LOC=
AL",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x20c8868201",
         "Unit": "CHA"
     },
@@ -6615,7 +6592,6 @@
         "EventName": "UNC_CHA_TOR_OCCUPANCY.IA_MISS_RFO_CXL_ACC_LOCAL",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x10c8068201",
         "Unit": "CHA"
     },
@@ -6626,7 +6602,6 @@
         "EventName": "UNC_CHA_TOR_OCCUPANCY.IA_MISS_RFO_CXL_EXP_LOCAL",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x20c8068201",
         "Unit": "CHA"
     },
@@ -6667,7 +6642,6 @@
         "EventName": "UNC_CHA_TOR_OCCUPANCY.IA_MISS_RFO_PREF_CXL_ACC_LOCAL=
",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x10ccc68201",
         "Unit": "CHA"
     },
@@ -6678,7 +6652,6 @@
         "EventName": "UNC_CHA_TOR_OCCUPANCY.IA_MISS_RFO_PREF_CXL_EXP_LOCAL=
",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x20ccc68201",
         "Unit": "CHA"
     },
@@ -6951,9 +6924,7 @@
         "EventCode": "0x36",
         "EventName": "UNC_CHA_TOR_OCCUPANCY.IO_ITOMCACHENEAR",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "PublicDescription": "TOR Occupancy : ItoMCacheNears, indicating a=
 partial write request, from IO Devices : For each cycle, this event accumu=
lates the number of valid entries in the TOR that match qualifications spec=
ified by the subevent.     Does not include addressless requests such as lo=
cks and interrupts.",
         "UMask": "0xcd43ff04",
         "Unit": "CHA"
diff --git a/tools/perf/pmu-events/arch/x86/emeraldrapids/uncore-interconne=
ct.json b/tools/perf/pmu-events/arch/x86/emeraldrapids/uncore-interconnect.=
json
index c2f5897ad4b9..93bca0b97268 100644
--- a/tools/perf/pmu-events/arch/x86/emeraldrapids/uncore-interconnect.json
+++ b/tools/perf/pmu-events/arch/x86/emeraldrapids/uncore-interconnect.json
@@ -236,6 +236,36 @@
         "UMask": "0x2",
         "Unit": "IRP"
     },
+    {
+        "BriefDescription": "P2P Requests",
+        "Counter": "0,1",
+        "EventCode": "0x14",
+        "EventName": "UNC_I_P2P_INSERTS",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "P2P Requests : P2P requests from the ITC",
+        "Unit": "IRP"
+    },
+    {
+        "BriefDescription": "P2P Occupancy",
+        "Counter": "0,1",
+        "EventCode": "0x15",
+        "EventName": "UNC_I_P2P_OCCUPANCY",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "P2P Occupancy : P2P B  S Queue Occupancy",
+        "Unit": "IRP"
+    },
+    {
+        "BriefDescription": "P2P Transactions : P2P Writes",
+        "Counter": "0,1",
+        "EventCode": "0x13",
+        "EventName": "UNC_I_P2P_TRANSACTIONS.WR",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "UMask": "0x2",
+        "Unit": "IRP"
+    },
     {
         "BriefDescription": "Responses to snoops of any type that hit M, E=
, S or I line in the IIO",
         "Counter": "0,1",
@@ -1194,9 +1224,7 @@
         "EventCode": "0x24",
         "EventName": "UNC_M2M_IMC_READS.CH0_ALL",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "UMask": "0x104",
         "Unit": "M2M"
     },
@@ -1226,9 +1254,7 @@
         "EventCode": "0x24",
         "EventName": "UNC_M2M_IMC_READS.CH0_NORMAL",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "UMask": "0x101",
         "Unit": "M2M"
     },
@@ -1258,9 +1284,7 @@
         "EventCode": "0x24",
         "EventName": "UNC_M2M_IMC_READS.CH0_TO_PMM",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "UMask": "0x120",
         "Unit": "M2M"
     },
@@ -1290,9 +1314,7 @@
         "EventCode": "0x24",
         "EventName": "UNC_M2M_IMC_READS.CH1_ALL",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "UMask": "0x204",
         "Unit": "M2M"
     },
@@ -1322,9 +1344,7 @@
         "EventCode": "0x24",
         "EventName": "UNC_M2M_IMC_READS.CH1_NORMAL",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "UMask": "0x201",
         "Unit": "M2M"
     },
@@ -1354,9 +1374,7 @@
         "EventCode": "0x24",
         "EventName": "UNC_M2M_IMC_READS.CH1_TO_PMM",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "UMask": "0x220",
         "Unit": "M2M"
     },
@@ -1465,9 +1483,7 @@
         "EventCode": "0x25",
         "EventName": "UNC_M2M_IMC_WRITES.CH0_ALL",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "UMask": "0x810",
         "Unit": "M2M"
     },
@@ -1487,9 +1503,7 @@
         "EventCode": "0x25",
         "EventName": "UNC_M2M_IMC_WRITES.CH0_FULL",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "UMask": "0x801",
         "Unit": "M2M"
     },
@@ -1529,9 +1543,7 @@
         "EventCode": "0x25",
         "EventName": "UNC_M2M_IMC_WRITES.CH0_PARTIAL",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "UMask": "0x802",
         "Unit": "M2M"
     },
@@ -1571,9 +1583,7 @@
         "EventCode": "0x25",
         "EventName": "UNC_M2M_IMC_WRITES.CH0_TO_PMM",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "PublicDescription": "PMM - Ch0 : Counts all PMM dimm writes reque=
sts(full line and partial) sent from M2M to iMC",
         "UMask": "0x880",
         "Unit": "M2M"
@@ -1594,9 +1604,7 @@
         "EventCode": "0x25",
         "EventName": "UNC_M2M_IMC_WRITES.CH1_ALL",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "UMask": "0x1010",
         "Unit": "M2M"
     },
@@ -1616,9 +1624,7 @@
         "EventCode": "0x25",
         "EventName": "UNC_M2M_IMC_WRITES.CH1_FULL",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "UMask": "0x1001",
         "Unit": "M2M"
     },
@@ -1658,9 +1664,7 @@
         "EventCode": "0x25",
         "EventName": "UNC_M2M_IMC_WRITES.CH1_PARTIAL",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "UMask": "0x1002",
         "Unit": "M2M"
     },
@@ -1700,9 +1704,7 @@
         "EventCode": "0x25",
         "EventName": "UNC_M2M_IMC_WRITES.CH1_TO_PMM",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "PublicDescription": "PMM - Ch1 : Counts all PMM dimm writes reque=
sts(full line and partial) sent from M2M to iMC",
         "UMask": "0x1080",
         "Unit": "M2M"
@@ -4531,9 +4533,7 @@
         "EventCode": "0x2C",
         "EventName": "UNC_M3UPI_TxC_AD_FLQ_BYPASS",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "PublicDescription": "Counts cases when the AD flowQ is bypassed (=
S0, S1 and S2 indicate which slot was bypassed with S0 having the highest p=
riority and S2 the least)",
         "Unit": "M3UPI"
     },
@@ -6638,9 +6638,7 @@
         "EventCode": "0x38",
         "EventName": "UNC_UPI_RxL_CREDITS_CONSUMED_VNA",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "PublicDescription": "Counts the number of times that an RxQ VNA c=
redit was consumed (i.e. message uses a VNA credit for the Rx Buffer).  Thi=
s includes packets that went through the RxQ and those that were bypasssed.=
",
         "Unit": "UPI"
     },
diff --git a/tools/perf/pmu-events/arch/x86/emeraldrapids/uncore-io.json b/=
tools/perf/pmu-events/arch/x86/emeraldrapids/uncore-io.json
index a574469de318..17b2c7bc8a38 100644
--- a/tools/perf/pmu-events/arch/x86/emeraldrapids/uncore-io.json
+++ b/tools/perf/pmu-events/arch/x86/emeraldrapids/uncore-io.json
@@ -85,7 +85,6 @@
         "EventCode": "0x01",
         "EventName": "UNC_IIO_CLOCKTICKS",
         "PerPkg": "1",
-        "PortMask": "0x0000",
         "PublicDescription": "Number of IIO clock cycles while the event i=
s enabled",
         "Unit": "IIO"
     },
@@ -1423,7 +1422,6 @@
         "EventName": "UNC_IIO_IOMMU0.1G_HITS",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x0000",
         "PublicDescription": ": IOTLB Hits to a 1G Page : Counts if a tran=
saction to a 1G page, on its first lookup, hits the IOTLB.",
         "UMask": "0x10",
         "Unit": "IIO"
@@ -1435,7 +1433,6 @@
         "EventName": "UNC_IIO_IOMMU0.2M_HITS",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x0000",
         "PublicDescription": ": IOTLB Hits to a 2M Page : Counts if a tran=
saction to a 2M page, on its first lookup, hits the IOTLB.",
         "UMask": "0x8",
         "Unit": "IIO"
@@ -1447,7 +1444,6 @@
         "EventName": "UNC_IIO_IOMMU0.4K_HITS",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x0000",
         "PublicDescription": ": IOTLB Hits to a 4K Page : Counts if a tran=
saction to a 4K page, on its first lookup, hits the IOTLB.",
         "UMask": "0x4",
         "Unit": "IIO"
@@ -1459,7 +1455,6 @@
         "EventName": "UNC_IIO_IOMMU0.CTXT_CACHE_HITS",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x0000",
         "PublicDescription": ": Context cache hits : Counts each time a fi=
rst look up of the transaction hits the RCC.",
         "UMask": "0x80",
         "Unit": "IIO"
@@ -1471,7 +1466,6 @@
         "EventName": "UNC_IIO_IOMMU0.CTXT_CACHE_LOOKUPS",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x0000",
         "PublicDescription": ": Context cache lookups : Counts each time a=
 transaction looks up root context cache.",
         "UMask": "0x40",
         "Unit": "IIO"
@@ -1483,7 +1477,6 @@
         "EventName": "UNC_IIO_IOMMU0.FIRST_LOOKUPS",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x0000",
         "PublicDescription": ": IOTLB lookups first : Some transactions ha=
ve to look up IOTLB multiple times.  Counts the first time a request looks =
up IOTLB.",
         "UMask": "0x1",
         "Unit": "IIO"
@@ -1495,7 +1488,6 @@
         "EventName": "UNC_IIO_IOMMU0.MISSES",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x0000",
         "PublicDescription": "IOTLB Fills (same as IOTLB miss) : When a tr=
ansaction misses IOTLB, it does a page walk to look up memory and bring in =
the relevant page translation. Counts when this page translation is written=
 to IOTLB.",
         "UMask": "0x20",
         "Unit": "IIO"
@@ -1617,7 +1609,6 @@
         "EventName": "UNC_IIO_IOMMU3.PWT_OCCUPANCY_MSB",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x0000",
         "PublicDescription": ": Global IOTLB invalidation cycles : Indicat=
es that IOMMU is doing global invalidation.",
         "UMask": "0x1",
         "Unit": "IIO"
@@ -1629,7 +1620,6 @@
         "EventName": "UNC_IIO_MASK_MATCH_AND.BUS0",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x0000",
         "PublicDescription": "AND Mask/match for debug bus : Non-PCIE bus =
: Asserted if all bits specified by mask match",
         "UMask": "0x1",
         "Unit": "IIO"
@@ -1641,7 +1631,6 @@
         "EventName": "UNC_IIO_MASK_MATCH_AND.BUS0_BUS1",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x0000",
         "PublicDescription": "AND Mask/match for debug bus : Non-PCIE bus =
and PCIE bus : Asserted if all bits specified by mask match",
         "UMask": "0x8",
         "Unit": "IIO"
@@ -1653,7 +1642,6 @@
         "EventName": "UNC_IIO_MASK_MATCH_AND.BUS0_NOT_BUS1",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x0000",
         "PublicDescription": "AND Mask/match for debug bus : Non-PCIE bus =
and !(PCIE bus) : Asserted if all bits specified by mask match",
         "UMask": "0x4",
         "Unit": "IIO"
@@ -1665,7 +1653,6 @@
         "EventName": "UNC_IIO_MASK_MATCH_AND.BUS1",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x0000",
         "PublicDescription": "AND Mask/match for debug bus : PCIE bus : As=
serted if all bits specified by mask match",
         "UMask": "0x2",
         "Unit": "IIO"
@@ -1677,7 +1664,6 @@
         "EventName": "UNC_IIO_MASK_MATCH_AND.NOT_BUS0_BUS1",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x0000",
         "PublicDescription": "AND Mask/match for debug bus : !(Non-PCIE bu=
s) and PCIE bus : Asserted if all bits specified by mask match",
         "UMask": "0x10",
         "Unit": "IIO"
@@ -1689,7 +1675,6 @@
         "EventName": "UNC_IIO_MASK_MATCH_AND.NOT_BUS0_NOT_BUS1",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x0000",
         "PublicDescription": "AND Mask/match for debug bus : !(Non-PCIE bu=
s) and !(PCIE bus) : Asserted if all bits specified by mask match",
         "UMask": "0x20",
         "Unit": "IIO"
@@ -1701,7 +1686,6 @@
         "EventName": "UNC_IIO_MASK_MATCH_OR.BUS0",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x0000",
         "PublicDescription": "OR Mask/match for debug bus : Non-PCIE bus :=
 Asserted if any bits specified by mask match",
         "UMask": "0x1",
         "Unit": "IIO"
@@ -1713,7 +1697,6 @@
         "EventName": "UNC_IIO_MASK_MATCH_OR.BUS0_BUS1",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x0000",
         "PublicDescription": "OR Mask/match for debug bus : Non-PCIE bus a=
nd PCIE bus : Asserted if any bits specified by mask match",
         "UMask": "0x8",
         "Unit": "IIO"
@@ -1725,7 +1708,6 @@
         "EventName": "UNC_IIO_MASK_MATCH_OR.BUS0_NOT_BUS1",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x0000",
         "PublicDescription": "OR Mask/match for debug bus : Non-PCIE bus a=
nd !(PCIE bus) : Asserted if any bits specified by mask match",
         "UMask": "0x4",
         "Unit": "IIO"
@@ -1737,7 +1719,6 @@
         "EventName": "UNC_IIO_MASK_MATCH_OR.BUS1",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x0000",
         "PublicDescription": "OR Mask/match for debug bus : PCIE bus : Ass=
erted if any bits specified by mask match",
         "UMask": "0x2",
         "Unit": "IIO"
@@ -1749,7 +1730,6 @@
         "EventName": "UNC_IIO_MASK_MATCH_OR.NOT_BUS0_BUS1",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x0000",
         "PublicDescription": "OR Mask/match for debug bus : !(Non-PCIE bus=
) and PCIE bus : Asserted if any bits specified by mask match",
         "UMask": "0x10",
         "Unit": "IIO"
@@ -1761,11 +1741,36 @@
         "EventName": "UNC_IIO_MASK_MATCH_OR.NOT_BUS0_NOT_BUS1",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x0000",
         "PublicDescription": "OR Mask/match for debug bus : !(Non-PCIE bus=
) and !(PCIE bus) : Asserted if any bits specified by mask match",
         "UMask": "0x20",
         "Unit": "IIO"
     },
+    {
+        "BriefDescription": "Occupancy of outbound request queue : To head=
er stage",
+        "Counter": "2,3",
+        "EventCode": "0xc5",
+        "EventName": "UNC_IIO_NUM_OUSTANDING_REQ_FROM_CPU.TO_HDR",
+        "Experimental": "1",
+        "FCMask": "0x07",
+        "PerPkg": "1",
+        "PortMask": "0x00FF",
+        "PublicDescription": "Occupancy of outbound request queue : To hea=
der stage : Counts number of outbound requests/completions IIO is currently=
 processing",
+        "UMask": "0x2",
+        "Unit": "IIO"
+    },
+    {
+        "BriefDescription": "Occupancy of outbound request queue : To devi=
ce",
+        "Counter": "2,3",
+        "EventCode": "0xc5",
+        "EventName": "UNC_IIO_NUM_OUSTANDING_REQ_FROM_CPU.TO_IO",
+        "Experimental": "1",
+        "FCMask": "0x07",
+        "PerPkg": "1",
+        "PortMask": "0x00FF",
+        "PublicDescription": "Occupancy of outbound request queue : To dev=
ice : Counts number of outbound requests/completions IIO is currently proce=
ssing",
+        "UMask": "0x8",
+        "Unit": "IIO"
+    },
     {
         "BriefDescription": "Number requests PCIe makes of the main die : =
All",
         "Counter": "0,1,2,3",
@@ -1891,10 +1896,9 @@
         "EventCode": "0x8f",
         "EventName": "UNC_IIO_NUM_TGT_MATCHED_REQ_OF_CPU",
         "Experimental": "1",
+        "FCMask": "0x07",
         "PerPkg": "1",
-        "PortMask": "0x0000",
         "PublicDescription": "UNC_IIO_NUM_TGT_MATCHED_REQ_OF_CPU",
-        "UMask": "0x7000000",
         "Unit": "IIO"
     },
     {
@@ -1930,7 +1934,6 @@
         "EventName": "UNC_IIO_PWT_OCCUPANCY",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x0000",
         "PublicDescription": "PWT occupancy : Indicates how many page walk=
s are outstanding at any point in time.",
         "UMask": "0xff",
         "Unit": "IIO"
@@ -2795,6 +2798,17 @@
         "PerPkg": "1",
         "Unit": "M2PCIe"
     },
+    {
+        "BriefDescription": "Distress signal asserted : DPT Remote",
+        "Counter": "0,1,2,3",
+        "EventCode": "0xaf",
+        "EventName": "UNC_M2P_DISTRESS_ASSERTED.DPT_NONLOCAL",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "Distress signal asserted : DPT Remote : Coun=
ts the number of cycles either the local or incoming distress signals are a=
sserted. : Dynamic Prefetch Throttle received by this tile",
+        "UMask": "0x8",
+        "Unit": "M2PCIe"
+    },
     {
         "BriefDescription": "Egress Blocking due to Ordering requirements =
: Down",
         "Counter": "0,1,2,3",
@@ -4294,9 +4308,7 @@
         "EventCode": "0x25",
         "EventName": "UNC_M2P_TxC_CYCLES_FULL.PMM_BLOCK_0",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "PublicDescription": "Egress (to CMS) Cycles Full : Counts the num=
ber of cycles when the M2PCIe Egress is full.  This tracks messages for one=
 of the two CMS ports that are used by the M2PCIe agent.",
         "UMask": "0x80",
         "Unit": "M2PCIe"
@@ -4307,9 +4319,7 @@
         "EventCode": "0x25",
         "EventName": "UNC_M2P_TxC_CYCLES_FULL.PMM_BLOCK_1",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "PublicDescription": "Egress (to CMS) Cycles Full : Counts the num=
ber of cycles when the M2PCIe Egress is full.  This tracks messages for one=
 of the two CMS ports that are used by the M2PCIe agent.",
         "UMask": "0x8",
         "Unit": "M2PCIe"
@@ -4320,9 +4330,7 @@
         "EventCode": "0x23",
         "EventName": "UNC_M2P_TxC_CYCLES_NE.PMM_DISTRESS_0",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "PublicDescription": "Egress (to CMS) Cycles Not Empty : Counts th=
e number of cycles when the M2PCIe Egress is not empty.  This tracks messag=
es for one of the two CMS ports that are used by the M2PCIe agent.  This ca=
n be used in conjunction with the M2PCIe Ingress Occupancy Accumulator even=
t in order to calculate average queue occupancy.  Multiple egress buffers c=
an be tracked at a given time using multiple counters.",
         "UMask": "0x80",
         "Unit": "M2PCIe"
@@ -4333,9 +4341,7 @@
         "EventCode": "0x23",
         "EventName": "UNC_M2P_TxC_CYCLES_NE.PMM_DISTRESS_1",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "PublicDescription": "Egress (to CMS) Cycles Not Empty : Counts th=
e number of cycles when the M2PCIe Egress is not empty.  This tracks messag=
es for one of the two CMS ports that are used by the M2PCIe agent.  This ca=
n be used in conjunction with the M2PCIe Ingress Occupancy Accumulator even=
t in order to calculate average queue occupancy.  Multiple egress buffers c=
an be tracked at a given time using multiple counters.",
         "UMask": "0x8",
         "Unit": "M2PCIe"
diff --git a/tools/perf/pmu-events/arch/x86/emeraldrapids/uncore-memory.jso=
n b/tools/perf/pmu-events/arch/x86/emeraldrapids/uncore-memory.json
index ad32f0ccfa02..f7d02006916e 100644
--- a/tools/perf/pmu-events/arch/x86/emeraldrapids/uncore-memory.json
+++ b/tools/perf/pmu-events/arch/x86/emeraldrapids/uncore-memory.json
@@ -92,9 +92,7 @@
         "EventCode": "0x1A",
         "EventName": "UNC_M2HBM_DIRECT2UPI_NOT_TAKEN_DIRSTATE.CISGRESS",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "PublicDescription": "Counts cisgress d2K that was not honored due=
 to directory constraints",
         "UMask": "0x4",
         "Unit": "M2HBM"
@@ -105,9 +103,7 @@
         "EventCode": "0x1A",
         "EventName": "UNC_M2HBM_DIRECT2UPI_NOT_TAKEN_DIRSTATE.EGRESS",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "PublicDescription": "Counts the number of time D2K was not honour=
ed by egress due to directory state constraints",
         "UMask": "0x1",
         "Unit": "M2HBM"
@@ -118,9 +114,7 @@
         "EventCode": "0x1A",
         "EventName": "UNC_M2HBM_DIRECT2UPI_NOT_TAKEN_DIRSTATE.NON_CISGRESS=
",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "PublicDescription": "Counts non cisgress d2K that was not honored=
 due to directory constraints",
         "UMask": "0x2",
         "Unit": "M2HBM"
@@ -380,9 +374,7 @@
         "EventCode": "0x21",
         "EventName": "UNC_M2HBM_DIRECTORY_UPDATE.A_TO_I_HIT_NON_PMM",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "PublicDescription": "Counts 1lm or 2lm hit  data returns that wou=
ld result in directory update from A to I to non persistent memory",
         "UMask": "0x120",
         "Unit": "M2HBM"
@@ -393,9 +385,7 @@
         "EventCode": "0x21",
         "EventName": "UNC_M2HBM_DIRECTORY_UPDATE.A_TO_I_MISS_NON_PMM",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "PublicDescription": "Counts 2lm miss  data returns that would res=
ult in directory update from A to I to non persistent memory",
         "UMask": "0x220",
         "Unit": "M2HBM"
@@ -406,9 +396,7 @@
         "EventCode": "0x21",
         "EventName": "UNC_M2HBM_DIRECTORY_UPDATE.A_TO_S_HIT_NON_PMM",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "PublicDescription": "Counts 1lm or 2lm hit  data returns that wou=
ld result in directory update from A to S to non persistent memory",
         "UMask": "0x140",
         "Unit": "M2HBM"
@@ -419,9 +407,7 @@
         "EventCode": "0x21",
         "EventName": "UNC_M2HBM_DIRECTORY_UPDATE.A_TO_S_MISS_NON_PMM",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "PublicDescription": "Counts 2lm miss  data returns that would res=
ult in directory update from A to S to non persistent memory",
         "UMask": "0x240",
         "Unit": "M2HBM"
@@ -432,9 +418,7 @@
         "EventCode": "0x21",
         "EventName": "UNC_M2HBM_DIRECTORY_UPDATE.HIT_NON_PMM",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "PublicDescription": "Counts any 1lm or 2lm hit data return that w=
ould result in directory update to non persistent memory",
         "UMask": "0x101",
         "Unit": "M2HBM"
@@ -465,9 +449,7 @@
         "EventCode": "0x21",
         "EventName": "UNC_M2HBM_DIRECTORY_UPDATE.I_TO_A_HIT_NON_PMM",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "PublicDescription": "Counts 1lm or 2lm hit  data returns that wou=
ld result in directory update from I to A to non persistent memory",
         "UMask": "0x104",
         "Unit": "M2HBM"
@@ -478,9 +460,7 @@
         "EventCode": "0x21",
         "EventName": "UNC_M2HBM_DIRECTORY_UPDATE.I_TO_A_MISS_NON_PMM",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "PublicDescription": "Counts 2lm miss  data returns that would res=
ult in directory update from I to A to non persistent memory",
         "UMask": "0x204",
         "Unit": "M2HBM"
@@ -491,9 +471,7 @@
         "EventCode": "0x21",
         "EventName": "UNC_M2HBM_DIRECTORY_UPDATE.I_TO_S_HIT_NON_PMM",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "PublicDescription": "Counts 1lm or 2lm hit  data returns that wou=
ld result in directory update from I to S to non persistent memory",
         "UMask": "0x102",
         "Unit": "M2HBM"
@@ -504,9 +482,7 @@
         "EventCode": "0x21",
         "EventName": "UNC_M2HBM_DIRECTORY_UPDATE.I_TO_S_MISS_NON_PMM",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "PublicDescription": "Counts  2lm miss  data returns that would re=
sult in directory update from I to S to non persistent memory",
         "UMask": "0x202",
         "Unit": "M2HBM"
@@ -517,9 +493,7 @@
         "EventCode": "0x21",
         "EventName": "UNC_M2HBM_DIRECTORY_UPDATE.MISS_NON_PMM",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "PublicDescription": "Counts any 2lm miss data return that would r=
esult in directory update to non persistent memory",
         "UMask": "0x201",
         "Unit": "M2HBM"
@@ -550,9 +524,7 @@
         "EventCode": "0x21",
         "EventName": "UNC_M2HBM_DIRECTORY_UPDATE.S_TO_A_HIT_NON_PMM",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "PublicDescription": "Counts 1lm or 2lm hit  data returns that wou=
ld result in directory update from S to A to non persistent memory",
         "UMask": "0x110",
         "Unit": "M2HBM"
@@ -563,9 +535,7 @@
         "EventCode": "0x21",
         "EventName": "UNC_M2HBM_DIRECTORY_UPDATE.S_TO_A_MISS_NON_PMM",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "PublicDescription": "Counts 2lm miss  data returns that would res=
ult in directory update from S to A to non persistent memory",
         "UMask": "0x210",
         "Unit": "M2HBM"
@@ -576,9 +546,7 @@
         "EventCode": "0x21",
         "EventName": "UNC_M2HBM_DIRECTORY_UPDATE.S_TO_I_HIT_NON_PMM",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "PublicDescription": "Counts 1lm or 2lm hit  data returns that wou=
ld result in directory update from S to I to non persistent memory",
         "UMask": "0x108",
         "Unit": "M2HBM"
@@ -589,9 +557,7 @@
         "EventCode": "0x21",
         "EventName": "UNC_M2HBM_DIRECTORY_UPDATE.S_TO_I_MISS_NON_PMM",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "PublicDescription": "Counts 2lm miss  data returns that would res=
ult in directory update from S to I to non persistent memory",
         "UMask": "0x208",
         "Unit": "M2HBM"
@@ -694,9 +660,7 @@
         "EventCode": "0x44",
         "EventName": "UNC_M2HBM_IGR_STARVE_WINNER.MASK7",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "UMask": "0x80",
         "Unit": "M2HBM"
     },
@@ -736,9 +700,7 @@
         "EventCode": "0x24",
         "EventName": "UNC_M2HBM_IMC_READS.CH0_ALL",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "UMask": "0x104",
         "Unit": "M2HBM"
     },
@@ -768,9 +730,7 @@
         "EventCode": "0x24",
         "EventName": "UNC_M2HBM_IMC_READS.CH0_NORMAL",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "UMask": "0x101",
         "Unit": "M2HBM"
     },
@@ -800,9 +760,7 @@
         "EventCode": "0x24",
         "EventName": "UNC_M2HBM_IMC_READS.CH1_ALL",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "UMask": "0x204",
         "Unit": "M2HBM"
     },
@@ -832,9 +790,7 @@
         "EventCode": "0x24",
         "EventName": "UNC_M2HBM_IMC_READS.CH1_NORMAL",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "UMask": "0x201",
         "Unit": "M2HBM"
     },
@@ -914,9 +870,7 @@
         "EventCode": "0x25",
         "EventName": "UNC_M2HBM_IMC_WRITES.CH0_ALL",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "UMask": "0x810",
         "Unit": "M2HBM"
     },
@@ -936,9 +890,7 @@
         "EventCode": "0x25",
         "EventName": "UNC_M2HBM_IMC_WRITES.CH0_FULL",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "UMask": "0x801",
         "Unit": "M2HBM"
     },
@@ -958,9 +910,7 @@
         "EventCode": "0x25",
         "EventName": "UNC_M2HBM_IMC_WRITES.CH0_NI",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "UMask": "0xa00",
         "Unit": "M2HBM"
     },
@@ -970,9 +920,7 @@
         "EventCode": "0x25",
         "EventName": "UNC_M2HBM_IMC_WRITES.CH0_NI_MISS",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "UMask": "0xc00",
         "Unit": "M2HBM"
     },
@@ -982,9 +930,7 @@
         "EventCode": "0x25",
         "EventName": "UNC_M2HBM_IMC_WRITES.CH0_PARTIAL",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "UMask": "0x802",
         "Unit": "M2HBM"
     },
@@ -1034,9 +980,7 @@
         "EventCode": "0x25",
         "EventName": "UNC_M2HBM_IMC_WRITES.CH1_ALL",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "UMask": "0x1010",
         "Unit": "M2HBM"
     },
@@ -1056,9 +1000,7 @@
         "EventCode": "0x25",
         "EventName": "UNC_M2HBM_IMC_WRITES.CH1_FULL",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "UMask": "0x1001",
         "Unit": "M2HBM"
     },
@@ -1078,9 +1020,7 @@
         "EventCode": "0x25",
         "EventName": "UNC_M2HBM_IMC_WRITES.CH1_NI",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "UMask": "0x1200",
         "Unit": "M2HBM"
     },
@@ -1090,9 +1030,7 @@
         "EventCode": "0x25",
         "EventName": "UNC_M2HBM_IMC_WRITES.CH1_NI_MISS",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "UMask": "0x1400",
         "Unit": "M2HBM"
     },
@@ -1102,9 +1040,7 @@
         "EventCode": "0x25",
         "EventName": "UNC_M2HBM_IMC_WRITES.CH1_PARTIAL",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "UMask": "0x1002",
         "Unit": "M2HBM"
     },
@@ -1154,9 +1090,7 @@
         "EventCode": "0x25",
         "EventName": "UNC_M2HBM_IMC_WRITES.NI",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "UMask": "0x1a00",
         "Unit": "M2HBM"
     },
@@ -1166,9 +1100,7 @@
         "EventCode": "0x25",
         "EventName": "UNC_M2HBM_IMC_WRITES.NI_MISS",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "UMask": "0x1c00",
         "Unit": "M2HBM"
     },
@@ -1468,9 +1400,7 @@
         "EventCode": "0x60",
         "EventName": "UNC_M2HBM_PREFCAM_RxC_OCCUPANCY",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "Unit": "M2HBM"
     },
     {
@@ -1479,9 +1409,7 @@
         "EventCode": "0x02",
         "EventName": "UNC_M2HBM_RxC_AD.INSERTS",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "UMask": "0x1",
         "Unit": "M2HBM"
     },
@@ -1510,9 +1438,7 @@
         "EventCode": "0x04",
         "EventName": "UNC_M2HBM_RxC_BL.INSERTS",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "PublicDescription": "Counts anytime a BL packet is added to Ingre=
ss",
         "UMask": "0x1",
         "Unit": "M2HBM"
@@ -1601,9 +1527,7 @@
         "EventCode": "0x06",
         "EventName": "UNC_M2HBM_TxC_AD.INSERTS",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "PublicDescription": "Counts anytime a AD packet is added to Egres=
s",
         "UMask": "0x1",
         "Unit": "M2HBM"
@@ -1634,9 +1558,7 @@
         "EventCode": "0x0E",
         "EventName": "UNC_M2HBM_TxC_BL.INSERTS_CMS0",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "PublicDescription": "Counts the number of BL transactions to CMS =
add port 0",
         "UMask": "0x101",
         "Unit": "M2HBM"
@@ -1647,9 +1569,7 @@
         "EventCode": "0x0E",
         "EventName": "UNC_M2HBM_TxC_BL.INSERTS_CMS1",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "PublicDescription": "Counts the number of BL transactions to CMS =
add port 1",
         "UMask": "0x201",
         "Unit": "M2HBM"
@@ -2488,9 +2408,7 @@
         "EventCode": "0x23",
         "EventName": "UNC_MCHBM_WPQ_READ_HIT",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "PublicDescription": "Counts the number of times a request hits in=
 the WPQ (write-pending queue).  The iMC allows writes and reads to pass up=
 other writes to different addresses.  Before a read or a write is issued, =
it will first CAM the WPQ to see if there is a write pending to that addres=
s.  When reads hit, they are able to directly pull their data from the WPQ =
instead of going to memory.  Writes that hit will overwrite the existing da=
ta.  Partial writes that hit will not need to do underfill reads and will s=
imply update their relevant sections.",
         "Unit": "MCHBM"
     },
@@ -2522,9 +2440,7 @@
         "EventCode": "0x24",
         "EventName": "UNC_MCHBM_WPQ_WRITE_HIT",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "PublicDescription": "Counts the number of times a request hits in=
 the WPQ (write-pending queue).  The iMC allows writes and reads to pass up=
 other writes to different addresses.  Before a read or a write is issued, =
it will first CAM the WPQ to see if there is a write pending to that addres=
s.  When reads hit, they are able to directly pull their data from the WPQ =
instead of going to memory.  Writes that hit will overwrite the existing da=
ta.  Partial writes that hit will not need to do underfill reads and will s=
imply update their relevant sections.",
         "Unit": "MCHBM"
     },
@@ -3788,9 +3704,7 @@
         "EventCode": "0xDB",
         "EventName": "UNC_M_SB_PREF_OCCUPANCY.PMM",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "UMask": "0x4",
         "Unit": "iMC"
     },
@@ -4163,9 +4077,7 @@
         "EventCode": "0x23",
         "EventName": "UNC_M_WPQ_READ_HIT",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "PublicDescription": "Counts the number of times a request hits in=
 the WPQ (write-pending queue).  The iMC allows writes and reads to pass up=
 other writes to different addresses.  Before a read or a write is issued, =
it will first CAM the WPQ to see if there is a write pending to that addres=
s.  When reads hit, they are able to directly pull their data from the WPQ =
instead of going to memory.  Writes that hit will overwrite the existing da=
ta.  Partial writes that hit will not need to do underfill reads and will s=
imply update their relevant sections.",
         "Unit": "iMC"
     },
@@ -4175,9 +4087,7 @@
         "EventCode": "0x24",
         "EventName": "UNC_M_WPQ_WRITE_HIT",
         "Experimental": "1",
-        "FCMask": "0x00000000",
         "PerPkg": "1",
-        "PortMask": "0x00000000",
         "PublicDescription": "Counts the number of times a request hits in=
 the WPQ (write-pending queue).  The iMC allows writes and reads to pass up=
 other writes to different addresses.  Before a read or a write is issued, =
it will first CAM the WPQ to see if there is a write pending to that addres=
s.  When reads hit, they are able to directly pull their data from the WPQ =
instead of going to memory.  Writes that hit will overwrite the existing da=
ta.  Partial writes that hit will not need to do underfill reads and will s=
imply update their relevant sections.",
         "Unit": "iMC"
     }
diff --git a/tools/perf/pmu-events/arch/x86/mapfile.csv b/tools/perf/pmu-ev=
ents/arch/x86/mapfile.csv
index 7b88b9fad945..249e0154c13b 100644
--- a/tools/perf/pmu-events/arch/x86/mapfile.csv
+++ b/tools/perf/pmu-events/arch/x86/mapfile.csv
@@ -10,7 +10,7 @@ GenuineIntel-6-55-[56789ABCDEF],v1.25,cascadelakex,core
 GenuineIntel-6-DD,v1.04,clearwaterforest,core
 GenuineIntel-19-1,v1.00,diamondrapids,core
 GenuineIntel-6-9[6C],v1.05,elkhartlake,core
-GenuineIntel-6-CF,v1.25,emeraldrapids,core
+GenuineIntel-6-CF,v1.26,emeraldrapids,core
 GenuineIntel-6-5[CF],v13,goldmont,core
 GenuineIntel-6-7A,v1.01,goldmontplus,core
 GenuineIntel-6-B6,v1.13,grandridge,core
--=20
2.56.1.915.g69d5ec7298-goog

