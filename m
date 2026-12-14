Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292746;
	b=Jl/xHTNf4uZ6/LFEZg94YcsPy/IKZ/UsfhAmI6leRr+IVx5c/9kXbMDncbYD8Ab66H29
	 043jMubTidCd2QQD5uwtv+DbiglqafYHSATngttZue3rRLXIDtPqAwgcObMQbQpimbVsv
	 CPZxcpCoTdZtcySpT0l3KMES8JVkoFSNzKjICgqHFjG1dLCrYlk+lHstX83+7BNDhHOQn
	 UZTuDMjh1vbet6HX2+J8J8hFqa3a0ehJQULUk7yw3W5FGGR50CDIIL5abtS7UhKAq1BA4
	 56gutt0/RSAy8vSx6XBA5KCJVX4Ig/f/TWhsz3OFoDazR1lw4onlO/8Dojla0g3cHww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292746;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QpivyaAf6f/h7dJ/nt0VTw6mdnWpzqh2/FHzATYrl1s=;
	b=Ex9lovnO5lb0aKk0GpOMFB09NfdGJZmbp/F2jZgZYi2wWbOLBInP7ub1/fmJ2YrYykag
	 zcAE8+Q7BPdWn3FmyQhc2KQ6xS1EwqKK+AIxRY/BbsR0bnu49E9TnPE72X1jrRl6328K3
	 nvhTem6yNU3koP40MtXEhhXkhfQFWOPihvXFzp3qQgskw6LpWHe4WM52/qhDr2eOQj3wM
	 Tdl8HVuASuA12eL6xaszRdHMCJ33XFGgAZFYXlQnTa7K3Uxb2AC666rRlRJaHYsZ4Xcl/
	 4+lLJ+8K6cAio56UIrpQXnxqEJi0sTJKQjsfW1ZBDxUEokbjv9rnuhq+vAWrs/C+/yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VQaUL8Rb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEABF606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 23:59:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VQaUL8Rb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78A011F01564;
	Mon, 14 Dec 2026 23:59:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797292746;
	bh=QpivyaAf6f/h7dJ/nt0VTw6mdnWpzqh2/FHzATYrl1s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VQaUL8RbFPhFkF6UG9fmeHlqdpN7+1n8aKgmZp96AsjAg7hsxOKhhThcU8atfYqfN
	 RybwZLJst3J/ghgJAo4ico0hL5C34YwotAZeka+/1zQRtGpVVgcHACew9yYZBExjuS
	 4537hy2ZcMOnssbXSf11I2y+/JWhNloRKxHybau/pwV762afORokqYZ26ztb0EUi07
	 XlLyR5EBZJVuTDJMcHDU5p5sKZ4WcCxF14BIrhGCU/YhVYQ5YDgsBjX1b/Bv5XUK3X
	 gJx4BKy+aAFqD8lIH3ZBPi/X1w8A1ssAuEeVuE4uMewWmKw1/Ou6kHvMfswnzNS5fM
	 I1Say/3r0okjg==
Message-ID: <sashiko-outbox-269658@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 04/16] perf pmu: Add from_env parameter to
 perf_pmu__init()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214234747.2858617-5-irogers@google.com>
References: <20261214234747.2858617-1-irogers@google.com>
 <20261214234747.2858617-5-irogers@google.com>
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
Date: Mon, 14 Dec 2026 23:59:06 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] perf pmu: perf_pmu_alias__check_deprecated() probes live host
  on from_env PMUs
- [Low] perf evsel: Missing central from_env guards in evsel__open_cpu()
  and read
- [Low] perf: tool PMU prepare_open/enable/disable callbacks omit
  from_env guards
--

commit 027df98b8487e23c21db92a153003e4af6397b03
Author: Ian Rogers <irogers@google.com>

perf pmu: Add from_env parameter to perf_pmu__init()

This commit adds a from_env flag to struct perf_pmu initialized via
perf_pmu__init() so PMUs reconstructed from perf_env headers are
distinguished from live host PMUs.  It guards sysfs, tracepoint, hwmon,
drm, and tool PMU helpers on from_env and rejects open and read callbacks
for from_env PMUs with -EINVAL.

> diff --git a/tools/perf/util/drm_pmu.c b/tools/perf/util/drm_pmu.c
> index 5e4bdd8e7fa8b..7ef4126ee7e9a 100644
> --- a/tools/perf/util/drm_pmu.c
> +++ b/tools/perf/util/drm_pmu.c

[ ... ]

> @@ -515,10 +515,12 @@ int evsel__drm_pmu_open(struct evsel *evsel,
>  			struct perf_thread_map *threads,
>  			int start_cpu_map_idx, int end_cpu_map_idx)
>  {
> -	(void)evsel;
>  	(void)threads;
>  	(void)start_cpu_map_idx;
>  	(void)end_cpu_map_idx;
> +	/* PMUs reconstructed from a perf.data file can't be opened. */
> +	if (!evsel->pmu || evsel->pmu->from_env)
> +		return -EINVAL;
>  	return 0;
>  }

