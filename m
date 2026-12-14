Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797216169;
	b=GudgjW3Je/IlyN3ufkoQ6uUOo204QVZ7xvAfZs053OUZDLQ2JKv6N0v4QArEh2OiUTJO
	 0Uliyl+yi6Is8RTxWQ7dq/U1/FwTHYWB7vrUZIGyrULRujsyV7/5He6PIbzHR435+/7XM
	 Rx1Gz0Y2kaZSsPdRx4FyWITVe2W3a3YH7VZnbN8rZTHSv1g1UzitA1XUsbsmb32hzmI2m
	 uMH96d8sDiG2pWWnagdTFUXo8p+bPb9ue3MuS4xzimAf4aEcOf5xL518lyPPs0Oq9mZjs
	 Ma3JZBBcbxzkeqfJBxJWZe/mML7/RLEUAije5YKVGSl8VOIqAQyORzJYRKyTth+3L+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216169;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Rh4g6Tx7VvxP+bqgd7eQwxqAtVAYuu/W12cnZYSvtx0=;
	b=zehWW594/Y+BoPbQ4P0YYSjoz+16eQlyjRoyID22HxEubIJOYz1uTHV5mtGbbuZbNarK
	 i+ru0fhuOF+M9kIywCiu70NYHOGGIvzKi21wNCWC+5lxmBCdS21pUVbbqVh6n9hdeGv+o
	 +8pe5ZPrrhOdWtCmVcTBUVIGD6YiCb3K/NqvBUWsy7GQ7C5+n0aKq8pdqtwkejhikfYDx
	 PAn8dPhaeWJopymSGJ++8EgzssOaSLFeLW3y2L4Rj5qPgTl85QOJlisPNsHOAC5Z9mIaM
	 RR2wNK7Z2K8F9fRpVLXYindrlDZqWGE5PIru1Ao0MkixipoPhL/qlyCMSr2O0An/LdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eyZTtBfv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99FAA606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 02:42:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eyZTtBfv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61A741F00936;
	Mon, 14 Dec 2026 02:42:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797216169;
	bh=Rh4g6Tx7VvxP+bqgd7eQwxqAtVAYuu/W12cnZYSvtx0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eyZTtBfvIyWe8k57hHtnadb9IJ53PCLq71kgq1nh+4NB6a9FbBsCuJV/hkxLAc25r
	 0YqkwaYiyxX4XcQW4/JPNUVacpHmtfqmM0RWYDM5bUXjVdW5g+y5rV3ia3JoRDme4/
	 uiOmXFh7Vi5gYxkEZy31nVBFpqv6mN96RAvBEAl4NGZLAwfxITbmagSrl4ChjBspNq
	 Uv5mxjl/qa7LFcCBllAtHnlQiuzWUwJPcrBL2LGsqvUvmMa2xBEz/8Lm/wztvUp73V
	 GHTKvA5Np8hg3z5dOtvEe761COkKW6NqKHRsuzvs9JouMnk9T+ystvt26nANTm2pz6
	 SIZwyfAaDFZPg==
Message-ID: <sashiko-outbox-267694@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf: Retry unsupported implicit guest filtering
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiangtian Feng" <jiangtianfeng@linux.alibaba.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214023222.613168-1-jiangtianfeng@linux.alibaba.com>
References: <20261214023222.613168-1-jiangtianfeng@linux.alibaba.com>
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
Date: Mon, 14 Dec 2026 02:42:48 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] perf: infinite retry loop between evsel__fallback() and
  missing-feature retry
- [Low] perf: test__implicit_gh() misses hybrid PMUs and
  test__gh_events[] duplicates
- [Low] perf: missing Fixes trailer for dcbe6e51a0bb in commit message
--

commit 00b60be918f570f99beefcfa9ca1ac41707d8e8b
Author: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

