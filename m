Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255266;
	b=vsbBvqtU2YlkR1jzY6LS3/8lggkpOUi47N8C40KfomJjpXJSJQ87t+RqSUciPPqgDoMj
	 uOEcCPPiRBcl5M8POU5LIy4+Ud6Yf7PAWPsNKeTGlH+b7CgUYCTPj4m4uqg48pVFqTKCf
	 l6am/REna70/72fAJi2oWf9wJhw5unEij/yIMqlfdkEVbgXYi2mv0yzHnZdX9M7YrgSD9
	 UwLsqmkSPBT89saeNIr16iKcyimfFMArmQSDf6Rqym5GZ7qBpoWiuazcAy4XKrIB65lO4
	 B3tAdxAG17sXoFMLI9T7s6VGGzySvFFbqPYj0Q5Rh6oXetOTnkrjvIgYwH7AzrjkLrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255266;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+C8y1KQbiND+cGktl71taJng9O81nXrQ4DbGWLBZyZw=;
	b=fe7Gd0qm+tEAfJxTbks1bsvWgQp+ysqZp+IYuj5m1m9+JMYAUekpzLh5OGwGSCY/QQav
	 G14flhQ6bFjZsKrJYrIWlaYid+2Wy2ay2/1/0w0KTMgGZwi5QUdCIS/ahigtX2ukdMRRm
	 SdUnfXgSxh+PBqqKdHxAz0LZp0G0Fi5bH6cz71P7BBd89ZZrr/m6Z+1/VBf6rTiQi4RPK
	 PRm7NQiQXNOWg2xOvgeEZETfhjE9owGpJD8NW6ODJMfG2qcKGXMpBBRCPxopNeEv5lfv0
	 NHXX6BV3MJTPOEd0NwKEtPJHZnFSvF6CAQqTY8H3YS6yMqoJuh0QMck2K8mJSozbg9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jPGc8Flj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C97D0606A32E
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 13:34:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jPGc8Flj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88B4B1F01564;
	Mon, 14 Dec 2026 13:34:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797255266;
	bh=+C8y1KQbiND+cGktl71taJng9O81nXrQ4DbGWLBZyZw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jPGc8FljNNIepxFdTb9dY3QYaOeM2dC0mFXmP7Na0tj1wAcy5xR+KZUpAoG9IR3ly
	 5JcgDwiHVYpzEiLdsuKnQiswgzQrQN6OjNdS96xE4NlwdEHl1fLwJyqryvCu+Xbz1v
	 f6Mic7BGI7g4Kf9NvV1pwE9WbbPw4WWlhuQRYA/5eDs3mZy2MB3xS+T1JG5XeAavRH
	 QG/uIESKyWeMg3nebyrWt9rO8PypaD/0B4IhVhSCaGuEmnRLkBlo0Lr0cfo7IW2Pyc
	 RkhcPuxROEAUh548bB/nQdqlGF3tgNRrMqCXyD5JiiS4+oUyePb8BDG11X2TTqp72F
	 GWq/UhmJRwRjg==
Message-ID: <sashiko-outbox-268611@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/5] arm64: hw_breakpoint: End the step-over when its
 instruction completes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Keno Fischer" <keno@chroniton.ai>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214-arm64-hwbp-stepover-v1-4-2f2edb5d42d7@chroniton.ai>
References: <20261214-arm64-hwbp-stepover-v1-0-2f2edb5d42d7@chroniton.ai>
 <20261214-arm64-hwbp-stepover-v1-4-2f2edb5d42d7@chroniton.ai>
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
Date: Mon, 14 Dec 2026 13:34:26 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] arm64: hw_breakpoint_step_completed() masks only IRQs instead
  of DAIF
- [Low] arm64: user_fastforward_single_step() omits TIF_SINGLESTEP guard
- [Low] arm64: user_fastforward_single_step() leaves DBG_SPSR_SS set on
  perf step
--

commit f9343fdecde4a7ad68c486e81ae0bb7def16ea1d
Author: Keno Fischer <keno@chroniton.ai>

arm64: hw_breakpoint: End the step-over when its instruction completes

This commit adds hw_breakpoint_step_completed() to re-enable suspended
hardware breakpoints and watchpoints as soon as a single-stepped
instruction completes via syscall exit, signal delivery, or kernel
instruction emulation, rather than waiting for the single-step trap.

[ ... ]

