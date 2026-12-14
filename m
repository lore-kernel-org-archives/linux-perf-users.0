Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269667;
	b=zXCQwG59TTlR0MFpS/KcNKGYLEVdG/fGHyIHppFtSHmTzBU/nNA6OCLu1C4EsuWLb7As
	 X8KZ0uYX5ZNQJclY7VNZr5I/4ojp7P9h1QWQ86PWhYjpWSVQ93CsogLlteumE60mOC72z
	 tVaZumxR3UX/FclqMc32nemH7qZrX+obgkKRjlP8D0THjNSTiy0A6twy+kII1GhCbxquR
	 TZleo2z1i0U36QkmRcRIk+Q/0Nrru+hfp0U2reKEeScWRDXO0a0xiEpuJJvLJf+wz8ymi
	 PLBbRT42BVPoPK2wy0X1Qu1vCrKfSeBulp/rhCG5UEtIbyapW0QjNL1pK9OjQmC+lUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269667;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=bhszOkyao41iYzVlzoQHIW7r8UdxnbjHIdK4TugKBr0=;
	b=yEYRN3ef8H3sMkaMXUdiRVz1Ja4sIapDipqP6guL/571EgSuC7SNW+LV+/CbbiD0dvNA
	 E3+7H0mTThjNSaaLhab4X3U2jD6uk0cBLdYztmBCevYJGC6PHVR9z8yIAZc8fE4IgDt66
	 HcpzQaQjaXw93sUsPLczKzqAm+JKnV2PAmPxkROn7iGCUPbJBTrE3FXDDDbODOHFzS8dq
	 UtqceCN82m5NZUpaWNQWb6g4viufyHARxOY2ZnMTgAu+OBXrfPSBCZya4dUXukt2YyXmu
	 VOynFEUDSHIEFLIZqKeetFha3RRsZb2ejrBSjx0fHqnrFCEiUVHAHLBHBuH4829tthw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=REkZ75pV;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB544606A31D;
	Mon, 14 Dec 2026 17:34:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB544606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=REkZ75pV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=bh
	szOkyao41iYzVlzoQHIW7r8UdxnbjHIdK4TugKBr0=; b=REkZ75pVbbGczNchpj
	q5636vGYWFhl31HBMGM7iry8iNmQKpt60Wif9uF1Qs9KFWtJx5rv3elfyRRh8yDk
	ETGeprsch0sef8uZT5GcaRYOlZ1Qi4p+P5cZOOC9RPGHEKlM0huzw0lIKnCZUEqV
	Hz6Mxu8K8Ntk7vyezzIRajtXk=
Received: from iymb-virtual-machine.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wDHl_xsKCBrt2u7OA--.13278S4;
	Tue, 15 Dec 2026 01:33:33 +0800 (CST)
From: iymbai@163.com
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bai Yuanming <iymbai@163.com>,
	stable@vger.kernel.org
Subject: [PATCH] arm64: hw_breakpoint: Fix single-stepping for per-cpu events
Date: Tue, 15 Dec 2026 01:33:32 +0800
Message-Id: <20261214173332.7-1-iymbai@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wDHl_xsKCBrt2u7OA--.13278S4
X-Coremail-Antispam: 1Uf129KBjvJXoW3Gr45KF1ktr15CFy8JF47urg_yoW7Zrykpr
	ZIvrnYyr4DGry29wnIvw1jyF13Cws7ZrW5KF1kt3yFy34Y9ry3WF4kW345JrW5Cr97Xa4Y
	yrWjqFy8ZFWUZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pEv38UUUUUU=
X-CM-SenderInfo: xl1putrl6rljoofrz/xtbC+g0I12sgKG3yVQAA3B

From: Bai Yuanming <iymbai@163.com>

Per-cpu kernel watchpoints (hw.target == NULL), created via
perf_event_create_kernel_counter() with a custom overflow handler, receive
no single-step recovery: every hit re-executes the watched instruction,
pinning the task in an exception storm. perf_event_alloc() sets hw.target
only when a task is supplied, so a NULL target marks a per-cpu event.

do_breakpoint() and watchpoint_report() only take a step for
is_default_overflow_handler() -- the default overflow handler path, used
by perf_event_open() and kernel counters without a custom callback.
watchpoint_report() also steps when a kernel-mode uaccess hits an EL0
watchpoint, since userspace cannot step that access. A custom overflow
handler cannot perform the step itself: recovery needs private
hw_breakpoint.c helpers, and perf core does not single-step breakpoint
events.

