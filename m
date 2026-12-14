Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246102;
	b=MaLEUE/ANmfnsyt7A0vTvHDdPqVwvERzjyVCKJSauGsms8KXdR4ouDqY5Pqtnc36jL0y
	 h8bDCiRYo+1F2AnC3WX7n+S7X2eEBSwwZQUtnHMWjCKm7qw2waxNdwPcIUKD+ibG/nLdt
	 Dfl0flMlnOUP3YpBiNVCA78NIEO5dVQShpnzJTyMW1VDfblzvuGaJX53y37rMvvTnYZ1g
	 DP6wQgVH9sYYdjPsws/r15FBIYpP6ytGBEfdO1hVZR5ITgiCF/A42zU2UuFOiwIvfvzzj
	 P5yVwDLVVtW5kSD61MxkL0OpXjtP+SyGqHUu7iN0sVCQ0caS1412SU/0yGSQtgg7F7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246102;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lwTWdMyr64ODRrjcna4d/Zf+wCCURsLdji1Dnf8MRoY=;
	b=hf3/4jeqjlVsFjMqFHeFXNMWZR24ssp39x5AICVK90fmDzE37cGcI+bN6yeMzvuPO6rM
	 QDGx3Jyz1Q2qyKPV2nHNdZdv1XMntb+xSSIRh2j8roBJ235dR/LD3bSKF89ZxtsCQYu6H
	 hPu/zMAoGwNrs+Bd4s1QFgsusKs0xEURLK3HUoeWBH+7oAmmaqJNSVEAtweMp/1ECNDRQ
	 Mp8/3Ohhmi3DBrZkjxBPOpb75752aof201bzqfYcfqPQv5ejLoEaTDO4a+d99FLwOJYBR
	 /iKQzqozvhay51eZU0ZfiwdjP8MGjUV6MMmeZ8GnDDBtNi5znkmnhvyW6tk8/kA0nbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bT9tOKvj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CFD4606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 11:01:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bT9tOKvj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D944D1F00936;
	Mon, 14 Dec 2026 11:01:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797246102;
	bh=lwTWdMyr64ODRrjcna4d/Zf+wCCURsLdji1Dnf8MRoY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=bT9tOKvjlt2ox3QY1gZqrVviJPrljxnHnxzmbMm2zCv1XFCZsZQnbGdIefCMWGBJX
	 A7xVNrJOi7Kg3Qp4h3yNezLX3udSZXW/0NnOXqrWpd0Ua8bQ/3yS8Vdm/QTVMRGCAR
	 9jNtPeQUIbiA/e9883rWpNRIuGpnlTwaHdtvERl1zjZBBy1us91Mvex4uz35x9UP0k
	 HjnGD+9iE+IGBk3kPwJMkh4WFKslARcxdpCnFaYqd7ZxxrR6HOimezqDfxNz9l87wG
	 uM1rUqu+AEvzd7tonbSKHYiI3Nkh3A7WxT9fonJyXEmjwHQpqAI0sdNEK6xm9Q/BvF
	 APHLlzvRz9EMg==
Message-ID: <sashiko-outbox-268365@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v20] perf stat: Refuse a group mixing tool and kernel
 events
Reply-To: sashiko-reviews@lists.linux.dev
To: "TAKANO Mitsuhiro" <takano32@gmail.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261214103822.4062332-1-takano32@gmail.com>
References: <20261214093243.3941497-1-takano32@gmail.com>
 <20261214103822.4062332-1-takano32@gmail.com>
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
Date: Mon, 14 Dec 2026 11:01:41 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] perf test: stat+tool_group.sh {cycles:R,cycles} refusal fails
  on x86
- [Medium] perf test: refused_unopened() regex fails on hybrid
  uniquified names
- [Low] perf evsel: get_group_fd() hybrid CPU check runs before unopened
  leader checks
- [Low] perf stat: check_unopened_in_group() aggregates weak_group from
  leader
--

commit 52963dd59c942f5cc3ead64c299b1d58519d90fc
Author: TAKANO Mitsuhiro <takano32@gmail.com>

