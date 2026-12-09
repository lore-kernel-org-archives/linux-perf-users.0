Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796789824;
	b=w07sA34Qtxbz7Fk5nyZ92RxvCpp9P11/jEAKDKLeB8GzBTut65zoU9WuJEDLJD3AD/Xp
	 T9UqURDSbQTIzSZvIjYM8kWp9M0w8xdCyfARelIgPiQvk/cZM6iHMN6K7uxy8OCumXzse
	 GzE5QcNc/nJ1zlIqA1fbq28nQ1OoKmX5AW40I4Ak9hZycp1HassUycM0lulF0BssTNrmG
	 1YF1/C6p34PZ0MNnUHsX3k7Im2hNvi8A2qJAnGXgc7dW5dC0WyMKR0sMDcTfaiTi9Gn6z
	 l1f0vONoNmwKxtPedgZ+lZ3foadw3xuTFHWNjF42gLEtKI/sfL7qXFxZcOYrzlt5pRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789824;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=if8Unuyy8qoEmIPI0jdm4GC/3PnZPe28C3nGZz1PyqE=;
	b=uKG+pF7G05Psqe6j+mfuhF4nux9nwcz3D/tuPzITCetEkLhN5AQWbvGGD/4erE4Vql+a
	 ywEt9oXK/cO16lbEph9zOkioyunS9PHLo/oqv2MQdpi+rCJDU8KLs9PR6fT8NboeodbD7
	 j2k4lpxAnr65mDLB3PuEE36q+q4L4qLTQ0UIMgZj8X2F5jacDA12uV2B1ywrb++QRfcPS
	 l4WnFfoCW84ltg6+dUopWOfxTTFIKX94desbRC1aB3zgdBPz9/4aglel3zYw6ASVXOSrF
	 PW10EhpUp+h3I6XXirfFXRiR+BWgJYSmtmB5tvvTO3iu1oAmkA24Eoda2j3KvBLokzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K1FnouRQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58AE9606A31D
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 04:17:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K1FnouRQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0990E1F00936;
	Wed,  9 Dec 2026 04:17:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796789824;
	bh=if8Unuyy8qoEmIPI0jdm4GC/3PnZPe28C3nGZz1PyqE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K1FnouRQzQDIZ4lCmfVpHqApvcVwc2Yb9xxSyoQ0umghXRJSZPEbbdiITzVsASfmV
	 6Pv23bqP68WzWPubT5XP0YHMIiMhEOAU4PRHbl4JbMz9G71DTiCQPvozuHeOPsnWYh
	 bPCCh6v0IKnsopFGwgYhnq/ZwvlNwKJPTRxjm920x3qdYO3G3et/oPId9U0jT7fEL9
	 H9Khi/hDIlmypMcDnuNjwdbST5XHXWJ1WVQPv2zcP1STEDh+OZsFVwQxmUkmUofxXt
	 cBl9vDoX25xaoszYZGz+5B5JK7tG9b1sLwUm5+Eqy30Zn+DlFR4jwyZ3X7/N3CSlKz
	 Pn4ixcG89UyLQ==
Message-ID: <sashiko-outbox-258028@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 12/16] perf header: Pass e_machine to
 strcmp_cpuid_str()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261209035943.18788-13-irogers@google.com>
References: <20261208215047.2349040-1-irogers@google.com>
 <20261209035943.18788-1-irogers@google.com>
 <20261209035943.18788-13-irogers@google.com>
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
Date: Wed, 09 Dec 2026 04:17:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf expr: expr__strcmp_cpuid_str() hardcodes EM_HOST for
  PERF_CPUID overrides
--

commit 32affe692315752fe00016d3f2e3337a85e50b7f
Author: Ian Rogers <irogers@google.com>

perf header: Pass e_machine to strcmp_cpuid_str()

This commit adds an e_machine parameter to strcmp_cpuid_str() and updates
its callers to pass the pmu-events table's e_machine, EM_HOST, or
EM_AARCH64, preparing for architecture-aware CPUID comparisons.

> diff --git a/tools/perf/util/expr.c b/tools/perf/util/expr.c
> index f1164c4666b16..09ced31ef59eb 100644
> --- a/tools/perf/util/expr.c
> +++ b/tools/perf/util/expr.c

[ ... ]

> @@ -485,7 +486,7 @@ double expr__strcmp_cpuid_str(const struct expr_parse=
_ctx *ctx __maybe_unused,
>  	if (!cpuid)
>  		return NAN;
> =20
> -	ret =3D !strcmp_cpuid_str(test_id, cpuid);
> +	ret =3D !strcmp_cpuid_str(EM_HOST, test_id, cpuid);
> =20
>  	free(cpuid);
>  	return ret;

[Severity: Medium]
Should expr__strcmp_cpuid_str() pass EM_HOST when cpuid can come from a
cross-architecture PERF_CPUID override?

expr__strcmp_cpuid_str() obtains cpuid via get_cpuid_allow_env_override(),
which returns PERF_CPUID when set, and map_for_cpu() allows PERF_CPUID to
select non-host pmu-events tables using map->e_machine.

Once strcmp_cpuid_str() dispatches on e_machine, evaluating arm64
neoverse-n2-v2 metrics like bad_speculation on an x86_64 host with
PERF_CPUID=3D0x00000000410fd490 passes EM_X86_64 instead of EM_AARCH64.

Those expressions pass short MIDR strings like 0x410fd490 without leading
zeros, so x86 comparison rejects the match and takes the wrong formula
branch.  Conversely, on an arm64 host, a non-arm64 override such as
PERF_CPUID=3Dtestcpu in tools/perf/tests/expr.c is parsed under EM_AARCH64.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209035943.1878=
8-1-irogers@google.com?part=3D12
