Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797218180;
	b=Z0Fl/RR0KiBLKnxzf4T6WxT9EApQ4PsVk0AfwaYlvQEf0REVgnGuboGiMj5Sx+5oZ/IY
	 daOibRA7Hla6Yl5jTDjuSTRzVOcvDixMDjp/zVbJH5FnuTcLwMMfNr4pb//Y7cQi9L+H0
	 X9ZZ1GCSgGBu2MdXUAuJa32I8oLoY7ml9NYzeSFs2gLgtaiVHrhyr5RUMjVyYDyYGKh3Q
	 Mnzami7iXToDQ5U5G5I2wnrBhwf2x4yW3+nC9pdF+SaVH+T7RC10WJJ4uDYqIWf73Sdx3
	 zEjFMp0v02CdgF0G2fJGpdOWah3ES2oS1Xe5UdwPSXne93drwA95rJvTYO7R7TwfUaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797218180;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=S8rbOqHGu+2DCQKf2Zy1XID7vc5iFiG1Sr4WTfTPQ7M=;
	b=mD+ZAC9uGju9X6+IR4ir0V6JllPezhZC3EMe6HM8W8GW1Mx5BtlD67fXSila79Gm58Yn
	 oxPCkhQth52J6yq8GoPcCKuWI1H9myZBREnTfejGFsuP+Onw4Jzh16qj0gXyRyLVUwLmu
	 m7uxoRm3YJHTr4rNlr7Zp1T5KWQhw9MYI/84A7cEYK6mukYCtqfftHo/L4yas5uKoyJAw
	 fAFJecom0Z00Hib1MGRRjcHdmcYsjMSEwmX31IT5zdAbBOtcGoUUoIOUSpueiBoGyfxuz
	 hUIzJvX8kFKSPhaNsRIhj/FWZVQAMQR9beQ5aRHep9h1nSY8KSJ67x8MVCK7nwafLwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=an3CVkMb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA110606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 03:16:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=an3CVkMb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 923F41F00936;
	Mon, 14 Dec 2026 03:16:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797218180;
	bh=S8rbOqHGu+2DCQKf2Zy1XID7vc5iFiG1Sr4WTfTPQ7M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=an3CVkMbQ+Aap4c6oyP+VuIko9Ig9XheNYwPl6C1ows0CdlRo/P913C5t4SpyTOdh
	 wBFKXonNdsAglspd7ehX+ZLhWz4k3EZbZkgDoh5o7ZBrP9z6c5umDKVJI61LAoH/H1
	 3EiAE+xUgSo/vLE3xj+iyJqXrAVEdbo5r8xXJsLbmmoSze4wwjcCHl1OUGRt8/urSb
	 VpgTBjkrP6VTRy1v+QCmc+lHIwj2QzB6pIYXTqTuZ6XaB29ykvXV6KGDgvAH9K3syo
	 QrGylaNyAN+5Q3inMkSxPEbn4Qg7fBp7XNz+QqoeUipLF6nDclVpu8fwZfa4JqRQD7
	 ZUH6qL5k3k+mg==
Message-ID: <sashiko-outbox-267727@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND] perf/core: Preserve the hardware index field for
 missing branch stacks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Thaumy Cheng" <thaumy.love@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214030749.1724864-1-thaumy.love@gmail.com>
References: <20261214030749.1724864-1-thaumy.love@gmail.com>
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
Date: Mon, 14 Dec 2026 03:16:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf/core: missing Fixes trailer for PERF_SAMPLE_BRANCH_HW_INDEX
  fallback fix
--

commit 461cbdd2679a088e5dde559cef9814688cb36963
Author: Thaumy Cheng <thaumy.love@gmail.com>

> perf/core: Preserve the hardware index field for missing branch stacks
>
> PERF_SAMPLE_BRANCH_HW_INDEX selects a branch-stack layout containing a
> hardware index after nr, including when nr is zero. The generic fallback
> for a missing branch stack currently emits only nr, unlike the non-NULL
> stack path and the layout expected by perf's sample parser.
>
> Emit an unknown hardware index (-1ULL) when the field is requested and
> account for it when preparing the sample. Events without HW_INDEX and
> samples with a supplied branch stack retain their existing layout.
>
> This makes the fallback consistent with the ABI; no reproducer for reachi=
ng
> this fallback with HW_INDEX enabled is claimed here.
>
> Signed-off-by: Thaumy Cheng <thaumy.love@gmail.com>

[Severity: Low]
This fixes the omitted hardware index handling in the missing branch stack
fallback of perf_output_sample() and perf_prepare_sample().  Should this
include:

  Fixes: bbfd5e4fab63 ("perf/core: Add new branch sample type for HW index =
of raw branch records")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214030749.1724=
864-1-thaumy.love@gmail.com?part=3D1
