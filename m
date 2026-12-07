Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796620911;
	b=RKxW3LyMFE/jcu2raHfSJUb+UIZr2xb3CijK3bw/teAhFHgLAM9HH+ngg6By5mp07s0O
	 Eopp5No6db4mKo83UFp4Tw69lwwGja3vv70qMydfeSzfdt1s35AHSWpL8YP/JiQfgQFnJ
	 F5n5w6NNi2K76z9qJ2FJA7MW10SxtcpQ9zS37lsTCS2mL0hZ+8rMRK8RmjgfXTH1cNTSA
	 LnHQzEVRQ2XonXk+chkTUwraFhNDQ7LrHIVCCxpyyOk73V4MljlL+iY/7SblIhPwoaFy8
	 lGaG0yMa+t2EeavEtloP4X0mYssQSx4QZVD9zh4g7w1EdGYv03ekfx7LBzJglP8Hnfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796620911;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=iShePTfdiVkJCZcDSmauiaxenG1HvkqsAOjpA3awYeQ=;
	b=35M2lLKHrASavENl8Up7r6BfuMF/apCm+E9aHciiB6B0kTXTn0eEQbwgUPOZ3LCuKNO3
	 gddNpapd5V5GbBMtWFupJ9ausb+Nezy04/oEjveoM32ZLzRax1Erf9shl5HpjNMuTxcL+
	 iog85olOe6j/X/Hx/TFfKZbY11Kt0jvkEbQXOrWb4xlkd9hWnl32v3Mpb4bSnv6l2gI9k
	 TV8XjwVbgZisliJ8/h/z+BRJnOEYNlVxTK5xf86jLk1+JvjJyecOawuqnS0WCpeQKUBmi
	 beQZhsAd7FDnWTmm08qgcKX49icRAwChv/Y+C6dnafPdsCVD9oMI4KJak2G9Kx4toiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nisLaHCx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59DC4606A33E
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 05:21:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nisLaHCx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFC0D1F00936;
	Mon,  7 Dec 2026 05:21:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796620910;
	bh=iShePTfdiVkJCZcDSmauiaxenG1HvkqsAOjpA3awYeQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nisLaHCxw0pJp3G34TdoImB0rBOea9YF1usikoS1pQCWwgc1xS46X0zu0UBDET0j+
	 iqvpXmrBzKrHOVbsSt92Ns57HdXBzjE/385NHTyOprWD7dcvRGGlnU7sH7KBNZY4Id
	 E7/TzU5QKViwnaq31srz+HhdK5Rzoc8awMx35t+0nSX7gWeCIb1E84ZO2QDP5S6jKn
	 nluMBNUOK+l2bxbiqodn82GDYOjydx/9ulamp7YQOzeCdVfzKk3Ej+cNRnzDKFDnRy
	 KTnyHZQLvTbx926IbByiceeyoHFSObJ0HH6A042HEYpHfFDA8g6xukGWE/zcaaiKYc
	 03zWSs3WzvLEA==
Message-ID: <sashiko-outbox-253344@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 23/32] perf metricgroup: Share metric events by their
 counter encoding
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261207043316.1158103-24-irogers@google.com>
References: <20261207043316.1158103-1-irogers@google.com>
 <20261207043316.1158103-24-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 05:21:50 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] tools/perf: event sharing ignores first_wildcard_match in
  metricgroup.c
- [Medium] tools/perf: conflicting metric_leader families share
  unclaimed evsel
- [Medium] perf metricgroup: per-metric parse_ids() repeats sysfs and
  PMU scans
- [Low] perf metricgroup: parse_groups() shares per-metric_event
  is_default flag
- [Low] perf metricgroup: legacy_hw_key() overwrites non-zero
  config1..config4
--

commit 9edf4d70da912c0728b6438316efbbe182d5091d
Author: Ian Rogers <irogers@google.com>

perf metricgroup: Share metric events by their counter encoding

This commit replaces name-based metric event sharing with an evsel
matcher that compares counter encodings, modifiers, CPUs, and cgroups so
metrics can reuse events from earlier metrics or the command line.

> diff --git a/tools/perf/util/metricgroup.c b/tools/perf/util/metricgroup.c
> index 77efd2a09ef6a..853f48548f441 100644
> --- a/tools/perf/util/metricgroup.c
> +++ b/tools/perf/util/metricgroup.c

