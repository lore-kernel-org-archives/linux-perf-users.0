Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796789483;
	b=4FFX/tHFnVHekzoE7382ALiM4h9WcS6pVFH3xXG5SI4UFTUxvZ2+QzddLJQf41zWyNiR
	 3fS8tFyxpa2k2eKlsoHy/mfUXGNx4flDEsKWzDqsdqGV6KBQDo5EthjLneXrXVRRJnTaV
	 B4HYavU+2raCHxSEWxyH9ATiaVhczWOBCavAxWkCbAlAX5bYbRAJZFGJlbWmitB9+jmHw
	 1zMeOMADFASEPfKLIJBJ0DXcAeSoavi/8HECkcTjlBMthU+NjwbFv9yhZBrtSI5Xv3cJ9
	 MrLz0EG3Q3/L3wOZsZFtdfn96S67fuR4eDEFCtcxsVEsfV16Hhzs7aFpOCNUjnFz05Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789483;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4+lZJdvgJr82bFIOhBL/em73UBfpWljtg7mc8/6hQa4=;
	b=cE+75mDPHWSSmFxWWwAe8PASYqKFpdVooUuHNO4l1krTFLYxVkFU4TvbPdbZWuxugjBe
	 VFicD2LFFktwymCqp4wVutxjMdBKNeEzh/Fcel2WkazPVY7nGt7fUc6lEn6+zULeeeoLH
	 V93fr3GrAoPU7I3gqeGs7mHc784iupCJAPx6XJZTyC/UETgNsEZL8Ck7Qut7qiWt5D+et
	 nFZjGut4L2W1Z97Wr2PIK5NXQssPLXTRISEyowkye5rMA2dMi7f/Vhx/ZruH4eJ9a0BI3
	 jknCSwnJ9K9JeqRG2yJp4LzHwcJyDJq2MBMbvwep9e/BR4DbIl4tS7SNeBwadcdw0Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lhCcXRKC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21A7D606A31D
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 04:11:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lhCcXRKC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 890BA1F00A06;
	Wed,  9 Dec 2026 04:11:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796789482;
	bh=4+lZJdvgJr82bFIOhBL/em73UBfpWljtg7mc8/6hQa4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lhCcXRKClr1vDIPGsNuceJBZlx3UVrNIwzNo310zawUK/EjZrMBKa2sl00i4AC9fV
	 KDFeqizVzQoDeSjZEN/TDF/8IrKXI8ShTT9XKozaCHCmdUtNdHajxpb0jwHOpGKtaO
	 CbWZJ7+EUwOPure6dKHKD+sRwwlSse1iFALqrppxlJQHJp3LiQd9nt5G5gjI+VNFZh
	 bwkNu3B+NYe2vbsWfCAFGgSvUNLyr6u2MI7w5jRNlX+rGwBs5HLHYQxLGBtBvHPXCy
	 XyDy42InJZJe7XR/t9y3JaIzVNKF9TRLIDawRBrY0oac5ZfTfdFUW2+EAy35p/PTsF
	 ULYbbEz/GWxCA==
Message-ID: <sashiko-outbox-258019@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 08/16] perf metricgroup: Pass struct perf_pmus to
 metricgroup__for_each_metric()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261209035943.18788-9-irogers@google.com>
References: <20261208215047.2349040-1-irogers@google.com>
 <20261209035943.18788-1-irogers@google.com>
 <20261209035943.18788-9-irogers@google.com>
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
Date: Wed, 09 Dec 2026 04:11:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf metricgroup: setup_metric_events() uses host sysfs
  is_pmu_core()
--

commit 154aaa039e69854f71f30531c181c42e9647b369
Author: Ian Rogers <irogers@google.com>

perf metricgroup: Pass struct perf_pmus to metricgroup__for_each_metric()

This commit adds a struct perf_pmus argument to
metricgroup__for_each_metric() so system metrics match against the
caller's PMU topology, and propagates evlist__session() onto temporary
evlists in script_find_metrics() and parse_ids() so metric group parsing,
event parsing, and metric event setup stay on the session environment.

> diff --git a/tools/perf/util/metricgroup.c b/tools/perf/util/metricgroup.c
> index d75a78e182079..ae298ec2f2a1f 100644
> --- a/tools/perf/util/metricgroup.c
> +++ b/tools/perf/util/metricgroup.c

[ ... ]

> @@ -1351,6 +1355,7 @@ static int parse_ids(bool metric_no_merge, bool fak=
e_pmu,
>  		ret =3D -ENOMEM;
>  		goto err_out;
>  	}
> +	evlist__set_session(parsed_evlist, session);
>  	pr_debug("Parsing metric events '%s'\n", events.buf);
>  	parse_events_error__init(&parse_error);
>  	ret =3D __parse_events(parsed_evlist, events.buf, filter_pmu,

[Severity: Medium]
Does setup_metric_events() still fall back to host sysfs via
is_pmu_core()?

tools/perf/util/metricgroup.c:setup_metric_events() {
	...
	struct perf_pmus *pmus =3D perf_env__pmus(evlist__env(metric_evlist) ?: ho=
st_env());
	bool all_pmus =3D !strcmp(pmu, "all") || !strcmp(pmu, "default_core") ||
			perf_pmus__num_core_pmus(pmus) =3D=3D 1 ||
			!is_pmu_core(pmu);
	...
}

is_pmu_core() only matches "cpu", "cpum_cf", and "default_core" before
probing live host sysfs with is_sysfs_pmu_core().  When analyzing a hybrid
perf.data file (such as cpu_core/cpu_atom) on a non-hybrid host,
is_pmu_core(pmu) returns false, forcing all_pmus to true and disabling the
hybrid PMU filter so events from the wrong core PMU can be matched.

Could setup_metric_events() use the environment-aware is_pmu_core_len()
helper (or look up pmu in pmus directly) instead?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209035943.1878=
8-1-irogers@google.com?part=3D8
