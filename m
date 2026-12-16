Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444718;
	b=nxaFTnJ89kGhcuB/0gkTwdoE7faIrVwq369tVWcNvOFwm2WDWWj2aXq0Rn5msNRU18aR
	 odwcU7Eco1/5ZNa6pPAWdRojjJDEuPrDlZQVjZdIesXeUp5o1rrtoNhFIC5sTe41S/8tI
	 GYSrDI6EzuPgZxdS1raCRYQ25ZY3lvhTDqo28tff7/o64Dn6wRL3tvKEJHXQEu3IeQr8H
	 U00N0wwyEVB+hWlfhtJnZZjnUJRWYVMhDN2Xn2zcHsf+LHXme+b9TT5sry9WtX8OxZgQh
	 Mhu8eeUqmjXXpyRC1xIoWzTgwlEXbO9PoaywnJDeFgLFrDmZIVBD3qz/+kFbaWB+/kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444718;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NkW4CwtQrPzG0dgqrP7qV6Yc5LYWPr15a/d7KYnCG98=;
	b=4ImWbRaJ6hyq1LDOMubZqTj0gtTcMq2j1bgfwA7JtprsJu0nAScvRsnwEoBTM19/D8Fp
	 wgZi9LUvauQkz61PuuGxRfuv156su+jtmbF6JTX3Sxr6keBM0PyqCfKp9xOCgEtKzhIuH
	 BIUxup2gsWj+Rrx9w148jGzejWutFgcvAe26W3QSA3S/I5f34kw3liP5zKRTkwU7769L1
	 eWagOexOVHcV8yRFAhpst1QQcvOKWAe/VDsxHdPANBUAwgEfQg2F0kfYA7DVaXW1Uz1mv
	 QBK0PC3nIeOTDCQF/iuAD55CAjVsIbt3whNnHcjBRGJHrJFq8ZgumaJkPedahurvLbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RgiD9IS3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29AD7606A6AA
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 18:11:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RgiD9IS3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6C471F01566;
	Wed, 16 Dec 2026 18:11:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797444718;
	bh=NkW4CwtQrPzG0dgqrP7qV6Yc5LYWPr15a/d7KYnCG98=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RgiD9IS3A6OmZgZM1vCVjd+7xiddGgX+aiYDN/Cz16U/AaOLcG4mReiJIWLFhz2WK
	 YWci/zw9KxlOactTvEcvWQyvYuX3IdFCr3rnytFUlAzZfJLjFNuj+eqdpV+DVFxprh
	 ImPiMs2tUMPrcpKsKc7zIEBt9BrlIwWBRNQgwIwa2YT5tluVvV/a+f8bNsSNJcBCV+
	 FEC80dl4gnD0zCO96zglptCNMm63KvxgFPFHTnukqn7Ig0vHchYkJQbO17dXGoRja+
	 9cbFQ17PammaWc56t0BktTOePP5h6oMkmDQpNl9p/ooi2qQupiXq0BCs/jR/XX6myM
	 gmwsRbyoelnzQ==
Message-ID: <sashiko-outbox-273640@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH V2 13/14] perf/x86/intel/pt: Stop and restart the event
 across syscore suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Adrian Hunter" <adrian.hunter@intel.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261216173958.102826-14-adrian.hunter@intel.com>
References: <20261216173958.102826-1-adrian.hunter@intel.com>
 <20261216173958.102826-14-adrian.hunter@intel.com>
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
Date: Wed, 16 Dec 2026 18:11:56 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf/x86/intel/pt: NMI PMI and throttle race across
  pt_syscore suspend/resume
- [Medium] perf/x86/intel/pt: stale cached MSRs in pt_syscore_resume()
  without reset
--

commit 7e4de7f1e74fea5d6124d851c48ef65772b4616b
Author: Adrian Hunter <adrian.hunter@intel.com>

perf/x86/intel/pt: Stop and restart the event across syscore suspend

This commit adds syscore suspend and resume callbacks to stop an active
Intel PT event on the remaining online CPU before suspend and restart it
on resume so its MSRs are reprogrammed.

