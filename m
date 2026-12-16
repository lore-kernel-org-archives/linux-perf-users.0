Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407924;
	b=dkAbh1WwwwIaVOQF8GEe08SPzcsV8SQO0qmiwabvVsF5TghNONroIFzydZtIeFjC65L7
	 TQVTKqdzNzrgpJVYp+OOaLcPy8VNoZD+MJmIsfsf3jDacU74ln4tXqrT9+grQwC9gFAk+
	 vIOiKbHne4I9hrXGvhB2To2junkNIrY39bw+OkMoP3sk4jnCIopL80GHtdcRQwrmveq0a
	 ugj7AeiDKosv9mZJy/O6AGrflZJdIdULKY2QMIZMoXAvP3WL/2VZoeF1PdPslSrAqs5xh
	 O/muaFxYODjwJDmdwVw+CYJtvqRZezbjF/YpPbYZV3J4ZCTzGEeeMTcjEqLR8PtcKjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407924;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5oE7QmjgKBRH3HU6mtl8HV80NukAq9sAXxivI6edYCA=;
	b=QUYkQmox6LfMQaPpzmK5ecwFdhBnu84eNjdV3xbMmALpUD/qAPY1362UgbpEspsLSOrx
	 2CoM5zn/1DpeKudA90MIWAyD8IzucBYahPvd27NzxAbWykRGOgBSTeUy+UQ/I1flIHQi7
	 77PTT4xSsPeRjfBWcNEcVej1LAWBw5CB6BUMEtUFb+G12heocVtP1JJWTY2eiSnxauQWH
	 OhID6R/5NmjTADcXNaQYq1Av2CzObkb++XxUrR92ffKQMig9Oa7IVpuUc4HrMHHPwSc8T
	 Y37J+Ic7Eo2RVewNK+6glIVQzpxuHXpY6vW317FPZ18Sp5b3w5vIxvGqEkHHcfXazBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eKsf0zbU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 391B9606A31D
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 07:58:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eKsf0zbU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDE091F00936;
	Wed, 16 Dec 2026 07:58:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797407924;
	bh=5oE7QmjgKBRH3HU6mtl8HV80NukAq9sAXxivI6edYCA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eKsf0zbU/0/aDYlYQKYRYajAhaHH+meFtroyV6vTRz97RcEqg8eJ9PRdm7FToOyQc
	 9IarnrDQ0dJww0SI/njLQDFSbl85rY66pOQs9FaJrchCMFPKLxD7EhflN75AewzBQA
	 THyDdu3oQ8htpNG6005lBc0iqmBtV9GOA1gb5NIkTlyi1jm68wjUo9T4XaagWSRWxe
	 mvH58C0LRdPdb84a4IJXsgDNUqo+TtMODpqexO9R0xQOXe/TH5FLDQ1n6MkhSuAGW0
	 UMHjsnPfUWypwRXsEWap6vtHUgDhGAXfW7YXWVQ0DgLzUIDoY8NRTec7LPDaDe1kqF
	 7KWgffLOwrC+Q==
Message-ID: <sashiko-outbox-272423@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 02/16] perf cpumap: Make cpu__setup_cpunode_map()
 idempotent and call lazily
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261216074458.971558-3-irogers@google.com>
References: <20261216074458.971558-1-irogers@google.com>
 <20261216074458.971558-3-irogers@google.com>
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
Date: Wed, 16 Dec 2026 07:58:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf cpumap: cpu__get_node() retries failed init on every call
--

commit 6840ab32d5d4f354ad7aee7172763887c49e63bc
Author: Ian Rogers <irogers@google.com>

perf cpumap: Make cpu__setup_cpunode_map() idempotent and call lazily

This commit validates the sysfs node path before allocating cpunode_map,
returns early when cpunode_map is already initialized, and invokes
cpu__setup_cpunode_map() lazily from cpu__get_node().

> diff --git a/tools/perf/util/cpumap.c b/tools/perf/util/cpumap.c
> index d9d7209fe8880..c54a0ef778ea1 100644
> --- a/tools/perf/util/cpumap.c
> +++ b/tools/perf/util/cpumap.c
> @@ -639,8 +639,10 @@ struct perf_cpu cpu__max_present_cpu(void)
>  int cpu__get_node(struct perf_cpu cpu)
>  {
>  	if (unlikely(cpunode_map =3D=3D NULL)) {
> -		pr_debug("cpu_map not initialized\n");
> -		return -1;
> +		if (cpu__setup_cpunode_map()) {
> +			pr_debug("cpu_map not initialized\n");
> +			return -1;
> +		}
>  	}

[Severity: Low]
Can cpu__get_node() retry a failed cpu__setup_cpunode_map() on every lookup?

When cpu__setup_cpunode_map() fails on the PATH_MAX check or calloc(),
cpunode_map stays NULL.  Callers like record__mmap_evlist() ignore the error
and reach perf_mmap__setup_affinity_mask() -> build_node_mask(), calling
cpu__get_node() in an O(N^2) loop over online CPUs.

Each retry emits pr_err() to stderr and, on calloc() failure, re-reads sysfs
via set_max_cpu_num() and set_max_node_num().  Tracking whether initializat=
ion
was already attempted would avoid retrying after failure.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216074458.9715=
58-1-irogers@google.com?part=3D2
