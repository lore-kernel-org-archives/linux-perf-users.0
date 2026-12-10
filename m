Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913080;
	b=MlSCMR6mP6Z0N0I1ft6fREo1BoctpJ8/n0FnOPr0KU1PuKkLcv7uJ3Feulb5Zk47qcH+
	 CgwrwBSr9vkh0f2BBMEt6Ro29ZdTIRK/DO1b+l+Nb0fs29kn47pKNHztt9FWVZLnG8A8X
	 JOow49k/7vNsmQP4CLzcLLhGCIUbcv5m+xEcZ5MOJEGBSZxNLTkeKDXiPnmkcEY+z9nW+
	 wjZGBsEbtPRhJ8H4jZ9rhKDw77vstfoU4Iu1iPrwdhpvDNdnoziXDwhiWcPKPU5fM6/cN
	 4LmJy3D+CybV1t22WD8Y5ymAnEcl306ggY7u594N7k014L8d5Ds/DbAd9wuCuUGH6XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913080;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AFF4Vub4foKA2Ok6mbbs6ireIvwuU8kw2DSXPyGrMeI=;
	b=a3bIai2x5hRUOFqEEi9MwDGCunRBsIp1kMFvSH60LKpvsitscv4qTj854yt4Oa+BD+I1
	 f+u6mAA7retmx7HtQ7nEMo391r7WR5kP3s6MvlMFq63ejaUBAiDPKCVisU5zkwqaPHcHN
	 GU5OEZzW3l9dkDlyxccSAYE8WwOdY5F1MCbgdfN9mjM1aFIqTK3Vh9UzqjRpi0urd/gF1
	 4a2SpuuBKWC2jVRRiV5iMiaqkMRIh73UAaHmnvTzjs1LsgGHfJ7Q3sR+YDj7UqF9B4qIm
	 nc6Bx7Mpvt1hckN9qjIWTtgP5FBcZHgsQcwPBCbtECl2Vu7sqw/fl7Yk+deWnGnB0zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=2Wt0rxxL;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=OIVFJaJC;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0475606A327;
	Thu, 10 Dec 2026 14:31:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0475606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=2Wt0rxxL;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=OIVFJaJC
From: Nam Cao <namcao@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796913077;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=AFF4Vub4foKA2Ok6mbbs6ireIvwuU8kw2DSXPyGrMeI=;
	b=2Wt0rxxLV+I0k8hYPi4tcBmqOcmwRrffRxNgJi4+j2hwoLYGLexStyn9fFwiablVLeVnIz
	mxAluvrP6eXqN+5SWv7z1jy0VtsGj5tMFnU2bsc8RNICwg/Hd1FoI9RtbABciCZKulcL/d
	n3fWarsvUJR9mHFuhMKSV8xDfLpTtZhl+0X5XO1PUSbHqzPoHIT4Bv7gqyXWb/dAHC044W
	PNXY/ERCjwIC0JmvioViA7Tbayr8JP2aRkJaclCkJgXOaDEF0Zh8j1xHutZTq8y7VHJDe5
	2aAYo754gPWZFB+EXox7hK4kxI1Mm2xQdWgUWNzHaX6PYXzZ2HhWoB2cjIjycQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796913077;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=AFF4Vub4foKA2Ok6mbbs6ireIvwuU8kw2DSXPyGrMeI=;
	b=OIVFJaJCXO5lM9s3W92B3VF8tPpvUqHQm4ZcKwFTk4gw4nAlEt2pPbHpNnY8nW+pkVBKpo
	sT3iXdGtcMt851BA==
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	David Hildenbrand <david@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Justinien Bouron <jbouron@amazon.com>,
	Nam Cao <namcao@linutronix.de>,
	Balbir Singh <balbirs@nvidia.com>
Subject: [PATCH v2 4/4] mm: Generalize page fault trace points
Date: Thu, 10 Dec 2026 15:31:02 +0100
Message-ID: <3b14a1e19d418ecbb9ffe01c45f7b638bf374727.1796911662.git.namcao@linutronix.de>
In-Reply-To: <cover.1796911662.git.namcao@linutronix.de>
References: <cover.1796911662.git.namcao@linutronix.de>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

The page fault trace points are only implemented for x86 and riscv.
However, there is some interest in adding this for arm64 as well.

