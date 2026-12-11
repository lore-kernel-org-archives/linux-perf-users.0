Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999484;
	b=XsxtLCvz6J4rFulWLbAiuTN8DNfOk3e7+xwDLr5pUQdWuV1WbIpqmO9CFSw6mYVXlCBi
	 6vDYsvy9cqYZTgYt0Qc4tPNaaIMHGchSjHQbrTH5MLBbW4z8aqt18qB9GvdaZlEmnlqQd
	 zEvOE0W3XNxMO4gVC8kOp4ccRLjEP3vlXcT5IR99OO4iCs5sWl3+OivdMzRkoN3zwW6NZ
	 RZCsB7/c/1DJCA3IgmnVBfGzp2JOyJsaM3TKJWDRmogzoJQWXn0gRQRA4ekxAH4A/muA+
	 dSvFy9eICh++0wz81+XCuvrh9YwmFXiCvX70hiqOz+sqRAJn6Udpj5DtzZl4O0iJQHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999484;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PAGBJm2IuFp0XyYOyopy5oo6Bk41s06IoQ+nVdEKr7o=;
	b=LzcSvkT879iS+TPI9x6Q9ByMi0bz9rfLZr2MRmhFZXVsqOshsFUFCjsbOf7BlwpzE0uW
	 wpxCaCHzNvDzxevQfpi/yG5yce52qROWR3v37ZSw181mwnCqelPJh0qrHeaVvW/LPL7l6
	 CH90bWTpqYrkvt2UcPaq+31uZWpGUgKZitpmIwKTJBeCuy2Qo3NjnJA2UIAts5vGfZ6qL
	 cQB5/+YajH9aatTjhpdLdR8QMtflz4qPBEA4tBQywjjUCUdGzJk+pJvDwV+beWKdR6qOx
	 VARw9sXw1RHnvFamDXE39K5XbyLGJf0kfXy/YFiojV3+R2s7ASHuc/4tnb9dipdi36A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BRrGyjmK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 054A3606A31A
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 14:31:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BRrGyjmK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8962C1F01565;
	Fri, 11 Dec 2026 14:31:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796999483;
	bh=PAGBJm2IuFp0XyYOyopy5oo6Bk41s06IoQ+nVdEKr7o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BRrGyjmK6tunBwiOzQwkf5CN+4i44cJeGwxWEPcjfCY+9NC9m6rCLGY25NI8+wW0k
	 9p7fA8lE1jKEGx35Y21V9fclovotSMhNhhugozX5gbbkrrrSmgrKILnCbr0Gxv2lz+
	 K8wR71nrbthg+bKkL0GvLh9bUKax9nuJyowRzOV60IWUBEg4bBCe7iFFsACq7GrK5r
	 JoRt4KnmM3I6hv9kcBh0IDXtIR+ej5AWzPRgbFleT0YMIMcMCvpLhMsbdeUzBOzc6g
	 EdWIDqt2610tJV1kaQYsHL1+22ThYbyEA+s87G/pFzaQDrYFxZ8Vw7DF6dIhmihKY7
	 f0/5DnGwlknyA==
Message-ID: <sashiko-outbox-263691@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/4] mm: Generalize page fault trace points
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nam Cao" <namcao@linutronix.de>, "Steven Rostedt" <rostedt@goodmis.org>, "Masami
 Hiramatsu" <mhiramat@kernel.org>, "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>, "Peter
 Zijlstra" <peterz@infradead.org>, "Ingo Molnar" <mingo@redhat.com>, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, "Namhyung Kim" <namhyung@kernel.org>, "Mark
 Rutland" <mark.rutland@arm.com>, "Alexander Shishkin" <alexander.shishkin@linux.intel.com>, "Jiri
 Olsa" <jolsa@kernel.org>, "Adrian Hunter" <adrian.hunter@intel.com>, "James
 Clark" <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, "David
 Hildenbrand" <david@kernel.org>, "Liam R . Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, linux-mm@kvack.org
Cc: "Catalin Marinas" <catalin.marinas@arm.com>, "Will Deacon" <will@kernel.org>, "Justinien
 Bouron" <jbouron@amazon.com>, "Balbir Singh" <balbirs@nvidia.com>
In-Reply-To: <3b14a1e19d418ecbb9ffe01c45f7b638bf374727.1796911662.git.namcao@linutronix.de>
References: <cover.1796911662.git.namcao@linutronix.de>
 <3b14a1e19d418ecbb9ffe01c45f7b638bf374727.1796911662.git.namcao@linutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 14:31:22 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] mm: passing FAULT_FLAG_* as error_code breaks page_fault
  tracepoint ABI
- [High] mm: mm_account_fault() drops kernel/non-VMA/failed faults and
  delays tracing
- [Medium] mm: post-fault tracepoint races with RT/PI-boost state in RV
  monitor
- [Low] mm: mm_account_fault() skips page_fault tracepoints when regs is
  NULL
--

commit 514f04491b8f742211d7c0edc83e62afeda6dc14
Author: Nam Cao <namcao@linutronix.de>

mm: Generalize page fault trace points

This commit removes the page_fault_user and page_fault_kernel tracepoint
calls from the x86 and RISC-V page fault handlers and moves them into
mm_account_fault(), passing the generic fault flags as error_code.

Link: https://lore.kernel.org/lkml/20251013035532.1793181-1-balbirs@nvidia.=
com/
Link: https://lore.kernel.org/lkml/20260902115216.49158-1-jbouron@amazon.co=
m/

[ ... ]