perf stat: Refuse a group mixing tool and kernel events

This commit rejects event groups in perf stat that mix kernel events with
non-perf_event_open events or a retire-latency leader, skips unopened group
members during enable and disable, and guards get_group_fd() against leaders
without a perf_event_open descriptor.  It also adds a shell test and updates
perf-stat documentation.

Link: https://lore.kernel.org/all/sashiko-outbox-227849@kernel.org/
Link: https://lore.kernel.org/all/sashiko-outbox-231330@kernel.org/
Link: https://lore.kernel.org/all/sashiko-outbox-232396@kernel.org/
Link: https://lore.kernel.org/all/sashiko-outbox-249097@kernel.org/
Link: https://lore.kernel.org/all/sashiko-outbox-249088@kernel.org/
Link: https://lore.kernel.org/all/sashiko-outbox-260106@kernel.org/
Link: https://lore.kernel.org/all/sashiko-outbox-265944@kernel.org/
Link: https://lore.kernel.org/all/20261111-tool-pmu-leader-v2-1-3faa0fb98c5=
1@gmail.com/
Link: https://lore.kernel.org/all/awC_aZXD5FBGu4mO@google.com/
Link: https://lore.kernel.org/all/awTXdgY38s2bijW5@google.com/
Link: https://lore.kernel.org/all/20261123071913.653315-7-irogers@google.co=
m/
Link: https://lore.kernel.org/all/CAP-5=3DfUOaOWU2bk5tzYGcbbY30-py9een3R7Ai=
tMw8eTN13+aA@mail.gmail.com/

> diff --git a/tools/perf/builtin-stat.c b/tools/perf/builtin-stat.c
> index 37752d6bfef45..b1fdf092fd0d9 100644
> --- a/tools/perf/builtin-stat.c
> +++ b/tools/perf/builtin-stat.c
> @@ -2469,6 +2469,135 @@ static int parse_tpebs_mode(const struct option *=
opt, const char *str,
>  }
>  #endif // HAVE_ARCH_X86_64_SUPPORT
> =20

[ ... ]

> +			if (evsel__is_non_perf_event_open_pmu(pos) ||
> +			    (pos =3D=3D leader && evsel__is_retire_lat(pos))) {
> +				if (!unopened)
> +					unopened =3D pos;
> +			} else if (!evsel__is_retire_lat(pos)) {
> +				has_kernel =3D true;
> +			}
> +			weak |=3D pos->weak_group;

[ ... ]

> +		if (weak && (evsel__is_non_perf_event_open_pmu(leader) ||
> +			     evsel__is_retire_lat(leader)))
> +			continue;

[Severity: Low]
Can aggregating weak from the leader skip the refusal when no kernel member
is actually weak?

On x86 systems with Intel perf metrics,
parse_events__sort_events_and_fix_groups() merges force-grouped topdown
events under slots without propagating weak_group.  For an input such as
perf stat -e '{cycles,topdown-retiring},{slots:R}:W' -- true,
arch_evlist__cmp() sorts slots:R first as the weak leader while the kernel
members keep weak_group false.

Because weak is set from leader, check_unopened_in_group() lets the group
through, but __run_perf_stat() only calls evlist__reset_weak_group() when
counter->weak_group is true on the failing non-leader member.  The group is
never split and perf stat exits 0 printing <not supported> instead of
refusing with -EINVAL.  Setting weak only inside the kernel-member branch
would match __run_perf_stat().

> diff --git a/tools/perf/tests/shell/stat+tool_group.sh b/tools/perf/tests=
/shell/stat+tool_group.sh
> new file mode 100755
> index 0000000000000..737aaf61e79df
> --- /dev/null
> +++ b/tools/perf/tests/shell/stat+tool_group.sh

[ ... ]

