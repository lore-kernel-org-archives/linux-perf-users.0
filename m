Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442918;
	b=Y6h3xJuqIznr1kjhdncCbbI2JPkcCpZyZR3IXl6c4ruAVa8/m/WSK2oUn3xYSkZij6A0
	 ZMxPsx6rAA2K4aKxRy/YltO7smc/CBxHgftt5oJUxA75P02ZOeu5CW3AaZyVTrbKSX1xA
	 ++5Wq/ZnOfDK6N4FxdNl0eHbUp4EQ2zNYY7DjnVwNNf873c+qQSIudYo95dIFA0oAoykd
	 Xi+V81vc0ISXHt6Pu/Z2Bc+EKeHrMLDHkbDgy5t8K0Xhr2oqDpDMJklPikao2Gfh86Ahu
	 NBN8m1tXUflA3UValkIS0BV4pzL+9NFPd1fem1ouwiWnHXKnlMogJf3elw+pIaH5F3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442918;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=UXmOp2RlYtS159AyK7TlbWSI0tXhTL0alb2wEsgexHE=;
	b=XL6hp43lrOjVr+MothMJraFVBNibz+0GBaHU7y711O95gOBPTDM2BtleFFPbUgTOFWdE
	 ywCsBtn1Gdc+GiE9X5sMteYYaQO8QAM9dYOsk7+bU97Z1zAdioy01xDkMC16ZDpJAdOmC
	 xnFoAzvOBEFs0zve1Q61O01QOX5BDYjg7yBE22pcZVFIkk+QICz1Z2ZzJUape8Yz9/nTd
	 xmRDny4FvyDdfkGA1vR4IVlOGDDzqVNqgtQGlADNvbS+Kzz4IjxclLbBCJ5td1Nqe6zUA
	 HBfUN0+XL1XEnD8M7QJZRwb9Bz0fdkWmsaUKH14rAJVFrcr2xa5w03axPP/du4qJ8jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DqF+0Wp9;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8300D606A32C;
	Wed, 16 Dec 2026 17:41:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8300D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DqF+0Wp9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797442917; x=1828978917;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=UXmOp2RlYtS159AyK7TlbWSI0tXhTL0alb2wEsgexHE=;
  b=DqF+0Wp9YiiVyGhgM0ueCECi/9NHT/en5f+6lXGTnNtyBeidJ1UhVNyl
   L3m4KAHXk1bmrOtTFndkyK3DuS8HiWc9WJTJCrFCYIuzGHYgzKa0nkbwX
   bwRtccQXiJyVsWU4P8h8+UBivu2bj9C7290sIXcQcOBoEGYW/6W/O9L0E
   98/Ehn5QsJ6VgzPfBXil5FcvB2dssVVKFNwTEJ/qz1tdQUlLDksZDkS/K
   1G08MLJ7cMHZNRoIwPu66A0XYEoTTguiHwmSMf9pjZ+UoHmJz8ItSMRJx
   bvXdtiTgTl6iNvKZ1CV5mwjJwfgT1jljA0l0nud2dQXDkXag4kXIFZX69
   w==;
X-CSE-ConnectionGUID: nqWhYV2nR6OsGGB88j2/AA==
X-CSE-MsgGUID: Nwz59bS/Ri6ZgfRrZbxgaQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6551364"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6551364"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 09:41:57 -0800
X-CSE-ConnectionGUID: Y31VhBwfSPyNWrXlHa7Oqg==
X-CSE-MsgGUID: FqGimSiQRXeWGSqmZlWQ/w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17517362"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO ahunter6-desk) ([10.245.244.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 09:41:50 -0800
From: Adrian Hunter <adrian.hunter@intel.com>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	James Clark <james.clark@linaro.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Julian Vetter <julian.vetter@vates.tech>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	"Steven Rostedt (Google)" <rostedt@goodmis.org>,
	"Vineeth Pillai (Google)" <vineeth@bitbyteword.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Andi Kleen <ak@linux.intel.com>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org,
	driver-core@lists.linux.dev
Subject: [PATCH V2 14/14] perf/core: Stop task events at reboot
Date: Wed, 16 Dec 2026 19:39:58 +0200
Message-ID: <20261216173958.102826-15-adrian.hunter@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216173958.102826-1-adrian.hunter@intel.com>
References: <20261216173958.102826-1-adrian.hunter@intel.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park, 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606 - 4, Domiciled in Helsinki
Content-Transfer-Encoding: 8bit

The perf reboot notifier was added so that kexec does not start the new
kernel with counters still running.  It removes the events of each CPU's
CPU context, but leaves task events alone.  Tasks keep running until the
CPUs are stopped, so their events stay active, and can still be
scheduled in, enabled, inherited or opened, through device_shutdown(),
syscore_shutdown() and, for kexec, up to machine_kexec().

PMU state can survive kexec.  For example, an Intel PT event of the task
calling kexec is still tracing when machine_kexec() jumps to purgatory
and the new kernel, and can keep writing into its old output buffers
after the new kernel has taken that memory over.  The other CPUs are
halted by machine_shutdown() without touching their PMUs, so the events of
whatever task each was running are likewise left programmed.