[ ... ]

> +/* Copy the counter encoding, but not the PMU name or modifiers, of @src=
. */
> +static void counter_key__set_counter(struct counter_key *key, const stru=
ct counter_key *src)
> +{
> +	key->type =3D src->type;
> +	key->config =3D src->config;
> +	key->config1 =3D src->config1;
> +	key->config2 =3D src->config2;
> +	key->config3 =3D src->config3;
> +	key->config4 =3D src->config4;
> +}

[ ... ]

> +	if (key->type =3D=3D PERF_TYPE_HARDWARE && pmu && pmu->is_core)
> +		legacy_hw_key(matcher, pmu->name, key->config, key);
> +}

[Severity: Low]
Can legacy_hw_key() silently erase non-zero config1..config4 fields on
PERF_TYPE_HARDWARE events?

An event such as cpu/legacy-hardware-config=3D0,acr_mask=3D1/ keeps
attr.type =3D=3D PERF_TYPE_HARDWARE alongside a non-zero config2 that
intel_pmu_hw_config() uses for Intel Auto Counter Reload.  When
legacy_hw_key() resolves the plain sysfs alias and calls
counter_key__set_counter(), it overwrites key->config1..config4 with
zeros, allowing the matcher to share that event with an unmodified metric
event like cpu/cpu-cycles/ and produce wrong counts.

Checking that key->config1..config4 are all zero before calling
legacy_hw_key() would avoid dropping those fields.

[ ... ]

> +static bool metric_leader_compatible(const struct evsel *evsel, int metr=
ic_sources,
> +				     const struct evsel *mapped_metric_leader,
> +				     const struct evsel_matcher_entry *entry)
> +{
> +	const struct evsel *pos =3D entry->evsel;
> +
> +	if (!evsel->metric_leader || metric_sources =3D=3D 0)
> +		return true;
> +
> +	if (evsel->metric_leader =3D=3D evsel) {
> +		if (!pos->metric_leader)
> +			return true;
> +		return pos->metric_leader =3D=3D pos && entry->source_count =3D=3D met=
ric_sources;
> +	}
> +
> +	if (!mapped_metric_leader)
> +		return false;
> +	if (!mapped_metric_leader->metric_leader)
> +		return !pos->metric_leader && pos !=3D mapped_metric_leader;
> +	return pos->metric_leader =3D=3D mapped_metric_leader;
> +}

[Severity: Medium]
Should event matching also check first_wildcard_match compatibility?

perf stat merges multi-PMU counter stats in evsel__merge_aliases() and
gates display in print_counter_aggrdata() using first_wildcard_match,
independently of metric_leader.  Neither counter_key__equal() nor
metric_leader_compatible() verifies that the candidate evsel has a
compatible first_wildcard_match relationship.

For example, with "perf stat -e uncore_imc_0/cas_count_read/,\
uncore_imc_1/cas_count_read/ -M Memory_BW", both command-line events have
first_wildcard_match =3D=3D NULL, so metric__adopt_events() shares them und=
er
one metric_leader without merging their stats.  Memory_BW then evaluates
using only uncore_imc_0's count while source_count is 2, and
print_counter_aggrdata() prints the metric a second time on uncore_imc_1.

Conversely, a single-PMU metric that shares a non-leader wildcard -e event
(first_wildcard_match !=3D NULL, such as under --hybrid-merge) is silently
dropped from output when print_counter_aggrdata() returns early.

[ ... ]

> +	/* Fix up the metric ids and metric leaders of the events. */
> +	for (i =3D 0; i < nr; i++) {
> +		struct evsel *leader;
> +
> +		if (st.dropped[i])
> +			continue;
> +		leader =3D st.own[i]->metric_leader;
> +		if (leader)
> +			leader =3D own_evsel__mapped(&st, leader);
> +		if (!st.map[i]) {
> +			st.own[i]->metric_leader =3D leader;
> +			continue;
> +		}
> +		pr_debug("Using event %s for metric %s's event %s\n",
> +			 evsel__name(st.map[i]), m->metric_name, evsel__name(st.own[i]));
> +		ret =3D evsel__copy_metric_ids(st.map[i], st.own[i]);
> +		if (ret)
> +			goto out;
> +		if (st.own[i]->collect_stat)
> +			st.map[i]->collect_stat =3D true;
> +		if (leader && !st.map[i]->metric_leader) {
> +			st.map[i]->metric_leader =3D leader;
> +			if (matcher)
> +				evsel_matcher__adjust_source_count(matcher, leader, 1);
> +		}
> +	}

