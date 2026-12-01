Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142886;
	b=r4MMBDJqKYCoFJGARgK5Y6I6y2aoe8vxviLZEjEkdzQDkce2z2hs9ecaq4Ss0PgIvhur
	 C+uGPR7dKLzaDJYgdTV9wZI1MTxtBoW//fIH9fRkbd7zY7idKe3EwRYWFpwwGxghUSO6h
	 kekvvIVEHpCe97ZXX9lzV7SZxUip9JXc4eSx3O/AbeucQhTxosGKczmIG0VAjNgTMuB7p
	 c49443M0+Pe+bpY3vpif8W2UgO9HoKgp99YJZAYINkSk3C1RWA9YwmNyqfPv8cyO1EWl4
	 61TO5zdib5Z0EJDU1Hxpt1dZhwAncrlNcDz39ItdOTGLEkPqkPJ2x7gxEBIATNTpNqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142886;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-MBO-RS-ID:X-MBO-RS-META;
	bh=PBOAQu6dwsSebpZjhRB+8tUhYFxSL3LY/5h8bSrpaec=;
	b=nDY7RivO6ONCE6Et+oGmNjtLYMoD+UjZ/YYF0ubpNVXD00LQ3cNYoCpxpibyS4z/AIwH
	 cPDmT7yWzY6gFtMNVYAynZiz1WzFIpWBo7yRYlT2I018XntnMAVG9brQAPr3/sSBBXuf8
	 A4zUw4H0oM71nwhCsp2btOFDJOrLnbq+MbsdYN3B/3uuG/XKXY81lNQO1CPR8qU1xCYt3
	 WaTP5x+7G67T2lyDHpcHoEbCQphGyJNonrf+/7+CCWH6tr5gLJWYlPFkZskgzCzk7krn7
	 KlmWJsxyjIhJxcuD3SzyCD4ruj9gWcnubQR7I1KZREBzofjUFGt3h8SR/ITBvLDqjzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b="OWNxC/eX";
	arc=none smtp.remote-ip=80.241.56.152
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98067606A320;
	Tue,  1 Dec 2026 16:34:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98067606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=OWNxC/eX
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jf6172hGZzKmTQ;
	Tue, 01 Dec 2026 17:34:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796142875;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=PBOAQu6dwsSebpZjhRB+8tUhYFxSL3LY/5h8bSrpaec=;
	b=OWNxC/eXfS66d1u6GMYHPrFW0PIEhEl+H+59niUSdLWqVhcSdTRBAojqdfD0Igm7LWyfSd
	9ekxAwKN6ere9isk+o0+YaVYAyAgS+XgfYTeuLCj0cE8/ceC/85ZrForVC9wK43K0AzYCY
	xMbnsH8nQfNouB1NrRCutmodoCMx8JY46URR80c2bPb+f8uiNVN9doT91gOXX5rnaGdI1M
	IvgjExtjt5hkqHSrUrrw5uglCNyC53tR1/jTATBHh3/Cf+mgzaMSmvEmJCym3adClEyVMP
	uMyQ9sOJsAxXnitV59W6bcyYQg+aeA539tXJKFcc4XL80mHS4GBgKhfSlENZVg==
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
	Ravi Bangoria <ravi.bangoria@amd.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>
Subject: [PATCH v2] perf/x86/amd/core: Handle overflows of counters stopped by a throttle
Date: Tue,  1 Dec 2026 18:34:32 +0200
Message-ID: <20261201163432.44692-1-john3@mailbox.org>
X-Mailer: git-send-email 2.56.1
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
X-MBO-RS-ID: 7082d7488c8345ae1fb
X-MBO-RS-META: p7g7wprdjudnpkmi4r51gfxpodqcqq7q

amd_pmu_v2_handle_irq() reads PerfCntrGlobalStatus once, handles the
overflows of the counters which are set in cpuc->active_mask and warns
about every status bit which is left over:

  New overflows for inactive PMCs: 2
  WARNING: arch/x86/events/amd/core.c:1031 at amd_pmu_v2_handle_irq+0x86e/0x9a0
  Call Trace:
   perf_event_nmi_handler
   nmi_handle
   default_do_nmi
   exc_nmi

Throttling stops the whole event group, so perf_event_overflow() can
stop counters which the loop has not reached yet. When both events of a
group overflow in the same NMI and the first one is throttled:

  amd_pmu_v2_handle_irq()
    status = 0x3
    counter 0: x86_perf_event_set_period()
               perf_event_overflow()
                 perf_event_throttle_group()
                   x86_pmu_stop(leader)    clears active_mask bit 0
                   x86_pmu_stop(sibling)   clears active_mask bit 1
    counter 1: not in active_mask, skipped
    status = 0x2                           warning

The overflow of the sibling is not handled. Its period is not set up
again and its status bit stays set, because only the handled bits are
acknowledged.

An unprivileged task can trigger this with perf_event_paranoid at its
default of 2: open a group of two sampling events with short periods
(raw event 0x76, exclude_kernel, sample_period 20000 and 20011) on the
task itself and spin in user space. With six such tasks the warning
shows up within seconds.

