Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798139950;
	b=agmd8o4uYoFhiCpq111alHEjXsPUe8/IA4LY3hosNQcQCF+uAZqsPePfcI2rqb/aa7VT
	 LHfrhzeQhzqQSzuYpg9063SPaT+n/HW0sTeaSxP++wCjQjc3tki91/hRGfXUynl5EBebx
	 SUeodLK3IWtfJrOsoh9IMbdCzH/SlqSVA1U5RMFcSZdpg6uapJ46CvUaEmOSd1qNh9fLn
	 6PrNJhdp63kVRq5xZr2upv4rm12LdHDOTHdMIkRXn78rV4zEUsZLeA07FemT+Ru3rqpO5
	 jqewt13Gztn4X9Nw0cWbT1cZYKCEN82E8rvrijmpabnhyY5t2xFo4F9r4SfqV2WHNgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798139950;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nZZ6tbWK+o1wbmyepdlGtOrqg1PQKx2lUkqoyW+Ils8=;
	b=0/gw8x9Dia/4ooAu5PmXhn95W6cnkk41VWN8lzNvi3IbLovnbQy2R4L82XupOYj9+WFD
	 VU+UTpWXV0nopADbQ+8cXp9EVn1E4jfD7pzryGBxrB6mlQcra+oWwCFHC1wfAL4/3j/vE
	 7Z3UkeLLcR2CGaW95k/WzOXdhngejRQdTdN8ymPrk0XT0m9lsDOqq9/vww6cr+OszVja4
	 sCocthx4qbRHUoBsA5so7P/nkENKlZqeEw2lmCuRSAGh1pHrAAbikfBWRaumgzeki2c38
	 O3WBWLjm4ybdeTbfSgd7UFkTIlnRoFDKIKr6a7oBLk/InvHitcYyfOEl+jGZWnFhCtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XtQ59Ctd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75540606A31A;
	Thu, 24 Dec 2026 19:19:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XtQ59Ctd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5F201F000DA;
	Thu, 24 Dec 2026 19:19:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798139950;
	bh=nZZ6tbWK+o1wbmyepdlGtOrqg1PQKx2lUkqoyW+Ils8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XtQ59CtdGdtPeiYFQj4JyYlmMpVysWII2QhbHepqkKWJBpzXnaQLUGZlxHdnmlXNX
	 2XFxmExqIFGLQTiY6+jS/Lp0aLc5g8lUJTH5LuUi0pSR0lIVbV63PnmvQFUysmYH2b
	 yAZPEUZjMWo/INedcHyyKRRpfDPuf34bGNMfgRbO9Aj73s0AdfjiAkxQV3La8a6ZSj
	 yvm9ieOPPvWiiKgUKv9rgy3BslKcTW16f0uq4ONR0GVOjrIsOsqczjXCJp9crNMTzK
	 O5ETvsY4OGDEPj6b81V4AOUrQqyy1NPOp0cfxKOzZ263c0IEMiZ7XjWKkklECPdlS8
	 N3U9fMxZRcERQ==
Message-ID: <sashiko-outbox-287647@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 15/33] MIPS: send the ptrace FCSR SIGFPE on return to
 user mode
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGjDqW8gTGVicnVu?= <theo.lebrun@bootlin.com>
Cc: linux-rt-devel@lists.linux.dev, linux-perf-users@vger.kernel.org, linux-gpio@vger.kernel.org, kvm@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261224-rt-mips-preempt-rt-v2-15-be8ce9341ef3@bootlin.com>
References: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com>
 <20261224-rt-mips-preempt-rt-v2-15-be8ce9341ef3@bootlin.com>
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
Date: Thu, 24 Dec 2026 19:19:09 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mips: deferred FCSR SIGFPE breaks syscall-entry ptrace stops
- [Medium] mips: do_signal() FCSR loop breaks synchronous SIGFPE
  priority
- [Medium] mips: unconditional atomic clear in send_fcr31_sig() hot
  paths
--

commit 1487fd3959e6b1755665dad3e154092be32938a9
Author: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>

MIPS: send the ptrace FCSR SIGFPE on return to user mode

This commit moves the ptrace FCSR SIGFPE check out of switch_to() into
do_notify_resume() and do_signal(), using a new TIF_FCSR_SIGFPE thread flag
set by ptrace_setfcr31().

> diff --git a/arch/mips/kernel/ptrace.c b/arch/mips/kernel/ptrace.c
> index 17dc7249b8cac..384521e074f56 100644
> --- a/arch/mips/kernel/ptrace.c
> +++ b/arch/mips/kernel/ptrace.c

