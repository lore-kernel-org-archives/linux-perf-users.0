Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796477557;
	b=U6Al/w5FfbVf9DiaHMeZyhlAYXkyWJuWemGfWpvDHfsmPZQ9/3xxrpizjr+r6gPy0Y0Z
	 wJRXBywuiSgeQF2LjHtQaZL/ob+NRaJGM+WCtOg4E9dBU1TQKC0yDpGvCvXWHySlj0D8/
	 HejkZBGwWTOtRyGLGBPwUmDoT4jN+GZte9XP9fdaFGNt7BFJygbJXcjiSU2EUWt9wZhe3
	 Zz/gm9H//7G8Ozfw7/VgR0wOYrnYf0bMV5eWfw3cFzt0PJLxwd4eax6n5k8pkQzN6CT3B
	 DOsqOLj/hnm5O1RdwajfQbWDlMD4xUgjlRGHTt1nFGosUP6RiGNO6in93+MnE4qJ5vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796477557;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-MBO-RS-META:X-MBO-RS-ID;
	bh=S36ds8G8Ufqd0Jn3kb4hf/DJ333RGqJSI5yChsMpzms=;
	b=cDg4pk1PaYb02JWD/u1OAm0wDzmsjcxd+CEc4I6JD/APLMsUuexm2giJLfkVhbRUoUtL
	 2n5s+qGVdpgaDKiu0fRuz5iArwqtunEQS0Y2LvfTx3huy1KdDNFLQwqC9gCGVRdm2pUkC
	 ElvEG+gYBNaaci/bHTD3taZhodpVFyr3NQcGPTvOsScOm0/YKMW+9tqjIYpoy0sf0ZubT
	 DHIw7ypfmkDbv/rK+Luj5p1gVuL+1CEFOW/c0RSRrfuBBy7sJIGWMa4lG/U4wOcSTjAsk
	 H+6aMtPoD9sdIy7NI0TnzrFlxRk+2E5T/e7LWUvWn54A6XxI6wCD9iW58b+/HhHzfUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b="T+/y1pzq";
	arc=none smtp.remote-ip=80.241.56.161
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C84B606A333;
	Sat,  5 Dec 2026 13:32:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C84B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=T+/y1pzq
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jhTnF3dBRzKnR6;
	Sat, 05 Dec 2026 14:32:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796477553;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=S36ds8G8Ufqd0Jn3kb4hf/DJ333RGqJSI5yChsMpzms=;
	b=T+/y1pzqJpU7wgKE5snICOSg6MQyJPdBlughXe7K/R88hn6+I7dKfQGsbboJMGAQ5GVksH
	VX8qGqSfATfQWMtWBT+BYFIxggr3W+Tbs3qaWL8NQjxAl+LP3edfsPKcm7y0D0aE76e+aB
	teQ1NGkaqFsbJtsOYryOGuQCbHyZHAVDbZjlQlSDsGFh3+wTdwokZdYzaiote/sJMFEK/6
	g2gw9NEZD0uuYw5BxWfBtltyceI7wXB2aNknaKEozN01eDTfYFxQ+09iuJf07kr9iR2Fyl
	z9hxcz2oILlT12thw4eCJtRg41ML5YT1Kak+kzCk9ktW3Uika24Uqf5ljBKsxA==
From: Oancea Catalin <john3@mailbox.org>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
Cc: Kan Liang <kan.liang@linux.intel.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	shicenci@gmail.com,
	Ravi Bangoria <ravi.bangoria@amd.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>
Subject: [PATCH v5 3/8] perf/x86/amd/core: Handle overflows of counters stopped by a throttle
Date: Sat,  5 Dec 2026 15:32:16 +0200
Message-ID: <20261205133221.3294-4-john3@mailbox.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205133221.3294-1-john3@mailbox.org>
References: <20261205133221.3294-1-john3@mailbox.org>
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
X-MBO-RS-META: 5mahx9ow416xetiigkpxo7by7nknpgk7
X-MBO-RS-ID: 2d3212dab549991cc9c

Since commit 9734e25fbf5a ("perf: Fix the throttle logic for a group")
a throttle stops the whole event group. perf_event_overflow() can
therefore stop counters which the NMI handler has not reached yet.

amd_pmu_v2_handle_irq() tests cpuc->active_mask while it walks the
counters. It skips a sibling which was stopped that way, also when the
sibling has overflowed in the same NMI. The overflow is not handled,
the status bit stays set and the handler warns:

  New overflows for inactive PMCs: 2
  WARNING: arch/x86/events/amd/core.c:1031 at amd_pmu_v2_handle_irq+0x86e/0x9a0

