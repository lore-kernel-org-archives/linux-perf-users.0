Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370416;
	b=JYKZjXpxEGQBED6UHzsePiyBm7woMaBLn7XBbc6C/UsxBvgFF2b4EcAyO1bETyyk9Fb4
	 /+yXAnW4VBQgqQvvHiqmV6Ug1Fe9ZA1VsCPBM/bZtmShbFCNasWcP1sqHFQgbohgW1P/K
	 HFBAkpTeKy0cRSDvvMnjmIqjnbATV2CTUaJbzm2gf8nKKu8H/sLsHSV2DucgxTkMeeQb3
	 RaaNUKIsA1LYhz1sKwzRXe2D2GuWEhrabedchEXa3jzAK4ymhB0Y9kUVihSSKQIFukU+W
	 TtZUNNzNaly74s8oTAvQRHngUT9/tyjCRfgK1iQ/ToRQGha/X3pKamOdUuU/XxgVDUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=PJLySEWxCMvYvFYTNc7/KJDf/ztu9iWjGbWHo4UyPRw=;
	b=URKQgiMBwKdFI67vQmIEJH/9o1nELecDGP+Rb6eihr+pao5xO4JmGZC8oroSg+R3hN7h
	 P2pzfGUZk59sQSX89nLbkijr/auzLsqqb0FGifLsDHRilHVsGh2m8/TQP7WN4rlfk2ctH
	 YuL+Mj9Opls+/0TNO0A1Kc5F91Qz8pgNzH0yXxZEZwHBxMPxA6X2/zJyisXxr39SiD57D
	 skGIeRbPIUn0IXk4iKmVvv85SlgDMsbiXPoegIG6cVDKCS6nM17RVqN196/D0CabRoeAO
	 C4pJI5f5wZZnpqD8SUOppecBBYsJHe8YmDHtSY6/MUnYhSAuxOdvM0y6zNkbvu9xxmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=faOz466+;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD579606A32C
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 21:33:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD579606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=faOz466+
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-30bcb065bfdso1460757eec.0
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 13:33:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797370414; x=1797975214; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PJLySEWxCMvYvFYTNc7/KJDf/ztu9iWjGbWHo4UyPRw=;
        b=faOz466+IlyxO203SMHepZyhg8xa5xzD2baePIVahkD8+fXx9k4fwqqo89mcIQOtb9
         Nb5q4jZzJSZIaXsrJuTZs90HIyD56Ln697bXtvYbY6qRkR4hrmoxP1DbH1Mbe1ZHf6qz
         bx6zv9J8ZSBbEJEhxnHMOwMxAIiRk+eQ12FExNQZesWRMxeJEdLOtB/OBe9EdClyzTt4
         ++R0VGCkbWkaFrFxgxRj8Uh8eV4mi8GCYWo1/nDwzqfjJR7X2lmWNrxOJUb1+8NREUyV
         BqGHlOyqfRu5H8+WY5a1ITEUsgnACi9T1dNDT0WLm5MjeflNpHV7nRyZFH5h/7+gn8DS
         hyaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797370414; x=1797975214;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PJLySEWxCMvYvFYTNc7/KJDf/ztu9iWjGbWHo4UyPRw=;
        b=tRdXZSOuG8P/ErD//GRP9R8HZFwdLugjAkzAf1whkMgfR+Rw/vodmkOcy0ihHpDtW7
         mMNsdp5jsy21gfnKZH8GySe0pRxLJ8nGt8szie6KAJ8B6dJ1A9/sxxbHbZJhQMOlQApS
         zuge7VP+0Fncuk8q7vePQj7K3/IgCkIElliypHXmlf2CSzVOq0WKDHFxvg+ylQh/ie8u
         nGkUtun+xD8i0baGYttSAQXnjhWe4k+PdxA1TWE82rpIPkGCyzBG85IQy2R/p5K7k9Ag
         FXYK/v4hjShdlaVk5XoFxP6zpbrw7J168NChbVSaiUL+r77Opa4EDY4fQkcYKx8MSxVF
         d0hw==
X-Forwarded-Encrypted: i=1; AL+hErEzFGW1lcWYpOU7wxy2JmXT90IKCU/MTGeiPply2mDEzDCopsB8EqMe/tpJx3T4PvK0uYCHaTxxXinnSjhfl4lQ@vger.kernel.org
X-Gm-Message-State: AB4q+uHkPTc4B8JLk+1lBE5zLjjCc5gqv89hbKCfMhYijr9FgQkPTWxG
	XkU+otPXeFnAAsDFc4vDSLZ8lYJH3b3J5sEjk2r9b4L0L0ierAUzyIGB0ao0BSuoSrN1+x7LPpd
	ONGoQ9vi+cw==
X-Received: from dydn4.prod.google.com ([2002:a05:7300:7304:b0:386:2134:b328])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:53d1:b0:38a:41c3:a969
 with SMTP id 5a478bee46e88-38a542fbcbemr743884eec.19.1797370414051; Tue, 15
 Dec 2026 13:33:34 -0800 (PST)
Date: Tue, 15 Dec 2026 13:32:25 -0800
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
Message-ID: <472dca4684cbc6feeb76e7aec5c82f80ef34c152.1797367001.git.irogers@google.com>
Subject: [PATCH v2 06/11] perf vendor events intel: Fix graniterapids PDIST
 counter descriptions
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