> perf: Retry unsupported implicit guest filtering
>
> When a PMU does not support guest exclusion, the PMU feature probe sets
> missing_features.exclude_guest and evsel__disable_missing_features()
> clears exclude_guest and exclude_host. However,
> evsel__detect_missing_features() does not check this flag, so an affected
> event can fail with EINVAL without using the existing fallback.
>
> Check the PMU flag in the retry condition and clear only implicit
> host/guest exclusions. The cleared attributes bound the fallback to one
> retry. Preserve explicit :G/:H/:GH requests even when another missing
> feature triggers the retry, so fallback cannot silently change the
> requested measurement scope.
>
> Keep exclude_GH tied to explicit event modifiers so implicit GH defaults
> combined with other modifiers cannot suppress the fallback.
>
> Qoder, an AI coding assistant, identified the missing retry and helped
> prepare and validate this fix.
>
> Fixes: 3b193a57baf1 ("perf tools: Detect missing kernel features properly=
")
> Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

[Severity: Low]
The parse_events__modifier_list() change also fixes a regression introduced
by dcbe6e51a0bb ("perf parse-events: Set default GH modifier properly").
Should the commit message also include:

  Fixes: dcbe6e51a0bb ("perf parse-events: Set default GH modifier properly=
")

> diff --git a/tools/perf/tests/parse-events.c b/tools/perf/tests/parse-eve=
nts.c
> index 5f6f95c8a5b40..4b1ecbfb8d097 100644
> --- a/tools/perf/tests/parse-events.c
> +++ b/tools/perf/tests/parse-events.c

[ ... ]

> @@ -415,10 +417,44 @@ static int test__checkevent_exclude_guest_modifier(=
struct evlist *evlist)
>  	evlist__for_each_entry(evlist, evsel) {
>  		TEST_ASSERT_EVSEL("wrong exclude guest", evsel->core.attr.exclude_gues=
t, evsel);
>  		TEST_ASSERT_EVSEL("wrong exclude host", !evsel->core.attr.exclude_host=
, evsel);
> +		TEST_ASSERT_EVSEL("wrong exclude_GH", evsel->exclude_GH, evsel);
>  	}
>  	return test__checkevent_symbolic_name(evlist);
>  }
> =20
> +static int test__implicit_gh(struct evlist *evlist)
> +{
> +	struct evsel *evsel =3D evlist__first(evlist);
> +
> +	TEST_ASSERT_EVSEL("wrong implicit exclude_GH", !evsel->exclude_GH, evse=
l);
> +	TEST_ASSERT_EVSEL("wrong implicit exclude guest",
> +			  !evsel->core.attr.exclude_guest, evsel);
> +	TEST_ASSERT_EVSEL("wrong implicit exclude host",
> +			  evsel->core.attr.exclude_host, evsel);
> +	return test__checkevent_symbolic_name(evlist);
> +}

[ ... ]

> @@ -2532,6 +2579,43 @@ static const struct evlist_test test__events_pmu[]=
 =3D {
>  	},
>  };
> =20
> +static const struct evlist_test test__gh_events[] =3D {
> +	{
> +		.name =3D "instructions:u",
> +		.check =3D test__implicit_gh,
> +		.implicit_gh =3D true,
> +	},
> +	{
> +		.name =3D "{cpu-cycles,instructions}:u",
> +		.check =3D test__group_implicit_gh,
> +		.implicit_gh =3D true,
> +	},
> +	{
> +		.name =3D "instructions:G",
> +		.check =3D test__checkevent_exclude_host_modifier,
> +	},
> +	{
> +		.name =3D "instructions:H",
> +		.check =3D test__checkevent_exclude_guest_modifier,
> +	},
> +	{
> +		.name =3D "{cpu-cycles,cache-misses:G}:H",
> +		.check =3D test__group_gh1,
> +	},
> +	{
> +		.name =3D "{cpu-cycles,cache-misses:H}:G",
> +		.check =3D test__group_gh2,
> +	},
> +	{
> +		.name =3D "{cpu-cycles:G,cache-misses:H}:u",
> +		.check =3D test__group_gh3,
> +	},
> +	{
> +		.name =3D "{cpu-cycles:G,cache-misses:H}:uG",
> +		.check =3D test__group_gh4,
> +	},
> +};

