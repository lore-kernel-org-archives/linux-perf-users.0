Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797478731;
	b=n0Eq1x1pmzq9iN568Bphlu3lAl0owcjoO/pCFjLQ2kdUPyQoYPHC4HUx+HEKT4/qCL53
	 azyJbaNNx0rk1VUCVie0gGvQ+DCZkO+wrx5mdr644jSkjR1Gfi1xxp0BNtSZCv5HjePXM
	 IJ4MlB8VEZbmL9up6XVvRoQXekUkTeGLSyfzOlaAZKVCfHQmBYZQouOzRnq13wUZCi574
	 FWfbMcLL2DDf75K+RX6acx2xQlhAZLeAD1ZSXb8cA19JQ//w165gsqORUjhI0rRB1Nbvo
	 PSQaStHQdNjvskZB/IEr5wFbKMDdhVvJtF+mx+Te7U3JCsgh9f5kwSy3E9RIVIx++sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478731;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=uRV1lz2dtMHomE3LK6uXYxObGqK1bxHy7LwCBshzI60=;
	b=TlDMtpbbFTYXr1cMphxUDibk6FBmXZyiud5jk8UbB9cHY94Sro0Z4e2b80jbydvdN91H
	 9L/MOVq60Yg++zDQNQ1QaTDwH4HBtFKQnBbu88gTBhbBdsT7iSUvY3PnnbBx4wx3OWviW
	 n7gxLCTyDaOnRttXeVrydoMWPaHe9glzXWrnhHK2ieqKR1hy5iLjPDOVJIdKL0CoTmp8w
	 CFahq79ZVfr1mCbhh4eado9vZwIXC7PRnqWB5tVa+dMC1LShgszea5+yT7QHsIqtGwtj1
	 TOtPK9TTlGOY2LSrjIXFNhHESpOxo/UzUGXu4+GcHgamgzzGMC94Popj+1vhBjZQ+Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tsehanlin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MTJl5Cj1;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAD17606A31D
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 03:38:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAD17606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tsehanlin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MTJl5Cj1
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4c55ba309c2so449474b6e.1
        for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 19:38:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797478730; x=1798083530; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uRV1lz2dtMHomE3LK6uXYxObGqK1bxHy7LwCBshzI60=;
        b=MTJl5Cj1tHOAM49APr2eS7HPT56T0/47m6ZA2APuzN2gFSEdTLwOzgflKwWH+ZfUEH
         RRkuEkpEOaPC51QQM6KAFsjYIPXPRNm2VlkSRtDNDpTLsMgE5K4Aiv9/qa2OIsJDGU1o
         skzD368nq8BALiqMS39YbQ5g4dJw3BXc2Jq0VzA3V4yzt/P2pF4Mzv2L8s9tkogW1U+B
         JdBENeE3BEQpO35xyZl7OsTi3nusWaPdKLMKZ0c1a8I7d12zoZ8ucgvc81j84z8R5FZi
         ChMzg7gN/J2LlhlH1dNxEokQzSJGrbUzOVGuSHAZvR4QYb6uzVZL5dLLqvr+V7CGqGZo
         lkpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797478730; x=1798083530;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uRV1lz2dtMHomE3LK6uXYxObGqK1bxHy7LwCBshzI60=;
        b=0o7qu2YaMffWY198EjoFXz1hukUByo2TqHwBGN2RnBpoWrwA71sM2WILsIUCwo2rrN
         +F2+LTzO9vfrDYNTlb5fHXPzhjkZZsmWGB4JFoj6RwEvOk/zmf6RF9RtM+MuDVbgEhdS
         CDFnapW2r1iCN6h2aqidOFhgk29AUXB8iIkf4VFXlrAHYAhmPFm9cAPkpc1cdbM4uypI
         Cm2bWO2TumgIAjAn4Ii+yMkBrj/MdB7H+FV0e2+D69G6Mb6duQ+EMYaJlW3BiLan2obD
         wnRHpRvQYCMMxd6OXa1zafjOkp7TWP0C6gOhsoidHlRuJnvKXEdNx+E/ECHURFg/FhIP
         YYcA==
X-Forwarded-Encrypted: i=1; AL+hErHKYsScRdQb/aYspXLiCBmUvsXm/DzsprAHstNggHpdHb6QQutSyFNnIsCbXHEzyt5LUyYswjMMB4dktYfiYDv9@vger.kernel.org
X-Gm-Message-State: AB4q+uHIqo/u7RE79Z/xqkRlPlwaYdMlmIbNV2ufjEMuVnMEAlfe+GYk
	tHqIGnkj4M6TUCi3U7ef6u3I+QcKflZms10g/t+1BJtclur+PSTU8sCYxteIpvIvy3UP2qUOGU5
	r8m7P814CgSNiG7a9UA==