The MEM_TRANS_RETIRED.LOAD_LATENCY_GT_* events list counters 1-7 but
advertise "Available PDIST counters: 0", a counter they can't be
scheduled on as intel_glc_{,pebs_}event_constraints restrict event
0x01cd to counter mask 0xfe. Re-generate graniterapids events with
create_perf_json.py, which now only lists PDIST counters within the
event's Counter list.

Fixes: 82acba742dfe ("perf vendor events: Add graniterapids retirement latencies")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 .../arch/x86/graniterapids/memory.json        | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/tools/perf/pmu-events/arch/x86/graniterapids/memory.json b/tools/perf/pmu-events/arch/x86/graniterapids/memory.json
index b3e43be07eda..a13877825aa1 100644
--- a/tools/perf/pmu-events/arch/x86/graniterapids/memory.json
+++ b/tools/perf/pmu-events/arch/x86/graniterapids/memory.json
@@ -72,7 +72,7 @@
         "EventName": "MEM_TRANS_RETIRED.LOAD_LATENCY_GT_1024",
         "MSRIndex": "0x3F6",
         "MSRValue": "0x400",
-        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 1024 cycles.  Reported latency may be longer than just the memory latency. Available PDIST counters: 0",
+        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 1024 cycles.  Reported latency may be longer than just the memory latency.",
         "SampleAfterValue": "53",
         "UMask": "0x1"
     },
@@ -84,7 +84,7 @@
         "EventName": "MEM_TRANS_RETIRED.LOAD_LATENCY_GT_128",
         "MSRIndex": "0x3F6",
         "MSRValue": "0x80",
-        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 128 cycles.  Reported latency may be longer than just the memory latency. Available PDIST counters: 0",
+        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 128 cycles.  Reported latency may be longer than just the memory latency.",
         "SampleAfterValue": "1009",
         "UMask": "0x1"
     },
@@ -96,7 +96,7 @@
         "EventName": "MEM_TRANS_RETIRED.LOAD_LATENCY_GT_16",
         "MSRIndex": "0x3F6",
         "MSRValue": "0x10",
-        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 16 cycles.  Reported latency may be longer than just the memory latency. Available PDIST counters: 0",
+        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 16 cycles.  Reported latency may be longer than just the memory latency.",
         "SampleAfterValue": "20011",
         "UMask": "0x1"
     },
@@ -108,7 +108,7 @@
         "EventName": "MEM_TRANS_RETIRED.LOAD_LATENCY_GT_2048",
         "MSRIndex": "0x3F6",
         "MSRValue": "0x800",
-        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 2048 cycles.  Reported latency may be longer than just the memory latency. Available PDIST counters: 0",
+        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 2048 cycles.  Reported latency may be longer than just the memory latency.",
         "SampleAfterValue": "23",
         "UMask": "0x1"
     },
@@ -120,7 +120,7 @@
         "EventName": "MEM_TRANS_RETIRED.LOAD_LATENCY_GT_256",
         "MSRIndex": "0x3F6",
         "MSRValue": "0x100",
-        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 256 cycles.  Reported latency may be longer than just the memory latency. Available PDIST counters: 0",
+        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 256 cycles.  Reported latency may be longer than just the memory latency.",
         "SampleAfterValue": "503",
         "UMask": "0x1"
     },
@@ -132,7 +132,7 @@
         "EventName": "MEM_TRANS_RETIRED.LOAD_LATENCY_GT_32",
         "MSRIndex": "0x3F6",
         "MSRValue": "0x20",
-        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 32 cycles.  Reported latency may be longer than just the memory latency. Available PDIST counters: 0",
+        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 32 cycles.  Reported latency may be longer than just the memory latency.",
         "SampleAfterValue": "100007",
         "UMask": "0x1"
     },
@@ -144,7 +144,7 @@
         "EventName": "MEM_TRANS_RETIRED.LOAD_LATENCY_GT_4",
         "MSRIndex": "0x3F6",
         "MSRValue": "0x4",
-        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 4 cycles.  Reported latency may be longer than just the memory latency. Available PDIST counters: 0",
+        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 4 cycles.  Reported latency may be longer than just the memory latency.",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -156,7 +156,7 @@
         "EventName": "MEM_TRANS_RETIRED.LOAD_LATENCY_GT_512",
         "MSRIndex": "0x3F6",
         "MSRValue": "0x200",
-        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 512 cycles.  Reported latency may be longer than just the memory latency. Available PDIST counters: 0",
+        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 512 cycles.  Reported latency may be longer than just the memory latency.",
         "SampleAfterValue": "101",
         "UMask": "0x1"
     },
@@ -168,7 +168,7 @@
         "EventName": "MEM_TRANS_RETIRED.LOAD_LATENCY_GT_64",
         "MSRIndex": "0x3F6",
         "MSRValue": "0x40",
-        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 64 cycles.  Reported latency may be longer than just the memory latency. Available PDIST counters: 0",
+        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 64 cycles.  Reported latency may be longer than just the memory latency.",
         "SampleAfterValue": "2003",
         "UMask": "0x1"
     },
@@ -180,7 +180,7 @@
         "EventName": "MEM_TRANS_RETIRED.LOAD_LATENCY_GT_8",
         "MSRIndex": "0x3F6",
         "MSRValue": "0x8",
-        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 8 cycles.  Reported latency may be longer than just the memory latency. Available PDIST counters: 0",
+        "PublicDescription": "Counts randomly selected loads when the latency from first dispatch to completion is greater than 8 cycles.  Reported latency may be longer than just the memory latency.",
         "SampleAfterValue": "50021",
         "UMask": "0x1"
     },
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

