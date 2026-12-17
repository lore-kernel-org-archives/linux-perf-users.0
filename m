Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797478735;
	b=YEHV2ViJ8ai7g1shNkAGu/oWObOpQWTqodEohLibs1/M1Q8ibaVZLdqPSsmReBzXVzcW
	 WnkOV0xM38zGKxQGjChH6xTHv3B+8sgDdxLM/W9UQkgMJDwqWZqigENMR2da8cQiglwD8
	 IpTb5O1E8q+JRktXLMqWeZDXD+RBQwdxfv5Fe/vLCFMG3sLZ9o7oMjGprbdQmRaLVOFIs
	 qVkspOXPyptGDPTMk4dkevQgdG31ys1sJEZovPhSpAQw/Lns18fzADTbBdtkLFRWubz4/
	 2nIi8vjNoX6PuFWKYuZmHKTGjSuDQ199+QnZ/sYS9DCeKl/GkTrmfPZWuP7UeVAlT7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Vm67uuwkTTVfqV4ivwvFRPWjuU7jJyVQFY8Q9H15GXw=;
	b=aaZ7bDnWgoIPcTO6XuIRRaKCUQTkIPi2QHaQXvY8r2BXeuDJjWzQ/27raJyzYMc4OpFT
	 szMv/a4DixEQ0CJctflmz7SO789RCJ12qZVliI5zToFTsi2mj1/MNxCWWKPTrihZg4KNi
	 RzxbgeTYjMgxHcuHBloSBx8dAMjDbnANoVrw5RcTefsR2ZYWzPpZBYRAnNE6zr/RxMdza
	 qeDtXgAN/Laggg2ZdPdriMv2UxC6Oso9RgJsO5LkdakJLo4fLpariTM0+weUf3+ag2AGx
	 ByjQ7s3duLtJNIWF3dVg6TcPBuMUfX2DSca+oKd5pqqmPm3elfZ/ULjs0xTqLbZcW3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tsehanlin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HpxEyMpg;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EC81606A322
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 03:38:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EC81606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tsehanlin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HpxEyMpg
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4cc89e86e9eso422763b6e.3
        for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 19:38:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797478734; x=1798083534; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vm67uuwkTTVfqV4ivwvFRPWjuU7jJyVQFY8Q9H15GXw=;
        b=HpxEyMpgklx6zuiBvOVb9DULsHUksVBX2WAGfqfAuWO0MKw4LaDQAytWw9PB4AqEdu
         VYWAYtc+QOudOpB7OLgllQSLWj2zZ//qV9DamqIHl3Wn9tO//GlAkIVRn8vcnWd+WCcl
         bR9Lrguqc6aTMARfr8cMSQ0ANNALC/GswFWuuO320Rdk594CBZrI+qvT/8ydaigsUIwT
         CCAljGKUUZ494qmvL56j5kRDmahQwu6Q0keVGj15sYGBhhvAmkfAFNv6EeSVg9zh6yeZ
         UTWx8NrI5rhX1EqGxVHWzLTFVda1Knwnj3jQ+5HofpFsz/ajghX9ysPR+jjH8yxHopbr
         zFdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797478734; x=1798083534;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vm67uuwkTTVfqV4ivwvFRPWjuU7jJyVQFY8Q9H15GXw=;
        b=BbAQk03mwSnM2gAsHuj9+/XW9cSZyiMAuXhCN5dgHeOkkHYdKgwHZA0PfqYGrGeCAT
         qh8fhhNFINBrTcKfieIv3sybKjg4ijE8LB58dZsV9IrqPef/oKxjtILQDyvFEQnkL14n
         f06E3rB+Obxqv78a1cgZiC5y3U0IIhEyuIc2J8AshVqWCypEY8+Ucg0sYdyTT770LOQu
         UtSw2QpF3SC3AfaU15l9GSJUqCEOIpJxlR/dZFgYFp17O52qMcpWEyzzOUpYtmrPdD3N
         LDglouj9e4dTI21qRBBhTJWH8mG5IXyuIMeT2aMlPEO+bqv+TsD96k66Rdo0txSV7DG3
         3jng==
X-Forwarded-Encrypted: i=1; AL+hErG7L8azlQ4VbWZVyOg04pLQZxk7LvdyEqoEA/nVm2TWuw6kpwQcfHcITr7LEN4YD5vBQB1oi33Jw4w9WdHMZGr8@vger.kernel.org
X-Gm-Message-State: AB4q+uHmHIlHoM8mNP4+qrvWxcGT5KkAlaRKCUiaVIs88mvKohC/x+Kn
	rdMFLg5lIbq5pSOCcOaaa5h200xRJ7IW9/kem7NLeSaf9r4iklzy/cYdRLCl6T/0R+mWt3Tl5Wi
	wlHo9RU3HUtesLxXqPA==
