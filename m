Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796619814;
	b=f5EN1wmauE4nrztqRF4QlHG3pSS4wTd/LGVybEK9/st44ak2dObfruYHtsgDBavH+Dyb
	 JfKZQ9OAY3BSX4oZExwHbgvd3XDOBXFQy7hLIRxirnuaZythoV2mFi2banbvjLZo0xBu7
	 XlUSjPpynAVvJoRPP8NbDFo0ZUTP+x8aL/ns7axST2DF0Da495xQIFoNglIFRbvH5h63s
	 Cu8DM7x4j3nFIXyaDq2ThQbUW4W+p483fzONQ77azY4Je8bXehnk/+WX58rtuNizMygnl
	 DGm+1RsNrT+BDm7iEqu48fMArCUp/RZcT6CD9mePBG2piUignCzn30bR24KMTmC2EXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796619814;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=qyWi2CfUUK73vGcFtaCclJRgvBi7ky3o2juHFu7EqZg=;
	b=FYnPW0/5g34TwBqnRD5pnR8II1sSQsJFUAmsuaH6IgL8m8lo9lks5qMXm8H9CfAUOoDO
	 DT5DLLpWjw11HN3PsaMIiEtwHJ1EN0rucu+BFAOR2jdlpkLDRxDDn/BQjMs0iMdIcD18i
	 DmjgcaRMQKh7QiWJEz1D3r5DWdGgjxmHXAI5IuEBPWfjcN0qc303dMqaHdg5oaU/qw9el
	 cA32KGsPTAWqi0PaXmJV6jmq4HXW6xTtJ9KCchNAn1SafhJMqu04pLsV6qNTRjwzpgXsF
	 Wz98lSqIdKtaUkwqHe02r7I3IF2iU5Jv5wBa5xu1LbzA4viPrDp2uPuipNOhIvWIpsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WKEZbKPZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 567CA606A31D
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 05:03:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WKEZbKPZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67EF61F00A07;
	Mon,  7 Dec 2026 05:03:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796619814;
	bh=qyWi2CfUUK73vGcFtaCclJRgvBi7ky3o2juHFu7EqZg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WKEZbKPZx8CSLAqtgVaAJ0/C7tP2xU9x0UKSQvDoQt241dejkm9xLPXsnWDLmBzGa
	 b8OoTaKaT8auI+c9zio+TeOU8o9Nn8SVX4hWwuIJPEzoW23+J1Fx+HpBzXaog7qu8K
	 WVFTd9B7DtcEpLeiwB5lkXSv5jtgH7/uVRqs8fETqeSsSx3nclOKIsMsYA3bXS9ueA
	 6aHA1Gnj98iHN8GeKps8ipWtuiLTBf4Wm24Qe6MpOdmEx4teo/xMNsiWKMcd4ND0lA
	 GDsZGnyLLD5Yms6AtGOAhnJfv08wFOHJUlstLNRPNADAtU80FfHz3hj2e4qecfcXF8
	 WWsUj8enmgDJQ==
Message-ID: <sashiko-outbox-253324@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 02/16] perf mem-events: Expose PMU init, check, and
 name formatting helpers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261207043534.1163844-3-irogers@google.com>
References: <20261207043534.1163844-1-irogers@google.com>
 <20261207043534.1163844-3-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 05:03:32 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf mem-events: perf_pmu__mem_events_init_pmu() uses shared
  e->supported
- [Low] perf mem-events: sysfs__mount() invoked before checking
  pmu->mem_events
--

commit 4b9fa9b1d7c2b2df46993584dae449ef1b13a813
Author: Ian Rogers <irogers@google.com>

perf mem-events: Expose PMU init, check, and name formatting helpers

This commit exports perf_pmu__mem_events_init_pmu() and
perf_pmu__mem_events_name(), and adds perf_pmu__has_mem_events() to check
per-PMU memory event support without relying on shared e->supported flags.

> diff --git a/tools/perf/util/mem-events.c b/tools/perf/util/mem-events.c
> index 62543df0dca1b..df4c1249f41bf 100644
> --- a/tools/perf/util/mem-events.c
> +++ b/tools/perf/util/mem-events.c