[ ... ]

> @@ -354,6 +354,9 @@ static void ptrace_setfcr31(struct task_struct *child=
, u32 value)
>  	fcr31 =3D child->thread.fpu.fcr31;
>  	mask =3D boot_cpu_data.fpu_msk31;
>  	child->thread.fpu.fcr31 =3D (value & ~mask) | (fcr31 & mask);
> +
> +	if (mask_fcr31_x(child->thread.fpu.fcr31))
> +		set_tsk_thread_flag(child, TIF_FCSR_SIGFPE);
>  }

[Severity: Medium]
Does deferring SIGFPE until return to user mode regress tracers that write
FCSR during a syscall-entry stop?

Previously, __sanitize_fcr31() ran in switch_to() as soon as the tracee woke
from ptrace_stop(), queueing SIGFPE and setting TIF_SIGPENDING before the
syscall executed.  Now syscall_trace_enter() proceeds into the syscall with
TIF_SIGPENDING unset and the unmasked Cause bits still in thread.fpu.fcr31.

Interruptible blocking syscalls like pause() then sleep instead of returning
immediately to deliver SIGFPE.  In addition, sigreturn() (via
copy_fp_from_sigcontext()) and execve() (via mips_set_personality_nan())
overwrite thread.fpu.fcr31 before do_notify_resume() runs, causing
send_fcr31_sig() to see no pending Cause bits and silently drop SIGFPE.

[ ... ]

> diff --git a/arch/mips/kernel/signal.c b/arch/mips/kernel/signal.c
> index 4a10f18a88060..388cb226456c3 100644
> --- a/arch/mips/kernel/signal.c
> +++ b/arch/mips/kernel/signal.c

[ ... ]

> @@ -861,11 +862,37 @@ static void handle_signal(struct ksignal *ksig, str=
uct pt_regs *regs)
>  	signal_setup_done(ret, ksig, 0);
>  }
> =20
> +static bool send_fcr31_sig(struct pt_regs *regs)
> +{
> +#ifdef CONFIG_MIPS_FP_SUPPORT
> +	unsigned long fcr31;
> +
> +	if (!test_and_clear_thread_flag(TIF_FCSR_SIGFPE))
> +		return false;
> +
> +	fcr31 =3D mask_fcr31_x(current->thread.fpu.fcr31);
> +	if (!fcr31)
> +		return false;
> +
> +	current->thread.fpu.fcr31 &=3D ~fcr31;
> +	force_fcr31_sig(fcr31, (void __user *)regs->cp0_epc, current);
> +	return true;
> +#else
> +	return false;
> +#endif
> +}

[Severity: Medium]
Can send_fcr31_sig() check TIF_FCSR_SIGFPE with a plain read before calling
test_and_clear_thread_flag()?

On MIPS, test_and_clear_bit() runs an unconditional LL/SC RMW with two memo=
ry
barriers (or IRQ save/restore without LL/SC) even when the bit is clear.
Because do_notify_resume() and do_signal() both call send_fcr31_sig()
unconditionally, every signal or notify-resume return pays this cost.

Returning early on likely(!test_thread_flag(TIF_FCSR_SIGFPE)) and gating the
do_notify_resume() call on thread_info_flags & _TIF_FCSR_SIGFPE avoids the
atomic RMW on the common path.

>  static void do_signal(struct pt_regs *regs)
>  {
>  	struct ksignal ksig;
> +	bool signr;
> =20
> -	if (get_signal(&ksig)) {
> +	/* A tracer may write FCSR while get_signal() is stopped. */
> +	do {
> +		signr =3D get_signal(&ksig);
> +	} while (send_fcr31_sig(regs) && !signr);
> +
> +	if (signr) {
>  		/* Whee!  Actually deliver the signal.	*/
>  		handle_signal(&ksig, regs);
>  		return;

[Severity: Medium]
Will calling send_fcr31_sig() only after get_signal() returns break
synchronous SIGFPE priority?

Inside get_signal(), stops in do_jobctl_trap(), do_signal_stop(), or a
suppressed ptrace_signal() loop internally without returning to do_signal().
Previously, __sanitize_fcr31() in switch_to() queued SIGFPE on wakeup so
dequeue_synchronous_signal() picked it ahead of other pending signals.

With this change, another pending signal is dequeued first: a handled signal
runs ahead of SIGFPE (nesting SIGFPE on top of its handler or blocking it v=
ia
sa_mask), and a fatal signal exits the task before send_fcr31_sig() runs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-rt-mips-pr=
eempt-rt-v2-0-be8ce9341ef3@bootlin.com?part=3D15
