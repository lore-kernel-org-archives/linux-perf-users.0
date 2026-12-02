Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199748;
	b=txT4dSXtJgXajcNtsuNHBdAdP7fmFpteB2HT+cW1xy9leAw1Z2bAtaQuQp+IFAGGLzgi
	 MkW5QhxrTJgXAIV/rpjH+bhUW74dBc8nIErjQqBqWFr828qEl0S4SHMeA7+dyf81SNnFF
	 Nc9wGYUKmw94HyPeF8qopey8uQWylttTZFcHWcDAMx6W0OE8RiUGjkjcdt1jD6/NH+oBl
	 O/l0HbGfq3iFDJUHI79/8yOXFTiML6ES5i3KIhNBoFyqswlMLj+adzUQFdMAuth+Bx8ib
	 b6zYopi7K86I/E2yn7hxDRm+z+vzmNdeVKbpB5IFMw5myycG8G1U/7aZULmngLIIcnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Xfa5XTgrRi3s7p8uhs7g7fz7vHBe28U204CnYc//He0=;
	b=SjE3B0mKEyL/Aax5Q4kPvIaIkisbyZc3nbdoT56Nu/8KZP7Rd1a0fBZHvNjcZ4e9ufwI
	 N0bMlsMrmUCuH9N+C407Doav/UJggFsc41s4X/ciZiLzA9RB1S6Vqqm5edj0eF3U8JZ0P
	 bF9/bVGn2cP1BpKXOsQinZUfOq5zmXUtDKnMUeHpb1zDK/BB3UoAicYT1rMMTgZtrKC0W
	 WnjMJBAQCNdg+mJ3+al0qGmm6qAm6UXucdf4b0Klq9fbewwikvVeJLSR81qaBOOtQLXOw
	 UQJaU65PnCeHXuxV/4SszQyGAwsuM0YcrnrsoDUlurWZfzySa/WYFcXB+wvsCRlWopw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HuuG454a;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BDC5606A68D
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 08:22:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BDC5606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HuuG454a
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-14373747468so12309002c88.1
        for <linux-perf-users@vger.kernel.org>; Wed, 02 Dec 2026 00:22:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796199747; x=1796804547; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xfa5XTgrRi3s7p8uhs7g7fz7vHBe28U204CnYc//He0=;
        b=HuuG454aLQDBkKbS09hyFs1GfBNo5W/++25RPVFhjMm/NaSn0I3haUE0ClU0O1OSX8
         Lvj/MRFz8GftNxVl+X9SRAxtgsJiMmNH3MBXjvFBXXjCQHkKC4hO0eTDi1nCfpMXumgY
         e1/WEhsHRmKw02nhSs51T3Ga84fVVRXxpYI/mhZK6u8bYD544X55na9fnkiEVVjicPYq
         VTWl654F8EGY5SoCZSWsBGt/+AJEcqdUzD05HJMve+4N13rXixBfDI4OCZ6i8zwR+Y4o
         sTGwDhnLnRdb6MNaolNmIi7ashyn8lGkYBKpFliNeJoUinxVIRvcF6MM39qH6U4krOJB
         nA+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199747; x=1796804547;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xfa5XTgrRi3s7p8uhs7g7fz7vHBe28U204CnYc//He0=;
        b=CsU3ZISmo0SMMaRLXKFLqtlhkHYhrqv1T9JeKVCZfkQ3LZHLaWaanFVLw8bEYfPPpG
         Z/kVPDdj/iKYyYed4HSHgCFk2qDwlp9gY6Z/nw/93eRyVfhUVm7EAEdjch35Q1Y+dQfa
         xXoUX6CfjIlq5PLIWaAesw2R6NNBiLlD5QTK+NqO1VLeUjfEUFC1z+jt/QypjF+aQjP/
         W/DLI/4XmI7OQ2TNiFi5UBODRKlptzJjNHtY3c3zLmIc506UmVcOLqXijCTGmsqXhJ+Z
         uQYJHeZRM4yzfFc0xNAHOJbb7wTC1+bxKlyg624fe13gU+13NtMEP6xnGxoLjc+Dcj+U
         QYYw==
X-Forwarded-Encrypted: i=1; AL+hErH510upMEkmlrLKEwVURO5IPEYn9dJDdKZHQ1uxE7U1cxJyyNRAcpzdCn596YqqtfUQQMSk7ZI0h3Bo6Bb3n8Q4@vger.kernel.org
X-Gm-Message-State: APuU4Z+JnXcCbamU4EqEaIxUd7HILnNO2NIAv3KOF55tC0qKrYtmDmgL
	FZOh54jX+Vteudz52JGAZ8LsP7qyRLJOJQdexoJbWz90zKm3Clb0ArC0isws/R555HD90P/MkvY
	T0lqbkV1W/Q==
X-Received: from dlbds15.prod.google.com ([2002:a05:7022:250f:b0:1b5:3561:2fe9])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:c9c1:10b0:183:3c2a:ae8
 with SMTP id a92af1059eb24-1b55690bb6emr35371442c88.41.1796199747099; Wed, 02
 Dec 2026 00:22:27 -0800 (PST)
Date: Wed,  2 Dec 2026 00:21:15 -0800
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
Message-ID: <2139a124efbaf1ed9b0869742ee1c1f4970333e5.1796199085.git.irogers@google.com>
Subject: [PATCH 24/36] perf vendor events intel: Update knightslanding events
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