X-Received: from iljh9.prod.google.com ([2002:a05:6e02:d49:b0:53c:2374:b4f7])
 (user=tsehanlin job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:3385:b0:581:4c78:2927 with SMTP id 5614622812f47-5827255c42amr333338b6e.36.1797478729490;
 Wed, 16 Dec 2026 19:38:49 -0800 (PST)
Date: Thu, 17 Dec 2026 03:38:36 +0000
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
Message-ID: <20261217033839.4044509-2-tsehanlin@google.com>
Subject: [PATCH v2 1/4] perf/core: Clamp wakeup watermark as unsigned long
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

In perf_mmap_rb(), event->attr.wakeup_watermark (__u32) is passed
unvalidated to rb_alloc(), which currently accepts a signed long
watermark and forwards it to ring_buffer_init().

On 32-bit kernels, any wakeup_watermark >= 0x80000000 converts to a
negative long. ring_buffer_init() then computes min(max_size, watermark)
as a signed comparison, storing a negative value in rb->watermark
instead of clamping it to max_size.

Change the watermark parameter of rb_alloc() and ring_buffer_init() (and
max_size in ring_buffer_init()) to unsigned long, and cap rb->watermark
at LONG_MAX / 2 as a defensive local bound so ring_buffer_init() does
not rely on max_size staying well below LONG_MAX for signed comparisons
such as (long)(head - wakeup) > rb->watermark.

Analysis and this changelog were prepared with assistance from an AI
coding assistant (Google Gemini).

Fixes: 2667de81f325 ("perf_counter: Allow for a wakeup watermark")
Cc: stable@vger.kernel.org
Signed-off-by: Hans Lin <tsehanlin@google.com>
---
 kernel/events/internal.h    |  2 +-
 kernel/events/ring_buffer.c | 12 +++++++-----
 2 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/kernel/events/internal.h b/kernel/events/internal.h
index c03c4f2eea57..e9bddd0fea11 100644
--- a/kernel/events/internal.h
+++ b/kernel/events/internal.h
@@ -80,7 +80,7 @@ static inline void rb_toggle_paused(struct perf_buffer *rb, bool pause)
 }
 
 extern struct perf_buffer *
-rb_alloc(int nr_pages, long watermark, int cpu, int flags);
+rb_alloc(int nr_pages, unsigned long watermark, int cpu, int flags);
 extern void perf_event_wakeup(struct perf_event *event);
 extern int rb_alloc_aux(struct perf_buffer *rb, struct perf_event *event,
 			pgoff_t pgoff, int nr_pages, long watermark, int flags);
diff --git a/kernel/events/ring_buffer.c b/kernel/events/ring_buffer.c
index 95f4fbdfd276..cfb0ab9fe8b5 100644
--- a/kernel/events/ring_buffer.c
+++ b/kernel/events/ring_buffer.c
@@ -311,12 +311,12 @@ void perf_output_end(struct perf_output_handle *handle)
 }
 
 static void
-ring_buffer_init(struct perf_buffer *rb, long watermark, int flags)
+ring_buffer_init(struct perf_buffer *rb, unsigned long watermark, int flags)
 {
-	long max_size = perf_data_size(rb);
+	unsigned long max_size = perf_data_size(rb);
 
 	if (watermark)
-		rb->watermark = min(max_size, watermark);
+		rb->watermark = min3(max_size, watermark, LONG_MAX / 2);
 
 	if (!rb->watermark)
 		rb->watermark = max_size / 2;
@@ -827,7 +827,8 @@ static void perf_mmap_free_page(void *addr)
 	__free_page(page);
 }
 
-struct perf_buffer *rb_alloc(int nr_pages, long watermark, int cpu, int flags)
+struct perf_buffer *
+rb_alloc(int nr_pages, unsigned long watermark, int cpu, int flags)
 {
 	struct perf_buffer *rb;
 	unsigned long size;
@@ -909,7 +910,8 @@ void rb_free(struct perf_buffer *rb)
 	schedule_work(&rb->work);
 }
 
-struct perf_buffer *rb_alloc(int nr_pages, long watermark, int cpu, int flags)
+struct perf_buffer *
+rb_alloc(int nr_pages, unsigned long watermark, int cpu, int flags)
 {
 	struct perf_buffer *rb;
 	unsigned long size;
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

