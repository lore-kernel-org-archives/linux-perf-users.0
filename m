Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796236910;
	b=NMdLD/OzT9D8QOMCGpnijF/FPxboXNZbigyTR3nqC8mtfwz1iPsM0r5qem+lZ+Yetsl+
	 y2HUsTj4/FAxWhss3mU8NbtcPEi4h9Lh+67hjbNa5ZuYG/W0Blc5fB/Fd3FMB9PPb+C09
	 vYmewtyLkhvMIARU4bNFhjvPXMbWySk5b2nlTOuNPcqEyZSU7j1wWNe6miarvkxhFgCov
	 Is0ZOZw9zpHNDC77vkO9DQBFI3I5IHxfn9o3n5YzLnJrcuHWB/xxRd3UceLy/b6hIC6p9
	 bHJHH5/yCRbwjufih7CUozCyC+AJ5d7DkLYsN93IWZvWDk/mISb7D6HSLt3cSHqJBRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796236910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Xfa5XTgrRi3s7p8uhs7g7fz7vHBe28U204CnYc//He0=;
	b=HSo4qZE2m+R9NCOTr8Owojn4dq6xqPT10GYdZjDBBTCEP8N82QED1KGiiJVEsd5DLe6T
	 /pyPX86kJXXaV/ZPkKKe2QFALvMNnNItczkzTCv/GqmRX6LeqrMZJy+5KijujX/R9xvRQ
	 b/FHUdwPVowmrpyVntI7Pt3zgd30zLybkTBSAwvjAOIwrCtAKJOD9XKTYPJYKNgDbmqKA
	 HD81TOSsNAd7IopESeLZjYFLh3Hg+WQ8pUJGPpnpZ/hAnbgD/nXISrw/60lzsPhN1tkGE
	 LYWwdBMcQ0e2qEm27/aOOShOfqo19HdVCXpPyEbtNr1R4GFlI5zfEL8ZasB0eiIHZwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IHLwGJ0V;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02AD6606A6B2
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 18:41:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02AD6606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IHLwGJ0V
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-341eff9e381so19977813eec.1
        for <linux-perf-users@vger.kernel.org>; Wed, 02 Dec 2026 10:41:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796236901; x=1796841701; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xfa5XTgrRi3s7p8uhs7g7fz7vHBe28U204CnYc//He0=;
        b=IHLwGJ0VcvPM+x4HEAv/R7uzPqjra5ZGOVMiMLtWxl9HSHuqMHxiJRKoCpGKfJ6TIO
         rM7NKKRFEof/q1BvJ6r2r5jEJkX3EoWmPZpSD+VIC8DVw0NeMSd1C7sNzzm4lFczWUm9
         sjXrrFCUwV5Eicbw56kQTecKtaBzJV1XN+hgoKHqfPMEGBO8p/OPWCpAy27EIeDCd/2T
         s1KRsxcoJXEDMoMD+dudaV37DANWxV3KV/NCszx2NkVY94NnlYlb+grK9/+aRtXGr7w2
         ljVujKM0a+XsNfWLD0baRLuJD23dpkYCp8hhrXpybsROM3rTIZd1oeaTln6KsDAFaSJn
         qz4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796236901; x=1796841701;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xfa5XTgrRi3s7p8uhs7g7fz7vHBe28U204CnYc//He0=;
        b=bBdCUXYOFcEflOYFX1g+sMSMG2guevdbcqN9z0ht9qEmX6pfM1EjDA0lvu6Ld8+7Is
         eTnauDJRFIfaDqY4mxkXk1P8/kx/55M8S3OY4W2hsX6k+YJWKdQ6ePj4kRbKbyfS0OG6
         WPZTD4evdRUPTHi0Yr92kLNVPdMmJ6HTZv0+rGVlOuiohgvVrGs/zFs4lT5UoQvXT7Gv
         yeqO54ITKIbY2HiKjH0Uo4+pgUQ4YpxHPO/j9KYPPCqYFdL/cJMsAy2XDhRb+CskQCBC
         FTCXU/Az/c08OLuBfrYeyWqWjLnLp6+xp82hkINQhmDGtvgX9+BT/NAvYaDkNmW9DZM9
         5Dew==
