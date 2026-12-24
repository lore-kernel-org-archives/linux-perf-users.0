Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798143539;
	b=40BbwSZ3wAF6g6/2A419t+C9iphA0J9Uw7OBSIdU4reWrHDUaCfogGFXepaiMWpsWowj
	 ihPxIayvzJoAj4w84zfn3iRb2yQJr/FrlQHnrF5rADpdeczySItlXTKxvfYfaIb0951DS
	 XeZji51gN0NpOrZO9D7HAB9IFExLEMoJFXVdOdKH0ZXt+/M1E8PbuHmogRxxV2nc5e2ob
	 UhoJ6uHWBZeUyRFTY7r63rgz7mgcfH0h7wkmVwKJCZ7J1dvU9DTxhnGMb8Di+L0EyhgYO
	 EKeU3d35UyGng8IHH49KpbqaF6v3lSk43Dqk3hfik3o0TivLDfJ9Ll93yDGGqCIvovg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798143539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T4tCCarJbSflkGX+TBbePAim6V6ktpyg8RaWb2mBpUc=;
	b=jiHrXstLGnb0h8ZD1h9LLKo7uRyjK2jpr7+PeDq2MAs/N4GbAKUbIyYNVefHpO5p00mM
	 L7jvcfDty07F4LU7qghsomlLWGHEj3aooXWh7n9uJss1hZpI61TWNQs/zGSU3lfPMNZRW
	 9sx7pXY2MrlpF28Ni2UsjF09+Osr7pfHT2/UHGXGJvjsbRXK1qRoeEGWe2fusByfONFTU
	 hlBZhS6x1WqBJCrtRYWyGNhEIqxey9B38djf3wM3v7yubHZWURxcd0C9IKX5bQYoFtm6N
	 1x0+ijJCikAqNOzA4rrXIJ56cUZBMGHlhlFeIss1WJvO09rtfDQFCfZYgjSU6BdnVxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="l/xGwx25";
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8992606A33C
	for <linux-perf-users@vger.kernel.org>; Thu, 24 Dec 2026 20:18:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8992606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l/xGwx25
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso2013518f8f.3
        for <linux-perf-users@vger.kernel.org>; Thu, 24 Dec 2026 12:18:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798143537; x=1798748337; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T4tCCarJbSflkGX+TBbePAim6V6ktpyg8RaWb2mBpUc=;
        b=l/xGwx25J8WAYwwLNwuF9s1JNFRIHt897cITySong+3uA1YoVLfNOD24R4r/rJrPBh
         nUnma/gpO/41HJZtdpADey5hQCkCgr+SX1ANVET4QMkzLfU18ubUXc7W3zwt9hxN2G0Z
         JirkWDkJiyzg9bRMYt2UXjep2XU8A6n868Fqin2zcOwIXhOnnFdEY4ES9u+iFEbk5BTF
         N6oQuv5XimIlXzwN/h25A+QU3yC1NgRzfTmEHn64wSmLpGMk0MWN+OIOMyVZOyHYL2Bd
         DGigEO7jdKO5bbgy29eDgKhJA4COy8TO9DQtzeVSPITYHiYLuhue7EERXLyOuEGyqbzY
         vTBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798143537; x=1798748337;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T4tCCarJbSflkGX+TBbePAim6V6ktpyg8RaWb2mBpUc=;
        b=Cis27bX/JvnOyCmpbaPzZIWnRt0oGNaFbfQY870oYvGDd34OI8zyDJlY1qcwJxF0Tn
         7HHkYpVvOelFrCkopnwtXUYwYPaQeMTI16/TnGc4gCDTiBDd3fmk/jlNNqgZSj4MauPl
         gqyWptmlx01XXrgxMKB3HetEr7PV1bSr6EkX8QISOA22Nl+7SBu7+Bezv8gqmxmEpIGt
         rbqCGLMsTqA8v6S4W4oOnEGbjZguPLabLFco57B2f0u9tfcBNVeK4Rw0c/lHPcLUHllC
         4Yswue7kR5IEylz3qZoGoIQi2AkhG2hOdiDmt1M3jX8XCyq72RT2rk+hDnRvc+H27dcc
         oYFQ==
X-Forwarded-Encrypted: i=1; AL+hErF7exytYRuVtnmBZOp5hw6PSTCiDs7oDVG5x0CMbgWKxhen44A/P/aqgeVsPFbf1lJ3inbauZZ1fqbRTesG3vnZ@vger.kernel.org
X-Gm-Message-State: AB4q+uGSCONq3tasHnLZCmwDsUaKNDIxhKWscLiRofGRXEvSnlYGOU3V
	kc3ZA0yYgnUunRIeRxhvLLn180b379kryMGsD9m1fN/69rh1MviAEi8=
