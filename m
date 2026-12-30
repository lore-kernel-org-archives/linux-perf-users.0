Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798640852;
	b=oTYsE51JawdGqXIVYdrcweXZitMeVEAig6RupYuImTreGFeUcl+ktwYreNwtWMNJmKFw
	 Qs71U2QqhtIQcS0qmcPhEAiz+Y9V3v1rTGlhzkAG2KlC+kyfxZ5Yl7Jm74r6/odot1jxf
	 B/tMQAqVuKIINEsAnzmuE1yhIQ4o6yJUaDkG9Dhgf2V6uZ1r2q80ladTG5PsVOgZfJrEg
	 WbWsyQX6I7or52r+HhrYWvPzebpoC/UC/sSoqYbK8gPCJ7BkvS+rK4GNeBLT915fBUs2R
	 /f4hXfGDyYGLGlNU3SWaRkQlR++DS/cFJ6bPQA8arutauWi56ewAILE8fBqqQ0dTFTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640852;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TqoWt0639Fg/qnSg70Di//4+v3RQA4/awnGLPiQbiiY=;
	b=q1jvzZ2dm0Xy4dKhEcuXlTeopsYr8NqPwcZl6yUOfpuZBCdwHRj81SUo0k24lo5tmq6b
	 54hhWfVOUTiCZr/O3wRE/BEJ98FkQ3R8zx7KEWEK1zwZ88ZxGMtt/kthrLgSlwjL21wGT
	 jjJ4dvUmQpucxCbmZndJxDQESbPbS9RgGpuINX+QAkzPKmmVnF7AufyYBUBTUhzMZI/sw
	 Ad98GrU0ajT4w5h78L/NFcIsz2LaZbYdBH8OqBPmvY8RlYPkUGpo0VtN4+7QcDqlEToym
	 s/GNjZOpq1htOCifObuOMKGJDrrCZFVW5KQVoAhbggURZnKnPF50tLiX/QQtSCugOdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ifSzt/It";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45EBC606A31F;
	Wed, 30 Dec 2026 14:27:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ifSzt/It
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B78621F000DA;
	Wed, 30 Dec 2026 14:27:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798640851;
	bh=TqoWt0639Fg/qnSg70Di//4+v3RQA4/awnGLPiQbiiY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ifSzt/ItTrZKqK6/AYvp2RlmyR2YftjSTCRstKNfKs/G8Mh0LFiGVGlyJaq/cyNL9
	 0riBjakBiuZBDqkwo1bYzRbhNP6q+A+kK75Jcj1mnDhAECFm4Tu2r2Y7gBIoVFIl08
	 XC+RMM49gnUwdWEOUjXqUBZlN1VXzqwYhdps0E2msg9KWaUaWPnAqzV2kzOF5cbQHA
	 0XAcbM76nxZ+Q7eaColj+oTqHotPpEqmvb4NOopA36LWRohYCRkxN+wlBbaIFnTzc2
	 efocmWIvYhy9LrM5GN+mLKPWRYGwXlSvCP8YWm9FR20gog2ZJB8w2WfS6xHH5EQF2W
	 BKdba9QX4+Prw==
Message-ID: <sashiko-outbox-292930@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] perf/x86: Build extended register sampling only
 with CPU_SUP_INTEL
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paul Menzel" <pmenzel@molgen.mpg.de>, x86@kernel.org
Cc: linux-perf-users@vger.kernel.org, bpf@vger.kernel.org
In-Reply-To: <20261230141517.549384-3-pmenzel@molgen.mpg.de>
References: <20261230141517.549384-1-pmenzel@molgen.mpg.de>
 <20261230141517.549384-3-pmenzel@molgen.mpg.de>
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
Date: Wed, 30 Dec 2026 14:27:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf/x86: XCOMPACTED check precedes Intel guard in
  reserve_ext_regs_buffers()
--

commit 924547a9a43feba5ba430198ce7a5929438ccfe2
Author: Paul Menzel <pmenzel@molgen.mpg.de>

perf/x86: Build extended register sampling only with CPU_SUP_INTEL

This commit guards extended and SIMD register sampling code in
arch/x86/events/core.c with CONFIG_CPU_SUP_INTEL so it is omitted when
Intel CPU support is disabled.

> diff --git a/arch/x86/events/core.c b/arch/x86/events/core.c
> index ab1638a09ce4a..c86cc68d781f5 100644
> --- a/arch/x86/events/core.c
> +++ b/arch/x86/events/core.c
[ ... ]
> @@ -429,7 +429,7 @@ static void reserve_ext_regs_buffers(void)
>  	unsigned int size;
>  	int cpu;
> =20
> -	if (!x86_pmu.ext_regs_mask)
> +	if (!IS_ENABLED(CONFIG_CPU_SUP_INTEL) || !x86_pmu.ext_regs_mask)
>  		return;
> =20
>  	/* Add 64 bytes to satisfy the XSAVE area's 64-byte alignment. */

[Severity: Low]
Does the cpu_feature_enabled(X86_FEATURE_XCOMPACTED) initializer just above
this hunk prevent reserve_ext_regs_buffers() from being eliminated when
CONFIG_CPU_SUP_INTEL is disabled?

X86_FEATURE_XCOMPACTED is not a build-time constant, so cpu_feature_enabled=
()
expands to __static_cpu_has() with an implicitly volatile asm goto.  The
compiler cannot drop that asm goto or its .altinstructions/.altinstr_aux
metadata even though the early return leaves compacted unused.

Moving the cpu_feature_enabled() check after the early return (or into
xstate_calculate_size()) would let the compiler fold
reserve_ext_regs_buffers() away completely.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230141517.5493=
84-1-pmenzel@molgen.mpg.de?part=3D3
