Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797402341;
	b=bukBMo1xJBkvBE09dGqAVfqxdGQCilbkzinw5ihMhYiGuRo9Bp9Snbz1aU00JA0Lrbio
	 4jvYRqGSGI0lDxWumhRbi4I03Wt9RWSMfmqb8R6Wyb7cIbFkNZJpvNDttLOgoTkg9Q91u
	 iMxQF840nKcDK6XDvV9OOq6lgbQOI1kOjY2aP2JWCw9xQIC0B18u1d3LIFClSJk1Cnmu6
	 ZbjAuoVFGsihqSCix1I+Vxpf9M+FYdVGsUGyMpmR/gTdz3nvhjq0YwIlQVgideVL1dQ4V
	 83pykUL44bK66oHkFSoS7rKp6cRtXCjR7V6cJUHZkFKyUhd0ptI7/bv3o18r68vuA0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797402341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=C/tFeYPrBT/z9SUP8hazme5wBLXB4Gte9FOUowHBqgE=;
	b=K1QVBG4SscYdQF/LnvqX9P3lkE29NbtBt0NhixF6jvA5+ykWzuxDZz83hj5s41RPE41r
	 XaawBl/mCLJopxIA6HhorQH+n8gMJWGmS4FxalAbjEJUX0cZj0sszmoEgR2P47I20pzT8
	 aGPaNXkmrC82TgMRmryX0XlvimT8VSJluU1PSWs9wrmOY8GHrf1EWTAIXc0TJwVkl6w21
	 C8c6LWwxtRhxIRWWW+3yiD8FjUrJFJ4zm6m1mEfdz3OrQB4k8kCyd5GYiyuzRcN4aM9U1
	 //oG0eSnx1jwT5zrEEXefja+373uWWdZEjhZqP+XZDz+9xlb860Qefzf0/CvcrRb3JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SLNxpxAL;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0096606A690
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 06:25:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0096606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SLNxpxAL
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-8643c9b5b74so1347666a34.1
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 22:25:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797402340; x=1798007140; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C/tFeYPrBT/z9SUP8hazme5wBLXB4Gte9FOUowHBqgE=;
        b=SLNxpxALPYf/ZaVm1GLoxT71kgyqH/MC/zQrTZ+wznA7rA+fSfUpbnGZ6lDJAGTgpo
         ygfpf2u/z0GkmkiM8ZQZbf2U/h2tvm9JNwHUMZh7DnhWOkAI0ZLurKnk0gn0Sg5SAEr3
         tpu75inGTpaId80Oyw/J+pfGqbv8k9CV3l0Uigot9J6O2yJCK0wvYuM6mtdyAGPW7djl
         /uNAP3ozWp9gE5LWdVzMTh67YykwNkHpx0Kc+AZjQxOIQwNSxRrlTlZqcySNOpRi2DGp
         wJWtyBsZY1GCQdJCDVFFowYUEVA62t60fAtheGlFQKDFKJw/M/lEXu+/OXE6jIPH8m3M
         Meow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797402340; x=1798007140;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C/tFeYPrBT/z9SUP8hazme5wBLXB4Gte9FOUowHBqgE=;
        b=JWGKXS4ElpSU/iKnyq32wnHLyiYJs6xK9yl6pNtXjVVPlLppclDFzhiXhSOEcvCpkW
         vT5kqQkb6oRImQWqX8L8/pr/QJUVHXDsnWsf5R/Bsyb28IllYdJk7nuYI3i5F3hJuqzb
         J2W52k/W7YeB68fa6o3nC+5EetP9V8xEoMcjSGfRLLNuFS3dTIcxfqEp3ftWxhkK/F20
         KKr1784E0J8tsw5cGjNrEBs997C28pFGmL1UVoeluIdWkaEEj4zK9RwBbQukuiUU4jyj
         Q7GtWHNNWmIdym+y1qAb430Baek6chOJOVR1Avik2wVpDYppN+4e0Ad5neeLFSbhWxpE
         tupw==
X-Forwarded-Encrypted: i=1; AL+hErG2ZfqHazsZaIts9zQMsPo17sJNpQGBKU7baoskJIUjdB5hL4wdKLf3dsCrZgmKHilmde+LOvuZ9kjtmfdSV4LH@vger.kernel.org
X-Gm-Message-State: AB4q+uHPNijMz8lgcRs/orS0COWq2JJ+oZ9W7PPvs6vD7CgD30Y/6UEs
	1MhF9sPXgLOVTI7U91znBLrUXffNSzqFh5EBrESJLbP2KVMPojzhqH8uiI3zuRK7jxkTjeg4h/h
	Na6z/fO3yAw==
X-Received: from otgq20-n2.prod.google.com ([2002:a05:6830:8554:20b0:865:dc94:2215])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6830:2b21:b0:863:acd7:a758
 with SMTP id 46e09a7af769-8661970a2cdmr1715184a34.18.1797402339632; Tue, 15
 Dec 2026 22:25:39 -0800 (PST)