X-Forwarded-Encrypted: i=1; AL+hErF8kqtgUhcycnMVDbEZCdibVz8+PNnR6jYzhxoB+CfXZdBoWvlaV6wQTk9MYZQXE2/bNJBCipm1UNNSuOkpqmat@vger.kernel.org
X-Gm-Message-State: APuU4Z9slF3AqNsbRiHMujGA1yHjX+Cym8IgI/SKEJsaKml3FkV7uvbH
	7CxiyXStExMWOqM7ANnLdvmdwnEw1VdaDCk+E/lnjOuTT6gxTZxYZ4urrXdymY0DyBS3w9Cu/B+
	eDStvIXWmmQ==
X-Received: from dybkc17.prod.google.com ([2002:a05:7301:3911:b0:387:30ef:f784])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:8641:20b0:383:50b7:1d78
 with SMTP id 5a478bee46e88-38571223ee7mr45395874eec.40.1796236900790; Wed, 02
 Dec 2026 10:41:40 -0800 (PST)
Date: Wed,  2 Dec 2026 10:40:29 -0800
In-Reply-To: <cover.1796231664.git.irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1796231664.git.irogers@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <b48b9a89477eb3acb5e481f5ef49f0d3ae20acdd.1796231665.git.irogers@google.com>
Subject: [PATCH v2 24/36] perf vendor events intel: Update knightslanding events
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>
Cc: Dapeng Mi <dapeng1.mi@linux.intel.com>, Zide Chen <zide.chen@intel.com>, 
	Thomas Falcon <thomas.falcon@intel.com>, Chun-Tse Shao <ctshao@google.com>, 
	Lalit Maganti <lalitmaganti@gmail.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Re-generate knightslanding events with create_perf_json.py:

- Fix uncore iMC_DCLK unit name to "iMC" matching knl_uncore_imc_dclk.
- Fix counter count initialization in counter.json.

Fixes: ae7bcd600e1c ("perf vendor events: Update Intel knightslanding")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 .../perf/pmu-events/arch/x86/knightslanding/counter.json  | 4 ++--
 .../pmu-events/arch/x86/knightslanding/uncore-memory.json | 8 ++++----
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/tools/perf/pmu-events/arch/x86/knightslanding/counter.json b/tools/perf/pmu-events/arch/x86/knightslanding/counter.json
index 4ce9f30a4fe5..30c64fb38069 100644
--- a/tools/perf/pmu-events/arch/x86/knightslanding/counter.json
+++ b/tools/perf/pmu-events/arch/x86/knightslanding/counter.json
@@ -20,14 +20,14 @@
         "CountersNumGeneric": "4"
     },
     {
-        "Unit": "iMC_DCLK",
+        "Unit": "iMC",
         "CountersNumFixed": "0",
         "CountersNumGeneric": "4"
     },
     {
         "Unit": "iMC_UCLK",
         "CountersNumFixed": "0",
-        "CountersNumGeneric": 4
+        "CountersNumGeneric": "4"
     },
     {
         "Unit": "M2PCIe",
diff --git a/tools/perf/pmu-events/arch/x86/knightslanding/uncore-memory.json b/tools/perf/pmu-events/arch/x86/knightslanding/uncore-memory.json
index f137dfde8481..1e0993c54011 100644
--- a/tools/perf/pmu-events/arch/x86/knightslanding/uncore-memory.json
+++ b/tools/perf/pmu-events/arch/x86/knightslanding/uncore-memory.json
@@ -83,7 +83,7 @@
         "EventName": "UNC_M_CAS_COUNT.ALL",
         "PerPkg": "1",
         "UMask": "0x3",
-        "Unit": "iMC_DCLK"
+        "Unit": "iMC"
     },
     {
         "BriefDescription": "CAS Reads",
@@ -92,7 +92,7 @@
         "EventName": "UNC_M_CAS_COUNT.RD",
         "PerPkg": "1",
         "UMask": "0x1",
-        "Unit": "iMC_DCLK"
+        "Unit": "iMC"
     },
     {
         "BriefDescription": "CAS Writes",
@@ -101,14 +101,14 @@
         "EventName": "UNC_M_CAS_COUNT.WR",
         "PerPkg": "1",
         "UMask": "0x2",
-        "Unit": "iMC_DCLK"
+        "Unit": "iMC"
     },
     {
         "BriefDescription": "DCLK count",
         "Counter": "0,1,2,3",
         "EventName": "UNC_M_D_CLOCKTICKS",
         "PerPkg": "1",
-        "Unit": "iMC_DCLK"
+        "Unit": "iMC"
     },
     {
         "BriefDescription": "UCLK count",
-- 
2.56.1.915.g69d5ec7298-goog