The in-tree samples/hw_breakpoint/data_breakpoint.c registers a per-cpu
watchpoint via register_wide_hw_breakpoint() with a custom handler. On
v6.19 (qemu-system-aarch64 TCG, -M virt, 2 CPUs), loading it with
"insmod data_breakpoint.ko ksym=dirty_writeback_interval" (the default
ksym=jiffies fails because __symbol_get() only accepts GPL-only symbols)
and writing the watched kernel unsigned int via
"echo 600 > /proc/sys/vm/dirty_writeback_centisecs" freezes PID 1: at
least 14,640 handler reports were visible while printk dropped 6,799,364
messages; the host timeout reaped the VM at 239.6 s, 208 s after the
first hit. With the patch, the same write produces 3 hits, each followed
by a managed single step, and returns.

A per-cpu counter module quantifies this. Unpatched, 1,738,484 watchpoint
hits make no store progress, and the first "alive" marker appears only
37.8 s after start--after our harness left its test sequence and entered
teardown, so it is an artifact rather than recovery. Patched, 100,000
stores complete in 3.3 s with 100,449 watchpoint hits (about 1.004 per
store), each followed by a framework-managed single step. The unpatched
PASS line is likewise a teardown artifact; the userspace default-handler
control passes in both runs.

The fix extends the default handler's stepping policy to per-cpu events:
per-cpu events have no userspace/ptrace consumer to manage stepping, so the
framework steps them. Per-task events (notably ptrace/GDB custom-handler
breakpoints) keep their existing semantics, and default-handler events are
unaffected.

do_breakpoint() has the same gate and gets the same change, though it was
not separately reproduced: hw_breakpoint_arch_parse() rejects per-task EL1
breakpoints, so for custom-handler EL1 execute breakpoints the per-cpu case
is the only reachable one and needs the same stepping. In
do_watchpoint(), a later match overwrites step with '=' rather than OR-ing
it; that pre-existing limitation is out of scope for this patch.

A 2017 series by Pratyush Anand gated stepping on
is_default_overflow_handler(bp) ||
(!user_mode(regs) && bp->overflow_handler). It was not merged because
changing the handler policy breaks userspace such as GDB, and Mark
Rutland objected to keying on regs, suggesting an event flag. Keying on
!hw.target instead keeps GDB's per-task events out of scope. A 2023
BPF-only fix (d11a69873d9a, "hw_breakpoint: fix single-stepping when
using bpf_overflow_handler") added uses_default_overflow_handler(),
removed in 2024 by 76f6d5884582; current kernels are back to the gate
whose current form (1879445dfa7b, v4.7) is an equivalent rename of the
original !bp->overflow_handler test.

For custom overflow handlers the gate is unchanged since v3.7. This patch
is arm64-only; arch/arm has the same gate but is not addressed or
reproduced here. It applies directly to v6.1 and v6.12; v6.6 still uses
uses_default_overflow_handler() from the BPF fix, so its backport must
replace is_default_overflow_handler() with that helper to avoid
regressing BPF single-stepping.

Fixes: 478fcb2cdb23 ("arm64: Debugging support")
Cc: stable@vger.kernel.org
Signed-off-by: Bai Yuanming <iymbai@163.com>
---
 arch/arm64/kernel/hw_breakpoint.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/kernel/hw_breakpoint.c b/arch/arm64/kernel/hw_breakpoint.c
index ab76b36..5f6f2e5 100644
--- a/arch/arm64/kernel/hw_breakpoint.c
+++ b/arch/arm64/kernel/hw_breakpoint.c
@@ -655,7 +655,12 @@ void do_breakpoint(unsigned long esr, struct pt_regs *regs)
 		perf_bp_event(bp, regs);
 
 		/* Do we need to handle the stepping? */
-		if (is_default_overflow_handler(bp))
+		/*
+		 * Per-cpu events (no task target) have no userspace/ptrace
+		 * consumer to manage stepping, so the framework must step
+		 * them as it does for the default handler.
+		 */
+		if (is_default_overflow_handler(bp) || !bp->hw.target)
 			step = 1;
 unlock:
 		rcu_read_unlock();
@@ -732,7 +737,12 @@ static u64 get_distance_from_watchpoint(unsigned long addr, u64 val,
 static int watchpoint_report(struct perf_event *wp, unsigned long addr,
 			     struct pt_regs *regs)
 {
-	int step = is_default_overflow_handler(wp);
+	/*
+	 * Per-cpu events (no task target) have no userspace/ptrace
+	 * consumer to manage stepping, so the framework must step
+	 * them as it does for the default handler.
+	 */
+	int step = is_default_overflow_handler(wp) || !wp->hw.target;
 	struct arch_hw_breakpoint *info = counter_arch_bp(wp);
 
 	info->trigger = addr;
-- 
1.8.3.1

