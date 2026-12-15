Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797315327;
	b=VTVL2+bMgNZY/dKrnRI5bhl93uvKeqTiHMZkpUGDPcJYOQlZMgJmT7Xwl+zQ5qZBb5K7
	 o++WwG1Oum2np0xdkDU2+qCPZj5STS4L2rTHcFzIlC2mwkBDl59tuFnfmyuCDFKOjkEtM
	 9qtHE71nELoTDgpfnTSOai37jD+ucx5J3M0a4XL9EMDkGNpI5sE6b7QwrePzJKEc/qbVb
	 WTyXc8NfBwv/5Yume1wxd4vBJJQea/7Os7dclkY01gWH3qW9I5N6a++ItezS1plsy4u5i
	 lU45XFbMNDypsWwb5C9Xbt2RaCHp4Uzt0QbxhSde07GGctEIgKdD/M3G9jiwxIPYN9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315327;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=P7b1ndRNRhB58cdVrDU1LdD4WpAqH2quaRuyG3+r7Z4=;
	b=rQlYWp9y8RDSSJ5H+iNHHntoa0p07r6lgfMqVdsL8hjRlqkJWH3cm5YBaZefj6TScICW
	 W2k6YV8UGMCtD7Z/fxDSNtcRUZnhNV6raOTmwOFagqNo7g1QJe4k51AEJm5wWClnFGZgL
	 YlqGhQetf4OixCgR8Figw3bFGJhTRQfjBNs2A1xWRhuajecf4arvl0eeW1AowlZ6YDafT
	 mt9/3zAG6kGkDGwH4MlYQlP6m8/RqTdz3bmOeKKZGgJl9dQm0De/7UlhYXG4MoQ/zMP13
	 uxJeI+XEjOkX3Zb1mRNP2lL8egKajWwnys54oqHeepdX68svgeLk21pRTcUVMTDPBIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Wl5eDrWt;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52B73606A326
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 06:15:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52B73606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Wl5eDrWt
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38355b03cb8so409079eec.0
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 22:15:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797315326; x=1797920126; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P7b1ndRNRhB58cdVrDU1LdD4WpAqH2quaRuyG3+r7Z4=;
        b=Wl5eDrWt0+T3H3oOXjQgJ4zF8ZJa1ZDP3k05ZD8qqkWbQLFXxx7KzoxBLKlpGWFw1M
         hNSMEdO4wUoMudK27Rw6eO1otT8XzOn8k3NnvDQhZUWupLff/1RU4Zy+af3N2JB9Zyix
         s09iyRUfzcovrm4vR6qwr4ITiv1jwlxFecgWwjOSWsgWxwPmjgx6KWiWY954ta6bK78Z
         VeRg14WnOTuH3d3HBMNsqBoiE3eUe058iZQ4DWTaPd64FcMYxZHgIP9B2+IV/ghRpopZ
         HKU8Odtw8V5ws+lwBsDOwsgIj5ZHkYA8t4xkq/w/h2H9YwYdv5NHntGJOR95Vw/APPld
         Ks4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797315326; x=1797920126;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P7b1ndRNRhB58cdVrDU1LdD4WpAqH2quaRuyG3+r7Z4=;
        b=uKz0iuNz+h4Cs5xARxWWg5BZeTJSfi5GeCaGGnnQ4bDik1uW1764gLyZC4EujSdRZE
         e0ezJygQR3R5FTu10ddwnKX1oFleBynNTNHEeMa4YjbB+F6CY9oEqPwkbiiIakXbUTzS
         2B4NWQ85LY3AcBkpjnU90lIx0y19/e4UTrjYRAbq0SPnb+QYXuxidpqTjP27wZbCVBpM
         07fdj/oJSNZLDrr4+1eNvG4cBD4myJlc6quaaC3sH9we3vkE1/RRbYraOvuaINXfJJSi
         TH0rTJmOrm5PMY+Ci+Jg7+GyHTr22EKCst/NWY0AV2XcUksPolJeC8s/vd+nJctypMVX
         fkvQ==
X-Forwarded-Encrypted: i=1; AL+hErGaSn5dwuqyihcD8JJ+3ErHprOzAwYAUDMwaWUwWi4uGFNfQF5QIzaquBjg64EoEBlgGLZ8LOcJ+q+vgqUL9pjB@vger.kernel.org
X-Gm-Message-State: AB4q+uG3eWj0ZTzRxpzSyRJ7lpnWajMyRH2GXp6StPGLaScK60ehaw09
	Unp80pFK1s+IlkVHu7jM/2Vz+kMfamauDtaRQkF/Nd9y6KfvL6Y+EH9qFWUDEIAlruBIYotj3Yr
	pe1QAkqL7lg==
