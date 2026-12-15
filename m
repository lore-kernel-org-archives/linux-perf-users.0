Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797315332;
	b=vIRnl2mKNdF9aZ43C6wMPhqKCH0mefryEaqzMKCc+gD/Y16e0eDXAOHiMejSLvg1OtLf
	 qpfRlVP5wFGq+Xg89tdalpKNV38iD9/I9BEnHIyOvN7vTh5MvfWwXpWdd85kfeDTXLyvi
	 g3NdCSGy+nTrgN/iELnv9jjja1vNiJDi+2MH2BolLl1QC0tY6DyJLcjEt42uJ8e5YLviP
	 BqXekpCJp8QgikkQ2/vvVsaPhrdqIJNqOXPmOkjR1CCLkTlX3bLQ/+jnBQ+EKvKQH1UVx
	 SLRwv1VjiUW4bVAbQ/zrnjje0FsSeAKJyjCAyzPsIRSQGGfDnNYN3+mOJNL0A6EkpuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=4PO0Fn3a9qmEUB3uH0ZcBOsLwfmoYpHQ+RLxFonL24g=;
	b=IwXP+dEKsZoO85zH8NHSQ5zkH5pU6mg8VRyY4JHtVNxeJqWw1HVTwj46U45FbRF8Oupi
	 +UyJc9yZ2V8wsLNJcDwwJsURKqIxFyZ1MWys7S5UJ3BTEE1LnIr1FmftgQQUekduOZpS1
	 Tn/ey+mRFJrNFdFSw+WQEL6afc3nyWwue4x8/wJC/a0wWDdgi7eMQVoyXpxGjx51eEXcY
	 BnGyHh3vCaI3uNzWZYluAZwaXc4lgEj6p8viXC7l3aYniGLzrXp95ZNSsfX5R4C2z+LT4
	 wcnX/8rz6xachZWxxtPKzkbGCaKJU+tycfkBkpD3Ia83shmDonTYcM2txv3k5TuL9cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g6lap0av;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45DA1606A33D
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 06:15:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45DA1606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g6lap0av
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso510829eec.1
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 22:15:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797315331; x=1797920131; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4PO0Fn3a9qmEUB3uH0ZcBOsLwfmoYpHQ+RLxFonL24g=;
        b=g6lap0av42EvGAafScyFFRxTU7wT/ZrwhTq2tvEhVGv1Js6ZDU92o/v3xdqNqXfcvf
         dSyfkvT350g85yCpKphsBQdFABHmIEOAe0gPCikN9wXY0aDYCRyLJyrfi6eqJpIoTOgO
         U+v5PbBkV9maDoJJNs6KQOVr3XetX294re9liacR+a7b1mdAS0sMXDo3It1ldVcQ0WvT
         jwPtS0apRItUMavRhkGLMoR866skJ309VAgJ0aQSaOQnCA/vnAS//Cqkx9TIG9gkCxDZ
         94ZGhk2QZJ8ctUbxp9VJWwuyRg/jJ9wS7qIRhd6d1jiAlT4AQ8g3t3IlmwMi0Uj7BMKR
         8G2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797315331; x=1797920131;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4PO0Fn3a9qmEUB3uH0ZcBOsLwfmoYpHQ+RLxFonL24g=;
        b=Kn2lb6SI98Jd1rjeBM2XiyT14NF/J2SMzH+SQlOyMTAaILSahvuzvqdcG78O71w/Ls
         2joHYTv5IuvyJl+3RJYwNRDA3G7ES7PIpOEy9e3CGdmoW6seovR5IAeua4o0ZWHecM1A
         BDMVTl2fPM2HWhK/UIXtMqhkek87ZmLYQ/0p8qF0h8ZMXUGJgLZvGDu/tj6EfieqioJC
         U3ihx8p5OdM4st79GQrsgKenXTas2uFi9rT2lXQU7LBpzEmZrtH9NLkCzItN/xHgNLwc
         awBcH4iOqm6dOSauuaF3vrZwzZ67Igl+LsUsl0MyD13e+W3xeutTXOm/MGntiwvPJEt7
         +kyA==
X-Forwarded-Encrypted: i=1; AL+hErGa/VHLwyokgZUS5h96sL9lh5llD2fDwDUHHtHeQO+RWHx7PVHRtlcz6k/L0Tha8+VH+O0JqcJ934ZJyMvKoC0N@vger.kernel.org
X-Gm-Message-State: AB4q+uF9UBsfmTmhBANfrubluLgLsZts5izm2sWFwqNkZKEW0S1XReuO
	NWxVTC/Q6Yhx92+zmcGQLXqRduJHJnRFL4BqThU0ZnlUMd1mZi3lkaV3JokX2cBiRsMf6i3zRK6
	hAtOhscZl0g==
X-Received: from dyu22.prod.google.com ([2002:a05:693c:8116:b0:38a:4697:cb25])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:2144:b0:36f:551:2bd5
 with SMTP id 5a478bee46e88-38a40bc18d9mr1586696eec.32.1797315330942; Mon, 14
 Dec 2026 22:15:30 -0800 (PST)
Date: Mon, 14 Dec 2026 22:14:55 -0800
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
Message-ID: <74480235a1a257eef1d5f77ceb4f8938c419ddd0.1797314884.git.irogers@google.com>
Subject: [PATCH 08/10] perf vendor events intel: Update novalake events from
 1.05 to 1.06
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
- Update cpu_core ARITH.IDIV_ACTIVE and cpu_atom UOPS_RETIRED.MS
  descriptions.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/pmu-events/arch/x86/mapfile.csv            | 2 +-
 tools/perf/pmu-events/arch/x86/novalake/cache.json    | 4 ++--
 tools/perf/pmu-events/arch/x86/novalake/pipeline.json | 5 +++--
 3 files changed, 6 insertions(+), 5 deletions(-)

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
2.56.1.987.g2ec0ab4260-goog

