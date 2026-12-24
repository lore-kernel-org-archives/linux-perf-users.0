Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798149470;
	b=TKuM8CmvOQqoerTiFdMbXjj8v8GqBt7ngls0NUnBRPfYt7bX172OoOouJE8nmfAHwQQW
	 eSTPQMwt5pW6W2IGz8iUuel1x7iGyHVAD4+upHYaBQfVTLv3RSVoRyCxw+yPeJEuGb38q
	 bIeN/YwPZpe5qRUp+H47cwhzwIdCLx/LejKzfqlUOfPmYEFo+vn73ftOJAjPW7j6oE3mP
	 2YLTuokznSsdLIAP8fi7RXcNeMsFiNSGUXwA0GNqoB/XVtAsUvuyc8Qjnxx8zRP22abVy
	 MR6bJpOKnlBjhJ80TEl/ZpMAK74T5Ru2gbmjfm2pIYzKZw0/mWvg2cXGdKgFuLNca2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798149470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0NI2XAGg93a1aGm1pOCNEAJvIeX8w+/uX/QFX4wCZU4=;
	b=YLKraUEZeXqlGsaET6xDkZfKDNx/oKllWvf/a+lcd9OCrkiCbInHI+VVjsTQTAmQOcaO
	 JPgjOxQTgXCE+sPZlkk9HN3hYchAo3negs1hgm1hZztDDQ0Nzzga1OGXWUAWtxhwhS/yH
	 2wzF6EShBQo4cv+Fm+uXYtNBgWR0XhXhDVCksG2TLjQVt8wDwHwbEOe+EoMoJTJDy0gtv
	 labAb6H+4vF1t67pRcg94ly8kj0RX6pv8wjGTsz6AU9rNA+EAr1jQGccGOzaCp3K88gCk
	 ABEdkXeVIB+514ntE1yMvbpEobeQww21qvQ/BN/0aJB4g6UILogOx+nPpCtgsCtP5WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fqOUwRNT;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1FE6606A336
	for <linux-perf-users@vger.kernel.org>; Thu, 24 Dec 2026 21:57:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1FE6606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fqOUwRNT
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so21563595e9.3
        for <linux-perf-users@vger.kernel.org>; Thu, 24 Dec 2026 13:57:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798149468; x=1798754268; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0NI2XAGg93a1aGm1pOCNEAJvIeX8w+/uX/QFX4wCZU4=;
        b=fqOUwRNTNCd+ghIGomWoQLnoYIIMRhr6BiePvXV++gAsZhS13g7A6GgczuA7rtzRH6
         3pEuizJsGA+Fq9gdHXxxDGjFSmeL5VmQ9zd7ktfk5GG8KO/sbL16tYeoSqjDx1rPvNOz
         XFiNA2Zj3W8TPcQxiykjDJxWtulxaHTlS1RWUHgJBel2BrMdH1XqfPL/iMRH/2IUFMbM
         /zKXfovH+UQNwQNrhmRycxehPxij9jMK+Si56Y/DSDHb57tVpwu3OHZN6OMDwM7k1NLD
         HOwwI9cDBEi7ZCkGcOGuqoHluleq5H9tZ8nKHkcX520Hf8wlf29ikDtZWg8LVR/5GUVf
         qgPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798149468; x=1798754268;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0NI2XAGg93a1aGm1pOCNEAJvIeX8w+/uX/QFX4wCZU4=;
        b=cCP56AJekCO7mFx8SElLaHmZpKSZp/4D79n9aThlrzYUCKhHb1Lc4nv1EyLTJVJ+eS
         lSm1xmKyLzIUDzthHevCuQ4FRrW9WKRoh/bWQx27U5EyHU+TjnYNHAr86ItVb/8OdY8/
         UE3K5ZlxHHv0i5qEJQplDQZDpKcHnGGRpTOpKF5o3ZELjYatRA3N7VBhBIaBM3JyK79U
         Ze0lWgczb1+dY/K5TbgyvCOmP/gGR+qwkZ2iKPllLvH5EcfmGqrqv8D2n/HAupQ/6B4M
         vVhiDvICBZpjYF70Yw+IOgjbqQtiPmn+nBV7rXvsezQz8LfR8gTywhjNKdUYgKOUmAv/
         Ospg==
X-Forwarded-Encrypted: i=1; AL+hErHRxypZW45MeXJWGu1VE0mNld1OKmS54yNF6uUmOxK1CT5GUpFZhA06CetDFfJzBKbV5hnfYfa4lHPnZrSY4AjP@vger.kernel.org
X-Gm-Message-State: AB4q+uHuqp9andfwnolSTGlvMQIXVsbGGmphYkPNyT5r3McDh3j6iDG0
	q5295RFTMftOPN2FVZx7W+AOXQClvwXyz/5JOT2ZOWzzX6LjMh/Cfgg=
X-Gm-Gg: AZFdTZc3JRNjDkxVx6fHnW9Qi54b6snPG6aYJ6jPx1WPBnJJIm8upbOmM2d8iZSFsJy
	9vZfs2Sm7aeg3ysRqP/ozLbqb8YHR+/50iF5x3ks5DvbUc5qN53ErJolQQhtu2J7bUqx0VdJnMn
	wDri7miARYLaN8fZI6Fm6wBObZRJ/mhLpq65dT0g8I83cFvTWbemasVC4tSvNGmskQwjKJfRpIA
	YNmUpy4fHBhn4B6lDQzBPYXZrhqh3fZcp9rWDwUvR9VZd0ZcXOZc1wHfNYPj3WGdnadFdnUeNzv
	yZtnemlnEQtuH5bS0GI3opjmrb68TduQ2z6LsuVJRQ6GE2Dz5hK14G7+HyWxz4/8AjpJR1t/Fze
	3IFBkndTPMFJncp2c7kETLdQpn98WNJUqw8dsfDBZhpFhfWIqr4Nbh2ZOPTpUE2Awip61yODBNE
	TLfO35GmABBHu+pemEFjwUdtbQWM4+ojn4gGBoI1Z77j/U18+WIxA+Wre+8v1wY3qZQMOroRCml
	gTEIJlUOxDZiHBH598ivvkWtu7X23eO/eXHoPiYSsfOaMy+DGcjlb9APcw3DqdjM6LQVBRWwXtI
	Lp5BuGyF99IBmiI9OceCnw3tGvVIRefue0WgAgB51w0nqPzqypmEtPI3kLY=
X-Received: by 2002:a05:600c:8519:b0:4bd:bca1:ff60 with SMTP id 5b1f17b1804b1-4bdcf8ba224mr165985595e9.30.1798149468380;
        Thu, 24 Dec 2026 13:57:48 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101cc59sm420444395e9.4.2026.12.24.13.57.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 13:57:48 -0800 (PST)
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
Subject: [PATCH v3 2/2] perf: Fix use-after-free of ctx->task in perf_event_addr_filters_apply()
Date: Thu, 24 Dec 2026 21:57:38 +0000
Message-ID: <20261224215738.418632-3-tristmd@gmail.com>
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
index 11c0991df8b1f..f9d3ecffc122d 100644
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

