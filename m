Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370400;
	b=CSc9WZj5Hr3Giqem6+gTJqWvddyuvT8a5vF/67eb88SIcuba9WuEPNrLixfMMIQYtrOo
	 YT7O23fzGv+bDBel7hyryEvMpCGFy0vzU5M75BZqI6xrrpg3IyHVe9ghaRsZvPKPRN243
	 HKi2vjNYqysMaeGW9/KhKLUWR9qsYdnLGnEWJkY2wCb8fr1Otk/AZoK0kcYwW55YYHaFk
	 Hg9i0svAxFAPXKlqBbMM/nC1HlN9r7tUG8NHkH+mKh0bW8+sXTW+PuhWO0ddLXSPMXCAu
	 enLn8phkXsx20EXU/UI5npmHr11U98JUN8x3ECWCI1IwBbnSX5yoTnKAAmbBkOb82ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=oLMWM8UJoIOgckWdybLKN2N01duTbrVhl74E0ZuZQzQ=;
	b=EuR6375yfxIb3M+ksSNzWH/eUC8hM+BCE2JQmSgAPGLn5zXt0yM0CcJ307+aETgTxe7m
	 bO9lzOk0PYySEKD98jflqbuzfIymI5UC8fLfRb5vOL2BbAvvxAaUemveoBqb5Ns1aP04J
	 NbqxRWBOzWpeitF+P83BncCx+UMgDfZzHrh6KXT/MqpEVf7LuNxEE7GS7zEsg0WrwxeEn
	 IilgXtQagAjc/fT3bjmRhHSaWUeZImzj2O1+nBYPf1J7AM0rh2PiSpIgmfcof9nUT5/RS
	 UKp9RJeGDSwngzTuOv9AGwBlrsTFabkVKw6Lp10ZkEXaeEf/olhLMAItAD25uX4iRgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iou7gjoR;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AD09606A32E
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 21:33:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AD09606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iou7gjoR
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so1499974eec.1
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 13:33:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797370400; x=1797975200; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oLMWM8UJoIOgckWdybLKN2N01duTbrVhl74E0ZuZQzQ=;
        b=iou7gjoRTZFyy7uv7oFnMG2WvhW0ho6u80CfyNap/9n6OtrGHaVUlKyBrOGm1eay3s
         JeAEtNuYjE4WY7buhl7XftpkkUZZ08zQa8+55wLzoAeS6IeEGrHfdlh7k6zxVgqJmCpS
         BDYEs5NbgFZjp8tzzmJ1jksNXQ/MS8gMW5gCTHcbYEJrY7YIVxjQ97pPi6/MalHi3ts5
         24QbimqlpExUVUZ3sDyKT8gyusN2KKqFe4rVC7jq3U9Znel99lYvfK7QZTEgz7ZbwmfP
         uiIOyP/u8yJkTqG8UHmDV3huHMGcLtbtPkY4qa6ITCeGN8fzB6IjBUtwyD0JV0SYR4Db
         2GLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797370400; x=1797975200;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oLMWM8UJoIOgckWdybLKN2N01duTbrVhl74E0ZuZQzQ=;
        b=q7tiAQZ425qeEWDcIXbEY3xmaQ0jbzuWi7chT6ges3Yrj9auopvgQrrPY6yH5LMM7n
         17fYRFi3Goke61CJB2MVW4j87uI7W5RDP6KlCuS2JmlzXckFHN9FgTBV+Es2sFvFL9h2
         WDk/ot1m0XMp8IITBXeobhD/02D6alIKvRu/seyFEqm6O8nvAdi/0Ozh8+opK4CCCtWa
         XEqUn7Ajupy75jdCGGGGezKwR79gFuCTno1qzefCFDLZMIct7eIl18hPtUmPgyAggOHe
         p8zpuW48RIbw9ta0CazA0RX+Rfx3GSwx6cbHTcIIV4IRBGbjxQLuALyu5wpwMHGdbM5d
         8kgw==
X-Forwarded-Encrypted: i=1; AL+hErEvCDbP7vuiG9xKj+lV7//10ln1+lAH84yMKOJq/MhaoNWWQXgo6/kH6ayMNVwmUbnCEXJG2+tYk/f5DVIvQmmV@vger.kernel.org
X-Gm-Message-State: AB4q+uFGx5fudeS2yv2H28pPyeAtGp8WJ+1D/p3Rm3Jol3puZ73nxGwi
	4bu+slFy5sBH5vnecpIa2DquBPq8S5nY8ETgXvfC4bx5YebUOH+M/r+V878PgCQvUQzabDl2lw6
	GTvEhiyZFSQ==
X-Received: from dycoz6.prod.google.com ([2002:a05:7301:fc86:b0:385:d2b9:379d])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:6885:b0:387:43db:4d5
 with SMTP id 5a478bee46e88-38a53f18fd7mr881621eec.2.1797370399240; Tue, 15
 Dec 2026 13:33:19 -0800 (PST)
Date: Tue, 15 Dec 2026 13:32:21 -0800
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
Message-ID: <342fd102f3d98005af24d9750c8a00907f37160d.1797367001.git.irogers@google.com>
Subject: [PATCH v2 02/11] perf vendor events intel: Update alderlaken events
 from 1.41 to 1.42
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
2.98.0.rc1.278.g4ba0cf19fe-goog

