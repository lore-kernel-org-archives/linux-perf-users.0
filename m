Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443851;
	b=yrIz8TlEYgJdTujzC0NawsKCtwUaTNHdIBfd6I9liDtkR3i5KzBCrApgSa9VBu35E7W5
	 8i1mDw9JvdbFmYElfw/pajmwKB326IHan4lGBIwTH+kVaBppDySKyNYZCl3Fv37EaseSV
	 kpgmyNL0CNkb3Vv2s0mBZDxwjAAcT6oYX9j3otUqyNSGc7pSHu34bqo55P+m1/zxvbkLm
	 mzK+rWeAg09H5SOra9uo+yqQbYtPtAJnKrsueoIlObnGWg1bVkYY/ncpvGs89VU4hGDCY
	 Dk4A18/D+DGmbXcJGVN2Rk8H4afmMEDubMyQxDGeVOglNX7+avLuNA14DnoV8919w6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443851;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TUBMm04rEY9XIzKOTiS+RaOJ1FERX9XRsc8KeQjFFvk=;
	b=qwaVCi7OaRBFCpUmAz0lm1aZOb/dQ63LJ21Tnh+OLq7OA+UNNWJ84XS2lJnakSB8SfMu
	 S5tA9sHtP5hDVpz0HYyC/dVS+iWFObgRtese5uEFOP8O6o0NMQQw1Jd/6tAV40Yix0vBe
	 LTPe4YcbN/GZqsHdi4QDyaHu5CeZy6I40Rb9G672qoE3FFkuJ3Ayr2Y1W5mRPGK1L5Ezx
	 87FaHO6Kon9cMf53aE6tNK8uVFyO9VCUhFLmWtdKLbr5u94gWOjnJeH6IyvuRcL0Va1L5
	 P2fUZMzAKHF0MxKNvldkPqVPiXUJz0DCmZibbRqoS7n6sYM6xRB73z21v1BUbhDuglA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oPv+94VI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FC80606A68A
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 17:57:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oPv+94VI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 183AB1F00936;
	Wed, 16 Dec 2026 17:57:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797443851;
	bh=TUBMm04rEY9XIzKOTiS+RaOJ1FERX9XRsc8KeQjFFvk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oPv+94VIFzLng73j6cliYyeg9/3zIsclX3qVwdYHeG/oL/q5qj08XdwDU1cLBoSYX
	 6GH8C7G8k57yJJBaQq4amCqSYE2q6OVMpok0vSmgzYELu4OmnYpkH6XcStg52/N1dC
	 BQfER7XlxQOLxBRvIxMp3EgKroNQ7DZUCOHxVpx1teo5LdQGs/9zHh71EBzFMMVVZK
	 g/ArOiI+DjzLy9tk+h+/kjQ70ut/Bb67YethncS0XPw6gfqohZ7x43B4c7mYCeKT1w
	 GA9v7JInAjMJ5TSH/6G9uXakudFbiJ/ef87LQcGFYIup8hBJi143m+AFO4yq3hdgO+
	 0sEl7KPT6QfEQ==
Message-ID: <sashiko-outbox-273620@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH V2 05/14] perf/x86/intel/pt: Do not restore tracing
 after VMXOFF if it was stopped
Reply-To: sashiko-reviews@lists.linux.dev
To: "Adrian Hunter" <adrian.hunter@intel.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261216173958.102826-6-adrian.hunter@intel.com>
References: <20261216173958.102826-1-adrian.hunter@intel.com>
 <20261216173958.102826-6-adrian.hunter@intel.com>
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
Date: Wed, 16 Dec 2026 17:57:30 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] perf/x86/intel/pt: rollback in intel_pt_handle_vmx() races
  with aux_resume
- [Medium] perf/x86/intel/pt: intel_pt_handle_vmx() rollback leaves
  RTIT_STATUS dirty
- [Low] perf/x86/intel/pt: missing Fixes tag for ee368428aac9
- [Low] perf/x86/intel/pt: double read of aux_config in
  intel_pt_handle_vmx()
