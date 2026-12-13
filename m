Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797180155;
	b=alNvuufsKZv0B9a5xE0pQ8D+Ht7oW8aKle8/GI10elpinUsF4+DQhioQzqL/eTriynJZ
	 s4FUET6MvnPaof7F5rNcatb4xqb5TAhSpR5srGi7pJPi7qwKBMkeHQU+9uoACl+Aj+Kdw
	 TdmgQCceTbp417jKr9dgdoKsGnYq7ZkB10uXmZlTZDqGorC8W0hxkjZyGFHmRDqJbZ//K
	 5Yzb5GQoACK9X/SeIL1Iu5rG0TejE8E/tkt8BQCcIHdsPp1mWV05djKgBDf8xD43m6luv
	 zgD2U9d0tEmsR4VqKK8kZRm82iwDM3SZwqW7RL+txG6anNjC/NBjUWRHr/5IPXFyIdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180155;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Ebd+i0XkJ6wpP1MR7uPW4BSGP8aCBd6lYFsBaAClYFk=;
	b=wwKRrtfm76jVqEvqUJXu0yDpJi86HxAIlT2Giqg2bLyw71Z/HyAuKJ66ep2LrqLT5qsD
	 9jsP+ZktLE7VBZxtRpCftWAVHlbm+6R1EohInpfnYz3k2L3PkSvdO01CNUOcewKHxG7VD
	 WdWeQ5DgAZQi5n1GPIc5FjuhWNaZULsqAHw6LM6KdVSaBs1S07yPABDI9OBSs/78X0Jx1
	 i3toxTlnqh6kg88E/95bZjhFPUw28z8Wda9lN5xBZxbRFurSpvnKasbLp1h9bDguQst8E
	 rF5JXED932k/8pILB5eLc9EOPVjzopt7eqiQQfWDVqSQDn4zNK98w5H36povY6Rgfvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gGiOy+Xq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16E78606A330;
	Sun, 13 Dec 2026 16:42:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gGiOy+Xq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8BFA1F01566;
	Sun, 13 Dec 2026 16:42:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180154;
	bh=Ebd+i0XkJ6wpP1MR7uPW4BSGP8aCBd6lYFsBaAClYFk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gGiOy+XqTI9ovVY9vuUE01MzLMvM8l82tyDRhCllg2ia/9W++2R4ZXcZwFbpbGAFD
	 4puizVOAxaBQcQHADpAPxrp1zArGoNVK3D7edT0GlBROCskoJBGFsjIofzQb5CpMSy
	 DU0K2Id+5tX9Nw0CfzP0J69aADmMAT+BVYTmUsbJ6coEetViKaIR2dnmUQzarSYQmn
	 3jwzuaQX2+5egOvLk194nE8KtkRg+lDrlV/n/RnlpMh2iQsRr3KnKntXqrn036r1Bb
	 2ZSCJ9VaqQXbYbPUiZHoITxx+cNF2B0zyXelClOxnAJ8tQilYkFXfPUL2ktIJCVIMz
	 GcdKKBE5fhZsw==
Date: Sun, 13 Dec 2026 16:42:28 +0000
From: Will Deacon <will@kernel.org>
To: Andrii Nakryiko <andrii@kernel.org>
Cc: bpf@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	catalin.marinas@arm.com, mark.rutland@arm.com,
	linux-perf-users@vger.kernel.org, peterz@infradead.org,
	jolsa@kernel.org, rostedt@goodmis.org,
	Alexei Starovoitov <ast@kernel.org>
Subject: Re: [PATCH bpf-next v3 1/3] arm64: perf: Don't report the caller
 twice in caller-regs callchains
Message-ID: <ax7K9P47YsNEPQaO@willie-the-truck>
References: <20261201230247.73877-1-andrii@kernel.org>
 <20261201230247.73877-2-andrii@kernel.org>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201230247.73877-2-andrii@kernel.org>

