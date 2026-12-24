Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798122519;
	b=DHIafkPVrsaT+Hgte+P601YvkCVcFrEIbzzewjW5Wb4PJCMTNXM0PRM6dcoNhIyJNgvD
	 tkphhWsCMSluqmlbqy8Y2oh+oj25es6NDNt7juCImyE6ISZCIX+MZuyqENU+J6imZo+as
	 Xjw69xabuRqeUlMz8kPSpwUE4Lnf5a4BfcC8K5CuiCMyyFeDbp3lBL7tueOmu3wxpUTzn
	 VzjtGSGw0T7qvpjWZnRQbr6uEm8c9hHNJF+N8O6yGiYVo1oibgK/4pl1s/X6NCPwa/XC/
	 ATep9GI20edgxtbN987vySvEEJe6/0EWv+amwvs5Ks9GFG+iIPSJpOWSkEPC0/45Okg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798122519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LSaH0YFS5Dk3VihGN0PiGiGodBzICi0hgmaigr1Fgec=;
	b=ZJSyffoh6OZhthXV67ncAS2U8ewok8wMTKIIbK3OenMJH8QBD9ty2iXVDdrrKAnofYYG
	 hR2KzvtImcpN9clQy8inj5Mjm678QktFX+yCAkyI3P8Lv26ZfyPCz3au0v15qJWnJsatl
	 E+ERZufmo1uKGRRbTM9KIXVK5yafVt0/vveIm5bg4cTM06FOe1z6YhjGTIu+JQk3GM7FF
	 EyBtfUzE7VSOApq7q7h/6GDDk5iZoAgXgFzBt5IuWAil8yGskWfWKP17gxfsZY6AeNOCn
	 VN4DfmP5WZR4wNBXTFLrUt2vU+OtX5n04o/DyuGIR71771BuA9W0ATBPRMXLX8WxTEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vc4Gbh1w;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C42E9606A338
	for <linux-perf-users@vger.kernel.org>; Thu, 24 Dec 2026 14:28:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C42E9606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vc4Gbh1w
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so15297465e9.1
        for <linux-perf-users@vger.kernel.org>; Thu, 24 Dec 2026 06:28:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798122517; x=1798727317; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LSaH0YFS5Dk3VihGN0PiGiGodBzICi0hgmaigr1Fgec=;
        b=vc4Gbh1wJZOq/4hj/r6S77ekYTKdExNZowUkWUkUdXeTocoU+StpeyBnXvElt5mzKS
         rmNL31kukbBDnFDNoaqXzGLijfag+x+tEAMB8PR3aav1hiaa4DtNw4rxjfi/7CDgxqlt
         dwVFPVcQmBMGy3LI9do4TpeDQZ+WQowyfoEaHrET3E3yhjDtIpoSEAr02XLfUlnhG10g
         XiOPd80G7w5J+bqpXTw4qnsv/eyc0D9pBfjejNn12yTI3bPGltZNS9oLKZDonNsHHcSR
         xql69NX0L5BSYYlhEJ+ahGVh87ftbar3bHSCwQGwroqF2OoJmMkP3ED7TyV3fTKXD4kQ
         hDqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798122517; x=1798727317;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LSaH0YFS5Dk3VihGN0PiGiGodBzICi0hgmaigr1Fgec=;
        b=C4HGm3rdOKw6Xb7PvxryP4Y9VbeWOwljgHhLWtVusnln9FMeAolC9SnoGHhV6fzLjB
         tWvHQvA2ScSLJEEcMeyKC3I6t5CnHJxY7gXFP55DZY69V1AETYwPnEnhEBXsdOQEdZ0d
         MuACfXv8t8HkZ+i3+zgjdokHinSF+4bp2xsaF8+y8+AyWRw5/6c+Iro7SbujZaIYut50
         vU8JydpOwt259Huwtwt0JrTw2tFRJfq0FyLbX1xIXuE4dUL2pKgr9PwDBGQRt4jGvsUB
         rDh0olHTsZzkGQJLJNCj6fGyt2E9Rvmh7w5XjM96Q6tYJxOA0vYIYfbjDbxDqtYYSbaO
         eRVg==
