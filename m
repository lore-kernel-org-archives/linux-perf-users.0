Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798116893;
	b=aJiFsElIja3JKR+f7boeUs38hWHAek7HIo87zMbYxa3CysL8r0dwdrm+VwDXe0ESE9nG
	 KmbyseLCpFayHAkT+qevysBPwIgk4sCndAjbqwy0jHqGvVG7rAtRL1Eo8MlIMgIIGHJ62
	 m7OU6eQZcy2kPWEXNgMiSLtuL19Mdeynkjjodwy7EIlod8kPeZPGjZm+WlnXDzmSUk85D
	 coAXzkRux9XzHv3GZsbrp9kVa1Bce2FbtJsBHvMLuewY5oVEHVc9Fz0I74HODfghoNu6g
	 /b1j/iJjP+YdCLG4/0VfYrxjzAqT4v8br+Wqi+H44awrNUBwvuC8zo42ei/UdawngLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798116893;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WqD/+pvbAMu9xJr+DjKoXkgthLvBGxYZEYY1Qq/odK0=;
	b=Ox6F48YL2KrWSH4aoEmOp2X21RJny249LBmLPoOU4FfN9fWDpEr1YUPx0NPOzOGneb8U
	 s+G1E/5SJcL12T/t8sjr3aTj0WcqgOFm3hL7Mk/cdZQC5eoJfYBk9bB+5nhTncVLLzGA6
	 D0lrgVvtkD6TAcNtOJFj9YCNZ7V5qhqN/V40QyjUJo9onxLwaonS42zwP7bHIAcqJE4Gx
	 vKki4kDivWUfnL5wX8uRXE2bApbLL34npVxRr57RpPFStIY3yGJJ2+bdQoEBPIzJVUG9r
	 N8QhcZyg0oO/TyG6oKU5b1X/ZE9WpZug3cxMTUViS/Soch3qif9hRTjKW8bi32jDT1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wMYxuQX0;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F28F606A31F
	for <linux-perf-users@vger.kernel.org>; Thu, 24 Dec 2026 12:54:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F28F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wMYxuQX0
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cc758830601so2048535a12.2
        for <linux-perf-users@vger.kernel.org>; Thu, 24 Dec 2026 04:54:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798116892; x=1798721692; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WqD/+pvbAMu9xJr+DjKoXkgthLvBGxYZEYY1Qq/odK0=;
        b=wMYxuQX0JLKGeeTkXEvubQWY101Ib2wF5VKKFHztcWp6ejJQTl3HyWLhZ6fBv8I3a2
         1Asb8qXaoHiZ/tcPrqjlfw3MWaeVRh3/57d4WPxk04rFhidvaLOE7G4mqkbpwqMJZSPR
         A5oKrfKi9lZAHh4RHLh94iPQ4C1O0Ajmqp1UXDywuFwTwOCPN358+tRgBnss+eWlvXar
         afNuFK/49I22LQDjascHw/EOW8CCsGzz7l76+dJtHgY76Fg/m71u8JaSRmip3oq/IA7z
         bl+VXqp5+9Z1MeHhvVmqq+0ZGEhSRt1EG1oVUrIi1+2XHJGpJE9ZYmd2RtaZU0zBq+GZ
         cmlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798116892; x=1798721692;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WqD/+pvbAMu9xJr+DjKoXkgthLvBGxYZEYY1Qq/odK0=;
        b=AR2waKU7lLymgovJZfVAfD9EtcEfvF/5e7zVvUs3Fh0oFBSUoleTRR3euUoyqtTgWb
         rjopFJKhl+cgCmAmEiqFju6gijEAeueRB16rGkqCU8UlNoFF2Ubzc3CndO2ibEtiLPfs
         8B2E393vOF+tw1nppkzksDe1ElpJDhRBVGoNBrWH8C3VBBa7CQpJvjdNAGpHBf1po33o
         QvSeFxf4hxHNoCjX7Jnytu2eKK6UU6/ADRhsRgCZqU6Z64z8atFvKvlUIJObAsdQjRCO
         MnMVrxHhPrU9aANWJE6ePg/LH1H6YSNualgVAmjlwsIMy6v0FxgB39RWeelcQwBsVK+N
         UIUQ==