[ ... ]

> @@ -196,13 +196,29 @@ static bool perf_pmu__mem_events_supported(const ch=
ar *mnt, struct perf_pmu *pmu
>  	return !stat(path, &st);
>  }
> =20
> -static int __perf_pmu__mem_events_init(struct perf_pmu *pmu)
> +bool perf_pmu__has_mem_events(struct perf_pmu *pmu)
> +{
> +	const char *mnt =3D sysfs__mount();
> +
> +	if (!mnt || !pmu || pmu->from_env || !pmu->mem_events)
> +		return false;
> +
> +	for (int j =3D 0; j < PERF_MEM_EVENTS__MAX; j++) {
> +		struct perf_mem_event *e =3D perf_pmu__mem_events_ptr(pmu, j);
> +
> +		if (e && e->tag && perf_pmu__mem_events_supported(mnt, pmu, e))
> +			return true;
> +	}
> +	return false;
> +}
> +
> +int perf_pmu__mem_events_init_pmu(struct perf_pmu *pmu)
>  {
>  	const char *mnt =3D sysfs__mount();
>  	bool found =3D false;
>  	int j;
> =20
> -	if (!mnt)
> +	if (!mnt || !pmu || pmu->from_env || !pmu->mem_events)
>  		return -ENOENT;

[Severity: Low]
Should both functions check !pmu || pmu->from_env || !pmu->mem_events before
calling sysfs__mount()?

When /sys is not mounted, sysfs__mount() falls through to fs__mount() and
issues mount(NULL, "/sys", "sysfs", 0, NULL).  A caller passing a PMU with
pmu->mem_events =3D=3D NULL, such as the placeholder core PMU created when =
/sys
is unmounted, will attempt to mount sysfs (and succeed if privileged) only
to return false immediately afterward.  Checking the PMU fields first or
using sysfs__mountpoint() avoids the unintended mount attempt.

[ ... ]

> diff --git a/tools/perf/util/mem-events.h b/tools/perf/util/mem-events.h
> index 38b14c03392c5..db5d8de722964 100644
> --- a/tools/perf/util/mem-events.h
> +++ b/tools/perf/util/mem-events.h
> @@ -31,8 +31,39 @@ extern struct perf_mem_event perf_mem_events[PERF_MEM_=
EVENTS__MAX];

[ ... ]

> +/**
> + * perf_pmu__mem_events_init_pmu() - Initialize memory event table for @=
pmu.
> + * @pmu: The PMU to check for memory event support.
> + *
> + * Return: 0 on success, negative error code on failure.
> + */
> +int perf_pmu__mem_events_init_pmu(struct perf_pmu *pmu);

[Severity: Medium]
Can perf_pmu__mem_events_init_pmu() return 0 for a PMU that supports no
memory events?

Its loop checks the shared cumulative e->supported flag instead of the
per-PMU result of perf_pmu__mem_events_supported():

tools/perf/util/mem-events.c:perf_pmu__mem_events_init_pmu() {
    ...
		e->supported |=3D perf_pmu__mem_events_supported(mnt, pmu, e);
		if (e->supported)
			found =3D true;
    ...
}

Multiple core PMUs share the same static perf_mem_event array (for example
perf_mem_events_intel in perf_pmu__arch_init()).  Once an earlier PMU sets
e->supported, calling perf_pmu__mem_events_init_pmu() on a sibling PMU that
lacks those events in sysfs still sets found =3D true and returns 0 instead=
 of
-ENOENT, making both perf_pmu__mem_events_init_pmu() and
perf_pmu__mem_events_init() depend on PMU scan order.

Keeping perf_pmu__mem_events_supported() static also forces external per-PMU
callers to read the shared e->supported flags, which can misreport events as
supported on sibling PMUs that do not have them.  Setting found from the
local result of perf_pmu__mem_events_supported(), and exposing a stateless
per-PMU event check for callers that need per-event status, would avoid this
cross-PMU pollution.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207043534.1163=
844-1-irogers@google.com?part=3D2
