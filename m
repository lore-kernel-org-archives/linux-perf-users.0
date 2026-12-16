Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443613;
	b=ja1X6rQCAMptQ2Id/uZRi0a87pwUPVtrbnTDARPri2ZBB9Mxh++GYFRj1W44kRdABo58
	 FmtrpmMrROgawQYPumCaTLYz6G7IQSeAQUUCPzQVzMpyLpYXkEzKSxBsypu0fFroVVtYt
	 Zuxy/5hH61psyybvUvHLSpAK0gZEl0YpxtJo/QXLefpgifvCkgvgznWgV51uQ4ZAXFGXf
	 As+ob+XLYEM3r6vfs1S2jOpAGoAO3LIxheuv/2wezq25PpE2KZLK9J6CrJ98LAfBGUHGB
	 OoDgezbY8u9F1fCRn10yO5goWy2ndSk3xjfhhNvV1AtL6j7tmZU4O4opjax/WAxSzfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443613;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/xKRBRzgP1N49gH+voDepZrA5U4wsllVKn47R8s5Cb8=;
	b=VnvunHcIhj+z52uPwiMv8i1Dmn9C7YCNlmRTq2UfmMWrMVYwEQOOHwetj1ly2ku6zZQN
	 +4NkaWpY4krqqhPCN1Ayt5SA1gMTPRrNqxrch9xan3f5B7N8wYDtPp02KXwj5NyG+/5DV
	 9sOrNtyPOLb1fP8c91puYecwygXSN+aLpsaNj996mWpkj9ues/H5KDfQFoGb4B0FR6jcq
	 TYXz/9M50vHVtDJP4Cb3cXvNmuwug3e/unL7qPGfyM5FLBV5Igqh3xmpoawRPra5lOqze
	 riA69Eymi9D6owThLdPE7C1c/8Em2aHIH/THidfan8kyYPnMEDEp+MzIzdhE9IVlAEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YaEzIqiK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 121A1606A31D
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 17:53:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YaEzIqiK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D092B1F01562;
	Wed, 16 Dec 2026 17:53:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797443612;
	bh=/xKRBRzgP1N49gH+voDepZrA5U4wsllVKn47R8s5Cb8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YaEzIqiK2xVlpQ5mIgr2T+leqKE7MGTxQvJvqyS6KPSAebReuKnManuljMBvlVsc8
	 BdHFueAfBnRTSMaGeftAIx+ctdaSjfyNiOOekacu+C6tMeP1cq8nZmAU/Ky3eD1IqE
	 x6C/8kspj4DWRUkGrXv+QcuOtA+l/tbj9cZz0aGwrlZcOKiCXVoiXrbB9TrUw8Jc/t
	 +fPFwY6n1PnauumQlg6ea31my/4GUHrl1aTTLk/m89ePQzjUY98lPsOGY+cZ7axPWw
	 BNqwmD7cJHEkLyF58DUpe5v1V0vhhdmxIr3KwICwZOXq/orj7j869ubL2GFYjDt1ee
	 3BLcxTMXPqEsQ==
Message-ID: <sashiko-outbox-273615@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH V2 02/14] perf/x86/intel/pt: Stop tracing if VMXON has
 not yet happened
Reply-To: sashiko-reviews@lists.linux.dev
To: "Adrian Hunter" <adrian.hunter@intel.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261216173958.102826-3-adrian.hunter@intel.com>
References: <20261216173958.102826-1-adrian.hunter@intel.com>
 <20261216173958.102826-3-adrian.hunter@intel.com>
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
Date: Wed, 16 Dec 2026 17:53:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf/x86/intel/pt: pt_config_stop() uses RDMSR instead of
  tracking VMX state
--

commit c9147fe1b9fb2763c6ec9062ea049e6375ef6c85
Author: Adrian Hunter <adrian.hunter@intel.com>

perf/x86/intel/pt: Stop tracing if VMXON has not yet happened

This commit updates pt_config_stop() to check MSR_IA32_RTIT_CTL when
pt->vmx_on is set and still clear RTIT_CTL_TRACEEN if tracing is active,
closing the window between intel_pt_handle_vmx(1) and VMXON.

> diff --git a/arch/x86/events/intel/pt.c b/arch/x86/events/intel/pt.c
> index b81ff0fc3bd09..f3718bc5fb9de 100644
> --- a/arch/x86/events/intel/pt.c
> +++ b/arch/x86/events/intel/pt.c
> @@ -577,7 +577,12 @@ static void pt_config_stop(struct perf_event *event)
>  		return;
> =20
>  	ctl &=3D ~RTIT_CTL_TRACEEN;
> -	if (!READ_ONCE(pt->vmx_on))
> +	/*
> +	 * vmx_on is set before VMXON clears MSR_IA32_RTIT_CTL, so tracing may
> +	 * not have stopped yet. RTIT_CTL can be written until VMXON, and after
> +	 * VMXON TraceEn is clear, so still write RTIT_CTL if TraceEn is set.
> +	 */
> +	if (!READ_ONCE(pt->vmx_on) || (rdmsrq(MSR_IA32_RTIT_CTL) & RTIT_CTL_TRA=
CEEN))
>  		wrmsrq(MSR_IA32_RTIT_CTL, ctl);

[Severity: Low]
As reported by Peter Zijlstra on v1 [1], can this avoid the
rdmsrq(MSR_IA32_RTIT_CTL) by tracking the pre-VMXON state in software?

On CPUs without PT-in-VMX support, this adds an extra MSR read on every
pt_config_stop() call while VMX is active, even though the kernel controls
TraceEn.

Since pt->vmx_on is an int and intel_pt_handle_vmx() runs with local IRQs
disabled, intel_pt_handle_vmx(1) could set an intermediate entering state,
manually clear TraceEn, and then set the final VMX-on state before
x86_virt_cpu_vmxon().

In the entering state, pt_config_start() already skips enabling TraceEn in
an NMI while pt_config_stop() can still clear it.  Once in the final state,
TraceEn is guaranteed clear and pt_config_stop() needs no MSR read.

[1] https://lore.kernel.org/r/20261102095750.GS1779021@noisy.programming.ki=
cks-ass.net

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216173958.1028=
26-1-adrian.hunter@intel.com?part=3D2