> diff --git a/arch/x86/events/intel/pt.c b/arch/x86/events/intel/pt.c
> index 41ef215ca4cbe..9e1311828ae9d 100644
> --- a/arch/x86/events/intel/pt.c
> +++ b/arch/x86/events/intel/pt.c

[ ... ]

> @@ -1978,6 +1979,54 @@ void intel_pt_reset_cpu_state(void)
>  	}
>  }
> =20
> +static struct perf_event *pt_suspended_event;
> +
> +/*
> + * For S3, hibernation and kexec jump, the CPU that stays online may los=
e its
> + * Intel PT MSRs. Stop its event while they are still valid, and start i=
t again
> + * on resume, after perf_restore_processor_state() has invalidated the c=
ached
> + * MSR values, so that the MSRs are reprogrammed.
> + */
> +static int pt_syscore_suspend(void *data)
> +{
> +	struct pt *pt =3D this_cpu_ptr(&pt_ctx);
> +	struct perf_event *event =3D READ_ONCE(pt->handle.event);
> +
> +	if (!event)
> +		return 0;
> +
> +	/*
> +	 * Restart only a running event. A throttled snapshot-mode event is
> +	 * stopped but still has its AUX transaction open, so end that too, and
> +	 * leave the restart to the unthrottle, which then does a full start.
> +	 */
> +	if (!(READ_ONCE(event->hw.state) & PERF_HES_STOPPED))
> +		pt_suspended_event =3D event;
> +
> +	pt_event_stop(event, PERF_EF_UPDATE);
> +
> +	return 0;
> +}

[Severity: Medium]
Can an NMI race with pt_syscore_suspend() and leave pt_suspended_event
pointing to an event that should stay stopped or throttled?

syscore_suspend() disables IRQs but not NMIs, and runs before
lapic_suspend() masks APIC_LVTPC.  Because pt_suspended_event is recorded
before pt_event_stop() clears pt->handle_nmi, an NMI PMI can stop the
event in between:

pt_syscore_suspend()
  if (!(event->hw.state & PERF_HES_STOPPED))
    pt_suspended_event =3D event
  <NMI>
    intel_pt_interrupt()
      perf_aux_output_begin() fails
      event->hw.state |=3D PERF_HES_STOPPED
  pt_event_stop(event, PERF_EF_UPDATE)
    WRITE_ONCE(pt->handle_nmi, 0)
...
pt_syscore_resume()
  pt_event_start(event, 0)  <-- restarts stopped event

A sibling core PMU counter NMI can also throttle the group via
perf_event_throttle_group() while APIC_LVTPC is unmasked (before
lapic_suspend() or after lapic_resume()), setting event->hw.interrupts
to MAX_INTERRUPTS so pt_syscore_resume() restarts a throttled event.

Clearing pt->handle_nmi with a barrier() before checking event->hw.state
in pt_syscore_suspend(), and skipping the restart in pt_syscore_resume()
when event->hw.interrupts =3D=3D MAX_INTERRUPTS, would close both windows.

> +
> +static void pt_syscore_resume(void *data)
> +{
> +	struct perf_event *event =3D pt_suspended_event;
> +
> +	pt_suspended_event =3D NULL;
> +
> +	if (event)
> +		pt_event_start(event, 0);
> +}

[Severity: Medium]
What if syscore_resume() runs without perf_restore_processor_state()
having invalidated the cached PT MSR values?

Callers like xen_suspend() in drivers/xen/manage.c call syscore_suspend()
and syscore_resume() without restore_processor_state().  If the hypervisor
resets the PT MSRs across suspend, pt_config_buffer() sees matching cached
pt->output_base and pt->output_mask values and skips wrmsrq().

pt_config_start() then sets RTIT_CTL_TRACEEN with hardware
MSR_IA32_RTIT_OUTPUT_BASE at 0, corrupting physical page 0 or ToPA targets
read from it, and pt_config_filters() skips restoring address filters.

Calling intel_pt_reset_cpu_state() before pt_event_start() here would
cover all syscore callers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216173958.1028=
26-1-adrian.hunter@intel.com?part=3D13