X-Received: from ilbdx23-n2.prod.google.com ([2002:a05:6e02:4217:20b0:53d:20f2:6884])
 (user=tsehanlin job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6809:8b:20b0:581:b833:6c7f with SMTP id 5614622812f47-58273af1db5mr208702b6e.55.1797478734174;
 Wed, 16 Dec 2026 19:38:54 -0800 (PST)
Date: Thu, 17 Dec 2026 03:38:37 +0000
In-Reply-To: <20261217033839.4044509-1-tsehanlin@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217033839.4044509-1-tsehanlin@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217033839.4044509-3-tsehanlin@google.com>
Subject: [PATCH v2 2/4] perf/core: Clamp AUX wakeup watermark as unsigned long
From: Hans Lin <tsehanlin@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, David Laight <david.laight.linux@gmail.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Hans Lin <tsehanlin@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In perf_mmap_aux(), event->attr.aux_watermark (__u32) is passed
unvalidated to rb_alloc_aux(), which currently accepts a signed long
watermark and stores it directly in rb->aux_watermark without clamping.

On 32-bit kernels, any aux_watermark >= 0x80000000 converts to a
negative long. In rb_need_aux_wakeup(), rb->aux_watermark is then
passed as the divisor to rounddown(rb->aux_head, rb->aux_watermark),
causing signed modulo by a negative divisor (where 0xffffffff becomes
-1, risking a divide error on LONG_MIN % -1), while the signed
comparison against aux_head - aux_wakeup is always true for
non-negative differences.

Change the watermark parameter of rb_alloc_aux() to unsigned long and
clamp it with min3(max_size, watermark, LONG_MAX / 2), while keeping
the U32_MAX cap on the default !watermark calculation for 64-bit AUX
buffers >= 8 GiB.

Analysis and this changelog were prepared with assistance from an AI
coding assistant (Google Gemini).

Fixes: 1a5941312414 ("perf: Add wakeup watermark control to the AUX area")
Suggested-by: James Clark <james.clark@linaro.org>
Cc: stable@vger.kernel.org
Signed-off-by: Hans Lin <tsehanlin@google.com>
---
 kernel/events/internal.h    |  3 ++-
 kernel/events/ring_buffer.c | 11 +++++++----
 2 files changed, 9 insertions(+), 5 deletions(-)

diff --git a/kernel/events/internal.h b/kernel/events/internal.h
index e9bddd0fea11..a3093820da98 100644
--- a/kernel/events/internal.h
+++ b/kernel/events/internal.h
@@ -83,7 +83,8 @@ extern struct perf_buffer *
 rb_alloc(int nr_pages, unsigned long watermark, int cpu, int flags);
 extern void perf_event_wakeup(struct perf_event *event);
 extern int rb_alloc_aux(struct perf_buffer *rb, struct perf_event *event,
-			pgoff_t pgoff, int nr_pages, long watermark, int flags);
+			pgoff_t pgoff, int nr_pages, unsigned long watermark,
+			int flags);
 extern void rb_free_aux(struct perf_buffer *rb);
 extern struct perf_buffer *ring_buffer_get(struct perf_event *event);
 extern void ring_buffer_put(struct perf_buffer *rb);
diff --git a/kernel/events/ring_buffer.c b/kernel/events/ring_buffer.c
index cfb0ab9fe8b5..1f30fc1bff3e 100644
--- a/kernel/events/ring_buffer.c
+++ b/kernel/events/ring_buffer.c
@@ -680,7 +680,8 @@ static void __rb_free_aux(struct perf_buffer *rb)
 }
 
 int rb_alloc_aux(struct perf_buffer *rb, struct perf_event *event,
-		 pgoff_t pgoff, int nr_pages, long watermark, int flags)
+		 pgoff_t pgoff, int nr_pages, unsigned long watermark,
+		 int flags)
 {
 	bool overwrite = !(flags & RING_BUFFER_WRITABLE);
 	int node = (event->cpu == -1) ? -1 : cpu_to_node(event->cpu);
@@ -693,14 +694,16 @@ int rb_alloc_aux(struct perf_buffer *rb, struct perf_event *event,
 		return -EINVAL;
 
 	if (!overwrite) {
+		unsigned long max_size = (unsigned long)nr_pages << PAGE_SHIFT;
+
 		/*
 		 * Watermark defaults to half the buffer, and so does the
 		 * max_order, to aid PMU drivers in double buffering.
 		 */
 		if (!watermark)
-			watermark = min_t(unsigned long,
-					  U32_MAX,
-					  (unsigned long)nr_pages << (PAGE_SHIFT - 1));
+			watermark = min(U32_MAX, max_size / 2);
+
+		watermark = min3(max_size, watermark, LONG_MAX / 2);
 
 		/*
 		 * Use aux_watermark as the basis for chunking to
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