> +refused_unopened() {
> +  local group=3D"$1" name=3D"$2" rc=3D0 pattern
> +
> +  pattern=3D"^An event perf does not open cannot be grouped with kernel =
events: "
> +  pattern=3D"${pattern}(${name})([/:][^ ]*)?\$"

[Severity: Medium]
Will this regex fail on hybrid systems with multiple core PMUs?

When unqualified '{cycles:R,cycles}' expands across core PMUs,
__parse_events() calls evlist__uniquify_evsel_names() and
evsel__uniquify_counter() rewrites cycles:R to <pmu>/cycles/R.  Because
pattern anchors (${name}) directly after ': ' and expects a literal colon,
refused_unopened() rejects the uniquified name.

[ ... ]

> +refused_unopened '{cycles:R,cycles}' cycles:R

[Severity: Medium]
Does this test case fail unconditionally on x86?

On x86, parse_events__sort_events_and_fix_groups() sorts group members with
arch_evlist__cmp(), which moves retire-latency events out of the leader
position:

tools/perf/arch/x86/util/evlist.c:arch_evlist__cmp() {
    ...
	/* Retire latency event should not be group leader*/
	if (lhs->retire_lat && !rhs->retire_lat)
		return 1;
	if (!lhs->retire_lat && rhs->retire_lat)
		return -1;
    ...
}

As a result, cycles becomes the group leader and check_unopened_in_group()
accepts the group, exiting 0 instead of 22 unless :X is used to prevent
regrouping.  tools/perf/Documentation/perf-stat.txt also states that a group
led by :R is refused without noting this x86 regrouping behavior.

> diff --git a/tools/perf/util/evsel.c b/tools/perf/util/evsel.c
> index d060fca8090f6..555904141baa2 100644
> --- a/tools/perf/util/evsel.c
> +++ b/tools/perf/util/evsel.c

[ ... ]

> @@ -2371,23 +2418,52 @@ static int get_group_fd(struct evsel *evsel, int =
cpu_map_idx, int thread)
>  		return -1;
> =20
>  	/*
> -	 * Leader must be already processed/open,
> -	 * if not it's a bug.
> +	 * Leader must already be processed/open, unless it is one of the
> +	 * events perf reads itself: a tool event keeps a procfs descriptor
> +	 * or none, and a retire-latency event keeps none.  Both are refused
> +	 * below rather than treated as a bug.
>  	 */
> -	BUG_ON(!leader->core.fd);
> -
>  	cpu_map_idx =3D evsel__hybrid_group_cpu_map_idx(evsel, cpu_map_idx);
>  	if (cpu_map_idx =3D=3D -1)
>  		return -1;
> =20
> +	if (evsel__is_non_perf_event_open_pmu(leader)) {
> +		/*
> +		 * A tool event has no perf_event_open() descriptor, or has
> +		 * only a procfs one (user_time, system_time); hwmon keeps a
> +		 * sysfs one and drm keeps none.  None of them can be a group
> +		 * fd for the members.  builtin-stat.c decides on the weak
> +		 * group split from errno.
> +		 */
> +		errno =3D EINVAL;
> +		return -2;
> +	}
> +	/*
> +	 * A leader that was never opened, or whose open freed its
> +	 * descriptor, has no group fd to hand out.  A retire-latency
> +	 * leader is read by the TPEBS reader rather than opened, and a
> +	 * weak group keeps it, so report it the way the open loop
> +	 * expects instead of reading the NULL array.
> +	 */
> +	if (!leader->core.fd) {
> +		errno =3D EINVAL;
> +		return -2;
> +	}

[Severity: Low]
Can returning -1 from evsel__hybrid_group_cpu_map_idx() bypass the new
unopened-leader checks?

In callers that do not run evlist__check_cpu_maps(), such as
perf record -a -e '{duration_time,cpu_atom/cycles/}:W' on a hybrid system
where CPU 0 is a P-core, duration_time uses CPU 0 while cpu_atom/cycles/
uses E-core CPUs.  evsel__hybrid_group_cpu_map_idx() returns -1 before
either leader check runs, so cpu_atom/cycles/ opens standalone without
triggering evlist__reset_weak_group() and remains attached to the removed
duration_time leader.  Moving both leader checks ahead of
evsel__hybrid_group_cpu_map_idx() would reject unopened leaders consistentl=
y.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214103822.4062=
332-1-takano32@gmail.com?part=3D1
