Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797315319;
	b=KY2fGFXEp+EPf3wZfn2sWW8XEmqCNzzBOFI1PmB/cl/MCjvK/wubc89r7irw6Uc/QzEN
	 4aX5RW7c5y98HR8IgdbscX3FyfBBUSqW2zc3Mbs5LT1FwiBcbIMiR5tsxXULGeAepU4+I
	 tyD8gjvIyXQwgTfYxC4PnnIVtkND3mNDGql7rMJ4RXBQS64/Yc9jppbshD77xqD4rUI0O
	 ct6QieCnTRqlO3IghFOY+IahEZ9gRcyJOZP5EN9y9EdMRWDVm82xMI736ZWX6ZWsCC5bG
	 PhrEfNGR9tr/oFESMj8OzTXk1SOfrAC6kKEKjE5nSZ27DPpnSV3fMyfARClSuP5nRjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=pC3tQ7i9UcPvUTAbjoN+wfc+FB2KeEEf2s6BzA+9vbE=;
	b=ddIrLRbJfQat8O48xaqXytKnMnyzaxui0JZcmKYEu4TbjOp1acy8LZmD6G7va6ls3YgP
	 O88FUcxHsQ38osQHhqD6RVzz6nyKWmLnfQjatLk5BqfcKdYwZxr6GG1afrLLCuhuTjGfw
	 D9RS9rJa44VdVroZHqMr8P3nbuExpWeNJZZeHXF0r8Nwo7zDKNKeEQ956kmGGweHN/mJS
	 P1lTfR6wJWcfH7L8QFOE+hpvUB3TbpWvD5K5Yt6OBXh/zbJRD5RnEnjM59KnOmOd1th11
	 Al/4FdL8b4h8GpFvwfXi0yqHzLqsQvYYUbI76cZVHn/VACoY0S/XmZf9CyQP5aK2+tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gIj2FEon;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB775606A32D
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 06:15:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB775606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gIj2FEon
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386a0f79047so438663eec.1
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 22:15:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797315318; x=1797920118; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pC3tQ7i9UcPvUTAbjoN+wfc+FB2KeEEf2s6BzA+9vbE=;
        b=gIj2FEon7IWKJ+Yx4kfXtA9/biI2fxL/uWUgHQ14/GNYNXyRbSYGDkZE8kxvS8QbiH
         u624QXpAQ5w+Cq1FFkWtD3ZbkNVgqwh20eJfJ5fAc94afQSNpV7MdRRWKILfxvgDs+4p
         Oqu/XbST9MOtPWQDlDRe9XkBzVefII1nbSag2l8k5o+nkOGnjeWgoGfbl0Zh/oN9V3Uj
         uyu7P3CbKuAmIVlFKKR4N/fEFpCKTka8U2ABSw8yIZeeJP9uqoWtvAN1Irb9abTuZkw9
         i/EyyYkxYz2cQQWbfTjEoXJmGsfDrnKM3lp5yIjyO/4I11M8nVjHRKqxd5ksEBeWte6K
         yZdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797315318; x=1797920118;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pC3tQ7i9UcPvUTAbjoN+wfc+FB2KeEEf2s6BzA+9vbE=;
        b=ULRx7ROjSFCW6HOa7PpkT+GiJgwCUlAkgF4HVh6n8tsalKEeN0K4jm4v7USVz0gBB6
         EzmVmA5a6V0y4GzvuF/FPh7IilXeKCAgBhJw3xOzmmSj09SfnX1acFxUxISgxh53qL/u
         IngK5Z4SXnOQSbPEQuEUjYBFB5xGELWut1qM0iYjZ1sYmPP9wxWWzq78+XoDghFKlzoC
         3T3dBUnmHwMUj3C3eXbObCD4AWejlQnLYV1yGDRPe5jsftNE+8KRh1lGYwq60t9DVutm
         sTA6Pz3Yk9z3U+nsvCZ15wxfl/UCyNfnpEVxKyAQVsxQ/znjTSFJlvPV8eQzFNFLu624
         3/iA==
