Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632851;
	b=IL95jAptHN4gp3R2ohqh2ZrtnljWkTcJ/wAlYnjYfkg63JnoGzEAJ3WWnE6FEjgw99sr
	 w7EHuHbPAlikMXlVgxVJ2+jm2nfVmXd5OCGtqRy1n3ILnFF3PlZgKXPfKusDuw1UibCsq
	 yBXc/rN5xnlmS8wIiEEx/nT4l6wAydY77O1GqjLoKRILr92+HITw8+zz744zi0CO3xU8M
	 awemx+tLE5uHe8+BVtNJQmCKQ6mkYl2cbqcCl5z8LImfAiGDHhdcJHn7IkF8fhysm5bX0
	 5hxBvmlc/cOW3l6BrFi+FP2LeJgi7UyK3tJWWENTrCWfsBfCVa3m+6sEZqLD0w5iq5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632851;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=AAZ1Ypfm8hV2yarmgL+7VkeB2N1Hg39WvKouFjjWkNM=;
	b=J9VcVIEjI3EF+gaMcGgH6jshPJlB7isu2ewO5A08UFqCHqLiz3fqNRd5dvpaN37BNlIx
	 Qw6ggAORcSsp+KF3QTajQ8g3wsIsG3hdp3UmuqMfw8xD6C8aMJDwkQAqrhsfs+CAU4XyY
	 Rq4IMBx8qURQmWw8oZ9oUclBE075rqx8i1n+gFiG48U2zZOCrlKvxL5iMifGEJlS7m1gT
	 A+fgHFAHW4pCVl9XYWfhYpWO5I+XzDHA5vuSzBZbD14bwjIfWC6yYKQ+OMUFQd4SIEZ7I
	 xrHE3+l7wLcRnOOXTH6dDDu67vPadcHsZAsiv8gzj+1ZkwU3aearbZ/6XaPQxTj5Bcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="WWua/Wbq";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B047D606A31D
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 08:40:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WWua/Wbq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38FD01F00936;
	Mon,  7 Dec 2026 08:40:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796632851;
	bh=AAZ1Ypfm8hV2yarmgL+7VkeB2N1Hg39WvKouFjjWkNM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WWua/WbqOpA2FNbOfi9Bfg5c7cXeIfCxXanu57QaSgwc+aICdzawcSpCMU+aE8DUr
	 B+P2BY6RDZjxx25C9fQrCWrIpI0d98iO5iz6qJmrr6GHBIRyzRixOsZgt4s7HdFrBA
	 if+wExuVo18ANDvFlBG7Gage5/TGRQTnjKVYlQTR9aqvgIEIGHW8GM7IwcM1dyRG9V
	 LbLGfZRaVUiH5colft5ZGykjcLjehLA3mfBd82M9Wl+aeYOhyXKE3am6h5rgP+cV4P
	 ZZ8JDtFxg57/Q8mqBor0FO8rKAq6EuDOMGishHcDvOC4ZNqvHlEfD148g5wj1xL7EV
	 015imOc/s1WXw==
Message-ID: <sashiko-outbox-253595@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 13/16] perf pmu: Probe branch instruction skid
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261207043534.1163844-14-irogers@google.com>
References: <20261207043534.1163844-1-irogers@google.com>
 <20261207043534.1163844-14-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 08:40:50 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf pmu: RISC-V run_skid_branch_loop() uses la instead of
  lla in PIC builds
--

commit 2f1113c80ddedf9aa1a91fe1ea8ee695ff9c6a1f
Author: Ian Rogers <irogers@google.com>

perf pmu: Probe branch instruction skid

This commit extends perf_pmu__probe() with run_skid_branch_loop() and
probe_pmu_skid() to empirically measure branch instruction skid across
supported precise_ip levels on core PMUs.

> diff --git a/tools/perf/util/pmu.c b/tools/perf/util/pmu.c
> index 4407b0ec5e6db..84b9be552f319 100644
> --- a/tools/perf/util/pmu.c
> +++ b/tools/perf/util/pmu.c
> @@ -4271,6 +4271,265 @@ static void probe_mmap_caps(struct perf_pmu *pmu,

[ ... ]

> +static noinline bool run_skid_branch_loop(unsigned long iters,
> +					  uintptr_t *out_s_ip,
> +					  uintptr_t *out_b_ip,
> +					  uintptr_t *out_e_ip,
> +					  int *out_insn_sz, int *out_nop_cnt)
> +{

[ ... ]

> +#elif defined(__riscv)
> +	uintptr_t s_ip, b_ip, e_ip;
> +
> +	asm volatile(
> +		".option push\n\t"
> +		".option norvc\n\t"
> +		"la %[s_ip], 1f\n\t"
> +		"la %[b_ip], 2f\n\t"
> +		"la %[e_ip], 3f\n\t"

[Severity: Medium]
Should this use lla instead of la to load the addresses of 1f, 2f, and 3f?

Standard perf builds with Python support pass -fPIC via
tools/perf/Makefile.config, assembling this block in .option pic mode.
Under PIC, la expands to a GOT-indirect load, which fails to link with
Clang/ld.lld on local labels or loads the wrong addresses.

Using lla always emits a PC-relative address load, matching lea ...(%rip)
on x86_64 and adr on arm64 in both PIC and non-PIC builds.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207043534.1163=
844-1-irogers@google.com?part=3D13