Date: Tue, 15 Dec 2026 22:25:30 -0800
In-Reply-To: <20261216062531.488569-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216062531.488569-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216062531.488569-2-irogers@google.com>
Subject: [PATCH v2 1/2] perf/bpf: Fix BPF program inheritance races, cookie,
 and leak in perf_event_alloc()
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Song Liu <song@kernel.org>, linux-perf-users@vger.kernel.org, 
	bpf@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Fix four issues in how inherited perf events copy parent_event->prog
and how non-tracing BPF handlers are installed and released:

1. Tracing events (tracepoints, kprobes, uprobes) attach BPF programs to
   the shared tp_event->prog_array rather than invoking event->prog via
   bpf_overflow_handler(). Commit f11f10bfa1ca ("perf/bpf: Call BPF
   handler directly, not through overflow machinery") replaced the
   overflow_handler == bpf_overflow_handler check in perf_event_alloc()
   with an unconditional parent_event->prog check, causing inherited
   tracing children to copy parent_event->prog without attaching to
   tp_event->prog_array. When such a child exits, _free_event() calls
   perf_event_free_bpf_prog() -> perf_event_detach_bpf_prog(), removing
   the parent's BPF program from the shared tp_event->prog_array and
   disabling BPF execution for the still-live parent event. Skip
   inheritance when perf_event_is_tracing(parent_event) is true.

2. For non-tracing events, perf_event_alloc() read parent_event->prog
   and called bpf_prog_inc() locklessly, racing with concurrent
   bpf_perf_link_release() -> perf_event_free_bpf_handler() clearing
   event->prog and dropping its last reference (potential NULL
   dereference or use-after-free), and racing with a subsequent
   perf_event_set_bpf_handler() updating bpf_cookie (potential torn
   (prog, bpf_cookie) pair). Move BPF inheritance out of
   perf_event_alloc() into inherit_event() while parent_event->child_mutex
   is held, and protect live attach/detach in perf_event_set_bpf_handler()
   and perf_event_free_bpf_handler() with event->child_mutex (releasing
   child_mutex before calling bpf_prog_put()). Final teardown in
   _free_event() runs with refcount == 0 (no concurrent attach, detach,
   or inheritance) and uses an unlocked __perf_event_free_bpf_prog()
   helper so perf_mmap_close() -> put_event() -> _free_event() does not
   invert mmap_lock -> child_mutex.

3. Copy parent_event->bpf_cookie alongside parent_event->prog under
   parent_event->child_mutex in perf_event_inherit_bpf_prog(), and use
   WRITE_ONCE() + smp_store_release() in perf_event_set_bpf_handler(),
   so inherited child events consistently preserve the parent's BPF
   cookie for bpf_get_attach_cookie_pe().

4. Moving BPF inheritance out of perf_event_alloc() into inherit_event()
   (after all fallible allocation, PMU context, and orphan checks
   succeed) also eliminates the bpf_prog reference leak on
   perf_event_alloc() error paths where __free_event() does not release
   event->prog.

Fixes: aa6a5f3cb2b2 ("perf, bpf: add perf events core support for BPF_PROG_TYPE_PERF_EVENT programs")
Fixes: 82e6b1eee6a8 ("bpf: Allow to specify user-provided bpf_cookie for BPF perf links")
Fixes: f11f10bfa1ca ("perf/bpf: Call BPF handler directly, not through overflow machinery")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 kernel/events/core.c | 96 +++++++++++++++++++++++++++++++++++++-------
 1 file changed, 82 insertions(+), 14 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 0b015a868df6..ba63fa39ea9b 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -5819,6 +5819,7 @@ static bool exclusive_event_installable(struct perf_event *event,
 }
 
 static void perf_free_addr_filters(struct perf_event *event);
+static void __perf_event_free_bpf_prog(struct perf_event *event);
 
 /* vs perf_event_alloc() error */
 static void __free_event(struct perf_event *event)
@@ -5903,7 +5904,7 @@ static void _free_event(struct perf_event *event)
 		mutex_unlock(&event->mmap_mutex);
 	}
 
-	perf_event_free_bpf_prog(event);
+	__perf_event_free_bpf_prog(event);
 	perf_free_addr_filters(event);
 
 	__free_event(event);
@@ -10893,6 +10894,8 @@ static inline int perf_event_set_bpf_handler(struct perf_event *event,
 		/* hw breakpoint or kernel counter */
 		return -EINVAL;
 
+	guard(mutex)(&event->child_mutex);
+
 	if (event->prog)
 		return -EEXIST;
 
@@ -10916,19 +10919,34 @@ static inline int perf_event_set_bpf_handler(struct perf_event *event,
 		return -EPROTO;
 	}
 
-	event->prog = prog;
-	event->bpf_cookie = bpf_cookie;
+	WRITE_ONCE(event->bpf_cookie, bpf_cookie);
+	/* Ensure bpf_cookie is visible before event->prog is published */
+	smp_store_release(&event->prog, prog);
 	return 0;
 }
 