> diff --git a/arch/x86/mm/fault.c b/arch/x86/mm/fault.c
> index 6e769477bf4db..a6cda486ee153 100644
> --- a/arch/x86/mm/fault.c
> +++ b/arch/x86/mm/fault.c

[ ... ]

> @@ -1454,22 +1451,10 @@ void do_user_addr_fault(struct pt_regs *regs,
>  }
>  NOKPROBE_SYMBOL(do_user_addr_fault);
> =20
> -static __always_inline void
> -trace_page_fault_entries(struct pt_regs *regs, unsigned long error_code,
> -			 unsigned long address)
> -{
> -	if (user_mode(regs))
> -		trace_page_fault_user(address, regs, error_code);
> -	else
> -		trace_page_fault_kernel(address, regs, error_code);
> -}
> -
>  static __always_inline void
>  handle_page_fault(struct pt_regs *regs, unsigned long error_code,
>  			      unsigned long address)
>  {
> -	trace_page_fault_entries(regs, error_code, address);
> -
>  	if (unlikely(kmmio_fault(regs, address)))
>  		return;

[Severity: High]
Does moving these tracepoints into mm_account_fault() drop kernel-space
page faults and delay tracepoint emission until fault completion?

handle_mm_fault() only runs for user-space VMAs in current->mm.  On x86,
kmmio_fault() and do_kern_addr_fault() (including vmalloc_fault(),
spurious_kernel_fault(), and kfence_handle_page_fault()) never reach
mm_account_fault(), and RISC-V vmalloc_fault() is similarly skipped.

As a result, page_fault_kernel no longer traces kernel-space faults,
only successful kernel uaccess to user VMAs.  Valid x86-64
emulate_vsyscall_pf() user faults, atomic-context faults, VM_FAULT_ERROR
returns, and signal-aborted VM_FAULT_RETRY faults are also dropped.

Because mm_account_fault() runs at handle_mm_fault() exit, nested events
caused by resolving the fault (allocation, I/O, sched_switch) are
recorded before the fault event itself.  This also leaves blind spots in
the RV rtapp/pagefault monitor and lets blocking faults sleep first.

> diff --git a/mm/memory.c b/mm/memory.c
> index cf3030eeb3f78..ac1c5165220d5 100644
> --- a/mm/memory.c
> +++ b/mm/memory.c

[ ... ]

> @@ -6914,6 +6918,11 @@ static inline void mm_account_fault(struct mm_stru=
ct *mm, struct pt_regs *regs,
>  	if (!regs)
>  		return;

[Severity: Low]
Will this early return leave both tracepoints permanently silent on
architectures that pass NULL for regs?

UML's only handle_mm_fault() caller in arch/um/kernel/trap-mmu.c
unconditionally passes NULL, so UML exposes page_fault_user and
page_fault_kernel in tracefs without ever emitting events.  Sparc32's
force_user_fault() in arch/sparc/mm/fault_32.c also passes NULL.

The comments in mm_account_fault() still state that a NULL regs only
skips perf event updates.  RV_MON_PAGEFAULT in
kernel/trace/rv/monitors/pagefault/Kconfig also remains restricted to
X86 || RISCV.

> =20
> +	if (user_mode(regs))
> +		trace_page_fault_user(address, regs, flags);
> +	else
> +		trace_page_fault_kernel(address, regs, flags);

[Severity: High]
Isn't passing FAULT_FLAG_* as error_code a user-visible ABI break for
exceptions:page_fault_user and exceptions:page_fault_kernel?

Previously, error_code held the hardware fault code (X86_PF_* on x86
since d34603b07c42 ("x86, trace: Add page fault tracepoints") and scause
on RISC-V since a37c71ca412d ("riscv: mm: Add page fault trace points")),
printed as raw hex in include/trace/events/exceptions.h.

Passing internal enum fault_flag bits makes existing perf, trace-cmd,
and eBPF consumers silently misdecode every fault (on x86, bit 0 changes
from X86_PF_PROT to FAULT_FLAG_WRITE and bit 1 from X86_PF_WRITE to
FAULT_FLAG_MKWRITE).

enum fault_flag also exposes non-UAPI locking and retry state such as
FAULT_FLAG_VMA_LOCK while losing hardware details like X86_PF_PROT,
X86_PF_RSVD, X86_PF_PK, and X86_PF_SHSTK.

Keeping the existing exceptions:page_fault_* tracepoints in architecture
fault handlers, or adding new generic MM tracepoints with decoded flags,
would preserve backwards compatibility.

[Severity: Medium]
Can emitting these tracepoints after handle_mm_fault() sleeps race with
task priority changes in the RV pagefault monitor?

CPU0 (non-RT task)                CPU1
handle_mm_fault()
  __handle_mm_fault()
    /* sleeps on I/O or lock */
                                  sched_setscheduler(task, SCHED_FIFO)
                                    /* task->prio becomes RT */
  mm_account_fault()
    trace_page_fault_user()
      ltl_atoms_fetch()
        rt_or_dl_task(current)    <-- sees RT, flags false violation

kernel/trace/rv/monitors/pagefault/pagefault.c:ltl_atoms_fetch() checks
rt_or_dl_task(task) (dynamic task->prio, including PI-boost state) in
the tracepoint callback.  Promoting a sleeping non-RT task triggers a
false-positive violation and any configured RV reactor.

Conversely, if a PI-boosted task loses its boost while sleeping in
handle_mm_fault(), the monitor misses the violation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796911662.gi=
t.namcao@linutronix.de?part=3D4