Instead of repeating the same code for each architectures, move these trace
points into mm_account_fault() and make them available for all
architectures.

This slightly changes the tracepoints' semantic. For instance, before, the
tracepoints are also triggered on erroneous faults; now they are only
triggered for successfully-resolved faults. But it is unlikely that anyone
cares about that.

This also changes the tracepoints' "error_code" argument from the
architecture-specific error codes into the generic fault flags, which
should still capture all the interesting information.

Link: https://lore.kernel.org/lkml/20251013035532.1793181-1-balbirs@nvidia.=
com/
Link: https://lore.kernel.org/lkml/20260902115216.49158-1-jbouron@amazon.co=
m/
Acked-by: Balbir Singh <balbirs@nvidia.com>
Acked-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Nam Cao <namcao@linutronix.de>
---
v2: add extra info in commit description
---
 arch/riscv/mm/fault.c |  8 --------
 arch/x86/mm/fault.c   | 15 ---------------
 mm/memory.c           |  9 +++++++++
 3 files changed, 9 insertions(+), 23 deletions(-)

diff --git a/arch/riscv/mm/fault.c b/arch/riscv/mm/fault.c
index 83fc2e93ca48..aac99d23e86e 100644
--- a/arch/riscv/mm/fault.c
+++ b/arch/riscv/mm/fault.c
@@ -19,9 +19,6 @@
 #include <asm/ptrace.h>
 #include <asm/tlbflush.h>
=20
-#define CREATE_TRACE_POINTS
-#include <trace/events/exceptions.h>
-
 #include "../kernel/head.h"
=20
 static void show_pte(unsigned long addr)
@@ -293,11 +290,6 @@ void handle_page_fault(struct pt_regs *regs)
 	if (kprobe_page_fault(regs, cause))
 		return;
=20
-	if (user_mode(regs))
-		trace_page_fault_user(addr, regs, cause);
-	else
-		trace_page_fault_kernel(addr, regs, cause);
-
 	/*
 	 * Fault-in kernel-space virtual memory on-demand.
 	 * The 'reference' page table is init_mm.pgd.
diff --git a/arch/x86/mm/fault.c b/arch/x86/mm/fault.c
index 6e769477bf4d..a6cda486ee15 100644
--- a/arch/x86/mm/fault.c
+++ b/arch/x86/mm/fault.c
@@ -36,9 +36,6 @@
 #include <asm/fred.h>
 #include <asm/sev.h>			/* snp_dump_hva_rmpentry()	*/
=20
-#define CREATE_TRACE_POINTS
-#include <trace/events/exceptions.h>
-
 /*
  * Returns 0 if mmiotrace is disabled, or if the fault is not
  * handled by mmiotrace:
@@ -1454,22 +1451,10 @@ void do_user_addr_fault(struct pt_regs *regs,
 }
 NOKPROBE_SYMBOL(do_user_addr_fault);
=20
-static __always_inline void
-trace_page_fault_entries(struct pt_regs *regs, unsigned long error_code,
-			 unsigned long address)
-{
-	if (user_mode(regs))
-		trace_page_fault_user(address, regs, error_code);
-	else
-		trace_page_fault_kernel(address, regs, error_code);
-}
-
 static __always_inline void
 handle_page_fault(struct pt_regs *regs, unsigned long error_code,
 			      unsigned long address)
 {
-	trace_page_fault_entries(regs, error_code, address);
-
 	if (unlikely(kmmio_fault(regs, address)))
 		return;
=20
diff --git a/mm/memory.c b/mm/memory.c
index 381cf1978d11..4a6a82ac38de 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -81,6 +81,10 @@
=20
 #include <trace/events/kmem.h>
=20
+#define CREATE_TRACE_POINTS
+#include <trace/events/exceptions.h>
+#undef CREATE_TRACE_POINTS
+
 #include <asm/io.h>
 #include <asm/mmu_context.h>
 #include <asm/tlb.h>
@@ -6904,6 +6908,11 @@ static inline void mm_account_fault(struct mm_struct=
 *mm, struct pt_regs *regs,
 	if (!regs)
 		return;
=20
+	if (user_mode(regs))
+		trace_page_fault_user(address, regs, flags);
+	else
+		trace_page_fault_kernel(address, regs, flags);
+
 	perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, address);
=20
 	if (major)
--=20
2.47.3

