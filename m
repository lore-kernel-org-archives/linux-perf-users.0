Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501607;
	b=N9gsvBcFxhLxxxbm38jroUldWvkAEUmo2sUmgJlSfGWAiRrMLCT/U7NtbScHmkld7k1v
	 dyN3q65n1s3rjUzhwZyJ7+Qf/W9kzlBW5eSJQHrb/pgli+oM5VWT4OeZnDMUpLg0pt9tr
	 Y18jKZ1OrPSZ/zdr4TvuuoF8LpRhaK1BeQRozCOvxWM+jh5FiF5E0G43GRd2ekvrmr5se
	 HxpnfvqLNPnYU9DrOgu5Fc+JakDlcVYPkPTQ8tgVOgOgaNYEjAJUqfq2NcKd9w9KDc4TW
	 6dWoboUlXtvBgJldMFUMFUTk48PhZ69kWyDn5vWct1osNxsPqshru9s/XZM0gglRieA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501607;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=M/QjhDpF+XDzVnYB26Up86RcUtaZUYoXGS1nMBD6oio=;
	b=fYoCNHLULRFM7gRet0+TJ9aAXgnDoxSJIJym3aRLccaGHXxTmBIDAF9xzl5SwisNFdJE
	 6jGW1+moPYgwcLciSL5hsPSfEBIGP6DU31hIF9LtX2M2+DUL1AD5gGgpdL/J2QR+Wu9xP
	 HXchXPFrKoCNLtnp9bGc0rVbfhWSQUPWSGiujLXSLIhzQ8RvuleL0fU97BAHYzCOCASdF
	 RXM57MstTFcU8Q/e7Y7JHBramS0STwQXR33YCKx+0kMoWZ0H0bd1nji7uUc5EGsGRqYd8
	 YbmL718i+7y0cYj8ap8p9qxycOhUYp6eHwP8+7F0EKPAtLyVNW2taCmuKYSpyjWN+Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Ovtnf3eM;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CC257606A32E;
	Thu, 17 Dec 2026 10:00:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC257606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Ovtnf3eM
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 3E1411476;
	Thu, 17 Dec 2026 02:00:02 -0800 (PST)
Received: from J2N7QTR9R3.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 6E3553F86F;
	Thu, 17 Dec 2026 02:00:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797501604; bh=ziIOt0WcWyA8Iz7L4ZkU1FffkRpb6IjJWg8c0w98Kzk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Ovtnf3eMvcw4v0Rz6c0fCc87uTd0owPIuDGxiE7RYKfsF6dmMOVYCAhyBPk4emQi8
	 uq0+UjrYUSC4gh20KhzJGG0HhQXz7mqaVhhXllSwv1u4NWDxLCyG6m5H4NdS4628lZ
	 E1yYanuiuAv4YG33KzhTlUtv6LpTnYnq4hOs4jVQ=
Date: Thu, 17 Dec 2026 10:00:01 +0000
From: Mark Rutland <mark.rutland@arm.com>
To: Andrii Nakryiko <andrii@kernel.org>
Cc: bpf@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	catalin.marinas@arm.com, will@kernel.org,
	linux-perf-users@vger.kernel.org, peterz@infradead.org,
	jolsa@kernel.org, rostedt@goodmis.org
Subject: Re: [PATCH bpf-next v4 1/3] arm64: perf: Don't report the caller
 twice in caller-regs callchains
Message-ID: <ayOyoVZ84G3a5rp-@J2N7QTR9R3.cambridge.arm.com>
References: <20261214202049.2647021-1-andrii@kernel.org>
 <20261214202049.2647021-2-andrii@kernel.org>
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
In-Reply-To: <20261214202049.2647021-2-andrii@kernel.org>

On Mon, Dec 14, 2026 at 12:20:47PM -0800, Andrii Nakryiko wrote:
> perf_arch_fetch_caller_regs() sets regs->pc to the return address of
> the function it is used in (CALLER_ADDR0) and points regs->regs[29] at
> that function's own frame record, whose saved LR is that same return
> address.

Why does perf_arch_fetch_caller_regs() do that?

Compare with kunwind_init_from_caller(), which does:

