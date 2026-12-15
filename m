Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797315338;
	b=hw5QC1xp1gwGtrX6r9g+R3hHWS1DQpUucUghx3EQ/Nqap5CbPhhLsyGTcLV7ogsHarcB
	 kpyoB6a/c4dSg5EHRpPLWaICloNyHqKlItwP8beoxKq7GZyHTJ+FrJ56Y9Wz8yzABEVuU
	 LSDRa7NCAun3vD36iO2YTsZeYXu0A8II+wQNbeFTtuxQlsPrbEXfDvkrgUFScOiS0eecb
	 IodqjCgvx/18v2CZSYmje/vmAxbfZrTa3PzOJpx4+9lQ4ZS0Rs605XOkMpeoHaO7h3Z/t
	 QvpS8xXdh2NevyZFKLc6j+ecZelznxyJ/JY/iSe1DSTNf9owVnpBRgTDSKdyPKXw/TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=WnAHN6tRptyAoq0dTVeqA+7bHsPEo5gkOMOSPlyCkto=;
	b=0n11z4VoLhnYvWL5DQB+PQLnNCtrnlQaJvE37pelFWa6TLmpEs8iTc/IUtfSGDdiWWpB
	 uTdrc+vAkAwDwzUYgJa7j58NBT1/lNBjCMgkk51InhlK139IITgFhzC88GqionL50wJlk
	 zWZJfbN18cqaLNrUw+aep2LJIkUO7eEh4lgjhEm/QwDmQP6vMcrYFyO4egl60DvVpbnBu
	 VtuYJg7+udMrpaJfO+vaXDee2+UrT6f5VHXLRfLV9B+UqBJqZaA4hYwgF4ey/pF5R8bN7
	 KKTd/hAxdhxiaVLmgMO+XdGUFzpgVwZaVGEzddppFOfb6seQdTJvpkQ7w1zmqQ8hH+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gon3h2Yy;
	arc=none smtp.remote-ip=209.85.210.72
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F6F3606A332
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 06:15:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F6F3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gon3h2Yy
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-8644ca62919so416826a34.1
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 22:15:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797315336; x=1797920136; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WnAHN6tRptyAoq0dTVeqA+7bHsPEo5gkOMOSPlyCkto=;
        b=gon3h2Yy9fPj9msL0T2Te/bbOofL74V0nDfwuBeGZLdSvptzLXKF/t1CTbiXr6d/Ig
         ttDhye5J1IDmGibNYs1vyDogy/RhE9PGe0WHoizzJtLpPGswPT8fRL+xbNzcUokco1NG
         wqF1uwK5K3Rw1jNEPaiVS9r8AKCmgrTuFrZlb1Ox+AByj2O/AMO4dYQgd8IEL8oaclHb
         s7Yl1iItIXX1IYGIDtQCAYuQnZvHnioSqFCbKULtlOk4nx+tjPaHgQqe/sYENLOqnTHf
         r08y3PIw7rRP2+zDpZ+Ym336ttwRMBh3qcJysyNOG3LQ+GRrwjvVtIDyuwSWTqhOPX65
         CTbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797315336; x=1797920136;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WnAHN6tRptyAoq0dTVeqA+7bHsPEo5gkOMOSPlyCkto=;
        b=CG0xFuaCBsEQAVh2FKWrvboIQvPALQXoOEBSKDJ+Mz1p8tSY2GtlcbQKTBdIen+wnG
         Swj8ldZxKAJCRTdtX4fBudJLYyD2oOQ6zRd0k3l6OYOq7r1O9BgPCAgihMX2vVsKwNrK
         Hdocjb9nlOpTV8KZWXz3ikUubnHUdvAe25NkmWghFgjuGoVlznibeFTOLTEz89Mb/AsZ
         7zRAo9H5jz3IzAYrUZyfLLaG1zFRwe7PC7xQQDTMFZZT9Iez/zCYzzTpvIAGj7vdsnnq
         OmcRvUETypGIHhHDwohdHvb3j2pwlspFH6Sq8GHZKGEBEO1F3WlxVxL9OddB73eGEj91
         R6fw==