[Severity: Medium]
Can two metric_leader families within the same metric claim the same
unclaimed evsel and corrupt its source_count?

During the matching pass in metric__adopt_events(),
metric_leader_compatible() accepts any candidate with
pos->metric_leader =3D=3D NULL without tracking claims made earlier in the
same metric.  Because st.map[i]->metric_leader and the matcher's
source_count are only updated here in the fixup loop, a metric referencing
both a single-PMU event (such as cpu_core/cycles/, ml_sources =3D=3D 1) and=
 a
multi-PMU event covering the same counter (cpu_core and cpu_atom cycles,
ml_sources =3D=3D 2) can map both leaders to the same unclaimed -e event C0=
 on
cpu_core and the sibling to C1 on cpu_atom.

The fixup loop then copies both metric IDs onto C0 and sets
C1->metric_leader =3D C0, inflating evsel__source_count(C0) to 2 for the
single-PMU identifier and poisoning the matcher's source_count for later
metrics.

[ ... ]

> +	list_for_each_entry(m, &metric_list, nd) {
> +		ret =3D parse_ids(fake_pmu, m->pctx, m->modifier, m->group_events, &m-=
>evlist,
> +				filter_pmu, cputype_filter);
> +		if (ret)
> +			goto out;
> +
> +		ret =3D setup_metric_events(fake_pmu ? "all" : m->pmu, m->pctx->ids,
> +					  m->evlist, &m->metric_events);
> +		if (ret) {
> +			pr_err("Cannot resolve IDs for %s: %s\n",
> +				m->metric_name, m->metric_expr);
> +			goto out;
> +		}
> +
> +		ret =3D metric__adopt_events(m, perf_evlist, metric_no_merge ? NULL : =
&matcher);
>  		if (ret)
>  			goto out;
>  	}

[Severity: Medium]
Does calling parse_ids() per metric regress startup latency on large
metric sets?

Previously, build_combined_expr_ctx() deduplicated ungrouped, unmodified
metric IDs into one parse_ids() call, and expr__subset_of_ids() skipped
parsing subset grouped metrics.  Now every metric in metric_list runs a
full parse_ids() and metric__adopt_events() only to discard duplicate
evsels.

For bare metric IDs on systems with many PMUs (such as "perf stat
--metric-no-group -M all" on Sapphire Rapids with 322 metrics and 100+
PMUs), each repeated event parse re-runs perf_pmus__find() with uncached
sysfs openat() calls (since read_pmu_types never sets the HWMON/DRM bits)
and scans all PMUs via perf_pmu__have_event() and
pmu_events_table__find_event().  Combining ungrouped unmodified metrics
into one parse_ids() call or caching parsed encodings by ID and modifier
would preserve the previous O(unique_events * PMUs) scaling.

[ ... ]

>  		expr->default_metricgroup_name =3D m->default_metricgroup_name;
>  		me->is_default =3D is_default;
>  		list_add(&expr->nd, &me->head);

[Severity: Low]
Can sharing a display_evsel across Default and non-Default parse_groups()
calls corrupt output through me->is_default?

When a Default metric and a non-Default metric share the same
display_evsel, both metric_exprs land on the same struct metric_event with
a single me->is_default flag.  Even after commit "perf stat: Share events
between metrics and command line events" stops clearing me->is_default,
"perf stat -M Default --topdown --td-level=3D2 --no-metric-only" on Alder
Lake shares TOPDOWN_BE_BOUND.ALL between tma_backend_bound (Default) and
tma_resource_bound (TopdownL2) and prepends tma_resource_bound ahead of
tma_backend_bound on me->head with me->is_default =3D=3D true.

In perf_stat__print_shadow_stats_metricgroup(), the prepended entry has an
empty default_metricgroup_name, emitting a malformed empty metricgroup
header and returning early when the name changes to "TopdownL1".  Because
perf_stat__print_shadow_stats() ignores that return value when
evsel->default_metricgroup is false, tma_backend_bound is silently
dropped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207043316.1158=
103-1-irogers@google.com?part=3D23
