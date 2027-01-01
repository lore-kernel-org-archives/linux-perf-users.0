Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798818171;
	b=ZRi1lSQZreFd8/uf3KeD0W1helbOvvXlShhHUKfqMv27Xu2b5fsPXhBCYgFfF382CaGs
	 elykns6iaoEqMU+6I1IRfxf49ypZHiFt56yoJQIYwbNIcmnN5Jx9Zhw/+N4AYhD5L37l+
	 3A0zOUl2x59F6vojs49XOA+LwmoVcHsBrfv3AKMmAC1r0Cdmu42Pw2PALFFm5SSsgihsH
	 xLeUD/95ntRsvRwhdtJyPTv0spmtEUmbG518q5wuuR8uVXatOutTlgS41T6qDmpjT8EkS
	 yi1q7rsJyf13t+HV3lsVeTPY20RRBlp2CdqtI13q4GoVSH/KVC1KAT25RsF9LE+aCWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818171;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=k23TNumBM0vsLhbpXqpM+SsUfGxqqBzz0OJoJmLTsms=;
	b=5k8NWHew8bLQD9l6hqIXTA1YeUtHJTUsRCzvzhOfRLyZ8P22bLS6UzLe0JK5OGxzFOe3
	 zvoOhhStAHpzI4T05z7IVjVR0MQzrIXKxkUm5sagm3rZbAxkMUZcAyKsdDwCaF2ayQcNk
	 S6LryJfNQXm7LU/0MTGC7ZCdYDC9Y/cjQ5W5Oh7iI6N98IxC8LFaPhRndPmZYWmd9lQdx
	 jPLXVufIv7c/H8NnrJORBNd7w7YBuZKXtG6hRYtvlSxDpZzOSntnWqIUYlIqky6w07sCe
	 wMC4rRSAeBdeduIE8wqRN8I6/ATMQA2/o+U/vSahxXnQYN61D3C+LUCLl27juthgvgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B865E606A6A4;
	Fri,  1 Jan 2027 15:42:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B865E606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowAB32EFjyTdrgZOWAQ--.28048S9;
	Fri, 01 Jan 2027 23:42:41 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: peterz@infradead.org,mingo@redhat.com,acme@kernel.org,namhyung@kernel.org
Cc: mark.rutland@arm.com,alexander.shishkin@linux.intel.com,linux-perf-users@vger.kernel.org,linux-kernel@vger.kernel.org
Subject: [PATCH] perf/core: use SMP acquire/release ordering for cgroup time
 and is_active
Date: Fri, 01 Jan 2027 23:42:27 +0800
Message-ID: <179881814719.715276.3868636369212545825@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:zQCowAB32EFjyTdrgZOWAQ--.28048S9
X-Coremail-Antispam: 1UD129KBjvJXoWxGr1xXr4rCry3Cw18tr43Wrg_yoWrJr1xpF
	4kCrW3t3yUJw1a9ayDtFy8ua48Wa10gFZ8Jw1kKw4SyF45Wwn3t3W7CF1akFs8trn5JF95
	Ja1jqrnrtFy7tFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmIb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUCVW8JwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4j6F4UM28EF7xvwVC2z280
	aVCY1x0267AKxVW8JVW8Jr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcV
	AaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JrI_JrylYx0E
	x4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x0262
	kKe7AKxVWUAVWUtwCY02Avz4vE14v_XrWl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Y
	z7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zV
	AF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_JFI_Gr1l
	IxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCw
	CI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnI
	WIevJa73UjIFyTuYvjxUyOB_DUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

kernel/events/core.c defines __store_release() and __load_acquire()
using only compiler barrier() under the assumption that callers stay on
one CPU. perf_event_update_userpage() reaches perf_event_time_now() and
perf_cgroup_event_time_now() remotely without holding ctx->lock from
both perf_mmap() (via perf_mmap_rb(), holding event->mmap_mutex) and
PERF_EVENT_IOC_RESET (via _perf_event_reset(), holding ctx->mutex).

On SMP ARM64, RISC-V, and PowerPC with CONFIG_CGROUP_PERF=y, a remote
reader can pair info->active == 1 with a stale info->time.offset (or
active == 0 with a stale info->time.time), making time_enabled and
time_running in struct perf_event_mmap_page jump by the inactive cgroup
gap or go backward. The same UP-only __load_acquire() reads
ctx->is_active in perf_event_time_now(), paired with barrier() in
ctx_sched_out() and ctx_sched_in().

Map __store_release() and __load_acquire() to smp_store_release() and
smp_load_acquire(), and upgrade the paired barrier() calls before
ctx->is_active updates to smp_wmb() with WRITE_ONCE().

Fixes: 09f5e7dc7ad7 ("perf: Fix perf_event_read_local() time")
Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
---
Verified against torvalds/linux 4282ca8931bb and checked under an
AArch64 message-passing model (before: active==1 with stale offset;
after: prevented). Not run on SMP ARM64 hardware.
diff --git a/kernel/events/core.c b/kernel/events/core.c
index 76b7f5c..4f99185 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -795,21 +795,12 @@ perf_event_set_state(struct perf_event *event, enum perf_event_state state)
 }
 
 /*
- * UP store-release, load-acquire
+ * Cross-CPU store-release, load-acquire for remote perf_event_update_userpage().
  */
-
-#define __store_release(ptr, val)					\
-do {									\
-	barrier();							\
-	WRITE_ONCE(*(ptr), (val));					\
-} while (0)
-
-#define __load_acquire(ptr)						\
-({									\
-	__unqual_scalar_typeof(*(ptr)) ___p = READ_ONCE(*(ptr));	\
-	barrier();							\
-	___p;								\
-})
+/* Pairs with __load_acquire() on the same field. */
+#define __store_release(ptr, val)	smp_store_release((ptr), (val))
+/* Pairs with __store_release() on the same field. */
+#define __load_acquire(ptr)		smp_load_acquire((ptr))
 
 static inline bool perf_skip_pmu_ctx(struct perf_event_context *ctx,
 				     struct perf_event_pmu_context *pmu_ctx,
@@ -3682,12 +3673,9 @@ ctx_sched_out(struct perf_event_context *ctx, struct pmu *pmu, enum event_type_t
 	 */
 	__ctx_time_update(cpuctx, ctx, ctx == &cpuctx->ctx, event_type);
 
-	/*
-	 * CPU-release for the below ->is_active store,
-	 * see __load_acquire() in perf_event_time_now()
-	 */
-	barrier();
-	ctx->is_active &= ~active_type;
+	/* Release for ->is_active store; pairs with perf_event_time_now(). */
+	smp_wmb();
+	WRITE_ONCE(ctx->is_active, ctx->is_active & ~active_type);
 
 	if (!(ctx->is_active & EVENT_ALL)) {
 		/*
@@ -4287,14 +4275,11 @@ ctx_sched_in(struct perf_event_context *ctx, struct pmu *pmu, enum event_type_t
 		/* start ctx time */
 		__update_context_time(ctx, false);
 		perf_cgroup_set_timestamp(cpuctx, false);
-		/*
-		 * CPU-release for the below ->is_active store,
-		 * see __load_acquire() in perf_event_time_now()
-		 */
-		barrier();
+		/* Release for ->is_active store; pairs with perf_event_time_now(). */
+		smp_wmb();
 	}
 
-	ctx->is_active |= active_type | EVENT_TIME;
+	WRITE_ONCE(ctx->is_active, ctx->is_active | active_type | EVENT_TIME);
 	if (ctx->task) {
 		if (!(is_active & EVENT_ALL))
 			cpuctx->task_ctx = ctx;

