Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826154;
	b=zA7e1HdPIm78JiUQmO8JEH4ZV/1q95TAuHmGysf5+JL/PYVf1QP6U54wU/bHNWBpcMMf
	 Nz2ZvBpVGp01VwnPGW7xQcVB9WvXJ+MjDT92f8K2ur6Ffwu1Vh6TXNKijWl2lzKP9A/Eq
	 cy20fX5YIrPaPdRbL1FU35fe/ZrYidh0rdCtNlgvItKWvGFoc9IB8hGUP+Et7vbuOphgf
	 itXx+yeonclt45PNWLMk7djuln6mKNJVkwvUZCwiHU+h1r0Dv7Ex4qDZflRYYZB423Su+
	 +Ued+wX7KGLi7FO6CXjFmpd6XY6LPtFs0P4lCbk3Ta4fokKGYaw52PMk6ep1ZWwxNWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=y77LfcdfgBJNfQrNgmRdt1LDvV0hHikr3HV6xnTREHI=;
	b=TVPNvQWYm3x4e9q8fvzPL5u+HYV9mHnG7sLx6CXmJU0Z0wjIpUTgy8tVmMgSj1wtXVCQ
	 nzH0z4DjxoIX9G/CvKw/HqZNbl6yC7YACxwd+y/gqYb0xShfBraX8br8oI/BR/XerINRR
	 7BG9YWWJyXyAyx8Krxj7fCm+7fxDBEhZ7zk6vv8CwcuVEdMvhzdeu9TwatH9VvHg28VQh
	 0ok8x2yxo0pf1ixQXl6AxKvnQs6SUx1P6tCJDBfrRGkUC9xDtJCW3rMpAbatry5WiuSMR
	 t4wt3F1x/VuOITmFS7zPR1lr5nQaYt1kNGbOybdLEc6Rus4E6mB4FnXiwLYjTYk7SVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jmMGCDyy;
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32EC4606A6A8
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 14:22:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32EC4606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jmMGCDyy
Received: by mail-pj2-f4.google.com with SMTP id 98e67ed59e1d1-3b426133d98so221461a91.1
        for <linux-perf-users@vger.kernel.org>; Wed, 09 Dec 2026 06:22:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796826153; x=1797430953; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=y77LfcdfgBJNfQrNgmRdt1LDvV0hHikr3HV6xnTREHI=;
        b=jmMGCDyyMfz+uXachCt/aKsP3u6RLQ0wBdo5tGL9NsPKCb1EQS48LgOgnDXMytY5lD
         jNIMYfgaB9zJurpg1BJZ9grDzdnXzTi+B4JzlheurgNiwhSwjwqK/hAOVy+3FirlNTRT
         v5RqaaTAnkoDq32MUIyRDEkCDLGW2Hq4WWzj7ckP0uuGCoKc13aKADwVKkI0qeYzSFjd
         9ujA56i6up2XXakRk/7Ol696J5Iot4Sur2cOZzvgZYAIgZTk/fS51Fz1ZPEsi0FbDhya
         j8fjjLTVRqRXMxqJNfNQvFohZARBNT1eEtN7c+3cqv4RwJczLJFPDEMXOKbthrKhd3Uz
         HerQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826153; x=1797430953;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y77LfcdfgBJNfQrNgmRdt1LDvV0hHikr3HV6xnTREHI=;
        b=k2DkL+dce0UxQyasdGe0b5RA+T22ZOz6PdVAEgo24ZlVBZkt/aQSHzL/DTzG+l2jIS
         wZ8m7pCyOHQb2rqLr9+Nj0gzTY2XujSGrkW/c9ZXBX+ZI3kGwD3LAYqmTaWGQ4+v79eL
         C327snQYbEdum7DLr2oVDk90r7jqz+pAj3w+8aGZgrVumj1ZJcNMc3SLV3NHzJsLfckr
         uw9uevMzwJpZsYD7UjhUwPlrUsUQQOf4RB12sWqMLcFMNBQoBbZpvdrZenXhV+t9vUMA
         twtK9oV+wg8t92uKjoY713WF50Qsjr0nhzmal1Thc0kq8E52EQXh8d9PZfAgsZrzvZ8y
         sfGg==