Take a copy of active_mask before the loop and walk the counters which
were active on entry. For a counter which was stopped in the meantime,
update the count, clear the status bit and set up the next period as
before, but do not deliver a sample, as the event is throttled.

x86_pmu_handle_irq() and the Intel handler skip such a counter in the
same way. They do not warn, and they are not changed here.

Observed on v7.4-rc5-25-g19cc08c1a6a6 in a KVM guest (virtual
PerfMonV2 PMU, KASAN and lockdep enabled), not on bare metal. An MSR
trace of the guest shows the sequence above: status 0x3, a write to
counter 0, both event selects disabled, no write to counter 1. With
this change the trace shows counter 1 being written in the same NMI
after the two disables, and the warning did not trigger in five runs
from fresh boots.

The problem was found with syzkaller. An AI coding assistant (Claude
Code) was used in the analysis and in writing the reproducer and the
patch.

Fixes: 9734e25fbf5a ("perf: Fix the throttle logic for a group")
Signed-off-by: Oancea Catalin <john3@mailbox.org>
Cc: stable@vger.kernel.org
---
v2:
 - Reworded the comment at the second active_mask test as suggested by
   Ravi Bangoria. No change to the code.
 - Changelog: say that x86_pmu_handle_irq() and the Intel handler have
   the same gap and are not changed here (Ravi asked about them), and
   name the commit and the runs of the new test.
 - Tested again on v7.4-rc5-25-g19cc08c1a6a6.

v1: https://lore.kernel.org/all/20261124211146.61378-1-john3@mailbox.org/

Notes for reviewers, not for the changelog:

Testing was done only in a KVM guest (-cpu host on a Ryzen 9 7945HX host
running 6.12.107, so KVM's virtual PMU), with KASAN, lockdep and HZ=1000.
I have not run this on bare metal or on a non-debug kernel, where the NMI
is much faster and throttling harder to reach.

On 19cc08c1a6a6 without the patch the reproducer below triggered the
warning in 3 of 3 runs from fresh boots (2 as root, 1 as uid 65534), 27
seconds each. With the patch: 0 of 5 (3 as root, 2 as uid 65534), no
other warning. The last 5 seconds of every run were traced (MSR events).
In the patched runs a counter which was stopped while a lower one was
handled and which had an overflow pending was reloaded in the same NMI
each time, 25603 times in total, and never left for later.

A caveat for anybody who tries this in a KVM guest: the highest guest
counter in use sometimes did not count at all here, also for a plain
counting event. A run in which that happens cannot warn. The numbers
above are from runs whose trace shows both counters overflowing.

Not verified: that the counts of the sibling are exact after it is
unthrottled. I did not compare them with expected values.

x86_pmu_handle_irq(): tested on the same commit with clearcpuid=perfmon_v2
(so amd_pmu_handle_irq() is used). The sibling's overflow is skipped
there too, without a warning; a later NMI picks it up, or it is still
pending when the task is scheduled out.

Intel handle_pmi_common(): tested on an i7-14700T (bare metal, P-cores)
with the same commit and a debug print. The stopped sibling is skipped
there too. Its status bit is already acked, so no later PMI handles it,
and it does not sample again until the event is rescheduled. Details of
both tests are in my reply in the v1 thread.

This applies to mainline and to tip perf/urgent (67b34211a9eb). In tip
perf/core the first hunk's context differs: 86a52e8d105f ("perf/x86: Mark
perf_sample_data __uninitialized") changed the declaration next to the
one added here.

The Fixes: commit was checked by test: with the same config and
reproducer, 9734e25fbf5a warns (2 of 2 fresh boots) and its parent
ca559503b89c does not (0 of 3, 90 seconds each). 9734e25fbf5a is in v6.16
and later. I did not test the stable trees.

The kernel .config is the syzkaller one I fuzz with; I can send it.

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

 arch/x86/events/amd/core.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/arch/x86/events/amd/core.c b/arch/x86/events/amd/core.c
index 49b6b8fce566..3efcdff2f47b 100644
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
+	 * of a sibling stopped that way is still consumed.
+	 */
+	bitmap_copy(active, cpuc->active_mask, X86_PMC_IDX_MAX);
+
 	for_each_set_bit(idx, x86_pmu.cntr_mask, X86_PMC_IDX_MAX) {
-		if (!test_bit(idx, cpuc->active_mask))
+		if (!test_bit(idx, active))
 			continue;
 
 		event = cpuc->events[idx];
@@ -1014,6 +1022,13 @@ static int amd_pmu_v2_handle_irq(struct pt_regs *regs)
 		if (!x86_perf_event_set_period(event))
 			continue;
 
+		/*
+		 * Group was throttled in an earlier iteration; re-arm the
+		 * counter without delivering the sample.
+		 */
+		if (!test_bit(idx, cpuc->active_mask))
+			continue;
+
 		perf_sample_save_brstack(&data, event, &cpuc->lbr_stack, NULL);
 
 		perf_event_overflow(event, &data, regs);

base-commit: 19cc08c1a6a650f8e54c0461ff198be6448f425d
-- 
2.56.1

