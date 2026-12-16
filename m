Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444450;
	b=wsS/EAxPkWMaYpzEwLDXwJesRHUNFqOYTQRzRZ8/PDWfKqqCK91EkH/qiKP+DH5Anqc0
	 Nw3wgfY73jlui0TP/Thh1kWdp0gP9pzvEuOJLbOXnIONCn9ow7R+/KcEk0F/3ZeWxBfj0
	 mKos6WvHey+oXtWJOunaUJRasOxk76OZZ/fySEoidXqYVNnp31pcJFysr3IAiuUmFIiSg
	 c42ckjQKEabyepOGgE9qBb+M3FZJukAM4h9yEdXvlBobtT3t62c5XGpHjwht4sLwqLNqK
	 d+xspa6eEwDUQiFJQz3Tis575xqJ3pRTd7zxZCSGMb8J4F0p6d3oyvMhvskhNJUsEuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444450;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZhXt0TNbeVo6S5/EnZzGWUuomOyfvQLWlAefHPMmCO0=;
	b=Ny22maVbqPt8p4VdKjErIdKKPrO7KwZZqbIwkKN/Tw+a+gV1uSvbuIBjgF3Q96In/cCl
	 lBF/BMX85kEYBJJRL6H1ercfRsXvWY9iO4nF+Uik5pteiGjMeTwW/6JRPT86kEP2Kjf5I
	 KeTsb100zrTauvJQ9IyeiPn/oaEFlqCYgiXUXnyeVyHvbRXoFQYlSkuQn4RK8f5UYDXfP
	 k5GTX89as9robuan3/63NwVD9Se+wNVUU791AQQ2qwAM5qYaiIjNlIYAy/Aou+nJd8wpY
	 MaUFig/FIjZlRneA82SnnLSceHr9MEx89FQRunq1Muo4oaWTm0hxQPnpTUr799Yfs3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cNk1F6r3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DFF6606A32C
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 18:07:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cNk1F6r3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C561F1F00936;
	Wed, 16 Dec 2026 18:07:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797444449;
	bh=ZhXt0TNbeVo6S5/EnZzGWUuomOyfvQLWlAefHPMmCO0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cNk1F6r3mCNLTyicRQ1em32QL8q4oCtcSmE36v4rM4mVYdnGp9MTTtdryz127UdvH
	 vU7q1t7VunpAdhw8W/pooP//U99Fvlt2sGY5gkFJPScG24F5qRF8NNDkPeNYp/I50c
	 cLzB/U/tzILz3BeQ5XoTwDon8dSeb9ELYfs7CN7eWlb+C8nMxGLey+qRqvnn2HElwY
	 TsDTOTRKI14qykeqObvZaSYpJgtat7Z8gGjukZt5JN3xQeqdqhN9TYNYzwmYWgTX0s
	 YRipy31EUzqlDcgpox6zhD2dAm0r2eb/bJgHzzkJ9IUvZMUaLcgQu+hlXhQ6F3jUvK
	 iG+ZsuOEayWkg==
Message-ID: <sashiko-outbox-273638@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH V2 04/14] perf/x86/intel/pt: Do not enable tracing for a
 stopped event
Reply-To: sashiko-reviews@lists.linux.dev
To: "Adrian Hunter" <adrian.hunter@intel.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261216173958.102826-5-adrian.hunter@intel.com>
References: <20261216173958.102826-1-adrian.hunter@intel.com>
 <20261216173958.102826-5-adrian.hunter@intel.com>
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
Date: Wed, 16 Dec 2026 18:07:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf/x86/intel/pt: pt_config_start() rollback leaves
  RTIT_STATUS sticky bits
--

commit 361b36cae3d44cd42a1333467bd8526e5adf940f
Author: Adrian Hunter <adrian.hunter@intel.com>

perf/x86/intel/pt: Do not enable tracing for a stopped event

This commit checks in pt_config_start() whether an NMI stopped the event
before tracing was enabled, disables tracing again and invalidates the
cached output MSRs if so, and marks the event stopped when
pt_buffer_reset_markers() fails in intel_pt_interrupt().

> diff --git a/arch/x86/events/intel/pt.c b/arch/x86/events/intel/pt.c
> index 331d8ee12295d..51b96af3b52ac 100644
> --- a/arch/x86/events/intel/pt.c
> +++ b/arch/x86/events/intel/pt.c

[ ... ]

> @@ -425,10 +440,17 @@ static void pt_config_start(struct perf_event *even=
t)
>  		return;
> =20
>  	ctl |=3D RTIT_CTL_TRACEEN;
> -	if (READ_ONCE(pt->vmx_on))
> +	if (READ_ONCE(pt->vmx_on)) {
>  		perf_aux_output_flag(&pt->handle, PERF_AUX_FLAG_PARTIAL);
> -	else
> +	} else {
>  		wrmsrq(MSR_IA32_RTIT_CTL, ctl);
> +		/* An NMI may have stopped tracing before the wrmsr */
> +		if (READ_ONCE(event->hw.state) & PERF_HES_STOPPED) {
> +			ctl &=3D ~RTIT_CTL_TRACEEN;
> +			wrmsrq(MSR_IA32_RTIT_CTL, ctl);
> +			pt_invalidate_output_msrs(pt);
> +		}
> +	}
> =20
>  	WRITE_ONCE(event->hw.aux_config, ctl);
>  }

[Severity: Medium]
Can this rollback path leave sticky RTIT_STATUS_STOPPED or
RTIT_STATUS_ERROR bits set in MSR_IA32_RTIT_STATUS?

If intel_pt_interrupt() fires right before the first wrmsrq() and fails
to restart tracing, it sets PERF_HES_UPTODATE | PERF_HES_STOPPED and
leaves the output MSRs pointing near the ToPA STOP entry.  The brief
trace before tracing is disabled again can hit STOP=3D1 and set
RTIT_STATUS_STOPPED (or hit a fault and set RTIT_STATUS_ERROR).

Because PERF_HES_UPTODATE is already set, pt_event_stop() returns early
without running pt_handle_status().  On subsequent starts of this or
another already-configured event on the same CPU, pt_config() also skips
clearing MSR_IA32_RTIT_STATUS because event->hw.aux_config is non-zero.

Those stale status bits cause pt_event_start() with PERF_EF_RESUME to
silently skip resuming tracing, and on single-entry ToPA CPUs the next
pt_handle_status() falsely flags PERF_AUX_FLAG_TRUNCATED and advances the
buffer region.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216173958.1028=
26-1-adrian.hunter@intel.com?part=3D4