X-Forwarded-Encrypted: i=1; AL+hErGSkL8kWd1Yg1Ktnhr6Qyyoq15N+VYAKDhNm36v+DsTnP783ijzAy7besXduB2+VzgaCuIPLVKp6qFpgZuQs2ff@vger.kernel.org
X-Gm-Message-State: AB4q+uFZs8detvdCheQm1qxQ7PxfJIk2XX/CAPLxkEqcSSH8A0EV0cFo
	0iZFbIytwhLOi9HjFPIkyxR/6qd8S0elXJQWevCIdGX1AqpA0zQUxh7H
X-Gm-Gg: AZFdTZfiibCLAcUgaHw93rVqaII1u9kssD9LkBMDbcZAGqQkQe+dJYoHPl+fJYFQNzs
	ofCuS5qv88Sfejy3FHAnjMaOLwjUchAyttV+907+z5DVQmR8CbEfqurr/afrvlaMTAQOFRC01Ez
	2WhYPgf9/AmF4eezstsQ4Sg9sNeM8M8YCokIC2/u+Uw4R5YkEWYysQgYhDwHjSPHk4kc2x9kJT9
	M3CzL49tinHVJyGkqLEF7ZCmPajsYdaYW0eRqXpsfbNQN0dSwfJG+ZeBgmGZo4aLDC0Oo6ZeMcx
	l5fuavfy7UDWNnkELxgDlluXoh6pv/dZ480KImmbAZhIniakqTYTirp8ywNc1YOLZ/TxYCRuuY4
	c22i5QvOkhUbgFbulKHWPe6GuizQD5Qa9mLCK9FNC1Y73SxWchQjL0bK2rT1geR5V6MWdDmkGHi
	ML12H3FDYtxME9ITSiNJEitwKiR2oOVjBcgX74VOyyXW0LHWNwm23tEBg8J4ZP0D1YubkzSklrN
	uYCIeHTvwzHZYKS8DyQ3E7AlA5X39ZUa1ZRrxxNKNLeyKLmQC0wqFY1gKjIcGO7NT/UbdwgwKkH
	E6GokhJpw8oUtCxXsORPJG3soJVHhDiT5mWoYMMT
X-Received: by 2002:a17:90b:5410:b0:3b3:b636:763c with SMTP id 98e67ed59e1d1-3b86f6b8849mr3245769a91.22.1796826153381;
        Wed, 09 Dec 2026 06:22:33 -0800 (PST)
Received: from kernel-lab.tail5e91bb.ts.net ([38.80.189.151])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3fdf46sm17606325ad.69.2026.12.09.06.22.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:22:32 -0800 (PST)
From: Yingjie Wang <flashhhhha@gmail.com>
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
	Song Liu <song@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Xianying Wang <wangxianying546@gmail.com>,
	linux-perf-users@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] perf/core: Lower the perf_event_max_stack limit
Date: Wed,  9 Dec 2026 22:22:21 +0800
Message-ID: <20261209142221.174832-1-flashhhhha@gmail.com>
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

kernel.perf_event_max_stack accepts values up to 640 * 1024, but values
that large cannot work.

The per-CPU callchain buffers are sized from the sysctl and allocated
with kmalloc_node(): PERF_NR_CONTEXTS entries of
(1 + max_stack + max_contexts_per_stack) u64 each.  With 4K pages and
the default MAX_PAGE_ORDER and perf_event_max_contexts_per_stack, any
value above 131063 makes this larger than KMALLOC_MAX_SIZE.  The first
callchain event or BPF stack map then triggers a warning and fails with
-ENOMEM:

  WARNING: mm/slub.c:5459 at ___kmalloc_large_node+0x134/0x180
  Call Trace:
   __kmalloc_large_node_noprof+0x20/0x120
   __kmalloc_node_noprof+0x586/0x750
   get_callchain_buffers+0x244/0x4e0
   perf_event_alloc+0x2db0/0x5830
   __do_sys_perf_event_open+0x6e9/0x2de0
   do_syscall_64+0x116/0x630

