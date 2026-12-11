Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013382;
	b=CUdc9phRMaubdEtG0VTnCLity0GdHKiagiGVLVVdqBQdpCSjGAXcQF8HiYZVtWvZZqvi
	 K3TFxMXf7nEMAkKgK7a15KDbhN2nkgxl5TNBdnq/NFalMyhnXyT92xco1PNpO0Uuyp0sy
	 aoqZvkHj0J2klMTdxxNo5rgYDzRK6GhEztGADAX3DC2cJmJeEK4MdV7a05L52ixO8EEWE
	 Nky+e2IQk462+iTzc7OCgtjlEP1ib8KZojLIUtNxT4gfN6TfgyU6StAfehonCY+9PZXMX
	 BwXuZ/9OT3dvhbloQ4YxhXB2vTIm2NTDzWFulYO8JFGDgiNLmt6a4t83KWPwXD8C/xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013382;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=5NAe/hip9GiOWENbpVDSr1MwEbjF2UH5CAJPs4fOZpI=;
	b=ArbPW2JgsP9v6QArJTxqqwiRsS49GRqCMbDU/IP18OxlWPfBLwikaIP15vY3NeO7KdeB
	 2gPPc+FOAIAxQvkL+ciIyv4w7HOggiacc8+UN0Sa4N7H3uhLEbRtcctUNcqSVQhyPsk1f
	 i0411Q2QJe0pKjqvDOtdeJ1vhdjcDGqgO0vdi532sevNZx0GFU/alkcsD4mtvJFTRbrrf
	 C7r3X/E00ybINuXaNssb9uIb9SDso5rcwvLinsVD7JeJ9s8qiRZdNJs2XtzP4sysJCW3b
	 HQwatrgbqFIaUTUxQ3YiegnXETRGQTXJoKF5cvWRmm7NewEvqzt7atEKIkrsX92o2HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EN6jgfS4;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A92A8606D547
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 18:23:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A92A8606D547
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EN6jgfS4
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4f8281066c4so1977342b6e.2
        for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 10:23:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013381; x=1797618181; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5NAe/hip9GiOWENbpVDSr1MwEbjF2UH5CAJPs4fOZpI=;
        b=EN6jgfS4VcdvmkiOeQfUWJFVeVwx6NJ+47ixBuoBrOm01ZZjESjbf7aAW5KSCDCqBm
         g5c/1zGUo0haXN6/5quJNxI1JCtGepnp6bU3XVSHTfp+vfpo1YXKPW0v7dls+2iTj7KI
         RtkNqM87vQImLLlUUk/ZRZftt4N8/WIJ4lMXEGN98StrJKt3uRFFyzHsc0a7uU9AMnLc
         fNqlZkBf1nRvSHwdAUc9is28au8mVu5qZXBwIEUoXJEdTCJ1Mcg4/RUlB17j38fRLGU8
         GsCeFPvOeCOEtzL0C2hVQdL6NqWyGuDuvn0WUH+zyU7SbN3AOKnfmxZ8scKblFp6onmU
         rAdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013381; x=1797618181;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5NAe/hip9GiOWENbpVDSr1MwEbjF2UH5CAJPs4fOZpI=;
        b=w4MO66zuruFb+Ucuri5MfwtIG3/BJAvuePuK08AiVVj2ql1ecpp7L41QnZejT2qqZy
         i+TKoRl59EhXjGHIev12/xiVhsWmNxjx72MpuFLaZ2PFjxA1Sq9Iqp3TEtt/QVCaDJD3
         EuA75uPt+9pdyHXSrI82vyMmox9pdAHVB1hLTz3FnTrVg+fzb3fz+bEUcYkdJhHNt4Re
         1jmnsG9YwR5xOYqnhU6euAeW3i1hyscruN5umlFTfFzd7U9SN1/th0AsczbELYRHq7EM
         9lCtxyeoPEUD6fNPiC2kjqb4laS+PYdgXOLXyOOCrFEBrBx9a7mALLO06VJphgY2ro8y
         DbPQ==
X-Forwarded-Encrypted: i=1; AL+hErEyl0neBWNqBOUTvze5IQH5HH0eXxCh7Pp4n2EsOxMbviyugEROTGnhwYrKZBjWrL+wFkQEQ8aqhRKRF5Jhnj3u@vger.kernel.org
X-Gm-Message-State: APuU4Z/Lx0he3bxDXi4cfMQFN4JcyZcRTH4Bf5LdfHqLs3n9OuNnJZww
	CJgwfSbYHSwx3mmdW28WCPPyyaNAgVEcNN87bHawa2lJzlgKBFHhieqnG0Rv9rRHsqg0nvFiXr3
	Mne6wAZLfpEQPlb2mnxQl8+WwYQ==
X-Received: from iobhl14.prod.google.com ([2002:a05:6602:f0e:b0:9d3:b408:7991])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:2381:b0:4d6:90f3:74a2 with SMTP id 5614622812f47-57fc62fedcamr4154549b6e.45.1797013380309;
 Fri, 11 Dec 2026 10:23:00 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:25 +0000
In-Reply-To: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211182238.2460233-19-coltonlewis@google.com>
Subject: [PATCH v11 18/31] perf/core: Prioritize kernel-owned pinned events
 when scheduling groups
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, Jonathan Corbet <corbet@lwn.net>, 
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, James Clark <james.clark@linaro.org>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Colton Lewis <coltonlewis@google.com>
Content-Type: text/plain; charset="UTF-8"

