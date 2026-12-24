Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798149470;
	b=Y8R6EI5qIHe0bQlWKvklUBfkvhIlSIzgRWouE2kdcrhXUkpHC0THcdQC4zbmwCRODc3Q
	 zPSsl3Arf/vMYeuj4Iq1BJwzCV57d1PWWjK6WKhNLKBm++KpUzPnOMf3Rs3L/PdHOXpmo
	 khzmPEE+Oldshzd212V76tMfdcWiAPxHk2fJ921GI5A4TSxRPG3feclkQIlGAdTy3NxgS
	 CTvqmRBDQLiwS7VotxyHyk2tpQ9spGCkv+hNz26T2htks+QnlmDk1PACy2c3KN3nmw7kM
	 1ME/qyF2EOCZdI1zYi+zjj49piqtHh38wXIoAv1QdB7qN0v7F1tZjXQg2eC+fuv5+Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798149470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uD9kx8JV7pzEQ35b9dZpawazhKqjTc001TzrY2dCawo=;
	b=XpNTNyuSf0NbbdJkXWOUGmL6jCO6Kx0M0zO5CChR84fFTxFp2TPhJoEnd4itXzneHqTU
	 IWJOEAWz35fSc/lDMFnVvGHPTGqk0ez3kmIKx0kGeDeTRRzMwgq5Gwu0f+HQrCF2SxsVg
	 lULWhjnvnQCwhMAvSk/p+L2Ojxk44E97b4dXQ7kBNPyUhWYidAyW599ICQACqG/ZhrMkH
	 X/mIC5Wezbdhib287ZByVTbY3CoWX8Z9Q0qVc0L2kzV/zFavT1ryJ5iyVRd/qPSRCOGqZ
	 JMUFubvkrnoBTxEdDr5k23mTZG8lAy7HzcmD/4X0C1Y8qgq0yZMRk1kxzqIByLzbmOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vBEpPyV3;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3FF5606A326
	for <linux-perf-users@vger.kernel.org>; Thu, 24 Dec 2026 21:57:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3FF5606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vBEpPyV3
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f152bd44b5so538988f8f.1
        for <linux-perf-users@vger.kernel.org>; Thu, 24 Dec 2026 13:57:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798149468; x=1798754268; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uD9kx8JV7pzEQ35b9dZpawazhKqjTc001TzrY2dCawo=;
        b=vBEpPyV31Uv1wERoUFNkajhXTP1aUaHmrQPEXq96pCv+MhLVMwuKXpDjqTDqYQC8vy
         1LsgWsCouaS84+APQWrFlNuHvX9HXk4/fWZfMfE/YvzQpGEF4PZNUkffungpM0f6zf9D
         J6VemWLAe+uC/bkEOG1wviCux6X1HQ1ZrdkPU8ZO3vRBz/etVRKhmXxaQ9jbmPftEF/e
         LAjIeiYM+K4mMrmAReBWhyk/TP4CmIdPhOOs9aL1B2p12rw7w52DoV+iX3B6JyK+9DfL
         yi8/ePLxSU/5FXEhMwCz4VSVL2DrG7k4goTjTCGmjMlBgvCooc7pPGxY09vNKd1gICC/
         LW0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798149468; x=1798754268;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uD9kx8JV7pzEQ35b9dZpawazhKqjTc001TzrY2dCawo=;
        b=BLs38P6QNHjCmKhaBY3UVEn9HPqskDtL+0F8qM0Nl/0porsx3za80AIGk0nmPv17bp
         SHdxFmPQXDt2aeMD5OFY4zJMcxKA7cserYuuhoWh6Bek1hnwfEZyuFVuaonGd+o2bK1L
         4LRpCuCAeshhwpVwl2Q6C0JDaQyAw0cK4vJOs7wINrKSS+i6UfWLA2k9HwIxk4jCwonr
         8CLjAmfy0gtlL33Xv1hpWS2Ahne9v/ps5gMBKVRo15cJ81ibhAuPgBlRTc3Pi1PCeuzi
         sCLRYW0SGH9vnhvGobaC5rk/tH2K3dPj+VIaR+AVetQ1WlzM4W1wmmXjMLEBIxKCEj2F
         eivQ==
X-Forwarded-Encrypted: i=1; AL+hErFHmhNSBH+SAFQY45BVN470H+CeuVcV3guAN73vqldkRjcWlD70/OCJ7auxWoLsKAXDDN1Evtb1wDDXjYr3pnYK@vger.kernel.org
X-Gm-Message-State: AB4q+uHblhl7iEzeXDim0dbXmGGemWzfLnyQ3SZ4Qyi5ajgQZafOxBW8
	CZcz0DT42dAQCKwMBCFcB/8rLlIEEc3E6GnglwsouiYB+MimA0+vrQ8=