X-Forwarded-Encrypted: i=1; AL+hErEUKZjfuxbQiVcOI1lATjnjnCF+S2TwDrspCJNl9ek/DNg6DD7QAHv1LWQy5d2BFRTWDs+YWwQLlBodkn4eCYAv@vger.kernel.org
X-Gm-Message-State: AB4q+uHtg5kaSAn0gKEiEx5hTNPxVN3zhq89yHb/fuUxVadZkbx6iM4u
	hmiDykoA9pXb5YN13A5jAoXShntxh/q0LclHbnwcNcYA1MiQm45yz2w=
X-Gm-Gg: AZFdTZcDMWjJSpXhJhMo1nn2Yexs+3qAzCY/VAnTZIKNDzNF9stym37kxLlVH2zkRug
	KlRaqd3+S0IUr3XPs0Bcli2e6JltHRHGBVi11L4Hr/wUO5Jhm9yHZ2quhYXKx/mg5f6VciuTWgz
	1qQVsq+tQeKDvx39rWgxTYeFpJ2TW/bIzU0im30L0K7WXp1m6qAhrg+Q2Plpx9tCVId54sw5mFk
	B1DN+IXQkBV95yy6xNCQgJmKEG2tLveIvIlRS1RZXA8nh/zqTJdsNuWHdCe8x56GBuoWkO21KRe
	8Jys/Mc/PO48m5ripHLDFe+i1Dg25mpzzXCioPfVN/p70S6GRtI9Sun2hTT/Ah12QuUJqDwv8J4
	VjnrFzmuF48Q2M7aHsdx7Nnwkcj8JWczZdaGTomUk8yDhQlZbYj4FsfnpHhYjj8xg9sfU2fC9pM
	9ufi+2H4h+vQATuFb3fPxUp//tb2samS/5RpR9kabfTnk1nvRZfCgZwR+x6Yr6BGU30uGD9sEZ4
	o2b+ilG99QFoRU6s0+fUr+K8/YoWEUo3QcsZ4hgmSrB8iEGfjtqoQ65qG9PwM5haPFpw8KdeUm8
	Fhilm2ySQzADrWP0Dq77y8tE2CpUVYLRCBJvmODc0Rs52U1+lnkpan+ugJ/ECy7zA5vYqQWIb60
	LBY11E5DKcOVLNG5Qlw7tLrxLPL5WM3kM3A==
X-Received: by 2002:a05:6a21:32a3:b0:426:6fcc:cfaf with SMTP id adf61e73a8af0-430d7d51b75mr8965266637.0.1798116891980;
        Thu, 24 Dec 2026 04:54:51 -0800 (PST)
Received: from MalHyuk.localdomain ([211.201.32.99])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d12a24bsm13635282a12.5.2026.12.24.04.54.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 04:54:51 -0800 (PST)
From: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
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
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] perf/core: Fix use-after-free of event->pmu_ctx in inherit_event()
Date: Thu, 24 Dec 2026 21:54:46 +0900
Message-ID: <20261224125446.1463728-1-malhyuk97@gmail.com>
X-Mailer: git-send-email 2.43.0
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

inherit_event() looks up the PMU through the original parent event:

  pmu_ctx = find_get_pmu_context(parent_event->pmu_ctx->pmu, ...);

That event can belong to an ancestor of the forking task, and fork only
holds the ctx::mutex of the forking task itself. When perf_event_open()
moves a software group to a hardware context at the same time, it first
drops the references on the old pmu_ctx and only later, after all
siblings have been removed, sets event->pmu_ctx to the new one. If a
grace period ends in between, fork reads freed memory:

  BUG: KASAN: slab-use-after-free in inherit_event.isra.0+0x6eb/0x7c0
  Read of size 8 at addr ffff8881015a8300 by task exploit/156
   inherit_event.isra.0+0x6eb/0x7c0
   inherit_task_group.isra.0+0xe3/0x3d0
   perf_event_init_task+0x3a9/0x7e0
   copy_process+0x232e/0x9430

Only drop the old pmu_ctx once event->pmu_ctx points to the new one, and
read it under RCU in inherit_event().