The system is going away, so task events do not need to be removed.  It
is enough that nothing is left on the hardware and nothing can get back
on.  So make perf_reboot() do the following:

 1. Set a flag that makes ctx_sched_in() return before it schedules in
    any groups, so that no more events go on the hardware.

 2. Send an IPI to each online CPU to reschedule its CPU context and
    current task context with ctx_resched().  With the flag set, that
    takes all their events off the hardware.

 3. Remove CPU events, as before.

Task events, including software and tracepoint events, now stop counting
and sampling at the notifier, as CPU events already do.  This applies to
restart, halt and power-off as well as kexec.

The rest of this message covers design choices and side effects.

Why task events are not removed:
Walking every task to remove its events would be expensive, and would
race with fork and with new events being opened.

Why the flag is checked in ctx_sched_in():
The check comes after the context state has been updated but before any
groups are scheduled in.  Contexts then stay consistent, they just have
nothing on the hardware.  All sched-in paths end in ctx_sched_in():
context switch, ctx_resched() (enable, install, enable-on-exec,
perf_pmu_resched()), cgroup switch and putting the guest context.  The
exception is perf_rotate_context(), but that only acts when
rotate_necessary is set, which scheduling out clears and only
ctx_sched_in() or the rotation itself sets again.

Why step 2 reschedules, and does not only schedule out:
The contexts are still scheduled back in, so their state is as after any
other sched-in.  Only scheduling them out would leave states that
nothing else creates while CPUs are running:

 - a current task whose context is inactive, for which event_function()
   warns and runs without ctx->lock

 - a CPU context with events but no EVENT_TIME, for which ctx_sched_in()
   warns when putting the guest context

A sched-in already in progress:
Sched-in runs with interrupts disabled, so one already in progress on a
CPU completes before the IPI there, and any later one sees the flag.

PMUs with a pmu->scope:
perf_event_clear_cpumask() migrates their events to another CPU during
the notifier, possibly one that has already been handled.  The flag stops
those events from being scheduled in again.

What still works for task events:
Unlike CPU events, task events are not removed, only left inactive, so
what does not need them scheduled in carries on.  Side-band records, such
as mmap, comm, fork, exit and context switch records, are still written
to their buffers.  And task tracepoint events opened on a specific CPU
still count tracepoints that name their task with __perf_task(), such as
sched_waking and sched_stat_sleep, when other tasks hit them on that
CPU.  Neither involves the hardware.

Fixes: c277443cfc29 ("perf: Stop all counters on reboot")
Signed-off-by: Adrian Hunter <adrian.hunter@intel.com>
Cc: stable@vger.kernel.org
---
 kernel/events/core.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 3f66e3184d80..7af1f8ef92d0 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -4268,6 +4268,9 @@ static void __pmu_ctx_sched_in(struct perf_event_pmu_context *pmu_ctx,
 		pmu_groups_sched_in(ctx, &ctx->flexible_groups, pmu_ctx->pmu, event_type);
 }
 
+/* Set by perf_reboot() to keep all events off the hardware */
+static bool perf_shutting_down __read_mostly;
+
 static void
 ctx_sched_in(struct perf_event_context *ctx, struct pmu *pmu, enum event_type_t event_type)
 {
@@ -4320,6 +4323,10 @@ ctx_sched_in(struct perf_event_context *ctx, struct pmu *pmu, enum event_type_t
 		is_active ^= ctx->is_active; /* changed bits */
 	}
 
+	/* No events go on the hardware once perf_reboot() has run */
+	if (unlikely(READ_ONCE(perf_shutting_down)))
+		return;
+
 	/*
 	 * First go through the list and put on any pinned groups
 	 * in order to give them the best chance of going on.
@@ -15582,11 +15589,32 @@ int perf_event_exit_cpu(unsigned int cpu)
 	return 0;
 }
 
+/*
+ * Reschedule this CPU's CPU context and current task context, for all PMUs.
+ * With perf_shutting_down set, this takes all their events off the hardware,
+ * but still leaves the contexts scheduled in, so their state stays as usual:
+ * the contexts are active and the task context is cpuctx->task_ctx.
+ */
+static void __perf_reboot_resched(void *info)
+{
+	perf_pmu_resched(NULL);
+}
+
 static int
 perf_reboot(struct notifier_block *notifier, unsigned long val, void *v)
 {
 	int cpu;
 
+	/*
+	 * Tasks keep running until the end, so removing CPU events is not
+	 * enough. Stop all events from being scheduled in, then reschedule
+	 * every CPU, which takes whatever is active off the hardware, including
+	 * task events. A sched-in already in progress on a CPU completes before
+	 * the IPI there, and any later one sees the flag.
+	 */
+	WRITE_ONCE(perf_shutting_down, true);
+	on_each_cpu(__perf_reboot_resched, NULL, 1);
+
 	for_each_online_cpu(cpu)
 		perf_event_exit_cpu(cpu);
 
-- 
2.53.0

