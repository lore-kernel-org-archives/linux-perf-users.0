Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961426;
	b=JFeYbyyFQi5xFCCBsU1X8QEUsc2XBDS6UFcOVykoa95a27loMK9SIPQBHRal5qzpQ0xP
	 f9J2pH9mE5D/PQcMUQuqUV9PGZ3DqAWE5TmM7MC90dmY0Xe/dWIsjIzDXSNN/ncBXBXoB
	 cfWfnWg693jGCmGfEb/ANQON+2n5eMh00pcrVPDffAwbJWeZfq1yMdGOfkqSaKz+XA/NO
	 GqCxc7Zz81GeYHx/5aEsWjY1QUzuM2NM492c0RW4pMlWbwU3vXsMnkcAAO+v7apKt//y/
	 J13b2WM5REnFT0VFcHipVzGS2VPlwEX0aL9i1BmXUIbzhr5kJECzofIh8N1vFQWY+2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=xGpdwmdI97CdYwNk+ySDjzsx37BxR3svxLp7Cj3A7WE=;
	b=sz+9DLmIiCs6zSv2/NDA9EDI7wUY5BfgTGnhhOUf1Lfy/u101m3XbiM1n0/pcnXpKqTx
	 gqnp7/+Gip+UA3f8nsXH/pD8NXckRcRLTKFowgwLyGesExqRPsB4myfmuaIVQ9TjYEUxz
	 NQ5ldNDDGd9nEIjqSBF43/zJ2V29kOuKu8NVWhYQ8ABtDcxM270pEuNqXlrGJrkBmxl/f
	 pqccGvpXKQOd7UQSgB0UiJYaUWTRmJX4OTcILR9gCfCtA9p3L/PcGjg8N6ANsbT0bzTTq
	 DaZpmI6MvCSrgveJR75gxfVcKefxGm8pVr9K0s8FYh9VaSpw55jlFvXj6Wvddff43jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tsehanlin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gY+up9py;
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49054606A687
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 03:57:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49054606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tsehanlin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gY+up9py
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdb8e8bccdeso366494a12.0
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 19:57:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796961425; x=1797566225; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xGpdwmdI97CdYwNk+ySDjzsx37BxR3svxLp7Cj3A7WE=;
        b=gY+up9pyXBEsC+AINcyJ94t2wtCwrHzNzfkO4BwRAg+ssSdsgIShvg3NfD8e43uHVm
         6TmLMP2tVraCNwpwookSaE/8CdUablnJ23gBQ7DJ8vZ3azWIQdxpyI7/7uSPR3a1m9Re
         kWKtgYms4kW5KNk97e8P8jlqQp4su8UIpGCIJb9C3qcjlo9djrVTgxHj1l9Smx3tfAAX
         /TpQOGIAAfwg9gtlusHhkwnR5AXtlDVrkNTscMvv3aevxhjqfbUw9kYIxW8dS2n9ibYL
         mhZqUm/I8LSOIGcCV/Mf7lZqsyjt3FWrIyMV0XrAYi0cN8IbCDFkVjr+sBczjV3g4osP
         GCNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796961425; x=1797566225;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xGpdwmdI97CdYwNk+ySDjzsx37BxR3svxLp7Cj3A7WE=;
        b=nBMoL4wozMuW1twGzMzTGjh8/UBQ60pkc8xPJwCK2fgSvpqRR1KBhmE3aP+5wC+cQq
         Pq7VodJWUjHULZ6MfC5afXKgK/uc7qANL5dQJ9mUAU8RXmXw9AuW8invL6S1028cNOIB
         l5UsLaPdsxBl0C242WrVBz90msvXbm8f6okiW2UnZkByAb/TTxbNTAHty7I2gCKrkTnx
         NrMKd748KxFys6bwoNGRqpR/5TPkYGuKogc1mRCiAGMPODfMD4QYRygq6fkEp7pLZWh8
         loe1gMezVT6PYZX+E2uDiu2HSbQ/cTeYkwRSQ1bO0GpjslvDQyo9slDbzyEJJaFGrCwV
         qE+g==
