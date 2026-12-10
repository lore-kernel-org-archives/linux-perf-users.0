Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917598;
	b=UwDSUANrBB5HQEcrevYc+T8vUcwip4F9R0TasuDLh7sGbD0YpAKGXgEaZ+e+9ZDc477e
	 Hz2Du5njrzkvWn2i6rprm0hAWEgtZDpnw0F28223+h168i+ydZjedSnzs/htDbdI5gC67
	 GYbCX9yPnnj30miL0n12T9mrzJXLgSmFr0RHfdm+yBh4WC6keQWvMcCwuHTJphy16dFfG
	 9zHNf8PRjmBoIy2CHgEzxbJ/wxuRVVbZx+t2I3xnOrf2rfTlcxh02zfK62DKw4qWxqAUo
	 IIH9gkhbkkhG9lK0BoUdVcq0QeMxOV7ovxPwFJDp1glXhoGNm4sTGYccIM9Uxepsd9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917598;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=brYzgxMiusTw9jAIfkUN+dMXyhn4/Qt+rx5GzHgkRdI=;
	b=sZ8ZngI0ILcNOdYB74hxnHWxFrqQYiP+kx9xhn+MK95FLBap7GRVv1OcHr5pMwoZtArq
	 zamUnNQr0miRSxz3gKmUYGzyPLMpUF4PKodNkLtIaPXYhDh+OVg5cqBiuiFaVyTqvGeiV
	 T0J6NlC842b9k+X/K9ZVQz/VKPyBk1o7pJIT/mKDkPinhkhrIPpEob9i1Dh+qpAC5Or9A
	 8be5oxbSnfD+mnVQecMs4li/frplKUbR+5DaboND+ZgT0cFW6U6+NMUAjDwA2U8BpbRqc
	 XQuidn+OsA6g8QveUyAADlyebIEaWazny+g819gMVGb2jKQfex4yREwf/sWgfSNBi1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZTFM4qNp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DF22606A31D
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 15:46:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZTFM4qNp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55EAE1F0092B;
	Thu, 10 Dec 2026 15:46:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796917598;
	bh=brYzgxMiusTw9jAIfkUN+dMXyhn4/Qt+rx5GzHgkRdI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZTFM4qNpZLyrQwZWuMqvQEr/ixbcwxZgHBXgIZcnQxyRsGH5ocgnWZD/xtiBiDnmt
	 V6zKIK/c/p4FoMD4Ssr1n8/z01rf+CXHqX+hzUr0fXPSjgNjS06oOP6rK8khAAPN3z
	 /Cb41UVw2LntbxbRwuSOLYjXs50iUNapqHeesp4XEXAdE/k13Mpgvv3Bw7ZtdJEv3R
	 E2l0ISzuFmuK1j/bgSDop5EsrBq2zT/maNsERchWbvgpIQ0Dn9fwr8fppdSvq/YxpE
	 ll5Ic+gULtnj0rsL6MtQo3pko9b7Dop0mdNf3GR1bHhL+7MhlaXvnVXILhKNxvj/Bj
	 0SGA1FDfFuUNQ==
Message-ID: <sashiko-outbox-261501@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 06/13] perf vendor events arm64: Update N1 events and
 metrics
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Clark" <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261210-james-perf-c1-events-v1-6-cd73d5864fa1@linaro.org>
References: <20261210-james-perf-c1-events-v1-0-cd73d5864fa1@linaro.org>
 <20261210-james-perf-c1-events-v1-6-cd73d5864fa1@linaro.org>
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
Date: Thu, 10 Dec 2026 15:46:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf: neoverse-n1 STALL_FRONTEND description references
  nonexistent event
--

commit fd3f876c13494e76a677802c09f73b417fdfaabf
Author: James Clark <james.clark@linaro.org>

perf vendor events arm64: Update N1 events and metrics

This commit updates the Neoverse N1 PMU event descriptions and metrics from
Arm's telemetry-solution repository, scaling several ratio metrics to
percentages and refreshing event descriptions.

> diff --git a/tools/perf/pmu-events/arch/arm64/arm/neoverse-n1/stall.json =
b/tools/perf/pmu-events/arch/arm64/arm/neoverse-n1/stall.json
> index 688afd8a4061b..3ce9875037fea 100644
> --- a/tools/perf/pmu-events/arch/arm64/arm/neoverse-n1/stall.json
> +++ b/tools/perf/pmu-events/arch/arm64/arm/neoverse-n1/stall.json
> @@ -1,7 +1,7 @@
>  [
>      {
>          "ArchStdEvent": "STALL_FRONTEND",
> -        "PublicDescription": "Counts cycles when frontend could not send=
 any micro-operations to the rename stage because of frontend resource stal=
ls caused by fetch memory latency or branch prediction flow stalls. All the=
 frontend slots were empty during the cycle when this event counts."
> +        "PublicDescription": "Counts cycles when frontend could not send=
 any micro-operations to the rename stage because of frontend resource stal=
ls caused by fetch memory latency or branch prediction flow stalls. STALL_F=
RONTEND_SLOTS counts SLOTS during the cycle when this event counts."
>      },
>      {
>          "ArchStdEvent": "STALL_BACKEND",

[Severity: Low]
Does this description reference a nonexistent event name?

No event named STALL_FRONTEND_SLOTS exists in arm64 pmu-events; the
architectural event in common-and-microarch.json is STALL_SLOT_FRONTEND.
Neoverse N1 also does not define any STALL_SLOT* events, so perf list on N1
will display a misspelled and inapplicable event reference.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-james-perf=
-c1-events-v1-0-cd73d5864fa1@linaro.org?part=3D6