> diff --git a/arch/arm64/kernel/debug-monitors.c b/arch/arm64/kernel/debug=
-monitors.c
> index e271fbac5f827..2223991389025 100644
> --- a/arch/arm64/kernel/debug-monitors.c
> +++ b/arch/arm64/kernel/debug-monitors.c
> @@ -327,6 +327,8 @@ NOKPROBE_SYMBOL(user_rewind_single_step);
> =20
>  void user_fastforward_single_step(struct task_struct *task)
>  {
> +	hw_breakpoint_step_completed(task);

[Severity: Low]
Should hw_breakpoint_step_completed() be guarded by TIF_SINGLESTEP here,
matching syscall_trace_exit() and arch_do_signal_or_restart()?

user_fastforward_single_step() runs on every trapped or emulated EL0
instruction via arm64_skip_faulting_instruction() and do_el0_mops().
Calling hw_breakpoint_step_completed() unconditionally adds an IRQ
save/restore and a cold task->thread.debug load for non-stepping tasks.

Under CONFIG_ARM64_PSEUDO_NMI, that IRQ restore writes SYS_ICC_PMR_EL1
and executes pmr_sync().  Since bps_disabled and wps_disabled can only be
set while TIF_SINGLESTEP is set, guarding the call avoids this overhead.

> +
>  	if (test_tsk_thread_flag(task, TIF_SINGLESTEP))
>  		clear_regs_spsr_ss(task_pt_regs(task));
>  }

[Severity: Low]
Can this ordering leave DBG_SPSR_SS set in regs->pstate after a perf-only
step-over on an emulated instruction?

When a perf breakpoint or watchpoint step-over traps into
arm64_skip_faulting_instruction(), finish_user_step_over() calls
user_disable_single_step(), clearing TIF_SINGLESTEP without clearing
DBG_SPSR_SS.  The check that follows then skips clear_regs_spsr_ss().

On an AArch32 compat task, DBG_SPSR_SS aliases COMPAT_PSR_DIT_BIT, so a
signal delivered on exit from the trap has pstate_to_compat_psr() write a
spurious COMPAT_PSR_DIT_BIT into uc_mcontext.arm_cpsr, which sigreturn
turns into PSR_AA32_DIT_BIT.  Clearing DBG_SPSR_SS first avoids this.

> diff --git a/arch/arm64/kernel/hw_breakpoint.c b/arch/arm64/kernel/hw_bre=
akpoint.c
> index 91b2967c71e00..e2b5acb72ec5b 100644
> --- a/arch/arm64/kernel/hw_breakpoint.c
> +++ b/arch/arm64/kernel/hw_breakpoint.c
> @@ -908,6 +908,26 @@ static bool finish_user_step_over(struct task_struct=
 *task)
>  }
>  NOKPROBE_SYMBOL(finish_user_step_over);
> =20
> +/*
> + * @task's single-stepped instruction has completed without the step
> + * exception having been taken: an SVC, an instruction the kernel emulat=
ed,
> + * or one after which an interrupt was taken first.
> + * Re-arm the break-/watchpoints.
> + * Returns true if the step was only to step over a breakpoint or watchp=
oint.
> + */
> +bool hw_breakpoint_step_completed(struct task_struct *task)
> +{
> +	unsigned long flags;
> +	bool step_only;
> +
> +	local_irq_save(flags);
> +	step_only =3D finish_user_step_over(task);
> +	local_irq_restore(flags);
> +
> +	return step_only;
> +}
> +NOKPROBE_SYMBOL(hw_breakpoint_step_completed);

[Severity: Medium]
Does local_irq_save() leave debug exceptions unmasked while
finish_user_step_over() updates debug_info and calls
toggle_bp_registers()?

All callers run in process context with DAIF.D clear, and local_irq_save()
masks only I and F (or raises ICC_PMR_EL1 under CONFIG_ARM64_PSEUDO_NMI).
toggle_bp_registers() requires debug exceptions masked; otherwise an EL1
watchpoint on the same CPU can nest into the update:

hw_breakpoint_step_completed()
  local_irq_save()
  finish_user_step_over()
    debug_info->wps_disabled =3D 0
    toggle_bp_registers(AARCH64_DBG_REG_WCR, DBG_ACTIVE_EL0, 1)
    <EL1 watchpoint>
      do_watchpoint()
        toggle_bp_registers(AARCH64_DBG_REG_WCR, DBG_ACTIVE_EL0, 0)
        ...  <-- races with RMW of DBGWCR registers

This can corrupt the hardware breakpoint or watchpoint enable state.
Using local_daif_save() and local_daif_restore(), as sibling callers like
hw_breakpoint_thread_switch() do, closes the window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-arm64-hwbp=
-stepover-v1-0-2f2edb5d42d7@chroniton.ai?part=3D4