X-Forwarded-Encrypted: i=1; AL+hErF70nPbuu5ID93H1nK7tTzOaVm+3MqM2YoYxilp6uDJX//1IYdLsVXyNwigrUiBmH0gilg5/xgVKRokZ0wiHnBM@vger.kernel.org
X-Gm-Message-State: AB4q+uFSRnSs36JKxlOiP6i/TVp8hqXXuTe/mh5/84mTz4bFjFLfdvid
	GaYDvEFAW8ZcN7AzQAvDe/XNytj/emWjk1Tt3VYqDPFPj7a17kOI7vM=
X-Gm-Gg: AZFdTZdBh9ONrH2PZ4ZSHVItqabpc9vx8kjqqiC9kph7kMcCpCk8v9T6gpDpz/uwV36
	WVFgpUOe8n0nOzdIdDK7FWo9JVoDlo/88UhRazMHCCiMJZL8N2uyIKnn/+lxMeaPFfj1fk8j8Hf
	3yFlrAMJKuCgEJ3nxrcAAmLe1iRvwYd/W7PCFl5T9eG7lGHcSmsanmp0YvbAYMc/FLZP/x29bvo
	gJuUqu97q+efJZ0WgbKpyA/6TzeINWn4AJjn7AAJpSi7wO7KBAqBltrlsVaWn0cFYUEoOEkQDwq
	ce/oDy1e8MjKCj/VHaSldNragl0b5phUH9FRvZEqPzxbI5GOv1igzExNHiBEKfPOxraSSK6txN3
	fcXYx0NGJqKaQeqvmb8rOiQZSe3O9cU1XphiuSATD/MlRoDnmUoXOVLgvJkYtcRECEjihdIvj0b
	CW1c0NL8y8NNzKMIHZPSsmzeQEcsYLdBHOrLuIMt5+2HOhsyrE0Fe9euxKsYTiK7palHr4qnJlt
	G6T3dpuXOV9WzWQPBgWy8FC48TYcBuUaGsMi+AJnVszfswd60GqA8FFrhaeI8K2cSTKGfFH/THr
	pzYOM5zu8i/n2EjXMYEKLK4B5WLW4htYZrBs
X-Received: by 2002:a05:600c:c8f:b0:4bd:c862:b810 with SMTP id 5b1f17b1804b1-4bdcf8a0abbmr155186905e9.13.1798122517331;
        Thu, 24 Dec 2026 06:28:37 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a620sm6314309f8f.2.2026.12.24.06.28.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:28:37 -0800 (PST)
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
Subject: [PATCH 2/2] perf: Fix use-after-free of ctx->task in perf_event_addr_filters_apply()
Date: Thu, 24 Dec 2026 14:28:27 +0000
Message-ID: <20261224142827.762700-3-tristmd@gmail.com>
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

perf_event_addr_filters_apply() reads event->ctx->task via READ_ONCE()
without taking a reference, then passes the pointer to get_task_mm()
which locks task->alloc_lock and reads task->mm.

The same clone-context-swap race described in commit 6f85bca6e8f03
("perf: Fix use-after-free read of ctx->task in event_function_call()")
applies here: perf_event_context_sched_out() can reassign ctx->task
without ctx::mutex, and the original task can exit and be freed.

Reload ctx->task under ctx::lock and hold a reference across the
function.

Fixes: 375637bc52495 ("perf/core: Introduce address range filtering")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
 kernel/events/core.c | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index ab9334b2847d0..deb2d2a9a7970 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -12190,18 +12190,28 @@ static void perf_addr_filter_apply(struct perf_addr_filter *filter,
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
 	 */
-	if (task == TASK_TOMBSTONE)
+	raw_spin_lock_irq(&ctx->lock);
+	task = ctx->task;
+	if (task == TASK_TOMBSTONE) {
+		raw_spin_unlock_irq(&ctx->lock);
 		return;
+	}
+	get_task_struct(task);
+	raw_spin_unlock_irq(&ctx->lock);
 
 	if (ifh->nr_file_filters) {
 		mm = get_task_mm(task);
@@ -12240,6 +12250,7 @@ static void perf_event_addr_filters_apply(struct perf_event *event)
 	}
 
 restart:
+	put_task_struct(task);
 	perf_event_stop(event, 1);
 }
 
-- 
2.47.3

