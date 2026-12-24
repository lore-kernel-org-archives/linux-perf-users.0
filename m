Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798143538;
	b=IC0cKAT/g+t1GylMR2+6LIfdmUTvrmWpPp4yGITGUWOtvCmhgh5kR3fZTed78+6UF5Yo
	 hIyldlf0z2NlYqjX0D+ujqggqIhm6gEp99HEd7KS1JFQr8g+rhrlLdQX4+UpMMivvnvkQ
	 rmsW++BpCO6/RZMtkYxEk/GPuRw9bSFx1dujH0zOCA27q3buPLyLRZkyUNCuV475tdhiI
	 a7UAnQVgTXWZCAy4jC3iiugSWmGDu0/QhH5S6gACnIk47/s0SoQPujPfZg0vHU7RKVpQb
	 A+YX2OFOV8YURsFhvdMby6KARe9n5EGDK7T4s3Fi3nPqK2+Rb7Hbg9JT+SeYE0MxXMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798143538;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5fLpwtYwnqZsWe+Glu7aOtxLy9pZwUHkboacYo2HCjg=;
	b=XKo+bkqLkLcAsvszWYnQEbIrqWLo/sqe1zZSKJ5zETgghdI4yz+bauvk0RrGbHb9PVr3
	 2Pjbka2s1ApOX3KfmOAceOIl0MwR1rz6BtaIvvLQhKJffMyS7HzyF4628rHmlMsEGMHEw
	 pTWsS5TA2rLp8CL5T6zeBRYEvyb0Oz6NTs0m2Lq4USqpo3ZHgZ+EUzBlY+Kep7vqPCFQm
	 3zskbbavGzSLv7MWXcGuoIe3ZhEN+DX0uZJTVH+yOjmzyNqS8+tEGe670LKn2HjgOtfM7
	 ZbNezjm4qYW6fMQ3zMSv+E2n3QAWnhJgJAW0AVZYZtyen5wRohLwAlcxPCNnbhM2s3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BORoGYKO;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F543606A326
	for <linux-perf-users@vger.kernel.org>; Thu, 24 Dec 2026 20:18:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F543606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BORoGYKO
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so22596755e9.2
        for <linux-perf-users@vger.kernel.org>; Thu, 24 Dec 2026 12:18:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798143536; x=1798748336; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5fLpwtYwnqZsWe+Glu7aOtxLy9pZwUHkboacYo2HCjg=;
        b=BORoGYKO9+UaHcAoQEIHscg1L2ey3pBr1fnEL+7qTk7SlB4uScPssH61sGYR6aWHwl
         l4hJ92w5/DSQbq/XrcnxSegNRfl/OTpxA0iKNVoHBiRnIUmKPg6t4fyYM8etYRuIs6Be
         gfijDkfT8kTIMRP9nNCCJ1AWipVtI0NRrJkJgXDN3FN3V+vrkQzOpCiSpIJOCqQHnveJ
         jedrjkWZquCERMHFPzwmQh7CQrgN2PIxgmws4Rsvv9L0X0HxEzT8P1MQH337lBIHLwYT
         6CjSU0eXHgd5qY/31BfeXwiOJbWO+pd4bdbsPBjzVUEJHPS2jmD7LFAtMnb99wDP//Hx
         s9Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798143536; x=1798748336;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5fLpwtYwnqZsWe+Glu7aOtxLy9pZwUHkboacYo2HCjg=;
        b=KUfXzGsckNzMQPS23xzsOS/ppTjHKJLkdJM5UuafhXMkDRxldnHEq8Wjqx9d6Vw1rf
         cYY7YInV/rIDqXlTmMFViKgA9SLwmVswLqZ3aQtjDazbhiCU5a0peK5WLvt8fPsiWanY
         BSxDmUWd4EEAVyUUWUptsloxX3ygWB4+Nea9EMHAn3RHncygqlCcdZsdLS2owBcjr+7c
         Vqay/oUjmcKcOxLxLBJeJrO/NnaPalQAcNYJu6gBACwNgGeptVNbMPRUhRABF8RqlpLy
         yOLTcwNBXv4Y/FMAsDVS82DrBHy6rfjZ88vrE4hfuqFjBVhKdnIbG58jV9u9qpoTCjUU
         MBPQ==
X-Forwarded-Encrypted: i=1; AL+hErG7gVcSe5FX3TkCz0PIox7uKCA8MMYEv5aHwO+TCN1+MJSzKWlcw1YAV6wqplIzHZWEkBaoA2yBJLRVvJVOE1+1@vger.kernel.org
X-Gm-Message-State: AB4q+uHe2hvclI2CHscgWQjCRm/kIumhLY61BqX3eMy7oXk30AajeZSl
	Mg0A/cYNygow2Fz7c0dxExnBS1fa3WKhDY6uEJHa/edunoBeph+NSV8=
X-Gm-Gg: AZFdTZeyufEB26qipsBnvyR5faCjXKjyTqGLmkAa4DD2Tlxk7f1YPWR9P4AuprofHVd
	TDCT/etwKaATCSIu0bfp6sqFiX4Tp6+ZtayQfox/WLdJwnfIMkQF6XX/mMB4EpPcLNi/sygFfSn
	vtx7spNcnAK6PZVVl4uHSt4w0SLaqUYWaYaHa45sF7BakuJ120cB8E5Lic188bsp/75Ee2TpTEG
	eVjnN4MUML2oVxhFMLXwuSrFVxsYwYSA/UjpbkCFZRRc1y1SXUUNrfyXeSRytSsahU70dfsUWu7
	IVS/yMovBGRanpud0NXUyL0oX+/WPP/sN4IuPQybDoCbPKE2ygsEX38BjXfHUvs2MY8D6M6bLlM
	CGeFrG29iSGTeFPqvZhJC+YiBV/sbZGV1QZKkaCIWVWragXPpq4MZXRPYM1yADbcuI/oH8DSwd4
	Q19jh6Sy14aVmUrEaGzmsTAkPKs1Bv4GGNK3amQ5mie0G3mvGZVuI5/znEeEF9HQrwWzZLRTJVZ
	Nmpo8XerwjFSKMFxY7vZ/mAvoLqYHcAG1hJCW1acIzCKz38w1yNCFyoSDR8WYiW6i6b8tEYo91U
	EWGa/aNjwgCWIPYwq0mdylbabn4QBdaooOXK
X-Received: by 2002:a05:600c:3b89:b0:4bd:cc48:250c with SMTP id 5b1f17b1804b1-4bdcf8a25f9mr156701015e9.15.1798143536487;
        Thu, 24 Dec 2026 12:18:56 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef56b43259sm37489017f8f.30.2026.12.24.12.18.55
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
Subject: [PATCH v2 1/2] perf: Fix use-after-free of ctx->task in perf_install_in_context()
Date: Thu, 24 Dec 2026 20:18:45 +0000
Message-ID: <20261224201846.3749435-2-tristmd@gmail.com>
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

While the pin_count mechanism may prevent context_equiv() from allowing
the swap in some cases, the reference on the task is the correct fix
regardless: pin_count is a performance optimization, not a lifetime
guarantee.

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