-static inline void perf_event_free_bpf_handler(struct perf_event *event)
+static inline void __perf_event_free_bpf_handler(struct perf_event *event)
 {
 	struct bpf_prog *prog = event->prog;
 
 	if (!prog)
 		return;
 
-	event->prog = NULL;
+	WRITE_ONCE(event->prog, NULL);
+	bpf_prog_put(prog);
+}
+
+static inline void perf_event_free_bpf_handler(struct perf_event *event)
+{
+	struct bpf_prog *prog;
+
+	scoped_guard(mutex, &event->child_mutex) {
+		prog = event->prog;
+		if (!prog)
+			return;
+		WRITE_ONCE(event->prog, NULL);
+	}
+
 	bpf_prog_put(prog);
 }
 #else
@@ -10946,6 +10964,10 @@ static inline int perf_event_set_bpf_handler(struct perf_event *event,
 	return -EOPNOTSUPP;
 }
 
+static inline void __perf_event_free_bpf_handler(struct perf_event *event)
+{
+}
+
 static inline void perf_event_free_bpf_handler(struct perf_event *event)
 {
 }
@@ -11971,11 +11993,28 @@ int perf_event_set_bpf_prog(struct perf_event *event,
 	return ret;
 }
 
-void perf_event_free_bpf_prog(struct perf_event *event)
+/*
+ * Used during final event teardown (_free_event()) where refcount == 0 and no
+ * concurrent attach/detach/inheritance is possible. Avoids taking child_mutex
+ * because _free_event() can run under mmap_lock via perf_mmap_close().
+ */
+static void __perf_event_free_bpf_prog(struct perf_event *event)
 {
 	if (!event->prog)
 		return;
 
+	if (!perf_event_is_tracing(event)) {
+		__perf_event_free_bpf_handler(event);
+		return;
+	}
+	perf_event_detach_bpf_prog(event);
+}
+
+void perf_event_free_bpf_prog(struct perf_event *event)
+{
+	if (!READ_ONCE(event->prog))
+		return;
+
 	if (!perf_event_is_tracing(event)) {
 		perf_event_free_bpf_handler(event);
 		return;
@@ -12007,6 +12046,10 @@ int perf_event_set_bpf_prog(struct perf_event *event,
 	return -ENOENT;
 }
 
+static void __perf_event_free_bpf_prog(struct perf_event *event)
+{
+}
+
 void perf_event_free_bpf_prog(struct perf_event *event)
 {
 }
@@ -13652,14 +13695,6 @@ perf_event_alloc(struct perf_event_attr *attr, int cpu,
 	if (!overflow_handler && parent_event) {
 		overflow_handler = parent_event->overflow_handler;
 		context = parent_event->overflow_handler_context;
-#if defined(CONFIG_BPF_SYSCALL) && defined(CONFIG_EVENT_TRACING)
-		if (parent_event->prog) {
-			struct bpf_prog *prog = parent_event->prog;
-
-			bpf_prog_inc(prog);
-			event->prog = prog;
-		}
-#endif
 	}
 
 	if (overflow_handler) {
@@ -15039,6 +15074,38 @@ int perf_allow_tracepoint(void)
 }
 EXPORT_SYMBOL_GPL(perf_allow_tracepoint);
 
+#if defined(CONFIG_BPF_SYSCALL) && defined(CONFIG_EVENT_TRACING)
+static void perf_event_inherit_bpf_prog(struct perf_event *event,
+					struct perf_event *parent_event)
+{
+	struct bpf_prog *prog;
+
+	lockdep_assert_held(&parent_event->child_mutex);
+
+	/*
+	 * Only non-tracing events invoke event->prog directly. Tracing events
+	 * attach to the shared tp_event->prog_array, so copying
+	 * parent_event->prog without attaching would cause child teardown to
+	 * detach the parent's program.
+	 */
+	if (perf_event_is_tracing(parent_event))
+		return;
+
+	prog = parent_event->prog;
+	if (!prog)
+		return;
+
+	bpf_prog_inc(prog);
+	event->bpf_cookie = parent_event->bpf_cookie;
+	event->prog = prog;
+}
+#else
+static inline void perf_event_inherit_bpf_prog(struct perf_event *event,
+					       struct perf_event *parent_event)
+{
+}
+#endif
+
 /*
  * Inherit an event from parent task to child task.
  *
@@ -15132,6 +15199,7 @@ inherit_event(struct perf_event *parent_event,
 	child_event->overflow_handler = parent_event->overflow_handler;
 	child_event->overflow_handler_context
 		= parent_event->overflow_handler_context;
+	perf_event_inherit_bpf_prog(child_event, parent_event);
 
 	/*
 	 * Precalculate sample_data sizes
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