[Severity: Low]
Should the from_env check also be enforced centrally in evsel__open_cpu()
and evsel__read_counter()?

Guarding only the drm, hwmon, and tool callbacks lets non-userspace
from_env PMUs fall through to sys_perf_event_open() or evsel__read_one()
on the live host kernel using a recorded perf.data attr.type.

For userspace from_env PMUs, evsel__open_cpu() also runs
__evsel__prepare_open() and allocates evsel->core.fd before the callback
returns -EINVAL.  A single guard at the entry of evsel__open_cpu() and
evsel__read_counter() would cover all PMU kinds and skip that allocation.

[ ... ]

> diff --git a/tools/perf/util/pmu.c b/tools/perf/util/pmu.c
> index adf85d0c26c2e..77900dde66f20 100644
> --- a/tools/perf/util/pmu.c
> +++ b/tools/perf/util/pmu.c

[ ... ]

> @@ -2287,11 +2293,11 @@ int perf_pmu__for_each_event(struct perf_pmu *pmu=
, bool skip_duplicate_pmus,
>  	size_t size_rem;
> =20
>  	if (perf_pmu__is_tracepoint(pmu))
> -		return tp_pmu__for_each_event(pmu, state, cb);
> +		return pmu->from_env ? 0 : tp_pmu__for_each_event(pmu, state, cb);
>  	if (perf_pmu__is_hwmon(pmu))
> -		return hwmon_pmu__for_each_event(pmu, state, cb);
> +		return pmu->from_env ? 0 : hwmon_pmu__for_each_event(pmu, state, cb);
>  	if (perf_pmu__is_drm(pmu))
> -		return drm_pmu__for_each_event(pmu, state, cb);
> +		return pmu->from_env ? 0 : drm_pmu__for_each_event(pmu, state, cb);
> =20
>  	pmu_aliases_parse(pmu);
>  	pmu_add_cpu_aliases(pmu);

[Severity: Medium]
Can perf_pmu_alias__check_deprecated() still probe the live host kernel
when perf_pmu__for_each_event() iterates a from_env core PMU?

For a core PMU, pmu_add_cpu_aliases() loads legacy events whose hardcoded
terms parse in pmu_config_term() without sysfs formats, and the loop calls
perf_pmu_alias__check_deprecated() on each alias:

tools/perf/util/pmu.c:perf_pmu_alias__check_deprecated() {
	...
	} else if (attr.type < PERF_TYPE_MAX) {
		/* Flag unsupported legacy events as deprecated. */
		alias->deprecated =3D !is_event_supported(attr.type, attr.config);
	}
	...
}

is_event_supported() opens an event on the live host kernel with the
recorded pmu->type encoded in attr.config, breaking from_env isolation and
marking recorded events deprecated based on the local host.  Skipping the
probe when pmu->from_env is set would prevent this.

[ ... ]

> diff --git a/tools/perf/util/tool_pmu.c b/tools/perf/util/tool_pmu.c
> index d2f7591747d94..02a0085933338 100644
> --- a/tools/perf/util/tool_pmu.c
> +++ b/tools/perf/util/tool_pmu.c
> @@ -265,6 +265,9 @@ int evsel__tool_pmu_open(struct evsel *evsel,
>  	enum tool_pmu_event ev =3D evsel__tool_event(evsel);
>  	int pid =3D -1, idx =3D 0, thread =3D 0, nthreads, err =3D 0, old_errno;
> =20
> +	if (evsel->pmu && evsel->pmu->from_env)
> +		return -EINVAL;
> +
>  	if (ev =3D=3D TOOL_PMU__EVENT_NUM_CPUS)
>  		return 0;
> =20
> @@ -627,6 +630,9 @@ int evsel__tool_pmu_read(struct evsel *evsel, int cpu=
_map_idx, int thread)
>  	bool adjust =3D false;
>  	enum tool_pmu_event ev =3D evsel__tool_event(evsel);
> =20
> +	if (evsel->pmu && evsel->pmu->from_env)
> +		return -EINVAL;
> +
>  	count =3D perf_counts(evsel->counts, cpu_map_idx, thread);
>  	if (evsel->prev_raw_counts)
>  		old_count =3D perf_counts(evsel->prev_raw_counts, cpu_map_idx, thread);

[Severity: Low]
Do evsel__tool_pmu_prepare_open(), evsel__tool_pmu_enable_cpu(), and
evsel__tool_pmu_disable_cpu() (along with evsel__tool_pmu_enable() and
evsel__tool_pmu_disable()) also need the from_env guard?

Because __evsel__prepare_open() allocates evsel->core.fd and calls
evsel__tool_pmu_prepare_open() before evsel__tool_pmu_open() fails,
__evlist__enable() and __evlist__disable() (which gate on core.fd) still
invoke the enable/disable callbacks, calling host rdclock() and returning 0.

Calling enable or disable on an unprepared from_env user_time or
system_time evsel also dereferences a NULL evsel->process_time.start_times
in xyarray__max_y().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214234747.2858=
617-1-irogers@google.com?part=3D4