An unprivileged task can trigger this with perf_event_paranoid at its
default of 2: a group of two sampling events with short periods on the
task itself, which spins in user space.

Take a copy of active_mask before the loop and walk the counters which
were active on entry. The overflow of a counter which was stopped in
the meantime is then handled like any other.

The problem was found with syzkaller. An AI coding assistant (Claude
Code) was used in the analysis and in writing the reproducer and the
patch.

Fixes: 9734e25fbf5a ("perf: Fix the throttle logic for a group")
Signed-off-by: Oancea Catalin <john3@mailbox.org>
Reviewed-by: Ravi Bangoria <ravi.bangoria@amd.com>
Cc: stable@vger.kernel.org
---
The reproducer, reduced from a syzkaller program:

---- repro.c ----
// Reproducer for "WARNING in amd_pmu_v2_handle_irq" (New overflows for inactive PMCs).
// Reduced from a program found by syzkaller.
//
// Each worker opens a group of two hardware sampling events on its own task,
// both with a short fixed period, enables them and burns CPU in user space
// for a moment, then exits. NPROC workers do this in a loop.
//
// Build: gcc -O2 -static -o repro repro.c        Run: ./repro   (stop with ^C)
#define _GNU_SOURCE
#include <linux/perf_event.h>
#include <string.h>
#include <sys/prctl.h>
#include <sys/syscall.h>
#include <sys/wait.h>
#include <unistd.h>

#define NPROC 6

static int ev(unsigned long long config, unsigned long long period, int group)
{
	struct perf_event_attr a;

	memset(&a, 0, sizeof(a));
	a.type = PERF_TYPE_RAW;		/* CPU hardware counter */
	a.size = sizeof(a);
	a.config = config;
	a.sample_period = period;	/* short fixed period: many interrupts per tick */
	a.sample_type = PERF_SAMPLE_IP;
	a.disabled = 1;
	a.exclude_kernel = 1;		/* what an unprivileged user may ask for */
	return syscall(SYS_perf_event_open, &a, 0 /* this task */, -1 /* any CPU */, group, 0);
}

static void once(void)
{
	volatile unsigned long n;
	int leader = ev(0x76, 20000, -1);	/* 0x76: CPU cycles */

	ev(0x76, 20011, leader);
	prctl(PR_TASK_PERF_EVENTS_ENABLE, 0, 0, 0, 0);
	for (n = 0; n < 30000000; n++)
		;
}

int main(void)
{
	int i;

	for (i = 0; i < NPROC; i++) {
		if (fork())
			continue;
		for (;;) {
			pid_t p = fork();

			if (p == 0) {
				once();
				_exit(0);
			}
			waitpid(p, NULL, 0);
		}
	}
	pause();
	return 0;
}
---- end of repro.c ----

 arch/x86/events/amd/core.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/arch/x86/events/amd/core.c b/arch/x86/events/amd/core.c
index 49b6b8fce566..c1e2d169210a 100644
--- a/arch/x86/events/amd/core.c
+++ b/arch/x86/events/amd/core.c
@@ -958,6 +958,7 @@ static int amd_pmu_v2_handle_irq(struct pt_regs *regs)
 	struct cpu_hw_events *cpuc = this_cpu_ptr(&cpu_hw_events);
 	static atomic64_t status_warned = ATOMIC64_INIT(0);
 	u64 reserved, status, mask, new_bits, prev_bits;
+	DECLARE_BITMAP(active, X86_PMC_IDX_MAX);
 	struct perf_sample_data data;
 	struct hw_perf_event *hwc;
 	struct perf_event *event;
@@ -994,8 +995,15 @@ static int amd_pmu_v2_handle_irq(struct pt_regs *regs)
 	/* Clear any reserved bits set by buggy microcode */
 	status &= amd_pmu_global_cntr_mask;
 
+	/*
+	 * perf_event_overflow() can throttle and thereby stop the whole group.
+	 * Walk the counters which are active now, so that a pending overflow
+	 * of a sibling stopped that way is still handled.
+	 */
+	bitmap_copy(active, cpuc->active_mask, X86_PMC_IDX_MAX);
+
 	for_each_set_bit(idx, x86_pmu.cntr_mask, X86_PMC_IDX_MAX) {
-		if (!test_bit(idx, cpuc->active_mask))
+		if (!test_bit(idx, active))
 			continue;
 
 		event = cpuc->events[idx];
-- 
2.56.1