X-Forwarded-Encrypted: i=1; AL+hErHa8f58uAGxPpk8JhBrfKmGYeG9FOQtYKe2Qa154bNmoO9xVQ6+/oToLErfJIhokoJQzFqEW1oTyg3vUe7rhscc@vger.kernel.org
X-Gm-Message-State: APuU4Z9kScpqwDCCazIj16OcOASUf4vqDCJfBzlVjlT4xRZGIfilACin
	1JKFmumLRpFKHShHcRCHoOnbmpsC8CxXUYjKjWsyS1zc3bCJr/sW57gK3TxdSCoG3KbD8VLDYSu
	v6WJprcD2Uw==
X-Received: from otqf18.prod.google.com ([2002:a9d:6c12:0:b0:863:7c9d:aa3a])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:290d:b0:71a:ef4a:8684
 with SMTP id 006d021491bc7-71c623c1ad9mr7537870eaf.59.1797315336123; Mon, 14
 Dec 2026 22:15:36 -0800 (PST)
Date: Mon, 14 Dec 2026 22:14:57 -0800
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
Message-ID: <2654c92cc3d9c8ea2f945ac93681af8c59d01c64.1797314884.git.irogers@google.com>
Subject: [PATCH 10/10] perf vendor events intel: Update sierraforest events
 from 1.18 to 1.20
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

  https://github.com/intel/perfmon/commit/3bee0a817a6516d3d5e4086bee8cc79f9=
fd9c324

Re-generate sierraforest events with create_perf_json.py:

- Add MEM_BOUND_STALLS_IFETCH.L2_MISS and
  MEM_BOUND_STALLS_IFETCH.LLC_MISS_OTHERMOD events.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/pmu-events/arch/x86/mapfile.csv       |  2 +-
 .../pmu-events/arch/x86/sierraforest/cache.json  | 16 ++++++++++++++++
 2 files changed, 17 insertions(+), 1 deletion(-)

diff --git a/tools/perf/pmu-events/arch/x86/mapfile.csv b/tools/perf/pmu-ev=
ents/arch/x86/mapfile.csv
index 59254df7bfaa..0e02bfe54fae 100644
--- a/tools/perf/pmu-events/arch/x86/mapfile.csv
+++ b/tools/perf/pmu-events/arch/x86/mapfile.csv
@@ -32,7 +32,7 @@ GenuineIntel-6-(CC|D5|E5),v1.13,pantherlake,core
 GenuineIntel-6-A7,v1.06,rocketlake,core
 GenuineIntel-6-2A,v19,sandybridge,core
 GenuineIntel-6-8F,v1.41,sapphirerapids,core
-GenuineIntel-6-AF,v1.18,sierraforest,core
+GenuineIntel-6-AF,v1.20,sierraforest,core
 GenuineIntel-6-(37|4A|4C|4D|5A),v15,silvermont,core
 GenuineIntel-6-(4E|5E|8E|9E|A5|A6),v59,skylake,core
 GenuineIntel-6-55-[01234],v1.37,skylakex,core
diff --git a/tools/perf/pmu-events/arch/x86/sierraforest/cache.json b/tools=
/perf/pmu-events/arch/x86/sierraforest/cache.json
index 1fd727068a99..80ff1a064d87 100644
--- a/tools/perf/pmu-events/arch/x86/sierraforest/cache.json
+++ b/tools/perf/pmu-events/arch/x86/sierraforest/cache.json
@@ -137,6 +137,14 @@
         "SampleAfterValue": "1000003",
         "UMask": "0x1"
     },
+    {
+        "BriefDescription": "Counts the number of cycles the core is stall=
ed due to an instruction cache or TLB miss which missed in the L2 cache.",
+        "Counter": "0,1,2,3,4,5,6,7",
+        "EventCode": "0x35",
+        "EventName": "MEM_BOUND_STALLS_IFETCH.L2_MISS",
+        "SampleAfterValue": "1000003",
+        "UMask": "0x7e"
+    },
     {
         "BriefDescription": "Counts the number of unhalted cycles when the=
 core is stalled due to an ICACHE or ITLB miss which hit in the LLC. If the=
 core has access to an L3 cache, an LLC hit refers to an L3 cache hit, othe=
rwise it counts zeros.",
         "Counter": "0,1,2,3,4,5,6,7",
@@ -153,6 +161,14 @@
         "SampleAfterValue": "1000003",
         "UMask": "0x78"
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
+        "UMask": "0x8"
+    },
     {
         "BriefDescription": "Counts the number of unhalted cycles when the=
 core is stalled due to an L1 demand load miss.",
         "Counter": "0,1,2,3,4,5,6,7",
--=20
2.56.1.987.g2ec0ab4260-goog

