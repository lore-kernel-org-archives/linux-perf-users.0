Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796283456;
	b=E8BVLfGnwGam3xHRlpUWr5u/onm6T8nmYTdFMXNDlss3+igiWqM1wbFwTNQPzEom7RWs
	 G6fjftBR+U/PJmCc2NPyrvAbtdnxwURnMY76tqbY2bdeZKfbpl7PYq8XWHWO5J0C8Bakz
	 naEO0HiKLg1X4h63MILIOzvM7n75SbR4Ev0JcY8CNmgvuBTSnHAHtcVrDQPnptf3GuoMR
	 SOcSjyitgpGc0Rrl6qWBZ1pN7eu14A3Fe3BQmG5obkf07leqhfdKhj81p6bQ9osWnc0kw
	 1iASArO7jNKr+Zb5XCdyuQaJwtqUXqAHQtdh85lM0RijiMiUJC1uyn9YblbGMvWhAoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796283456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wEZZcD+NtOpVfHc5TNKdJNdeVXGST2OsziRzfURlL8Q=;
	b=fDgUD6jqXZx10hDhHiOayUgg08XbQ7e9VqOLo6bITGz1Aj9DU+QhVex5chIZFj863yNJ
	 LH7sqwgYoz2BkhIRAmDA6ylOhkLeBOYRyey1JDmaEOJHoWchO4ch5yRZPLW0/iopPyfOL
	 qoG+6MNC03eF53raOJszRR3uMCYesxK2hxKtiI+hngcrrHJkFnwvoG6P9fRC1YxQkDuui
	 nXWYNn6jt8qD1sx1lvH2WSCPxKbh+fh1EnPL1S0YW31rGCVq6PqbyguuwwbZEI8tLCN+2
	 lqmb/p6ncAcqEMdyOcULIgQCGTod0KnVlx6Dfdu5m978BBULseQuShLmzOYXvlm/KMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CQ+R6337;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4838606A32F
	for <linux-perf-users@vger.kernel.org>; Thu,  3 Dec 2026 07:37:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4838606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CQ+R6337
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f052ae3c86so77299445ad.1
        for <linux-perf-users@vger.kernel.org>; Wed, 02 Dec 2026 23:37:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796283455; x=1796888255; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wEZZcD+NtOpVfHc5TNKdJNdeVXGST2OsziRzfURlL8Q=;
        b=CQ+R6337MjBfssCYZvOgIiUC9jizxpnwt9Q+U/23hUh8g5ttOZFah4YUuMzwT7fX1d
         tfJJd+6vtACqJA+TYFoiWnNNSRyY0Uw5ldtiQUzVLzDlUFvhpI+BTJqVRiYXlarMd4JC
         dHnNvShZiBsKkeK4J8nRU4in2cp5Ft9vPQMLoHdEEkrjqXz9b12EfEWppCd16wYtEgbt
         SSMT8H3OctfJl19uatadkyFAuZDho3R5EN1gZPmWr1wMtQynuok0g80VX5enW4Hd6CwU
         0ONLuFIUW73KfQrlKsIGlQ4jhvMRKrVdy1NoEHboZOsfhX9Iz0QlmECfN4vgbBG4h8A3
         CLeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796283455; x=1796888255;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wEZZcD+NtOpVfHc5TNKdJNdeVXGST2OsziRzfURlL8Q=;
        b=fuvbBMXlJ2ad+z2QlroiEagPBW51wZoLNyyvKg2UvKX/kv7gBvQaR+2yPSVV1/PLRS
         a2oiewfqN1pp/mUeMA7qguPrXV5OkhnfVjlFEZM3PEaB2r373zbNi1BMYm4u9NyMzaFY
         HvW665KLBRV8kR4DrZF6JlIXADeHHPHho2cBnYS+CEAXcn1VjPrIhRyduJ6YRsioi7uN
         wEdue3wJEQX0ZOUUtTbkhT7DPZB1CjnWubp1nXeJHkAwb48WxB0RLDCGlkcVHCnETd4Q
         JdouBclLXUdhXmjjIIeuOh2hvYsFHKGPvIbNjzo+UH6EluLVWpln3ZsywjHvqwrujm7N
         zz8g==
X-Forwarded-Encrypted: i=1; AL+hErGrkTloihQlK6CLOp8C/LKMLQNMAbCMYncDoYQ5dOixkeoQVPgfyvSwCPxbe3QVNGW6jXg4ZCKkoepWAmuuXrsh@vger.kernel.org
X-Gm-Message-State: APuU4Z8gOeHS8o1AeFssKJsYpqZOfJgSzWjJ9NXv7SGK5ALEg4+EdIhe
	VQqXpFSKZqqKcFKgV0tyZCRAYPJTgybvE4whNVBKfZZ/GV29VDpJehrg
