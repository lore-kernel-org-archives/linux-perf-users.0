Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379161;
	b=1PG/qAAyCADIAWsBmf8sMBdlu3JWfRgYpnv56rl3ywmyh8jC9+3JNCx8/MabHr5P9uCw
	 XWg985vHpz7tgCYkcnkI1qLCLpuzQ9tCq1afAt+WSRREpc0jJqwygwAn5CdQ9FzzZhh79
	 Q/PrSIWNDnKK6IJUoag4gy50E4t7M0fr3JCPGiyWhVcttsumNeDRdT9BQADinFPK/EZsi
	 pygcwIknKKi8AGU5dlY83Wt+e0qXe+HXk+cC5Ztpd993SMhq1uwEN0a/5itgrKQQfS47T
	 aHHPfCL8fXuaE2ksha/+XvEAfRRTnIVqEXN2c0So5JRM1PpAI8V1urOoQJYcVcLsm8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379161;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3RRSfvjQNtrlRY21uYUefZn8dYektULYiWQ+ZFCPHPs=;
	b=lBN1rPsZG/+p0gLwcRPHfe+V8kJfm8d7P+s+UvAUNzvfbkvklsyAinW14NlJeP/vIjZk
	 hV06iXToKcbWZ2n3IWc+vft09tISr7cLcepjFiHrblA2gjTlG1JL5tyIp42JmjVP6I5nt
	 zP+zdlVhOuzVgd7tVbnHMozU1QD5CqvkfLAFbQVO/kGrdA3AmQF20kJS8QLYwEmdTKswv
	 tXM2bO4eySRiVDVMmZzrDin/JrKZnJqLXNJS50j2Q8llI6XTT8/r13NBupdHZQUziLKNX
	 vgqfsutpE4Jgz0PzYGoHHOYRyH4Gza31uJ89C+CTTN4wkxUd0R5z9XTLgceBPskUWHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kr322Q/d";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABEA9606A31D
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 23:59:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kr322Q/d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26E3F1F00936;
	Tue, 15 Dec 2026 23:59:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797379161;
	bh=3RRSfvjQNtrlRY21uYUefZn8dYektULYiWQ+ZFCPHPs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kr322Q/d6z8ejd+UbCcwsTuXkRNZr05xSmvdL+grwIYRfjvSuCBN8OTcVxuyI1uCr
	 1rffJA9ONieBb8GeZOmIAwYqeF9fNO0tyJwZavzj17YfICjpwXJalkTLSyHnhtSVEA
	 ssskdlrGM8rMTIbysccV4vMNCX0zy7lRPWXJKfbbpFYDWgAPpbiKYbIrNmUVPh3ggb
	 ZH3+bA43XHJgs1uEbvPPuurIO54Y3le3kJq9uh4dhj81dMHBd5ntnHVmefGre4yuBw
	 HKInFQ0FzQfRGaRBwm7uZgnKkAb7tcPh359quBAXiV91omJ9tue2O/26KGPGAh78tL
	 cG6eWortrRn4Q==
Message-ID: <sashiko-outbox-271649@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 04/16] perf pmu: Add from_env parameter to
 perf_pmu__init()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261215234834.2625121-5-irogers@google.com>
References: <20261215234834.2625121-1-irogers@google.com>
 <20261215234834.2625121-5-irogers@google.com>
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
Date: Tue, 15 Dec 2026 23:59:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf evsel: missing from_env guards in prepare_open, enable, and
  disable
--

commit 25e5b4cf49a7fcada35f2cf076e7fdca49300a91
Author: Ian Rogers <irogers@google.com>

perf pmu: Add from_env parameter to perf_pmu__init()

This commit adds a from_env flag to struct perf_pmu via perf_pmu__init()
so PMUs reconstructed from perf_env headers do not probe live host sysfs
or dispatch to live hardware, hwmon, drm, or tool PMU operations.

> diff --git a/tools/perf/util/evsel.c b/tools/perf/util/evsel.c
> index 72f34098e1e56..e8b030438eb88 100644
> --- a/tools/perf/util/evsel.c
> +++ b/tools/perf/util/evsel.c
> @@ -2303,6 +2303,9 @@ bool __evsel__match(const struct evsel *evsel, u32 =
type, u64 config)
> =20
>  int evsel__read_counter(struct evsel *evsel, int cpu_map_idx, int thread)
>  {
> +	if (evsel->pmu && evsel->pmu->from_env)
> +		return -EINVAL;
> +
>  	if (evsel__is_tool(evsel))
>  		return evsel__tool_pmu_read(evsel, cpu_map_idx, thread);
> =20
> @@ -3027,6 +3030,11 @@ static int evsel__open_cpu(struct evsel *evsel, st=
ruct perf_cpu_map *cpus,
>  	enum rlimit_action set_rlimit =3D NO_CHANGE;
>  	struct perf_cpu cpu;
> =20
> +	if (evsel->pmu && evsel->pmu->from_env) {
> +		err =3D -EINVAL;
> +		goto out;
> +	}
> +
>  	/*
>  	 * A failed attempt being retried after evsel__fallback() would
>  	 * otherwise keep group members out of their group in get_group_fd().

[Severity: Low]
Should __evsel__prepare_open(), evsel__enable_cpu(), evsel__enable(),
evsel__disable_cpu(), and evsel__disable() also reject from_env PMUs with
-EINVAL?

The tool PMU callbacks for prepare_open, enable, and disable guard on
pmu->from_env, but these central dispatchers do not.  When evsel->core.fd
is NULL on a non-tool from_env PMU, xyarray__max_x(NULL) is 0, so
evsel__enable() and evsel__disable() return 0 and flip evsel->disabled.

Similarly, __evsel__prepare_open() allocates evsel->core.fd and sets
evsel->open_flags even for from_env PMUs, and public evsel__prepare_open()
succeeds and mutates evsel->core.attr for non-tool from_env PMUs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215234834.2625=
121-1-irogers@google.com?part=3D4
