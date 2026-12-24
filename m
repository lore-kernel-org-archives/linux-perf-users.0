Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798122518;
	b=nZ4EEn53DhMIS6eVVnN3vKSJhtVczHwKqdXv3yxRszn38A67MNiPGugs7oPNC7yONY/6
	 pAsB7jDnFoK4kLIIsVfC7XWIFbhZDpTrRT3VBLpHhk+Rt/JWS3PVozRHwOtjteuwWNB9L
	 X18T47y0dwRCvTNs33pl+hx7zFHm886i9rysyQ7abwdQRUYpJKpfgPWeDAyI6A8nlOE0l
	 63T8J7zZSlMRQyHi1Ur5Q1ABoL2XEfgxTnaML+5ENT84qigTZ9wfTZ0kuodOXseP91TcG
	 cdE2ol+hxUDTvSD6QNAFUThFWHEWXlc/WJO3SZK+nJAutXJ1wLWl1bbugnoToz0xU9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798122518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OBnn3tdhGg0hKj9rwoticIMzdXJtX23xFz9gKRoVPg0=;
	b=sYx8t4gqIOsu0aqxzgz/hjKnWi411Qa+wFD7W2GWLX8gl87YmP4FK3scBD5f4IzJNdQD
	 R6ezBKDYUlDf3X4xFkgiagFAfOGG43LDnUfUMPxgaXRtny4y4JlcURI8z/zcEhs9XzVlS
	 fVdFLC+miMmgV4nOJ4sj8vaXX8usln3qm0aKX1hdokL9tOB3oATCNRWZ8hP7yM4UrBgxM
	 flzQ+HT+1e/vu+qsQxrhprRM1blbYVQl+CFMRP1nwqtLcGn/rEPk6H0TH7kYlV3MTejLF
	 X7Ic0DnI8hFyAlA1rte3t8CxbK+hFYOMPMp7jsANB+fkDIjgvvgBKWbo4ZaSp30vjsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p9Lp7fz6;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A2D8606A327
	for <linux-perf-users@vger.kernel.org>; Thu, 24 Dec 2026 14:28:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A2D8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p9Lp7fz6
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso23538825e9.1
        for <linux-perf-users@vger.kernel.org>; Thu, 24 Dec 2026 06:28:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798122517; x=1798727317; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OBnn3tdhGg0hKj9rwoticIMzdXJtX23xFz9gKRoVPg0=;
        b=p9Lp7fz6U5LWbjYBzRvGc6W2cTYLFeUHXmywhvSkPhdm4IT2zN2xQbVPES+cijR3ye
         3gqLUGHmY/qTqzFCy/sdgQGdMqJJG6nE2+npIM091rDI/Xz+oEstmub09gixoVgIiIwa
         ZX2CSz5DVX5FnXIAxZHbR4o+GT4YnGoc1KT7iCdzSudpMlqA/l4gty6ci1K+HVfx3d+b
         g59DdIHwj/wPJKdk0i8TcqFz8eevU4CLWjj7pyME3yIADvaG+T/XqgkRfata4iIOeL0F
         3iYvvvpna7toVeJEE8DN8H3YOSkLPX4OJuCIBsL9eU4tObMiVnW/5y3C93aHlycYZtaE
         9j2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798122517; x=1798727317;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OBnn3tdhGg0hKj9rwoticIMzdXJtX23xFz9gKRoVPg0=;
        b=GzeZqjyREa3F8NNbtvsdPlnTmGrg6ZNpVr4/4lcWa+LtN4GzfQT8JVxnRn1RhNMpCw
         SKk+cTLJFcskw4yiC5jQz85URK/IRjauBPa08BV7kSqFNHm7/RqCbUyR/H2WTofW7lry
         Mihtbnf41cllxalbu2cEFspqjXXTfqpialm+kFm2PUemQTZZ+d+qcH3yrbHyiKZlXpxT
         xnAr659Yv/QVf8XfdTrGaiARw2pIvlKMvm656lYn3WdIiJ31/cXWO9grZeS36t63IuHj
         c7usFasWiQAhU7nkXl1pYeuqSyl2NV3tAOJoO0pS4/YtDeNOmg9nOfMhG8eaYB1/Rsc5
         w0FA==