X-Gm-Gg: AZFdTZcR2MrgbK26DOW+QiIEq0UK7tv7Tw+kkJgXcsSUigze0ds7oCyCA/WWrSfMfRw
	flmDrlCL6Nb3rilaveuDJMheXDZ3s5964FQImxxxK/NmvKj8xgOvzGuUhXOZFkCjPt+pZNH7iWu
	Oic4Syizk2wGlL2SvFZF6jugy9pzBCh/z75icC2PolVSvt7qD+6aKs9rSFGw1D188e0VJDM+yQS
	dEGMt8NwkgILwSzvWgAZkDSh1QMATE3Ta4TtjjuelaLdzdCymABBC/IWRuzXoaepz/HbiV5gUXs
	zdXRpZUxGe4at79AHqieahyQDvAb0v1CIGkQNsviiGcfCbqAOpXEKb+JDio6zMzorPBeyjcE0WR
	1P3z6eOGqvRZljfYmSt0WGU3qgFYVQem0BXsySaCoYueRc3qAV7UrRfXssDcpdJI0skXTaTxo7G
	LG26IOr2B32KrtI1WBSTPNNxYUrfjxhNoxoOTSRTpaIUfEImyTKJ/ABSuFo4yvQ3qAZLblP/r9L
	fFbWNpxZ/ezU5zVGGQTCugmvNY2dw2gG2Rfn6EKmH+2TdzF2W1kan3H5SNC529SHZWK1WAIlyPs
	B4g90H9OU4KK47CNjFmKjnLoLDkjvznhxZij4bt4HwGtMyJhXZKFXMwZbg==
X-Received: by 2002:a05:6000:2383:b0:4ef:d4dd:44a6 with SMTP id ffacd0b85a97d-4effbcc1efemr17537287f8f.30.1798143536975;
        Thu, 24 Dec 2026 12:18:56 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef56b43259sm37489017f8f.30.2026.12.24.12.18.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 12:18:56 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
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
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH v2 2/2] perf: Fix use-after-free of ctx->task in perf_event_addr_filters_apply()
Date: Thu, 24 Dec 2026 20:18:46 +0000
Message-ID: <20261224201846.3749435-3-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261224201846.3749435-1-tristmd@gmail.com>
References: <20261224201846.3749435-1-tristmd@gmail.com>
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

From: Tristan Madani <tristan@talencesecurity.com>

perf_event_addr_filters_apply() reads event->ctx->task via READ_ONCE()
without taking a reference, then passes the pointer to get_task_mm()
which locks task->alloc_lock and reads task->mm.

The same clone-context-swap race described in commit 6f85bca6e8f03
("perf: Fix use-after-free read of ctx->task in event_function_call()")
applies here: perf_event_context_sched_out() can reassign ctx->task
without ctx::mutex, and the original task can exit and be freed.

CPU-wide events have ctx->task == NULL (not TASK_TOMBSTONE), so guard
all task dereferences: skip get_task_struct()/get_task_mm() when task
is NULL and let the existing !mm path handle the restart.

Reload ctx->task under ctx::lock, hold a reference when task is
non-NULL, and release it at the restart label.

Fixes: 375637bc52495 ("perf/core: Introduce address range filtering")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
 kernel/events/core.c | 25 ++++++++++++++++++++-----
 1 file changed, 20 insertions(+), 5 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index ab9334b2847d0..0224cd1863651 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -12190,21 +12190,34 @@ static void perf_addr_filter_apply(struct perf_addr_filter *filter,
 static void perf_event_addr_filters_apply(struct perf_event *event)
 {
 	struct perf_addr_filters_head *ifh = perf_event_addr_filters(event);
-	struct task_struct *task = READ_ONCE(event->ctx->task);
+	struct perf_event_context *ctx = event->ctx;
+	struct task_struct *task;
 	struct perf_addr_filter *filter;
 	struct mm_struct *mm = NULL;
 	unsigned int count = 0;
 	unsigned long flags;
 
 	/*
-	 * We may observe TASK_TOMBSTONE, which means that the event tear-down
-	 * will stop on the parent's child_mutex that our caller is also holding
+	 * Reload ctx->task under ctx::lock and take a reference.
+	 * perf_event_context_sched_out() can swap ctx->task without
+	 * ctx::mutex when contexts are clones, and the original task
+	 * can exit and be freed.  get_task_mm() below would then read
+	 * freed memory.
+	 *
+	 * CPU-wide events have ctx->task == NULL; guard accordingly.
 	 */
-	if (task == TASK_TOMBSTONE)
+	raw_spin_lock_irq(&ctx->lock);
+	task = ctx->task;
+	if (task == TASK_TOMBSTONE) {
+		raw_spin_unlock_irq(&ctx->lock);
 		return;
+	}
+	if (task)
+		get_task_struct(task);
+	raw_spin_unlock_irq(&ctx->lock);
 
 	if (ifh->nr_file_filters) {
-		mm = get_task_mm(task);
+		mm = task ? get_task_mm(task) : NULL;
 		if (!mm)
 			goto restart;
 
@@ -12240,6 +12253,8 @@ static void perf_event_addr_filters_apply(struct perf_event *event)
 	}
 
 restart:
+	if (task)
+		put_task_struct(task);
 	perf_event_stop(event, 1);
 }
 
-- 
2.47.3