[Severity: Low]
Does test__implicit_gh() miss additional core PMU evsels on hybrid systems?
Unlike test__group_implicit_gh() and the sibling modifier tests, it checks
only evlist__first(evlist) instead of asserting evlist__nr_entries(evlist) =
=3D=3D
num_core_entries(evlist) and iterating with evlist__for_each_entry().

Also, the six non-implicit entries in test__gh_events[] duplicate cases
already run in test__events[], while explicit :G/:H group modifiers with
implicit_gh =3D true are not tested.

> diff --git a/tools/perf/util/evsel.c b/tools/perf/util/evsel.c
> index d060fca8090f6..bed5927912685 100644
> --- a/tools/perf/util/evsel.c
> +++ b/tools/perf/util/evsel.c
> @@ -2572,7 +2572,8 @@ static void evsel__disable_missing_features(struct =
evsel *evsel)
>  		evsel->open_flags &=3D ~(unsigned long)PERF_FLAG_FD_CLOEXEC;
>  	if (perf_missing_features.mmap2)
>  		evsel->core.attr.mmap2 =3D 0;
> -	if (evsel->pmu && evsel->pmu->missing_features.exclude_guest)
> +	if (!evsel->exclude_GH && evsel->pmu &&
> +	    evsel->pmu->missing_features.exclude_guest)
>  		evsel->core.attr.exclude_guest =3D evsel->core.attr.exclude_host =3D 0;
>  	if (perf_missing_features.lbr_flags)
>  		evsel->core.attr.branch_sample_type &=3D ~(PERF_SAMPLE_BRANCH_NO_FLAGS=
 |
> @@ -2943,6 +2944,11 @@ static bool evsel__detect_missing_features(struct =
evsel *evsel, struct perf_cpu
>  	errno =3D old_errno;
> =20
>  check:
> +	if ((evsel->core.attr.exclude_guest || evsel->core.attr.exclude_host) &&
> +	    !evsel->exclude_GH && evsel->pmu &&
> +	    evsel->pmu->missing_features.exclude_guest)
> +		return true;
> +
>  	if ((evsel->core.attr.defer_callchain || evsel->core.attr.defer_output)=
 &&
>  	    perf_missing_features.defer_callchain)
>  		return true;

[Severity: Medium]
Can this trigger an infinite retry loop between evsel__fallback() and
evsel__detect_missing_features()?

On a PMU advertising both PERF_PMU_CAP_NO_EXCLUDE and
PERF_PMU_CAP_NO_INTERRUPT (for example AMD uncore DF in amd_uncore_df_init(=
)),
opening a sampling event with exclude_guest=3D0 and exclude_GH=3D0 in perf =
record
fails with -EOPNOTSUPP.  record__open() calls evsel__fallback(), which leav=
es
exclude_GH at 0 and does not check fallenback_eopnotsupp:

tools/perf/util/evsel.c:evsel__fallback() {
    ...
	} else if (err =3D=3D EOPNOTSUPP && !evsel->core.attr.exclude_guest &&
		   !evsel->exclude_GH) {
		...
		if (asprintf(&new_name, "%s%sH", name, sep) < 0)
			goto no_fallback;

		free(evsel->name);
		evsel->name =3D new_name;
		/* Apple M1 requires exclude_guest */
		scnprintf(msg, msgsize, "Trying to fall back to excluding guest samples");
		evsel->core.attr.exclude_guest =3D 1;
		evsel->fallenback_eopnotsupp =3D true;
		return true;
	}
    ...
}

On the retry, perf_try_init_event() returns -EINVAL for exclude_guest=3D1 on
the PERF_PMU_CAP_NO_EXCLUDE PMU.  With this change,
evsel__detect_missing_features() now returns true and
evsel__disable_missing_features() clears exclude_guest back to 0, so the
inner retry fails with -EOPNOTSUPP again.  record__open() then re-enters
evsel__fallback() indefinitely, appending "H" to evsel->name on every
iteration until OOM.

Guarding evsel__fallback() with !evsel->fallenback_eopnotsupp (or checking
it in the missing-feature retry path) would break the cycle.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214023222.6131=
68-1-jiangtianfeng@linux.alibaba.com?part=3D1
