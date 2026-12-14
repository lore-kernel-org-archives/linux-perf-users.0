Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274270;
	b=0NP/CLUT/7J0boogLCDSz7fyUwMl2XRf+xQ8UqLmJ+6c5kEzWtWTmWls1NHIFTRCT9O5
	 ktX3EYeuCx3jlglUm7vVrO7E4rEj4NK7mEUUmJ841wNZhtMbPiHRiU6OEdlAVhupUcLRA
	 1Xt7y0S0bqYs+JeqOaKkIkEuzAnKHFX3GzjKHg945iPgFhdy7lzRuRzrxIRsjFoRSyyKX
	 bCiPW03VaECzY70xtY87fQLIoX4JrnexuenuKgZQzYMLmBfiXzZwhG5NPvgWqrC4io9s3
	 feIca3BghXjVWdIxGOsrnkQdqYjwV8ASSBdrf+V7ZWLWJ4ULvEeenwdCienGIKcZ9Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274270;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=5Mg/5WofBIGT2WF2SZqSRFolmbXULBb6gh6VfJZKoDs=;
	b=zPPlbjo2tHrKMZ3u8P59LU6g6RznG4MDHhfNul7ZcatxW6dHbCTuf7bWKyTPSpPVI++T
	 X21xNhGNFDbT5JRkz8HncZJQB6+Ku6F51lF3D7A5OgiFdaabBI+hYdHpzrubhbZC2aOre
	 mdjq3tRzx48JBaEofo4sf0GBJrL/o4xcpyjKOjpObwc9SxH9bLtCpK3wjUz7xMfNdXZ7c
	 ENgJCrQl37OOahA2FIijBgwk8QO5NSo7b8tcYAV5ErsEREvE8XoD14gjqb5AaMvK+Fxaf
	 dhEWoRA5dAMWFgz/ZF64vJgDpIG4XPdUG+q6OZg+9BxJm9HSS3MDyu0qxTyOrFmRcfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=MLIkp+7f;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=zwBowv4T;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03FC6606A31F
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 18:51:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03FC6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=MLIkp+7f;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=zwBowv4T
From: Nam Cao <namcao@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797274267;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=5Mg/5WofBIGT2WF2SZqSRFolmbXULBb6gh6VfJZKoDs=;
	b=MLIkp+7fyQCq9GGFo+JR2jnibOUojxZSKxLZGzkAC1aFNNm6PsF52fAwMI9GydLNZEAzEa
	iF1A4VbvFKUqXGR0KHFOrW09bgNT5vkv/ZnxbNwwprPkgTeIyh53A29rX4vsA2GpdGUcKt
	wrRwevekl/aTm3XkYG4nhSDOYHfpyvBYxdr/VN49r2pWpH8Ghf8BdogqdCuOa0N2zs+1qf
	4RUxR/u5TpSBqqpRHLtagBJmGKlJGz326HUyUp3biISyTsI+SUSciNYVApPLfl1vrmlOaF
	3M+ho6u2Rjv3dtD1Ah3yBdioCvB+GNX5vZOu/FTPGLBzQ/DZ2yLlt42dkfIUVQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797274267;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=5Mg/5WofBIGT2WF2SZqSRFolmbXULBb6gh6VfJZKoDs=;
	b=zwBowv4TYxcF3y2qrv6SlDtj0CiV+GQy5LT57duE6Vapo58JCxTF8Gv8YNtY4P9CKF/B2/
	Efyl4AX4pmgSTKAA==
To: sashiko-reviews@lists.linux.dev, Steven Rostedt <rostedt@goodmis.org>,
 Masami
 Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, Peter
 Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, Arnaldo
 Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>,
 Mark
 Rutland <mark.rutland@arm.com>, Alexander Shishkin
 <alexander.shishkin@linux.intel.com>, Jiri
 Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, James
 Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, David
 Hildenbrand <david@kernel.org>, "Liam R . Howlett" <liam@infradead.org>,
 Vlastimil
 Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Andrew
 Morton <akpm@linux-foundation.org>, linux-mm@kvack.org
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon
 <will@kernel.org>, Justinien
 Bouron <jbouron@amazon.com>, Balbir Singh <balbirs@nvidia.com>