X-Forwarded-Encrypted: i=1; AL+hErG8oIg/dzuXWQnC6jg5CwoiPz9KlFcarXCBGA0EeXilVxCKfrE+mtfDU9ALIoCGFqwgORpNdgRty4ckigEWceWN@vger.kernel.org
X-Gm-Message-State: AB4q+uH0FnQl78r1dFFcqq9wuZQ+pTEMdMS8ZG2xNTU5eIv11TyDNvyf
	S862LvcTEvCqixoK/0k8faC3gdDyF7am1OQtnyATpVX9Pst3cJ9o7G6dXxRQfQtapUrSqtIqyic
	jC1kJJq7Nxw==
X-Received: from dyba20.prod.google.com ([2002:a05:693c:63d4:b0:385:6092:b1e0])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:608:b0:387:58bf:9f57
 with SMTP id 5a478bee46e88-38a40ab5611mr1405266eec.17.1797315317564; Mon, 14
 Dec 2026 22:15:17 -0800 (PST)
Date: Mon, 14 Dec 2026 22:14:49 -0800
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
Message-ID: <19c5cd8bc517e96b17f82ba5831cc0a0249b0403.1797314884.git.irogers@google.com>
Subject: [PATCH 02/10] perf vendor events intel: Update alderlaken events from
 1.41 to 1.42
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

  https://github.com/intel/perfmon/commit/9a84868c0e145d9dca4a1bcac4d0e170f803d61e

Re-generate alderlaken events with create_perf_json.py:

- Add MACHINE_CLEARS.ANY event.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/pmu-events/arch/x86/alderlaken/pipeline.json | 7 +++++++
 tools/perf/pmu-events/arch/x86/mapfile.csv              | 2 +-
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/tools/perf/pmu-events/arch/x86/alderlaken/pipeline.json b/tools/perf/pmu-events/arch/x86/alderlaken/pipeline.json
index ad3acb109bd8..f9c7884e0137 100644
--- a/tools/perf/pmu-events/arch/x86/alderlaken/pipeline.json
+++ b/tools/perf/pmu-events/arch/x86/alderlaken/pipeline.json
@@ -416,6 +416,13 @@
         "SampleAfterValue": "1000003",
         "UMask": "0x1"
     },
+    {
+        "BriefDescription": "Counts the total number of machine clears for any reason including, but not limited to, memory ordering, memory disambiguation, SMC, and FP assist.",
+        "Counter": "0,1,2,3,4,5",
+        "EventCode": "0xc3",
+        "EventName": "MACHINE_CLEARS.ANY",
+        "SampleAfterValue": "20003"
+    },
     {
         "BriefDescription": "Counts the number of machine clears due to memory ordering in which an internal load passes an older store within the same CPU.",
         "Counter": "0,1,2,3,4,5",
diff --git a/tools/perf/pmu-events/arch/x86/mapfile.csv b/tools/perf/pmu-events/arch/x86/mapfile.csv
index f58f0d34757d..83d55c0e7d61 100644
--- a/tools/perf/pmu-events/arch/x86/mapfile.csv
+++ b/tools/perf/pmu-events/arch/x86/mapfile.csv
@@ -1,6 +1,6 @@
 Family-model,Version,Filename,EventType
 GenuineIntel-6-(97|9A|B7|BA|BF),v1.42,alderlake,core
-GenuineIntel-6-BE,v1.41,alderlaken,core
+GenuineIntel-6-BE,v1.42,alderlaken,core
 GenuineIntel-6-C[56],v1.21,arrowlake,core
 GenuineIntel-6-(1C|26|27|35|36),v5,bonnell,core
 GenuineIntel-6-(3D|47),v30,broadwell,core
-- 
2.56.1.987.g2ec0ab4260-goog