| /*
|  * Start an unwind from a caller.
|  *
|  * The unwind will begin at the caller of whichever function this is inlined
|  * into.
|  *
|  * The function which invokes this must be noinline.
|  */
| static __always_inline void
| kunwind_init_from_caller(struct kunwind_state *state)
| {
|         kunwind_init(state, current);
| 
|         state->common.fp = (unsigned long)__builtin_frame_address(1);
|         state->common.pc = (unsigned long)__builtin_return_address(0);
|         state->source = KUNWIND_SOURCE_CALLER;
| }

Note the use of __builtin_frame_address(1) to get the function's caller. Note
also that doesn't create a synthetic pt_regs. We spent quite a while
deliberately removing synthetic instances of struct pt_regs (e.g. removing the
kretprobes trampoline), so adding a new instance with
perf_arch_fetch_caller_regs() was a mistake.

From a scan I see that perf_arch_fetch_caller_regs() doesn't set regs->lr at
all, and it's relying on the current unwind behaviour where we skip the LR.

> The arm64 unwinder reports regs->pc and then unwinds from the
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
> Drop the second entry reported by the unwinder in
> perf_callchain_kernel() if it is the same as regs->pc.
> perf_arch_fetch_caller_regs() and the unwinder are not changed.
> 
> v3 [0] marked these regs with PSR_MODE_EL1t and skipped regs->pc in
> kunwind_stack_walk(). PSR_MODE_EL1t has architectural significance and
> can't be used as a marker, so the suggestion [1] was to filter out the
> duplicate in perf-specific code instead.
> 
>   [0] https://lore.kernel.org/bpf/20261201230247.73877-2-andrii@kernel.org/
>   [1] https://lore.kernel.org/bpf/ax7K9P47YsNEPQaO@willie-the-truck/
> 
> For regs saved on an exception, the first two entries are only the
> same if the interrupted instruction is the return address saved in the
> frame record at x29: a function that called itself from the same call
> site, interrupted at that return address. Such a sample loses one of
> the two identical entries.

For regs taken from an exception, we skip reporting the LR, which is a distinct
bug that's unsolvable without metadata from the compiler.

> 
> x86 had the same duplicate entry, fixed by commit 6d08340d1e35
> ("Revert "perf/x86: Always store regs->ip in perf_callchain_kernel()"").
> 
> Fixes: 5b09a094f2fb ("arm64: perf: Fix callchain parse error with kernel tracepoint events")
> Signed-off-by: Andrii Nakryiko <andrii@kernel.org>
> ---
>  arch/arm64/kernel/perf_callchain.c | 19 ++++++++++++++++++-
>  1 file changed, 18 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/arm64/kernel/perf_callchain.c b/arch/arm64/kernel/perf_callchain.c
> index 9b7f26b128b5..ddcf6830b132 100644
> --- a/arch/arm64/kernel/perf_callchain.c
> +++ b/arch/arm64/kernel/perf_callchain.c
> @@ -28,13 +28,30 @@ void perf_callchain_user(struct perf_callchain_entry_ctx *entry,
>  	arch_stack_walk_user(callchain_trace, entry, regs);
>  }
>  
> +struct kernel_callchain {
> +	struct perf_callchain_entry_ctx *entry;
> +	unsigned long leaf;
> +	unsigned int nr;
> +};
> +
> +static bool kernel_callchain_trace(void *data, unsigned long pc)
> +{
> +	struct kernel_callchain *kc = data;
> +
> +	if (kc->nr++ == 1 && pc == kc->leaf)
> +		return true;
> +	return callchain_trace(kc->entry, pc);
> +}

NAK. This is bodging over a bodge.

Either we can make perf_arch_fetch_caller_regs() use __builtin_frame_address(1)
for now, or we need to fix this properly and stop creating a synthetic pt_regs.

Mark.

> +
>  void perf_callchain_kernel(struct perf_callchain_entry_ctx *entry,
>  			   struct pt_regs *regs)
>  {
> +	struct kernel_callchain kc = { .entry = entry, .leaf = regs->pc };
> +
>  	if (perf_guest_state()) {
>  		/* We don't support guest os callchain now */
>  		return;
>  	}
>  
> -	arch_stack_walk(callchain_trace, entry, current, regs);
> +	arch_stack_walk(kernel_callchain_trace, &kc, current, regs);
>  }
> -- 
> 2.53.1-Meta
> 