--

commit c228a0156467272a6ef62641b4d3aacbf6365638
Author: Adrian Hunter <adrian.hunter@intel.com>

> perf/x86/intel/pt: Do not restore tracing after VMXOFF if it was stopped
>
> On CPUs that do not support Intel PT in VMX operation, VMXON turns
> tracing off.  After VMXOFF, intel_pt_handle_vmx() turns it back on,
> whenever an AUX transaction is open, by writing the event's control
> value, event->hw.aux_config, to IA32_RTIT_CTL.  But that can turn
> tracing on when it should stay off:
>
>   - aux_config is not the only thing that decides whether tracing
>     should be on.  Its trace enable bit can still be set while the
>     event is paused, for example because it was opened with
>     aux_start_paused, or stopped, for example by a throttle that raced
>     with tracing being started.
>
>   - An NMI can stop or pause the event after intel_pt_handle_vmx() has
>     read aux_config but before it has written it.
>
> So turn tracing back on only if aux_config has it enabled and the event
> is neither stopped nor paused.  After turning it on, check again, and
> turn it off if an NMI has stopped or paused the event in the meantime.
> Tracing can then run only briefly, for a few instructions plus any NMI
> that arrives in between.  As with the similar check in
> pt_config_start(), that brief tracing can leave the cached output
> position out of date, so invalidate it in the same way.
>
> Also read pt->handle.event with READ_ONCE(), because an NMI can clear
> it.
>
> Fixes: 08c7454ceb94 ("perf/x86/intel/pt: Add support for pause / resume")
> Fixes: 9734e25fbf5a ("perf: Fix the throttle logic for a group")
> Signed-off-by: Adrian Hunter <adrian.hunter@intel.com>
> Cc: stable@vger.kernel.org

[Severity: Low]
Should this also include:

  Fixes: ee368428aac9 ("perf/x86/intel/pt: Handle VMX better")

That commit introduced both the plain pt->handle.event load and the
unconditional MSR_IA32_RTIT_CTL write in intel_pt_handle_vmx().  Even
before pause/resume and group throttling, a PT PMI that failed to restart
in intel_pt_interrupt() could race with intel_pt_handle_vmx(0) and have
tracing re-enabled after the AUX transaction had ended.

