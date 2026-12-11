Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961408;
	b=YE/k9dDPXTQoScWwWcUBS24pcWst6bkJ5hHqRqgNQOULTvbqYxJGIQ46xLY8cRqydC5r
	 1RhsEgFha8iTEgvjZEkuEIHntxMp43tK8cD6d0DK0NOLcsi6/67xA3bOvk0507bj5kDah
	 kSzyqLPgiozW/+Z+8oYk9hpLKNYJI1J/5selca3f8NILteQ3xXrhZL5/PXotTxr6bhD6V
	 KtV8Xry+32SPRyDtriQN09ZqhmVBuDq821ojoQAaOwMKwgxr8SVAsVnJpVX6pcFEKkhJH
	 yI+4p/fIB7BmeH+RKfAkep0W4+TpSzDm7xRwhg04Jg7ndUSdyKIMsGkuoVberLwt1Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=5Y2s0UBCXplBM6TfjOWZk8lLIdRZm9k2hN0vnMkKytc=;
	b=dNM1/oerJMpDQTQnQl/u6z+T0cxs31Tn2Ipjbor3tk0HnkZ1pJ6OZMBCFvB2KnQsQwT5
	 tejp0a2fFE1v6rEv0qIIBjyuYz99j7aWuuBFSYrhBNEpU45BCJTgSmFr+aGX0OFpEMU8a
	 aG3f30fjdYYlSCH1DZL8nUho8Te91nF3XSBxYD66B21aNq3todq6gXz2/DzFtA5r4+NWp
	 SX5FocexT/hFWShp5DwG+aJrXRsfaQEYPzgJD/bkZXUnHgOyhSMCBkYeF9z6Xa9l262T+
	 8iz7i6S9YeKC3aTmPN/Xprm/nFEEofGVo9L2LYvIjrVI9orl+9IEApZlvtS+0+rWxvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tsehanlin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W9qt5uM1;
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C47C606A325
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 03:56:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C47C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tsehanlin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W9qt5uM1
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdb8c46e240so356939a12.1
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 19:56:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796961408; x=1797566208; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5Y2s0UBCXplBM6TfjOWZk8lLIdRZm9k2hN0vnMkKytc=;
        b=W9qt5uM11RO61PzaCbKvJFtydZexrP16oejrrDIY1ji97SkX8mIFEQ7tPiLSQgX9q8
         QdXzV2Cu/zAEPUEScpCaDjKG7oiptPLreiNTPJabQq1JGcLunTIvE8qYoCgbMqBAzSUA
         rvx1Cvv2FO2SWU9jxr2jw+/FGIHcxeF2WGBT4c5E7NY/FsOvbR2YZp7gU0WQnuTO0xRm
         j9KuHIP+QRL18sO1xAjW4JhU+dy53XGkbSO0aiPtPSCBi8kH50RhM3ShSrJLnvB9IlYo
         8ZJNC3aMS8DQzTvk+UAquNCIMleJvq6Hp9+HF7Z/ElnFC3a/jnJ+vQTQRxcTdwdilvqd
         g49w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796961408; x=1797566208;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5Y2s0UBCXplBM6TfjOWZk8lLIdRZm9k2hN0vnMkKytc=;
        b=1W178JjbHIpvmvhOVw0yZyZWjWVvT5damxRYysD6m+Bx1Zk4EdV4Zxd2E21CfejXQX
         74UnwF3d2MlMvSm9bPA2jzvUuBl6c7VQtiARjHWyRuK7T3Se2AyhWb/meN3t7YD+r+s6
         L/rPx37YHzFCdLj18lFnt3aDJHXaexT2OhELW4BAQbR3Ma/uXjqYX7LOUoKrHec9+GUs
         b//Erh0UFijbnDWT479Ptxy4IWrcegJMzxte8ziMWRkjVQe2wmUPgkQcu0qAl8siRVu7
         m+OQObcDstEao5b5Ly+p6ehsalAio0fj/gD0B/OTyqPVHFvH4gK/FLzjmwpVpfePUMdr
         88jw==
X-Forwarded-Encrypted: i=1; AL+hErE53HTzdO8cbKKcMCMfWpWgAiq4/2E7lCb3wagSIaVOyXyxd570G2ZxIJd9bwYujT/+5LJVDHFyfJhPxGOmMnr/@vger.kernel.org
X-Gm-Message-State: APuU4Z8kNw56nj5oyGoxOWFam5oVWnMR5qafk8KK9rfCdwBACUNqzAOy
	OU78+Z+I3RONeS5+ITbrZ82Rk+x/uiiru9fSsFsime9ZVdMQNBFsPc4lkAoECvCp9SWyMb/hsqv
	VKcBIq7i54v6cWmMktQ==
X-Received: from pgbj5-n1.prod.google.com ([2002:a05:6a02:61c5:10b0:ce1:403b:b757])
 (user=tsehanlin job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:7f94:b0:41d:9393:f529 with SMTP id adf61e73a8af0-41f3299bb5emr1361391637.27.1796961407339;
 Thu, 10 Dec 2026 19:56:47 -0800 (PST)
Date: Fri, 11 Dec 2026 03:56:29 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211035632.2181390-1-tsehanlin@google.com>
Subject: [PATCH 0/3] perf/core: Fix wakeup watermark underflow, race, and drift
From: Hans Lin <tsehanlin@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Hans Lin <tsehanlin@google.com>
Content-Type: text/plain; charset="UTF-8"

This series fixes three related bugs in perf ring-buffer wakeup
watermark handling in kernel/events/ring_buffer.c:

1. Clamp wakeup_watermark as unsigned long (and cap rb->watermark at
   LONG_MAX) in rb_alloc() and ring_buffer_init() so 32-bit kernels
   cannot store a negative rb->watermark when userspace passes
   wakeup_watermark >= 0x80000000.
2. Cast (head - wakeup) to signed long and update rb->wakeup with
   local_cmpxchg() using unsigned addition in __perf_output_begin() to
   prevent a nested IRQ/NMI writer from latching an unsigned underflow
   wakeup storm or double-advancing rb->wakeup.
3. Clamp next up to head - rb->watermark when (long)(head - next) still
   exceeds rb->watermark so small watermarks (< record size) cannot
   drift behind head and wrap past LONG_MAX on 32-bit kernels (or
   trigger repeated spurious wakeups after oversized records), while
   preserving normal wakeup cadence for records <= rb->watermark.

Testing:
- Hardware verification on ARM64 with pseudo-NMI enabled under
  high-frequency perf sampling combining software context-switches with
  PMU events (4 MB ring buffer, 2 MB watermark): wakeup-storm latching
  dropped from 13/20 runs (65%) before the fix to 0/20 runs (0%) after.
- Build tested each patch with W=1 (LLVM/Clang 19) on arm64, arm
  (32-bit, CONFIG_PERF_USE_VMALLOC=y), i386 (32-bit), and x86_64.
- Verified clean application on both tip.git perf/urgent and perf/core.

Analysis and patch descriptions were prepared with assistance from an
AI coding assistant (Google Gemini).

Hans Lin (3):
  perf/core: Clamp wakeup watermark as unsigned long
  perf/core: Fix unsigned underflow and race in wakeup check
  perf/core: Prevent rb->wakeup from drifting behind head

 kernel/events/internal.h    |  2 +-
 kernel/events/ring_buffer.c | 24 +++++++++++++++++-------
 2 files changed, 18 insertions(+), 8 deletions(-)


base-commit: 26ad5e531d98f084752eca22494ebcd320b9ba04
-- 
2.56.1.987.g2ec0ab4260-goog