X-Gm-Gg: AZFdTZdut+VbUKpyPItg9NzNjQWJQaEYFHYEIxBa14yrwsRwRUWkJFndIrV8mmgw6Og
	Yjc/6wAfPEiLr8aGYP7I4CDga2UAuQLsEoTK37DFQJTlCD19uhrju2Fj1d1hJxfwVrttijLQR6J
	D7j0c4xuCh2kbkqfqlE5Yn6OapAY03/nG2Hb3iOYE6WxsF5fysbUdA6ThYviBDKhmBNC94Libe8
	DPQnsP4P8QLqflBM6ML0gg3KZvq1xhxH4DLIeHqBkb1aTHGZcH2Hj2DbWt3c2hqPSal851lEIc2
	8nMPktbyskIrUAxM/GhIwEr9cbzBrvcJXjScuTZa75lVAXL2FmxJgB7Fxf/+qUFUUE1Y/88z+qX
	fghDf40wOmtJVv3/MUrdEMQFVbM+gdkl+LN14TGtqFtEwklyx1cF3HUmMrlWMzSQBIgROuYYq4R
	hFLTWA8k2sPOuCS94UcCphFnQJIwoXBDh175sqUuH+fWfBcbhfDvdjlxr2X6C1kEyqJN5zdRmML
	y5lFvFesKsexD8i+YtgfmjpIsqVzcgPfGZQfa55mOmajsPMe/3981SkZUbNsYVkjNVS5V7GgYUA
	GpDwfoPQF1GXTE6Pa9YmgKIQGgdkYLUyE9BWcL1SQ6avZvX+LoGR9W44JynWGlGMkx4jAci+cD5
	GgauI/QDK
X-Received: by 2002:a17:90b:3d4d:b0:3b3:b636:763c with SMTP id 98e67ed59e1d1-3b41c8fe33bmr44845068a91.22.1796283454591;
        Wed, 02 Dec 2026 23:37:34 -0800 (PST)
Received: from thinkpad.tail59a646.ts.net ([112.199.224.229])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c731e338sm3122506a91.0.2026.12.02.23.37.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:37:34 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	Hanxiang Xu <xuhx@hust.edu.cn>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] perf/core: Check for a NULL cpc before cancelling its hrtimer
Date: Thu,  3 Dec 2026 15:37:26 +0800
Message-ID: <20261203073728.2470032-1-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

perf_pmu_register() allocates the per-CPU contexts one CPU at a time.
When one of these allocations fails, it returns -ENOMEM and
perf_pmu_free() runs with NULL entries for the CPUs that are not
allocated yet. The loop in perf_pmu_free() skips those entries, but
commit 35fbc5a85891 ("perf/core: Cancel hrtimer on
perf_pmu_unregister()") put the hrtimer_cancel() before the NULL check.
Such a failure then oopses instead of returning -ENOMEM:

  KASAN: null-ptr-deref in range [0x0000000000000108-0x000000000000010f]
  RIP: 0010:hrtimer_active+0xc1/0x350
  Call Trace:
   hrtimer_cancel+0x15/0x40
   perf_pmu_free+0x1cd/0x320
   perf_pmu_register+0x4e1/0xb40

The allocations are small GFP_KERNEL ones, so this needs fault injection
or a registering task that the OOM killer has picked. Found with failslab
fault injection on the allocations in perf_pmu_register().

Cancel the hrtimer after the NULL check.

Fixes: 35fbc5a85891 ("perf/core: Cancel hrtimer on perf_pmu_unregister()")
Cc: stable@vger.kernel.org
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
---

Notes:
    Tested with a module that sets current->fail_nth before each
    perf_pmu_register() call, in a KVM guest with 4 CPUs, KASAN and failslab,
    on tip/perf/urgent 67b34211a9eb: the oops above without the patch; with
    it, fail_nth 1-4 return -ENOMEM and fail_nth 5 registers the PMU.
    
    I used Claude Code to find the issue, write the patch and run the test.
    I reviewed the patch.

 kernel/events/core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 4ab3919ac78e..726ed5538397 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -12999,9 +12999,9 @@ static void perf_pmu_free(struct pmu *pmu)
 			struct perf_cpu_pmu_context *cpc;
 
 			cpc = *per_cpu_ptr(pmu->cpu_pmu_context, cpu);
-			hrtimer_cancel(&cpc->hrtimer);
 			if (!cpc)
 				continue;
+			hrtimer_cancel(&cpc->hrtimer);
 			if (cpc->epc.embedded) {
 				/* refcount managed */
 				put_pmu_ctx(&cpc->epc);

base-commit: 67b34211a9eb103aba474bc179fab3dd2912f07e
-- 
2.53.0