Subject: Re: [PATCH v2 4/4] mm: Generalize page fault trace points
In-Reply-To: <sashiko-outbox-263691@kernel.org>
References: <cover.1796911662.git.namcao@linutronix.de>
 <3b14a1e19d418ecbb9ffe01c45f7b638bf374727.1796911662.git.namcao@linutronix.de>
 <sashiko-outbox-263691@kernel.org>
Date: Mon, 14 Dec 2026 19:51:05 +0100
Message-ID: <87ld5rvgpy.fsf@yellow.woof>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

sashiko-bot@kernel.org writes:
> Does moving these tracepoints into mm_account_fault() drop kernel-space
> page faults and delay tracepoint emission until fault completion?
>
> handle_mm_fault() only runs for user-space VMAs in current->mm.  On x86,
> kmmio_fault() and do_kern_addr_fault() (including vmalloc_fault(),
> spurious_kernel_fault(), and kfence_handle_page_fault()) never reach
> mm_account_fault(), and RISC-V vmalloc_fault() is similarly skipped.
>
> As a result, page_fault_kernel no longer traces kernel-space faults,
> only successful kernel uaccess to user VMAs.  Valid x86-64
> emulate_vsyscall_pf() user faults, atomic-context faults, VM_FAULT_ERROR
> returns, and signal-aborted VM_FAULT_RETRY faults are also dropped.
>
> Because mm_account_fault() runs at handle_mm_fault() exit, nested events
> caused by resolving the fault (allocation, I/O, sched_switch) are
> recorded before the fault event itself.  This also leaves blind spots in
> the RV rtapp/pagefault monitor and lets blocking faults sleep first.

That is true. But for users tracing page faults, those differences
shouldn't matter. For architecture maintainers as Dave pointed out,
there is plan to replace those with exception entry & exit trace points

> [Severity: Low]
> Will this early return leave both tracepoints permanently silent on
> architectures that pass NULL for regs?
>
> UML's only handle_mm_fault() caller in arch/um/kernel/trap-mmu.c
> unconditionally passes NULL, so UML exposes page_fault_user and
> page_fault_kernel in tracefs without ever emitting events.  Sparc32's
> force_user_fault() in arch/sparc/mm/fault_32.c also passes NULL.

Yes, but these tracepoints weren't available for the two archs in the
first places.

> The comments in mm_account_fault() still state that a NULL regs only
> skips perf event updates.

Right. Will be updated in v3.

> RV_MON_PAGEFAULT in kernel/trace/rv/monitors/pagefault/Kconfig also
> remains restricted to X86 || RISCV.

To be done later in the RV tree.

> [Severity: High]
> Isn't passing FAULT_FLAG_* as error_code a user-visible ABI break for
> exceptions:page_fault_user and exceptions:page_fault_kernel?
>
> Previously, error_code held the hardware fault code (X86_PF_* on x86
> since d34603b07c42 ("x86, trace: Add page fault tracepoints") and scause
> on RISC-V since a37c71ca412d ("riscv: mm: Add page fault trace points")),
> printed as raw hex in include/trace/events/exceptions.h.
>
> Passing internal enum fault_flag bits makes existing perf, trace-cmd,
> and eBPF consumers silently misdecode every fault (on x86, bit 0 changes
> from X86_PF_PROT to FAULT_FLAG_WRITE and bit 1 from X86_PF_WRITE to
> FAULT_FLAG_MKWRITE).
>
> enum fault_flag also exposes non-UAPI locking and retry state such as
> FAULT_FLAG_VMA_LOCK while losing hardware details like X86_PF_PROT,
> X86_PF_RSVD, X86_PF_PK, and X86_PF_SHSTK.

Yes. But for tracing, that should be okay.

> Keeping the existing exceptions:page_fault_* tracepoints in architecture
> fault handlers, or adding new generic MM tracepoints with decoded flags,
> would preserve backwards compatibility.
>
> [Severity: Medium]
> Can emitting these tracepoints after handle_mm_fault() sleeps race with
> task priority changes in the RV pagefault monitor?

RV does not handle such race. Additionally the patch does not make it
any worse.