An unprivileged user can hit this if a hardware PMU is available. My
reproducer (I can send it to you privately) triggers it within seconds on
commit 19ccdec18fd3 with KASAN, in 3 of 3 runs. With this patch, 5 runs of
100 to 110 seconds were clean.

Found with an LLM-assisted code audit.

Fixes: 4b9ce6719606 ("perf: Make sure to use pmu_ctx->pmu for groups")
Cc: stable@vger.kernel.org
Signed-off-by: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>
---
 kernel/events/core.c | 37 ++++++++++++++++++++++++++++---------
 1 file changed, 28 insertions(+), 9 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index d9fad65..db89064 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -5387,6 +5387,22 @@ static void put_pmu_ctx(struct perf_event_pmu_context *epc)
 	call_rcu(&epc->rcu_head, free_epc_rcu);
 }
 
+/*
+ * Move @event over to @new. The old context may only be dropped once it can no
+ * longer be reached through event->pmu_ctx: inherit_event() looks at the
+ * original parent event without holding that event's ctx::mutex.
+ */
+static void replace_pmu_ctx(struct perf_event *event,
+			    struct perf_event_pmu_context *new)
+{
+	struct perf_event_pmu_context *old = event->pmu_ctx;
+
+	get_pmu_ctx(new);
+	/* Pairs with the READ_ONCE() in inherit_event(). */
+	smp_store_release(&event->pmu_ctx, new);
+	put_pmu_ctx(old);
+}
+
 static void perf_event_free_filter(struct perf_event *event);
 
 static void free_event_rcu(struct rcu_head *head)
@@ -14487,12 +14503,9 @@ SYSCALL_DEFINE5(perf_event_open,
 
 	if (move_group) {
 		perf_remove_from_context(group_leader, 0);
-		put_pmu_ctx(group_leader->pmu_ctx);
 
-		for_each_sibling_event(sibling, group_leader) {
+		for_each_sibling_event(sibling, group_leader)
 			perf_remove_from_context(sibling, 0);
-			put_pmu_ctx(sibling->pmu_ctx);
-		}
 
 		/*
 		 * Install the group siblings before the group leader.
@@ -14505,8 +14518,7 @@ SYSCALL_DEFINE5(perf_event_open,
 		 * reachable through the group lists.
 		 */
 		for_each_sibling_event(sibling, group_leader) {
-			sibling->pmu_ctx = pmu_ctx;
-			get_pmu_ctx(pmu_ctx);
+			replace_pmu_ctx(sibling, pmu_ctx);
 			perf_event__state_init(sibling);
 			perf_install_in_context(ctx, sibling, sibling->cpu);
 		}
@@ -14516,8 +14528,7 @@ SYSCALL_DEFINE5(perf_event_open,
 		 * event. What we want here is event in the initial
 		 * startup state, ready to be add into new context.
 		 */
-		group_leader->pmu_ctx = pmu_ctx;
-		get_pmu_ctx(pmu_ctx);
+		replace_pmu_ctx(group_leader, pmu_ctx);
 		perf_event__state_init(group_leader);
 		perf_install_in_context(ctx, group_leader, group_leader->cpu);
 	}
@@ -15105,6 +15116,7 @@ inherit_event(struct perf_event *parent_event,
 	struct perf_event_pmu_context *pmu_ctx;
 	struct perf_event *child_event;
 	unsigned long flags;
+	struct pmu *pmu;
 
 	/*
 	 * Instead of creating recursive hierarchies of events,
@@ -15134,7 +15146,14 @@ inherit_event(struct perf_event *parent_event,
 	get_ctx(child_ctx);
 	child_event->ctx = child_ctx;
 
-	pmu_ctx = find_get_pmu_context(parent_event->pmu_ctx->pmu, child_ctx, child_event);
+	/*
+	 * The original parent can live in another task's context, which can be
+	 * going through move_group; see replace_pmu_ctx().
+	 */
+	scoped_guard(rcu)
+		pmu = READ_ONCE(parent_event->pmu_ctx)->pmu;
+
+	pmu_ctx = find_get_pmu_context(pmu, child_ctx, child_event);
 	if (IS_ERR(pmu_ctx)) {
 		free_event(child_event);
 		return ERR_CAST(pmu_ctx);
-- 
2.43.0