X-Forwarded-Encrypted: i=1; AL+hErEO8tyC70IdYtzQk83MhKMbDH4CcA69OoYZgEfqwHy3q1JqWMkMYp7M2wVG1ff6PYLPzIvdLrWu0gN10IPDwzlg@vger.kernel.org
X-Gm-Message-State: APuU4Z/S20yqfFx0ybcmqt73WxLUwK+M3i1/Iuh/IXZCwdGhXFOuUY5j
	dJRK/AA6R/PRpGQKAttJjoRC18MX+Rk3UQYuTousx1It7860EqBM112FD2FT9uMzx9vO4rmR4Xq
	K254hnn+8JkmRnGy82Q==
X-Received: from pgby16-n1.prod.google.com ([2002:a05:6a02:6510:10b0:cd8:c6c2:d403])
 (user=tsehanlin job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6300:2189:b0:3f9:a7b4:d09a with SMTP id adf61e73a8af0-41f33dbff52mr1358009637.58.1796961424500;
 Thu, 10 Dec 2026 19:57:04 -0800 (PST)
Date: Fri, 11 Dec 2026 03:56:32 +0000
In-Reply-To: <20261211035632.2181390-1-tsehanlin@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211035632.2181390-1-tsehanlin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211035632.2181390-4-tsehanlin@google.com>
Subject: [PATCH 3/3] perf/core: Prevent rb->wakeup from drifting behind head
From: Hans Lin <tsehanlin@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Hans Lin <tsehanlin@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

When rb->watermark is smaller than individual perf records (for example,
wakeup_watermark = 1 or a small watermark combined with large user stack
samples), advancing rb->wakeup by only rb->watermark per sample leaves
rb->wakeup falling permanently behind head.

With the signed comparison introduced in the previous patch,
(long)(head - wakeup) on 32-bit kernels eventually crosses LONG_MAX
after ~2 GiB of drift and becomes negative, suppressing watermark
wakeups for the next 2 GiB of output. Even on 64-bit kernels, an
oversized record (> 2 * rb->watermark) leaves head - wakeup far above
rb->watermark, causing multiple subsequent small records to trigger
spurious wakeups until rb->wakeup catches up.

After computing next = (unsigned long)wakeup + rb->watermark, clamp next
up to head - rb->watermark if (long)(head - next) still exceeds
rb->watermark. This preserves the normal wakeup cadence and overshoot
accounting whenever records are no larger than rb->watermark, while
keeping head - rb->wakeup bounded by rb->watermark without integer
division in the NMI path.

Analysis and this changelog were prepared with assistance from an AI
coding assistant (Google Gemini).

Fixes: adb8e118f288 ("perf: Fix wakeup storm for RO mmap()s")
Cc: stable@vger.kernel.org
Signed-off-by: Hans Lin <tsehanlin@google.com>
---
 kernel/events/ring_buffer.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/kernel/events/ring_buffer.c b/kernel/events/ring_buffer.c
index c89b98fb9909..81752f0c1ff5 100644
--- a/kernel/events/ring_buffer.c
+++ b/kernel/events/ring_buffer.c
@@ -237,9 +237,13 @@ __perf_output_begin(struct perf_output_handle *handle,
 	 */
 
 	wakeup = local_read(&rb->wakeup);
-	if (unlikely((long)(head - wakeup) > rb->watermark))
-		local_cmpxchg(&rb->wakeup, wakeup,
-			      (unsigned long)wakeup + rb->watermark);
+	if (unlikely((long)(head - wakeup) > rb->watermark)) {
+		unsigned long next = (unsigned long)wakeup + rb->watermark;
+
+		if (unlikely((long)(head - next) > rb->watermark))
+			next = head - rb->watermark;
+		local_cmpxchg(&rb->wakeup, wakeup, next);
+	}
 
 	page_shift = PAGE_SHIFT + page_order(rb);
 
-- 
2.56.1.987.g2ec0ab4260-goog