X-Gm-Gg: AZFdTZfg7ypSSvU47jikc9s+pNs81YOLrdHIIrpoId81pH0KiNgwU9lG1avpLbm3cFn
	47PHJXXLGgGvlj4QUfVbedB+JGRCaWTxrega+EIEQnk9cgMj2UB2f/WIq2lji/UTA/TgnbX6oCf
	wULYqCntwsORLFs3MSuwXCIpSu/qh+l+crLAMTKtD5RqlrdvG5qb9E0SCuA41HzkPOvc8u8I9Qi
	ro0G3QEgXOxAst8PbrKfm/etTmrU6giPxdMIuIZQPbE8e2Z2g4CMByN9kYyYrw8qlHHZ3RPr7jk
	1mTf9m3ST17dEFkloLeRsMtsQeC/VNV/iV2KatSlrVs10m0V4uO42anwRaYqKItKm7PHaXIbPF+
	jWDM4CGgF2w8gl3iXzYNQDqZMv81nC3Abltqzd7lsHlMW754oxvcN35bGBNT6Q0Sv/S1emtxaGu
	wOKBinTxSmhLC19E2OQVQIpx8JpbVtsxqBVlZBLbgMpaGzJgrWR6eGvReun/yePyVTxSiwHMhaX
	60l4nc/7hPXVakTSzcVGO305wOY8H4EnMYRV5FpZ6hhn22ePqqBNQPTkFb+VWLKZyE7GIPTK6rO
	xPo5OO8X+AqOEkVNbHyLX9K7fg9VjaN0zJg+
X-Received: by 2002:a05:600c:4e86:b0:4bb:741d:ea0 with SMTP id 5b1f17b1804b1-4bdcf8aa528mr183575625e9.17.1798149467898;
        Thu, 24 Dec 2026 13:57:47 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101cc59sm420444395e9.4.2026.12.24.13.57.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 13:57:47 -0800 (PST)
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
Subject: [PATCH v3 1/2] perf: Fix use-after-free of ctx->task in perf_install_in_context()
Date: Thu, 24 Dec 2026 21:57:37 +0000
Message-ID: <20261224215738.418632-2-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261224215738.418632-1-tristmd@gmail.com>
References: <20261224215738.418632-1-tristmd@gmail.com>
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

perf_install_in_context() reads ctx->task without holding a reference
and passes the pointer to task_function_call(), which dereferences it
on every round of its retry loop.

Today, the callers of perf_install_in_context() obtain ctx through
find_get_context() which pins it (ctx->pin_count > 0).  A pinned
context prevents context_equiv() from allowing the clone-context swap,
so ctx->task cannot change behind our back through that path.

However, the reference pattern established by commit 6f85bca6e8f03
("perf: Fix use-after-free read of ctx->task in event_function_call()")
is the correct safety contract: hold ctx::lock while reading ctx->task,
then hold a task reference while using it outside the lock.
perf_install_in_context() should follow the same pattern rather than
relying on pin_count semantics that callers could change.

Reload ctx->task under ctx::lock and hold a reference on the task
across each call to task_function_call().

Fixes: 63cae12bce98 ("perf/core: Fix sys_perf_event_open() vs. hotplug")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
 kernel/events/core.c | 28 ++++++++++++++++++++++------
 1 file changed, 22 insertions(+), 6 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index d9fad65f4c40b..11c0991df8b1f 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -3264,18 +3264,33 @@ perf_install_in_context(struct perf_event_context *ctx,
 	 * store.
 	 */
 	smp_mb();
+
+	/*
+	 * Reload ctx->task under ctx::lock and take a reference on it.
+	 * Match the safety pattern from commit 6f85bca6e8f03
+	 * ("perf: Fix use-after-free read of ctx->task in
+	 * event_function_call()") instead of relying on pin_count
+	 * preventing the clone-context swap in context_equiv().
+	 */
+	raw_spin_lock_irq(&ctx->lock);
+	task = ctx->task;
+	if (WARN_ON_ONCE(task == TASK_TOMBSTONE)) {
+		raw_spin_unlock_irq(&ctx->lock);
+		return;
+	}
+	get_task_struct(task);
+	raw_spin_unlock_irq(&ctx->lock);
+
 again:
-	if (!task_function_call(task, __perf_install_in_context, event))
+	if (!task_function_call(task, __perf_install_in_context, event)) {
+		put_task_struct(task);
 		return;
+	}
 
 	raw_spin_lock_irq(&ctx->lock);
+	put_task_struct(task);
 	task = ctx->task;
 	if (WARN_ON_ONCE(task == TASK_TOMBSTONE)) {
-		/*
-		 * Cannot happen because we already checked above (which also
-		 * cannot happen), and we hold ctx->mutex, which serializes us
-		 * against perf_event_exit_task_context().
-		 */
 		raw_spin_unlock_irq(&ctx->lock);
 		return;
 	}
@@ -3284,6 +3299,7 @@ perf_install_in_context(struct perf_event_context *ctx,
 	 * thus we can safely install the event.
 	 */
 	if (task_curr(task)) {
+		get_task_struct(task);
 		raw_spin_unlock_irq(&ctx->lock);
 		goto again;
 	}
-- 
2.47.3

