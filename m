Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261411;
	b=jzMEtXPhDB10Rz+kkfe4kSHmZL/t/shHM5Lcue+GTC0BD5k7CStNHmQ9uEPijyqitNFX
	 soMKsqEJzpYurrst6vJ60KIM0ZNtIbZEBBstR1n0wrz8pegggLGjCfY+3J6vEqR53BVtp
	 DxY0bC4AeCNpYX6hd6iuotbOzhBuQGag0+9QBPsqAlesZKrZ+zVpRW+wNJ0Nwuyu3bHlB
	 PiYg79Clyj3YyfhL2pbtn3UVDRRnorp92RmsXHNYemw+0gS7kDzkXEusPgVvo4So7muo2
	 tme5coK1cp2pMwrOyfpoedrhAPvadOTPtdYCrWADFmOuaNeUgCBm6NfOPssj44tev5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261411;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=biGtzHTA4gVn1TKDIQgW7LzjDcOSKLbTtia1sodqAiI=;
	b=2fEdnx2+v6pqq3a7w4YuqmL6O9KnVIKdm5dTEXSb3ZJBH1DYxavA3vNLQSNjty39yt6x
	 UFdwFeBwQwtIcC8OrYRnRBs96glQcv3fFd2b00NTmiYx0+PY3LGk+yK6hukvZHWv1rfSO
	 w0gYD6M5nmFjRPbCPMsHRBBzRcNLuD34bBTdF5hcYqzGoA3HEFnULhIAeU4/FJE1oTdGQ
	 APGTUBelUtRcvjUioyWUNDMEhdu6LRgVHd3ZtpZOryC1cCBzzzFvEXr1LqwXhQrRVK5ZV
	 H0WV02qwmzvRE2Bxng2tWikJWaXq/j4qzwg0lQkactL6rc6t7dlM1vPxhqbgO2RLTyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RXbyKBFi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A1F6606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:16:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RXbyKBFi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C32D11F00936;
	Mon, 14 Dec 2026 15:16:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261410;
	bh=biGtzHTA4gVn1TKDIQgW7LzjDcOSKLbTtia1sodqAiI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RXbyKBFilm/YM/hatsl/vDh76e3p1Hc1xgTkoAtJPr3Wn6eugN6yNBSovLyvCS4JP
	 SwPeOb/cKvr2u1fl/wwC5rJyC6TLEPMRRCkvh8ifPWAnnv5HWdUssDv7xJr1xllktU
	 QAwufN4nFFqGzIutCTe7FmoA+t+Pw12WaLeQ3oJxSP2CmAR5XVJylqfPskYcOuAJt5
	 6qZTgB0HZInt+QP8JjYpATilntz6y+kQasH1wekN/JP8cniRUunz9M5qH30SfyvrC7
	 f10pLNN3xNCXOwbA05qvRwjipq+TvPtG+CGEeyTfEtPhBMlTbf8VzpOi+WCS7XaGpE
	 EUEYYUceP2KGg==
Message-ID: <sashiko-outbox-268838@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 07/36] perf jit: Support JITDUMP_USE_ARCH_TIMESTAMP
 on arm64
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Clark" <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214-james-coresight-jit-v3-7-ded477841da5@linaro.org>
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-7-ded477841da5@linaro.org>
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
Date: Mon, 14 Dec 2026 15:16:50 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf test: unconditional arm64 arch timestamps in jitdump
  workload
- [Low] perf test: get_timestamp() duplicates arm64 rdtsc() helper
--

commit 5954a3e7da09d5c357c6a9a865ce6092d7b80cd2
Author: James Clark <james.clark@linaro.org>

perf jit: Support JITDUMP_USE_ARCH_TIMESTAMP on arm64

This commit adds arm64 CNTVCT_EL0 timestamp support to the JVMTI agent
and the jitdump test workload.

> diff --git a/tools/perf/tests/workloads/jitdump.c b/tools/perf/tests/work=
loads/jitdump.c
> index 01cbbbd564e8d..8422b66ee600e 100644
> --- a/tools/perf/tests/workloads/jitdump.c
> +++ b/tools/perf/tests/workloads/jitdump.c
> @@ -34,6 +34,11 @@ static inline uint64_t get_timestamp(void)
>  	asm volatile("rdtsc" : "=3Da"(low), "=3Dd"(high));
> =20
>  	return low | ((uint64_t)high) << 32;
> +#elif defined(__aarch64__)
> +	uint64_t val;
> +
> +	asm volatile("mrs %0, cntvct_el0" : "=3Dr" (val));
> +	return val;
>  #else
>  	struct timespec ts;
>  	int ret;

[Severity: Low]
Could get_timestamp() reuse rdtsc() from util/tsc.h instead of
duplicating the inline assembly?

Unlike libperf-jvmti.so, jitdump.c is linked into the perf binary, where
tools/perf/arch/arm64/util/tsc.c already implements rdtsc() with the
same cntvct_el0 read (alongside x86 and a weak fallback in util/tsc.c).

> @@ -55,7 +60,7 @@ static FILE *open_jitdump(void)
>  		.pid =3D getpid(),
>  		.timestamp =3D get_timestamp(),
>  		.flags =3D
> -#if defined(__x86_64__) || defined(__i386__)
> +#if defined(__x86_64__) || defined(__i386__) || defined(__aarch64__)
>  			JITDUMP_FLAGS_ARCH_TIMESTAMP,
>  #else
>  			0,

[Severity: Medium]
Should the jitdump test workload gate arm64 arch timestamps on
getenv("JITDUMP_USE_ARCH_TIMESTAMP") instead of enabling them
unconditionally?

With JITDUMP_FLAGS_ARCH_TIMESTAMP always set, perf inject --jit fails in
jit_open() when PERF_RECORD_TIME_CONV is absent, such as on systems with
arch-timer errata workarounds where arch_perf_update_userpage() leaves
cap_user_time_zero unset.

Even when PERF_RECORD_TIME_CONV is present, arch_perf_update_userpage()
exports sched_clock conversion parameters, so recording with perf record
-k 1 (CLOCK_MONOTONIC) puts injected MMAP2 records in a different clock
domain from the samples whenever the two clocks diverge.

This unconditional change also contradicts the commit message, which
states CNTVCT_EL0 is used when JITDUMP_USE_ARCH_TIMESTAMP is set and
does not mention changing the jitdump workload.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-james-core=
sight-jit-v3-0-ded477841da5@linaro.org?part=3D7
