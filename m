Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256014;
	b=S+fJL68WD4UpAr44Ay8nLsdPqto48RIZAs9VUtH7Uv8l0U1QmRbZdRVsgXtSqF4bgKJ0
	 OHECuTzwqsILYozRmrdNtz+gKPcE+XiNhshlnDqmNHpKiopspP9dmykJRLXVtH3PpedXy
	 z/pKjvQ3/D5ZGBxi9mL0mFPVfVEQ7xNBOaWDVNCfsWa9TS6TfePXelcyR1AEy319AHoK2
	 YepaImAx2J7fZsjk5LnzBvR7PJr8BKruEzEcs2FfsbnPrUEd5BTcQpigyOzWLfBr27XCu
	 jF3G3I2xysWXEVpo4qJgbXPUENvXoF0cb3Vy0rVLSOBujnyT3cg5QcYh5SEUFovSlTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256014;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EQZkbPhn1SAsjkSc8otZpFTDebGDcwhSsiziSeqkKu8=;
	b=z9yJfJYWzJzMvHQeRGhSL1pfLNkZv9m5hMZfdb4W5gddGWr3qvCiIkzcEgpHF09PTndZ
	 j2EZRBVAuGdG0JjvQuS7fLb7myBrvv0kYwOe+qq1pTKYKhlNn6YIC2DjlW/WxRQZDRO26
	 rREqXu7q+c7bcOM/THDCRCNbjgfz+51fGe4uFZXyY4abkmLB0cfAQQzmyyucnel9Cd/kk
	 2xcp+EEdZY+aR3//3TGrSbRhGEiA+aZxr/pfcJseFsh+C87bDwNj50yQJTU6x6rojQSIJ
	 z0qKcungCQfhV4rVas31awjy2KPVP/445+WL9Z9z8q68/DJMwKcW0nmQjx+85ZE9RPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lOR/Svky";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7BAC606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 13:46:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lOR/Svky
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 619631F00936;
	Mon, 14 Dec 2026 13:46:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797256014;
	bh=EQZkbPhn1SAsjkSc8otZpFTDebGDcwhSsiziSeqkKu8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lOR/Svky9n0nImtD9iHD09uDBtFze98hUFUcmZl1lEjIi89peJ3giJzJG/j1pEtaT
	 ZFQWBIjlrB9xKLjTzw5M0A+qHkZGTzjZ/6jbN47DbaZprC6+b4jUTJ4eiIsOMqafUg
	 ODLdZcguJax0toASICUgbJ5FrHA89pyg+xMUW9BzELdKqOyl4p4Zd1BZKFbolC0MqK
	 NOAi6d5QhurFmppKdYu7RYRLoq+xCQ52UjGX8JjlO/i37BAsT2CwwgFUBjzoYqJFcS
	 sjM79mw5q55tpmjhFzfuySpj/UjMS6IsfIdIHD7MyS6Z3AKQdTPTMwQVTM13X/WVf7
	 rNRIbd2ds8ZvQ==
Message-ID: <sashiko-outbox-268638@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/5] arm64: hw_breakpoint: Fix ptrace/perf single-step
 sharing state machine
Reply-To: sashiko-reviews@lists.linux.dev
To: "Keno Fischer" <keno@chroniton.ai>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214-arm64-hwbp-stepover-v1-5-2f2edb5d42d7@chroniton.ai>
References: <20261214-arm64-hwbp-stepover-v1-0-2f2edb5d42d7@chroniton.ai>
 <20261214-arm64-hwbp-stepover-v1-5-2f2edb5d42d7@chroniton.ai>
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
Date: Mon, 14 Dec 2026 13:46:54 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: hw_breakpoint_step_completed() leaves debug exceptions
  unmasked
- [Medium] arm64: user_enable_single_step() skips set_regs_spsr_ss() on
  perf step-over
--

commit 2a56760d3cfc14e2c4a9eaca91fab95c53e51153
Author: Keno Fischer <keno@chroniton.ai>

arm64: hw_breakpoint: Fix ptrace/perf single-step sharing state machine

This commit tracks whether a hardware breakpoint or watchpoint step-over
is also a user single-step, preventing ptrace from cancelling an active
step-over or missing a requested single-step.