> diff --git a/arch/x86/events/intel/pt.c b/arch/x86/events/intel/pt.c
> index 51b96af3b52ac..a2386f62fabca 100644
> --- a/arch/x86/events/intel/pt.c
> +++ b/arch/x86/events/intel/pt.c
> @@ -1590,6 +1590,13 @@ void intel_pt_interrupt(void)
>  	}
>  }
> =20
> +static bool pt_event_should_trace(struct perf_event *event)
> +{
> +	return (READ_ONCE(event->hw.aux_config) & RTIT_CTL_TRACEEN) &&
> +	       !(READ_ONCE(event->hw.state) & PERF_HES_STOPPED) &&
> +	       !READ_ONCE(event->hw.aux_paused);
> +}
> +
>  void intel_pt_handle_vmx(int on)
>  {
>  	struct pt *pt =3D this_cpu_ptr(&pt_ctx);

[ ... ]

>  	/* Turn PTs back on */
> -	if (!on && event)
> -		wrmsrq(MSR_IA32_RTIT_CTL, event->hw.aux_config);
> +	if (!on && event && pt_event_should_trace(event)) {
> +		u64 ctl =3D READ_ONCE(event->hw.aux_config);
> +
> +		wrmsrq(MSR_IA32_RTIT_CTL, ctl);

[Severity: Low]
Can reading event->hw.aux_config twice allow intel_pt_handle_vmx(0) to
disable a resumed event?

intel_pt_handle_vmx(0)
  WRITE_ONCE(pt->vmx_on, 0)
  pt_event_should_trace(event)          /* aux_config TraceEn=3D1 */
  <NMI: aux_pause>
    pt_config_stop(event)               /* aux_paused=3D1, TraceEn=3D0 */
  ctl =3D READ_ONCE(event->hw.aux_config) /* loads TraceEn=3D0 */
  <NMI: aux_resume>
    pt_config_start(event)              /* aux_paused=3D0, TraceEn=3D1 */
  wrmsrq(MSR_IA32_RTIT_CTL, ctl)        /* <-- writes TraceEn=3D0 */

Because the second NMI cleared aux_paused and restored RTIT_CTL_TRACEEN in
event->hw.aux_config, the follow-up pt_event_should_trace() check passes
while hardware tracing stays off, silently dropping trace until the event
is restarted.  Reading aux_config once and validating that same value
avoids writing a stale value with TraceEn cleared.

> +		/* An NMI may have stopped or paused tracing before the wrmsr */
> +		if (!pt_event_should_trace(event)) {
> +			wrmsrq(MSR_IA32_RTIT_CTL, ctl & ~RTIT_CTL_TRACEEN);

[Severity: Medium]
Can the rollback path race with aux_resume and permanently disable tracing?

Unlike pt_config_start(), intel_pt_handle_vmx(0) runs with pause_allowed
and resume_allowed set and post-checks non-monotonic aux_paused and
aux_config state.  If a sibling msr:write_msr tracepoint has aux_resume
set (or a second NMI arrives), it can run right after the hardware wrmsr:

intel_pt_handle_vmx(0)
  ctl =3D READ_ONCE(event->hw.aux_config) /* TraceEn=3D1 */
  <NMI: aux_pause>
    pt_config_stop(event)               /* aux_paused=3D1, cfg TraceEn=3D0 =
*/
  wrmsrq(MSR_IA32_RTIT_CTL, ctl)        /* TraceEn=3D1, TRIGGEREN=3D1 */
    do_trace_write_msr()                /* or NMI: aux_resume */
      __perf_event_aux_pause(event, 0)  /* aux_paused=3D0 */
        pt_event_start(..., RESUME)     /* TRIGGEREN=3D1, skips start */
  if (!pt_event_should_trace(event))    /* true: cfg TraceEn=3D0 */
    wrmsrq(..., ctl & ~RTIT_CTL_TRACEEN) /* <-- disables tracing */

Because RTIT_STATUS_TRIGGEREN is already set by the first wrmsrq(),
pt_event_start(PERF_EF_RESUME) skips pt_config_start() and leaves
RTIT_CTL_TRACEEN clear in aux_config, so the rollback turns tracing off.
The same happens if an aux_resume NMI arrives between the post-check and
the rollback wrmsrq().  With aux_paused cleared to 0, later aux_resume
triggers become no-ops in __perf_event_aux_pause() and tracing stays off.

> +			pt_invalidate_output_msrs(pt);
> +		}
> +	}

[Severity: Medium]
Does the rollback leave stale RTIT_STATUS_STOPPED or RTIT_STATUS_ERROR bits
in MSR_IA32_RTIT_STATUS?

If an NMI stops the event near a STOP-marked ToPA boundary (for example on
single-entry ToPA CPUs like Broadwell) just before the first wrmsrq(), the
hardware output MSRs still point at that boundary while pt->handle.event is
NULL or pt->handle_nmi is 0.  The brief tracing window can latch
RTIT_STATUS_STOPPED or RTIT_STATUS_ERROR with any resulting PMI dropped by
intel_pt_interrupt().

pt_invalidate_output_msrs() only resets the cached output base and mask,
and pt_config() only clears MSR_IA32_RTIT_STATUS when !event->hw.aux_config
on the event's first start.  Stale STOPPED or ERROR bits therefore persist
across restarts, suppressing packet generation, preventing PERF_EF_RESUME
from restarting tracing, and triggering spurious PERF_AUX_FLAG_TRUNCATED
flags on the next pt_handle_status().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216173958.1028=
26-1-adrian.hunter@intel.com?part=3D5