Values above U16_MAX are broken even when the allocation succeeds.
perf_event_attr::sample_max_stack is a __u16, and the sysctl value it
takes as a default is truncated: 65541, for example, makes callchains
stop after 5 frames.  Below that, perf_event_header::size is a u16 as
well, so a sample cannot carry much more than 8k callchain entries.
With a deeper user stack the size wraps, only a few bytes are reserved
in the ring buffer, and the rest of the callchain is written past them.

Limit the sysctl to the largest number of frames that fits in a sample
holding only the callchain and PERF_MAX_CONTEXTS_PER_STACK context
entries, which is 8181.  That is still well above the 1024+ frame stacks
that motivated the sysctl, and keeps the per-CPU buffers below 300 KiB
even with perf_event_max_contexts_per_stack at its maximum of 1000.
Larger values are now rejected with -EINVAL.  BPF stack maps and
bpf_get_stack() are bounded by the same sysctl and get the same limit.

Fixes: c5dfd78eb798 ("perf core: Allow setting up max frame stack depth via sysctl")
Reported-by: Xianying Wang <wangxianying546@gmail.com>
Closes: https://lore.kernel.org/all/CAOU40uAHO9-59HB2VmCBfC5OiNg3BZBd-32jphtRd-nkvhD6Dg@mail.gmail.com/
Suggested-by: Peter Zijlstra <peterz@infradead.org>
Signed-off-by: Yingjie Wang <flashhhhha@gmail.com>
---
Peter suggested a limit near 8k in the report thread [1].  The exact
value comes from the sample size, so that a callchain-only sample at the
limit still fits; a round 8192 would not.

Tested on tip perf/core 9ab83cacdf4c in QEMU (x86_64, KASAN, lockdep).
Before the patch, 131064 triggers the warning above, 65541 truncates
callchains to 5 frames, and 8191 with a 9000-frame user stack produces
samples whose header.size is 16.  With the patch these writes fail with
-EINVAL, and 8181 with the same stack gives correctly sized samples.
The default value, 8181 with perf_event_max_contexts_per_stack at 1000,
and a BPF stack trace map with 8181-frame values work in both kernels.

Ian's BUILD_ID_OFFSET series [2] sizes more per-CPU buffers from the
same sysctl, so the lower limit applies to those as well.

[1] https://lore.kernel.org/all/20251126111921.GU4067720@noisy.programming.kicks-ass.net/
[2] https://lore.kernel.org/all/20261125005108.1020003-6-irogers@google.com/

 kernel/events/callchain.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/kernel/events/callchain.c b/kernel/events/callchain.c
index 9d24b6e0c91f..b952494e9680 100644
--- a/kernel/events/callchain.c
+++ b/kernel/events/callchain.c
@@ -22,7 +22,14 @@ struct callchain_cpus_entries {
 
 int sysctl_perf_event_max_stack __read_mostly = PERF_MAX_STACK_DEPTH;
 int sysctl_perf_event_max_contexts_per_stack __read_mostly = PERF_MAX_CONTEXTS_PER_STACK;
-static const int six_hundred_forty_kb = 640 * 1024;
+/*
+ * The size of a sample is limited by the u16 perf_event_header::size.  Allow
+ * at most as many frames as fit in a sample that holds only the callchain
+ * and PERF_MAX_CONTEXTS_PER_STACK context entries.
+ */
+static const int max_stack_limit =
+	(U16_MAX - sizeof(struct perf_event_header) - sizeof(u64)) /
+	sizeof(u64) - PERF_MAX_CONTEXTS_PER_STACK;
 
 static inline size_t perf_callchain_entry__sizeof(void)
 {
@@ -308,7 +315,7 @@ static const struct ctl_table callchain_sysctl_table[] = {
 		.mode		= 0644,
 		.proc_handler	= perf_event_max_stack_handler,
 		.extra1		= SYSCTL_ZERO,
-		.extra2		= (void *)&six_hundred_forty_kb,
+		.extra2		= (void *)&max_stack_limit,
 	},
 	{
 		.procname	= "perf_event_max_contexts_per_stack",

base-commit: 9ab83cacdf4ce4e00c2240dd2e748166f6132b89
-- 
2.43.0