X-Received: from dybtx4.prod.google.com ([2002:a05:7300:f284:b0:387:491a:9d74])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:7496:b0:389:a992:beeb
 with SMTP id 5a478bee46e88-389fc948884mr10833387eec.14.1797315325797; Mon, 14
 Dec 2026 22:15:25 -0800 (PST)
Date: Mon, 14 Dec 2026 22:14:53 -0800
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
Message-ID: <f52b8c60eaf215641f30007e91ef700585424d61.1797314884.git.irogers@google.com>
Subject: [PATCH 06/10] perf vendor events intel: Update lunarlake events from
 1.27 to 1.28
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

  https://github.com/intel/perfmon/commit/816178ad0ba51d2d9751208ed60bfe8677993c73

Re-generate lunarlake events with create_perf_json.py:

- Deprecate cpu_core L1D.REPLACEMENT.
- Update cpu_core ARITH.IDIV_ACTIVE description.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/pmu-events/arch/x86/lunarlake/cache.json    | 4 ++--
 tools/perf/pmu-events/arch/x86/lunarlake/pipeline.json | 4 ++--
 tools/perf/pmu-events/arch/x86/mapfile.csv             | 2 +-
 3 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/tools/perf/pmu-events/arch/x86/lunarlake/cache.json b/tools/perf/pmu-events/arch/x86/lunarlake/cache.json
index e324c7e2a954..b9fcc60fdc41 100644
--- a/tools/perf/pmu-events/arch/x86/lunarlake/cache.json
+++ b/tools/perf/pmu-events/arch/x86/lunarlake/cache.json
@@ -39,11 +39,11 @@
         "Unit": "cpu_core"
     },
     {
-        "BriefDescription": "Cachelines replaced into the L0 and L1 d-cache. Successful replacements only (not blocked) and exclude WB-miss case",
+        "BriefDescription": "This event is deprecated.",
         "Counter": "0,1,2,3,4,5,6,7,8,9",
+        "Deprecated": "1",
         "EventCode": "0x51",
         "EventName": "L1D.REPLACEMENT",
-        "PublicDescription": "Counts cachelines replaced into the L0 and L1 d-cache.",
         "SampleAfterValue": "1000003",
         "UMask": "0x5",
         "Unit": "cpu_core"
diff --git a/tools/perf/pmu-events/arch/x86/lunarlake/pipeline.json b/tools/perf/pmu-events/arch/x86/lunarlake/pipeline.json
index 42c82b68a2f2..38c4d2d8b7e8 100644
--- a/tools/perf/pmu-events/arch/x86/lunarlake/pipeline.json
+++ b/tools/perf/pmu-events/arch/x86/lunarlake/pipeline.json
@@ -51,12 +51,12 @@
         "Unit": "cpu_atom"
     },
     {
-        "BriefDescription": "Cycles when integer divide unit is busy executing divide or square root operations.",
+        "BriefDescription": "Cycles when integer divide unit is busy executing divide operations.",
         "Counter": "0,1,2,3,4,5,6,7,8,9",
         "CounterMask": "1",
         "EventCode": "0xb0",
         "EventName": "ARITH.IDIV_ACTIVE",
-        "PublicDescription": "Counts cycles when divide unit is busy executing divide or square root operations. Accounts for integer operations only.",
+        "PublicDescription": "Counts cycles when divide unit is busy executing divide operations. Accounts for integer operations only.",
         "SampleAfterValue": "1000003",
         "UMask": "0x8",
         "Unit": "cpu_core"
diff --git a/tools/perf/pmu-events/arch/x86/mapfile.csv b/tools/perf/pmu-events/arch/x86/mapfile.csv
index 57f879fe23d1..274af5be1b8a 100644
--- a/tools/perf/pmu-events/arch/x86/mapfile.csv
+++ b/tools/perf/pmu-events/arch/x86/mapfile.csv
@@ -23,7 +23,7 @@ GenuineIntel-6-3A,v24,ivybridge,core
 GenuineIntel-6-3E,v24,ivytown,core
 GenuineIntel-6-2D,v24,jaketown,core
 GenuineIntel-6-(57|85),v16,knightslanding,core
-GenuineIntel-6-BD,v1.27,lunarlake,core
+GenuineIntel-6-BD,v1.28,lunarlake,core
 GenuineIntel-6-(AA|AC|B5),v1.23,meteorlake,core
 GenuineIntel-6-1[AEF],v4,nehalemep,core
 GenuineIntel-6-2E,v4,nehalemex,core
-- 
2.56.1.987.g2ec0ab4260-goog