X-Forwarded-Encrypted: i=1; AL+hErFvIERiJK/F8Lpvj+PE2M+xiunLrcBKCM62eWYWWuSyUaOF6/xVK47qru9nN0k9DABZ202jBVlGV88NSMx7ji3g@vger.kernel.org
X-Gm-Message-State: AB4q+uEduO/sUcPn3oju2vtTkiey/H6vlPVsMzrW1kH4i/WoLNe7pSBp
	hDRLpPSJhQwpocXuXzwF2h0o4jC1YPvaRj6aqo5SCGTPxOvhaGL8h8o=
X-Gm-Gg: AZFdTZcyJxcDxhvgWfUMKWYkW9x8z1jgBC/8F7i4z32vHhT2DcY2B5iETdRTbenl0ZP
	eQwgpQUasP2Knm8oAfldwPGXqbyppYYNqQZM2D4+K1oDiq99fT1OJCySq5j/2F4JZ/Vrd4nuHd6
	Wa2XXBJVbooG5EzMZeErgJhpXwVllkzASTFNb0jsK+KM2xo9DEIdVXDiSJMkcvyYQoD2FhyLvSi
	X0o49wahxGnuYhR8wpDAp33qKeDPMkoeQU5tuXtzkDqwUO1JC73g+LkuxIuFAOH2AYZWJkpycL1
	JtJ5k2BCY/mXGE6O0OnDmLQLZoNaGXeMwYQoxFz8ZnyghaRtBFa381hQiNKq0EfJEZn2LSs1LF0
	3Tvt7gjFHT4odjOdWCZZkjDxBsh0f7CIJyXNRvD/MvK5pM/GSLPiCVloO394ZA4ZZw6XX1qLcMe
	hAFOOh3UEDaQI0Gmlaepwhuzub8VPkmu5IlNewYSrG1B4u0myxqQZT3V5EbHiKFsAog+FElssXq
	3bacjhpBPNFdgFv8wDnMyid5G/FhKxLwiXOros8f1n2rtARfjdV4s4NvWDFsxcfuJO8v3OltCax
	+im6CmK+UtwEL4unaIv3zuqYfE0Apl8Qbzhg
X-Received: by 2002:a05:600c:3e85:b0:4bb:6f77:1e35 with SMTP id 5b1f17b1804b1-4bdcf8d67e4mr156152985e9.21.1798122516753;
        Thu, 24 Dec 2026 06:28:36 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a620sm6314309f8f.2.2026.12.24.06.28.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:28:36 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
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
Subject: [PATCH 1/2] perf: Fix use-after-free of ctx->task in perf_install_in_context()
Date: Thu, 24 Dec 2026 14:28:26 +0000
Message-ID: <20261224142827.762700-2-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261224142827.762700-1-tristmd@gmail.com>
References: <20261224142827.762700-1-tristmd@gmail.com>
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

perf_install_in_context() reads ctx->task without taking a reference
and passes the pointer to task_function_call(), which reads task_cpu()
on every round of its retry loop.

ctx::mutex, which the callers hold, does not keep that task around.
perf_event_context_sched_out() hands a context to the next task without
taking ctx::mutex when the two contexts are clones of each other.  The
original task can then exit and be freed while perf_install_in_context()
still passes the stale pointer to task_function_call().  The reload of
ctx->task under ctx::lock has the same problem once the lock is dropped
for the "goto again" path.

Commit 6f85bca6e8f03 ("perf: Fix use-after-free read of ctx->task in
event_function_call()") fixed the same class of issue in
event_function_call() but did not touch perf_install_in_context().

Reload ctx->task under ctx::lock and hold a reference on the task
across each call to task_function_call().

Fixes: 0017960f38a2 ("perf/core: Collapse common IPI pattern")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
 kernel/events/core.c | 28 ++++++++++++++++++++++------
 1 file changed, 22 insertions(+), 6 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index d9fad65f4c40b..ab9334b2847d0 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -3264,18 +3264,33 @@ perf_install_in_context(struct perf_event_context *ctx,
 	 * store.
 	 */
 	smp_mb();
+
+	/*
+	 * Reload ctx->task under ctx::lock and take a reference on it.
+	 * A concurrent perf_event_context_sched_out() can swap ctx->task
+	 * without ctx::mutex when contexts are clones, and the original
+	 * task can exit and be freed.  See commit 6f85bca6e8f03 for the
+	 * same fix in event_function_call().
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