> diff --git a/arch/arm64/kernel/debug-monitors.c b/arch/arm64/kernel/debug=
-monitors.c
> index 2223991389025..f17dad067b19f 100644
> --- a/arch/arm64/kernel/debug-monitors.c
> +++ b/arch/arm64/kernel/debug-monitors.c
> @@ -382,13 +382,23 @@ void user_enable_single_step(struct task_struct *ta=
sk)
>  {
>  	struct thread_info *ti =3D task_thread_info(task);
> =20
> -	if (!test_and_set_ti_thread_flag(ti, TIF_SINGLESTEP))
> +	if (!test_and_set_ti_thread_flag(ti, TIF_SINGLESTEP)) {
>  		set_regs_spsr_ss(task_pt_regs(task));
> +	} else if (hw_breakpoint_step_only(task)) {
> +		/*
> +		 * We were already stepping over a hardware
> +		 * break/watchpoint. The handling for that runs
> +		 * first, so it needs to know that we also want this
> +		 * single step.
> +		 */
> +		hw_breakpoint_step_set_user(task, true);
> +	}
>  }

[Severity: Medium]
Should the hw_breakpoint_step_only() branch also call
set_regs_spsr_ss(task_pt_regs(task))?

If a perf breakpoint hits an execve SVC under PTRACE_O_TRACEEXEC,
do_breakpoint() sets bps_disabled and TIF_SINGLESTEP.
start_thread_common() then clears DBG_SPSR_SS before exec_binprm() stops
at PTRACE_EVENT_EXEC.

Resuming from that stop with PTRACE_SINGLESTEP enters this branch and
leaves DBG_SPSR_SS clear.  syscall_trace_exit() then clears bps_disabled
via hw_breakpoint_step_completed() and queues the syscall-exit SIGTRAP.

On the next PTRACE_SINGLESTEP, TIF_SINGLESTEP is already set and
hw_breakpoint_step_only() is false, so DBG_SPSR_SS stays 0.  Returning to
EL0 immediately raises a spurious el0_softstp SIGTRAP at the same PC
without executing the instruction.

Calling set_regs_spsr_ss(task_pt_regs(task)) here is a no-op when
DBG_SPSR_SS is already set and matches the non-breakpoint path
mid-syscall.

[ ... ]

> diff --git a/arch/arm64/kernel/hw_breakpoint.c b/arch/arm64/kernel/hw_bre=
akpoint.c
> index e2b5acb72ec5b..d60d1e65d7af9 100644
> --- a/arch/arm64/kernel/hw_breakpoint.c
> +++ b/arch/arm64/kernel/hw_breakpoint.c

[ ... ]

> @@ -898,8 +898,8 @@ static bool finish_user_step_over(struct task_struct =
*task)
>  	if (!stepping_over)
>  		return false;
> =20
> -	if (debug_info->suspended_step) {
> -		debug_info->suspended_step =3D 0;
> +	if (debug_info->also_user_step) {
> +		debug_info->also_user_step =3D 0;
>  		return false;
>  	}

[Severity: Medium]
Does hw_breakpoint_step_completed() (added in commit "arm64:
hw_breakpoint: End the step-over when its instruction completes") leave
debug exceptions unmasked when calling finish_user_step_over()?

arch/arm64/kernel/hw_breakpoint.c:hw_breakpoint_step_completed() {
	local_irq_save(flags);
	step_only =3D finish_user_step_over(task);
	local_irq_restore(flags);
}

local_irq_save() leaves PSTATE.D unmasked, whereas finish_user_step_over()
calls toggle_bp_registers() to re-enable EL0 BCR/WCR registers, which
requires debug exceptions to be masked as in commit c889894af777
("arm64/debug: mask debug exceptions when called from common code").

hw_breakpoint_step_completed()
  local_irq_save(flags)
  finish_user_step_over(current)
    debug_info->wps_disabled =3D 0
    toggle_bp_registers(..., DBG_ACTIVE_EL0, 1)
    <EL1 watchpoint>
      do_watchpoint()
        toggle_bp_registers(..., DBG_ACTIVE_EL0, 0)  <-- races on WCR

If an EL1 watchpoint or breakpoint fires here, do_watchpoint() disables
EL0 watchpoints and races with the interrupted read-modify-write of the
debug control registers and debug_info->wps_disabled.  Using
local_daif_save() and local_daif_restore() would mask debug exceptions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-arm64-hwbp=
-stepover-v1-0-2f2edb5d42d7@chroniton.ai?part=3D5