When scheduling event groups in visit_groups_merge(), pinned and
flexible groups are ordered by group_index (creation order). Normally,
kernel-owned pinned events such as the hardlockup NMI watchdog are
created at boot with group_index 0 and are scheduled ahead of userspace
events.

However, if the NMI watchdog is disabled and re-enabled at runtime
after a userspace pinned per-CPU event is already active, the
watchdog's group_index is larger than the userspace event's
group_index. When hardware counters are constrained (for example, when
PMU partitioning reserves counters for a guest and leaves only one
general-purpose counter for the host), the userspace pinned event
claims the remaining counter first and merge_sched_in() transitions the
kernel watchdog event into PERF_EVENT_STATE_ERROR.

Order per-CPU pinned kernel-owned events (is_pinned_kernel_event())
ahead of userspace pinned events in perf_event_groups_cmp() and
perf_less_group_idx() while leaving per-task kernel events (such as KVM
vPMU counters) and flexible groups ordered by group_index for normal
round-robin rotation.

Suggested-by: James Clark <james.clark@linaro.org>
Tested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 kernel/events/core.c | 34 +++++++++++++++++++++++++++-------
 1 file changed, 27 insertions(+), 7 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index c8d78cc64e697..ea4a8878221b0 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -237,11 +237,18 @@ class_perf_ctx_lock_constructor(struct perf_cpu_context *cpuctx,
 
 #define TASK_TOMBSTONE ((void *)-1L)
 
-static bool is_kernel_event(struct perf_event *event)
+static bool is_kernel_event(const struct perf_event *event)
 {
 	return READ_ONCE(event->owner) == TASK_TOMBSTONE;
 }
 
+static bool is_pinned_kernel_event(const struct perf_event *event)
+{
+	return event->attr.pinned &&
+	       !(event->attach_state & PERF_ATTACH_TASK) &&
+	       is_kernel_event(event);
+}
+
 static DEFINE_PER_CPU(struct perf_cpu_context, perf_cpu_context);
 
 struct perf_event_context *perf_cpu_task_ctx(void)
@@ -1787,7 +1794,8 @@ static inline struct cgroup *event_cgroup(const struct perf_event *event)
  */
 static __always_inline int
 perf_event_groups_cmp(const int left_cpu, const struct pmu *left_pmu,
-		      const struct cgroup *left_cgroup, const u64 left_group_index,
+		      const struct cgroup *left_cgroup, const int left_kernel,
+		      const u64 left_group_index,
 		      const struct perf_event *right)
 {
 	if (left_cpu < right->cpu)
@@ -1830,6 +1838,13 @@ perf_event_groups_cmp(const int left_cpu, const struct pmu *left_pmu,
 	}
 #endif
 
+	if (left_kernel >= 0) {
+		bool right_kernel = is_pinned_kernel_event(right);
+
+		if ((bool)left_kernel != right_kernel)
+			return left_kernel ? -1 : 1;
+	}
+
 	if (left_group_index < right->group_index)
 		return -1;
 	if (left_group_index > right->group_index)
@@ -1845,7 +1860,8 @@ static inline bool __group_less(struct rb_node *a, const struct rb_node *b)
 {
 	struct perf_event *e = __node_2_pe(a);
 	return perf_event_groups_cmp(e->cpu, e->pmu_ctx->pmu, event_cgroup(e),
-				     e->group_index, __node_2_pe(b)) < 0;
+				     is_pinned_kernel_event(e), e->group_index,
+				     __node_2_pe(b)) < 0;
 }
 
 struct __group_key {
@@ -1859,8 +1875,9 @@ static inline int __group_cmp(const void *key, const struct rb_node *node)
 	const struct __group_key *a = key;
 	const struct perf_event *b = __node_2_pe(node);
 
-	/* partial/subtree match: @cpu, @pmu, @cgroup; ignore: @group_index */
-	return perf_event_groups_cmp(a->cpu, a->pmu, a->cgroup, b->group_index, b);
+	/* partial/subtree match: @cpu, @pmu, @cgroup; ignore: @kernel, @group_index */
+	return perf_event_groups_cmp(a->cpu, a->pmu, a->cgroup,
+				     -1, b->group_index, b);
 }
 
 static inline int
@@ -1869,9 +1886,9 @@ __group_cmp_ignore_cgroup(const void *key, const struct rb_node *node)
 	const struct __group_key *a = key;
 	const struct perf_event *b = __node_2_pe(node);
 
-	/* partial/subtree match: @cpu, @pmu, ignore: @cgroup, @group_index */
+	/* partial/subtree match: @cpu, @pmu, ignore: @cgroup, @kernel, @group_index */
 	return perf_event_groups_cmp(a->cpu, a->pmu, event_cgroup(b),
-				     b->group_index, b);
+				     -1, b->group_index, b);
 }
 
 /*
@@ -4042,6 +4059,9 @@ static bool perf_less_group_idx(const void *l, const void *r, void __always_unus
 	const struct perf_event *le = *(const struct perf_event **)l;
 	const struct perf_event *re = *(const struct perf_event **)r;
 
+	if (is_pinned_kernel_event(le) != is_pinned_kernel_event(re))
+		return is_pinned_kernel_event(le);
+
 	return le->group_index < re->group_index;
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

