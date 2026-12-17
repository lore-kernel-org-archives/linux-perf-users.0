Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797478746;
	b=hBM6YgfuPBIOnEaXoMxqY7hLgmCVSBUG7o7VyYHvTCTkab8XWDYP3fwhnSCuSX0JIAxd
	 rYFVlVG2+/NLUPNwOSKueqtk1etFZFG4IGvE4bQXAeraMxdbVDWlanTv99Py0hxbhMhDc
	 I7VjhNTMXsfUtkF3cFLgNXjkh0IHA/J5SqmiESbMCgeuiD7UipuKQS01ZlE6CwpV0s0xE
	 R1QR3TBNGucg2fUefCcdOiKQ/uG8LjHHRz2Dy18ochcTE4N0pUu+/Fi05+nNPIsnn7NXH
	 mr9zP1YbB+FO+SJ9nZQKyyfgLh0zlHo5LqE3SLdpWkymwIinY9MECrzizXEwaZm96PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=DDSpPaCXZjYd7aIPjE0UN+L4pk+P6zGuxjYvIbkRuzs=;
	b=Y7Cpq6lWFgW9n/sUwkFrFy/AgIsPToYYzX5hXBVdI7qTYEgzzrvdArFguOR2EGCGQo22
	 8PILPOvK44xvk75/En2aBWdjVRvb71DrjLMKSOqr4PfDhdBaF9QnSq5HgFagVa4D0O0eF
	 iw8GWWUXLxepxSIgt/OACwPnjwpb01/+5dZuazcxtOTxzgKHw979TvNSsK52GznAfRj3O
	 qkoPsvMHKVuxdQzLZiZW3DOTPk/YqJl4O7wc3e2s/3UEMQch2AL7mMF+WWy1Qz30NMO2e
	 HAPaeBDUmi95Tk/INvgkk1NqScwNlte3G6uU4HBXwBa4W4vV2VxfhGOePMZbxgsf+yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tsehanlin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Mh9sAk+s;
	arc=none smtp.remote-ip=209.85.160.72
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D00C606A31D
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 03:39:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D00C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tsehanlin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Mh9sAk+s
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-4574f1cac98so426260fac.3
        for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 19:39:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797478745; x=1798083545; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DDSpPaCXZjYd7aIPjE0UN+L4pk+P6zGuxjYvIbkRuzs=;
        b=Mh9sAk+sPHWVcNWe/vteHV6NdHYedQqI4U6XDyaxg1d2dseXwB+/KcjOU4ncz81t4+
         tarpDA1qm6Rl+UWQsaegyQfKdPE2xXsk5/4kMDb5qwt6XvIEsYNUnXlHAE9YYgSokhFD
         Tl5s9w+rOVa5Q8TVyMhREyncXpTOZdMXEs2iTl6cu+++MtLmX09HiPHzodIt3zJuXhM7
         SSljq0IXXusq04EKv8+7KJrzaHc2wbcpUn0UPcapgVZmAiE1lsrYCHPpoUj41YIJKDqt
         VBpg3bF4oWDl3EPL1IrcXVu3lXj2fmcd52NoYDDcpNEBdwjQ5PREyHCTc0H8vUGh26/J
         6QRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797478745; x=1798083545;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DDSpPaCXZjYd7aIPjE0UN+L4pk+P6zGuxjYvIbkRuzs=;
        b=DfX78RgsclwY5bED3a2EbmZ9NpBFP2/8fUKQ4OKxExR7OqF5O07+qvHmch69bCq1QA
         jS457pA605W9LVQFrb+I58FlSqfxB2s45K6heyx1YLgD+oyCRT4GwLVjM3KTM0OWpmYO
         gvq+WopG4vY5aV3tkM3ohZKCCaj7ZackDDzBEBzjTBNjfNdZA/2l7c0HGBASW2ofACnB
         yHaw28WES//+0tcEwYVyEhiudBVLzbvZROZDZ3mzT8ZMMc7N7tzDS9h5VHACThuTbUGe
         X5wAjQqbkU0PDfL+5YTpkTR4vnlpp5ezhr3rg8g/ALOwu8P9z9d9Kgte5HRjOICygMUf
         7L0A==
X-Forwarded-Encrypted: i=1; AL+hErHyhXlG5a+MZ1mjbZx9o88LCPCCT9zgS/2Jy7KDdz3PnQ7nTfWSM9OXwpJ/uuHd8408Cnk+bsQt/+qyDsVmo+rN@vger.kernel.org
X-Gm-Message-State: AB4q+uHdTx/kaStJROUQxCAmcj0aV2hZRxnvqNXXjXE63FeOALrLSVY0
	0IepgSpDDcylTPeObn+WfHWBwmcu4TqxBmYHlVz2Spqi720H/2wfcsUGA9rm7D+c2luWF9901Xt
	0YscX4fLuRI/8aoIdTQ==
X-Received: from oadxh6-n1.prod.google.com ([2002:a05:6871:ed06:10b0:4fa:5a72:2d4])
 (user=tsehanlin job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6870:a10a:b0:50a:7149:3ae5 with SMTP id 586e51a60fabf-50c8cc8541amr332894fac.23.1797478745159;
 Wed, 16 Dec 2026 19:39:05 -0800 (PST)
Date: Thu, 17 Dec 2026 03:38:39 +0000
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
Message-ID: <20261217033839.4044509-5-tsehanlin@google.com>
Subject: [PATCH v2 4/4] perf/core: Prevent rb->wakeup from drifting behind head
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

After computing next = (unsigned long)wakeup + rb->watermark, set next
to head when (long)(head - next) still exceeds rb->watermark. This
preserves the normal wakeup cadence and overshoot accounting for records
no larger than rb->watermark, while keeping head - rb->wakeup bounded
without integer division in the NMI path and avoiding an immediate
back-to-back spurious wakeup after an oversized record.

Analysis and this changelog were prepared with assistance from an AI
coding assistant (Google Gemini).

Fixes: adb8e118f288 ("perf: Fix wakeup storm for RO mmap()s")
Cc: stable@vger.kernel.org
Signed-off-by: Hans Lin <tsehanlin@google.com>
---
 kernel/events/ring_buffer.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/kernel/events/ring_buffer.c b/kernel/events/ring_buffer.c
index 8715dec98ff0..10d313db284d 100644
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
+			next = head;
+		local_cmpxchg(&rb->wakeup, wakeup, next);
+	}
 
 	page_shift = PAGE_SHIFT + page_order(rb);
 
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