On Tue, Dec 01, 2026 at 03:02:45PM -0800, Andrii Nakryiko wrote:
> perf_arch_fetch_caller_regs() sets regs->pc to the return address of
> the function it is used in (CALLER_ADDR0) and points regs->regs[29] at
> that function's own frame record, whose saved LR is that same return
> address. The arm64 unwinder reports regs->pc and then unwinds from the
> frame record at x29, so the caller shows up twice at the top of every
> kernel callchain built from perf_fetch_caller_regs(): tracepoint
> events, software events emitted by __perf_sw_event_sched()
> (context-switches, cgroup-switches, cpu-migrations), and
> bpf_get_stack() and bpf_get_stackid() in tracepoint, raw tracepoint,
> tp_btf and fentry/fexit programs. E.g., for a tracepoint program
> attached to sched_process_fork:
> 
>   __traceiter_sched_process_fork+0x44
>   __traceiter_sched_process_fork+0x44
>   kernel_clone+0x250
>   ...
> 
> x86 tells such regs apart in perf_callchain_kernel() with
> perf_hw_regs(): perf_arch_fetch_caller_regs() sets regs->flags to 0,
> while hardware-saved RFLAGS always has X86_EFLAGS_FIXED set, and
> regs->ip is not reported for regs that fail the check.
> 
> Mark these regs on arm64 by setting pstate to PSR_MODE_EL1t, which
> exceptions taken from the kernel never have (the kernel runs in EL1h,
> or EL2h with VHE). For regs with that mode, kunwind_stack_walk() steps
> to the frame record at x29 before reporting anything, so the unwind
> starts from the LR saved there and regs->pc is not reported.
> 
> regs->pstate of software events emitted by __perf_sw_event_sched(),
> which BPF perf_event programs see in bpf_perf_event_data::regs, changes
> from PSR_MODE_EL1h to PSR_MODE_EL1t.
> 
> x86 had the same duplicate entry, fixed by commit 6d08340d1e35
> ("Revert "perf/x86: Always store regs->ip in perf_callchain_kernel()"").
> 
> Fixes: 5b09a094f2fb ("arm64: perf: Fix callchain parse error with kernel tracepoint events")
> Suggested-by: Alexei Starovoitov <ast@kernel.org>
> Signed-off-by: Andrii Nakryiko <andrii@kernel.org>
> ---
>  arch/arm64/include/asm/perf_event.h | 3 ++-
>  arch/arm64/kernel/stacktrace.c      | 6 ++++++
>  2 files changed, 8 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/arm64/include/asm/perf_event.h b/arch/arm64/include/asm/perf_event.h
> index ee45b4e77347..7c5ab65d0590 100644
> --- a/arch/arm64/include/asm/perf_event.h
> +++ b/arch/arm64/include/asm/perf_event.h
> @@ -13,11 +13,12 @@
>  #define perf_arch_bpf_user_pt_regs(regs) &regs->user_regs
>  #endif
>  
> +/* PSR_MODE_EL1t marks these regs for kunwind_stack_walk() */
>  #define perf_arch_fetch_caller_regs(regs, __ip) { \
>  	(regs)->pc = (__ip);    \
>  	(regs)->regs[29] = (unsigned long) __builtin_frame_address(0); \
>  	(regs)->sp = current_stack_pointer; \
> -	(regs)->pstate = PSR_MODE_EL1h;	\
> +	(regs)->pstate = PSR_MODE_EL1t;	\
>  }

Sorry, but I strongly oppose this hack. There is architectural significance
to EL1h vs EL1t and it's likely to matter soon:

https://lore.kernel.org/linux-arm-kernel/20260918161407.2300-21-will@kernel.org/

As I said before [1], the unwinder is fine here. Fix perf.

Will

[1] https://lore.kernel.org/linux-arm-kernel/avxJjTWOp250aDYC@willie-the-truck/
