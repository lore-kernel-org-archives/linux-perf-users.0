Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796620979;
	b=3h2cpmnVZfroVlFhb0zmGjNmlBQtgocigjDfUQS6+4NrB3RtFafFHjDK/6ZlGVGfAV0R
	 ca+XcmNwioXdTphw0XfrSpc1qrKwf2SYG00NN6PqlKg0wr/Vam7gC6dKakv/sJpkcZ1Jz
	 ts0Rzk3MktmxG19RUP2PnxMON7pLDHEydpVDqAGT9148e61Hyi4LWd2OYjkNYVIcf26MM
	 hi4bzvKrdt+/jN8vVkNi8djW7b/8pqlbnaNf5nGl/Fbh57Kr5KLuwzwAc8HhOWfu5Co81
	 IANFWnrfC8Isd4jXe5/S7E2cpjMQYV7agFyOeV8Vgd+W46CzFHWp/m0O8xN0zF7fdsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796620979;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=3fuQXjQEniGc/EAwt07r/vx5sNo11nj/rTga/8Puozk=;
	b=K8583+CLKUbODtXMIoFL4mtW9wxr66CEwszUT9vQvzT9vzeAWyeiz3/fklip29azjM1r
	 QQuJ6aHOu3gtKMENTfiyspQC0yDJJcDZih9dNVQ9m+kU5T0vdSmbwFvKXC/i5msIlJhXL
	 237Iolkflv3jVYjWjgQhdsiif7f1gN6qtdL/8t/fLGScl3PO2rjw5tvYlcxPxgkWKg1jA
	 V7pKbLVci71K7yFLu8uBks2qnlMcO94fT1CcNEwmT2FMUrxE2Pal18jr0gRzMB24dmnce
	 0hekpLWq5dO6z5OojlEwQajGiOfM47+TtghxACt5Noc/HscZC3CTj8Twd1DhVVmuaFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iZNjhUDy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 927B9606A31D
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 05:22:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iZNjhUDy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C3171F0093B;
	Mon,  7 Dec 2026 05:22:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796620979;
	bh=3fuQXjQEniGc/EAwt07r/vx5sNo11nj/rTga/8Puozk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iZNjhUDyG2hAe47hpuu4AR5F7d3fmPbpPHGmTN5xsP/+kmHnF6//N5hZY6ltbMQ71
	 UYn+QSA5aVk5GfAM3R5dkC/mDbhjG0V6d8OVSsICJgd530+10qDHr+6GhXqaMI/ud4
	 bgAivey/UvZ6NErJY8F/VRIlsn0ogtEcptlYHV5rRWUs4xSaZqL+IWOVKXximFLXZs
	 u4iT9W1AHdQy1sOhCa0ajzsjb7qv6u2hoHWGH79h3R/krX5dpjeYUBv5h6mk4XgJBd
	 QkmkdZEVME1YOrAdrCfUHS/fD4l9C/Of8hS1DkYgIDEQqlwsHrM3HfpbdCma55ULCB
	 vmTjnmY9AMh0w==
Message-ID: <sashiko-outbox-253347@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 28/32] perf metricgroup: Improve matching of metrics
 to recorded events
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261207043316.1158103-29-irogers@google.com>
References: <20261207043316.1158103-1-irogers@google.com>
 <20261207043316.1158103-29-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 05:22:58 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Medium] perf metricgroup: stderr error flood during speculative
  metric matching
- [Medium] perf metricgroup: __add_metric() loses offline perf_env via
  pmus->env
- [Medium] perf metricgroup: find_matching_metrics_cb() drops hybrid PMU
  metrics
- [Medium] perf metricgroup: seed_recorded_pmu_aliases() skips bare
  event names
- [Medium] perf metricgroup: path traversal in legacy_hw_key() host PMU
  lookup
- [Medium] perf metricgroup: O(M*T) uncached CPUID regex scan in metric
  matching
- [Medium] perf metricgroup: add_matching_metric_evlist() duplicates
  uncore PMU metrics
- [Low] perf: parse_events_add_pmu() drops unconfigured terms on legacy
  aliases
- [Low] perf: evsel__warn_user_requested_cpus() uses host CPUs for
  offline perf_env
--

commit 86629a0d341e61e4c0a27a2ffccc0dcf08357c88
Author: Ian Rogers <irogers@google.com>

perf metricgroup: Improve matching of metrics to recorded events

This commit replaces the type/config comparison used to match metrics to
recorded events with the evsel matcher, propagates struct perf_env for
offline and cross-architecture matching, and seeds missing sysfs aliases
from recorded events.

> diff --git a/tools/perf/util/metricgroup.c b/tools/perf/util/metricgroup.c
> index 0ea1bf866e826..bc4edadac7d1f 100644
> --- a/tools/perf/util/metricgroup.c
> +++ b/tools/perf/util/metricgroup.c

[ ... ]

> @@ -713,14 +834,41 @@ static bool legacy_hw_key(struct evsel_matcher *mat=
cher, const char *pmu_name,

[ ... ]

> +	if (found !=3D 1 && pmu->from_env) {
> +		struct perf_pmu *host_pmu =3D
> +			perf_pmus__find(perf_env__pmus(host_env()), pmu_name);

[Severity: Medium]
Can a crafted perf.data file traverse out of /sys/bus/event_source/devices/
through this host PMU lookup?

pmu_name is read from HEADER_HYBRID_TOPOLOGY or HEADER_PMU_MAPPINGS via
do_read_string() without rejecting slashes, "..", or overlong paths.
perf_pmus__find() -> perf_pmu__lookup() -> perf_pmu__pathname_fd() formats
"%s/%s" with scnprintf() and passes it to openat(), so an absolute or
dot-dot pmu_name can open arbitrary host files (such as a blocking FIFO) or
load an attacker-controlled directory as a host PMU.

Validating that pmu_name is a single safe path component before calling into
sysfs (or inside perf_pmu__pathname_fd()) would prevent this.

[ ... ]

> @@ -1302,150 +1724,456 @@ static bool evsel_matcher__find_group(struct ev=
sel_matcher *matcher, struct evse

[ ... ]

> +			evlist__for_each_entry(metric_evlist, pos) {
> +				struct evsel *data_evsel;
> +				struct metric_event *data_me;
> +				struct metric_expr *copy;
> +
> +				if (pos !=3D leader &&
> +				    (pos->metric_leader !=3D leader ||
> +				     !evsel__shares_metric_id(pos, leader)))
> +					continue;
> +
> +				data_evsel =3D evsel_matcher__find(&args->matcher, pos,
> +								 /*leader=3D*/NULL);
> +				if (!data_evsel)
> +					continue;
> +
> +				copy =3D metric_expr__dup_for_data(args, metric_evlist, expr,
> +								 pos->pmu, data_evsel);
> +				if (!copy)
> +					continue;
> +				if (metric_events__contains(evlist__metric_events(data_evlist),
> +							    copy)) {
> +					metric_expr__delete(copy);
> +					continue;
> +				}
> +				data_me =3D metricgroup__lookup(evlist__metric_events(data_evlist),
> +							      data_evsel, /*create=3D*/true);
> +				if (!data_me) {
> +					metric_expr__delete(copy);
> +					return -ENOMEM;
> +				}
> +				data_evsel->metric_leader =3D data_evsel;

[Severity: Medium]
Does this loop duplicate multi-instance uncore metrics across every uncore
PMU instance instead of aggregating them?

add_matching_metric_evlist() does not distinguish wildcard uncore PMU
siblings (such as uncore_imc_0..N or uncore_cha_0..N) from hybrid core PMUs.
Because recorded evsels from perf.data do not preserve first_wildcard_match,
perf_stat_merge_counters() leaves each instance unmerged, and setting
data_evsel->metric_leader =3D data_evsel with a separate metric_expr copy p=
er
instance causes N duplicate rows (and N identical columns under
--metric-only) with wrong values.

For example, memory_bandwidth_read reports ~1/N of total bandwidth per IMC
channel, mixed metrics like UNC_CHA_TOR_INSERTS.IA_MISS_CRD /
INST_RETIRED.ANY pair a single CHA slice with all-core instructions, and
metrics combining two multi-instance uncore PMUs fall through in
metric_evsel_on_pmu() to only the first instance of the second PMU.

[ ... ]

> +	evlist__set_env(metric_evlist, evlist__env(args->evlist));

[Severity: Medium]
Will switching metric_evlist to the perf.data from_env PMUs flood stderr
with event syntax errors during speculative metric matching?

from_env PMUs do not have sysfs-only aliases (such as msr/tsc, topdown-*, or
power/energy-*) unless seed_recorded_pmu_aliases() saw them in the recorded
events.  When metricgroup__parse_groups() tries every metric in the table,
every metric referencing an unrecorded sysfs-only event fails in
__parse_events(), and parse_ids() unconditionally calls
parse_events_error__print(), which prints directly to stderr via
fprintf(stderr, ...).

> +	ret =3D metricgroup__parse_groups(metric_evlist,
>  					/*pmu=3D*/"all",
>  					/*cputype_filter=3D*/false,
>  					pm->metric_name,
> -					/*metric_no_group=3D*/false,
> +					/*metric_no_group=3D*/true,
>  					/*metric_no_merge=3D*/false,
>  					/*metric_no_threshold=3D*/true,
>  					/*user_requested_cpu_list=3D*/NULL,
>  					args->system_wide,
>  					/*hardware_aware_grouping=3D*/false);
>  	if (ret) {
>  		/* Metric parsing failed but continue the search. */
> +		ret =3D 0;
>  		goto out;
>  	}

[Severity: Medium]
Does passing pmu=3D"all" here drop valid hybrid metrics whenever another co=
re
PMU's definition of the same metric fails to parse?

On Alder Lake, tma_retiring is defined for both cpu_atom (using JSON events)
and cpu_core (using sysfs-only topdown-* events).  If a perf.data file only
recorded cpu_atom events, cpu_core has no seeded topdown-* aliases, so
parse_groups() aborts on cpu_core's entry and discards cpu_atom's metric as
well.  Scoping the lookup to pm->pmu would avoid failing across sibling
PMUs and avoid re-parsing shared metric names once per PMU.

[ ... ]

> +		slash =3D strchr(name, '/');
> +		if (!slash || (size_t)(slash - name) !=3D strlen(pmu->name) ||
> +		    strncmp(name, pmu->name, slash - name))
> +			continue;

[Severity: Medium]
Why does seed_recorded_pmu_aliases() skip recorded events whose names have
no pmu/ prefix?

Non-hybrid Intel metrics (such as Sapphire Rapids TopdownL1/L2) reference
sysfs-only topdown-* events as bare names without cpu@...@, and
set_metric_event_names() records them in perf.data without a '/' (for
example, "topdown-retiring").  Requiring a '/' here prevents those aliases
from being seeded onto the from_env PMU, breaking cross-architecture topdown
metric matching on non-hybrid Intel recordings and bare -e topdown-* runs.

[ ... ]

> @@ -1824,7 +2555,8 @@ static int __add_metric(struct list_head *metric_li=
st,
>  		 * This metric is the root of a tree and may reference other
>  		 * metrics that are added recursively.
>  		 */
> -		root_metric =3D metric__new(pm, modifier, metric_no_group, metric_no_t=
hreshold,
> +		root_metric =3D metric__new(pm, pmus ? pmus->env : NULL, modifier,
> +					  metric_no_group, metric_no_threshold,
>  					  runtime, user_requested_cpu_list, system_wide, fake_pmu);

[Severity: Medium]
Can deriving env from pmus->env silently substitute host_env() for an
offline perf_env?

When an offline perf.data file has CPUID and topology headers but no PMU
header metadata, metricgroup__parse_groups() still resolves the recorded
CPU's metrics table via perf_env__metrics_table(), while perf_env__pmus()
falls back to &host->pmus whose pmus->env is host_env().  Propagating
evlist__env(perf_evlist) directly avoids evaluating literals like #smt_on
or #num_cores and tool PMU names against the live host instead of the
recorded environment.

[ ... ]

> @@ -3041,7 +3780,7 @@ int metricgroup__parse_groups(struct evlist *perf_e=
vlist,
>  			      bool system_wide,
>  			      bool hardware_aware_grouping)
>  {
> -	const struct pmu_metrics_table *table =3D pmu_metrics_table__find();
> +	const struct pmu_metrics_table *table =3D perf_env__metrics_table(evlis=
t__env(perf_evlist));

[Severity: Medium]
Does replacing the cached pmu_metrics_table__find() with
perf_env__metrics_table() introduce an O(M * T) regex scan during metric
matching?

find_matching_metrics_cb() ignores its already-resolved table parameter and
calls metricgroup__parse_groups() once per metric.  For a session perf_env
with env->cpuid set, perf_env__metrics_table() calls
find_core_metrics_table(), which has no cache and linearly scans
pmu_events_map[] with regcomp()/regexec()/regfree() on every preceding
entry (over 11,000 regex compilations on Sapphire Rapids).  Caching the
resolved table in struct perf_env or passing table down would avoid this.

[ ... ]

> diff --git a/tools/perf/util/parse-events.c b/tools/perf/util/parse-event=
s.c
> index 4069b8fe3c7c5..f6390f52c59c3 100644
> --- a/tools/perf/util/parse-events.c
> +++ b/tools/perf/util/parse-events.c

[ ... ]

> @@ -350,6 +352,7 @@ __add_event(struct list_head *list, int *idx,
>  	(*idx)++;
>  	evsel->core.cpus =3D cpus;
>  	evsel->core.pmu_cpus =3D pmu_cpus;
> +	evsel->has_user_cpus =3D has_user_cpus;

[Severity: Low]
Does __add_event() still emit spurious warnings when analyzing offline
perf.data from a machine with more CPUs than the host?

Just below this, __add_event() calls evsel__warn_user_requested_cpus() when
has_user_cpus is true.  For non-core PMUs such as msr (for example,
msr/tsc,cpu=3Dcpu_atom/), evsel__warn_user_requested_cpus() intersects
user_requested_cpus with live host cpu_map__online() instead of
perf_pmus__online_cpus(), warning to stderr whenever the recorded CPU IDs
exceed the host's online CPUs.

[ ... ]

> @@ -1709,12 +1713,25 @@ static int parse_events_add_pmu(struct parse_even=
ts_state *parse_state,
>  		return -ENOMEM;
>  	}
> =20
> -	/* Skip configuring hard coded terms that were applied by config_attr. =
*/
> +	/*
> +	 * Skip configuring hard coded terms that were applied by config_attr.
> +	 * Older perf.data files without HEADER_PMU_FORMATS reconstruct PMUs
> +	 * with an empty format list, so JSON alias format terms cannot be
> +	 * packed into attr.config. Allow parsing to succeed and mark the evsel
> +	 * so recorded-event matching can fall back to event names.
> +	 */
> +	try_formatless =3D pmu->from_env && list_empty(&pmu->format) &&
> +			 perf_pmu__kind(pmu) =3D=3D PERF_PMU_KIND_PE &&
> +			 alias_rewrote_terms;
>  	if (perf_pmu__config(pmu, &attr, &parsed_terms, /*apply_hardcoded=3D*/f=
alse,
> -			     parse_state->error)) {
> -		free_config_terms(&config_terms);
> -		parse_events_terms__exit(&parsed_terms);
> -		return -EINVAL;
> +			     try_formatless ? NULL : parse_state->error)) {
> +		if (!try_formatless) {
> +			free_config_terms(&config_terms);
> +			parse_events_terms__exit(&parsed_terms);
> +			return -EINVAL;
> +		}
> +		if (attr.type =3D=3D pmu->type)
> +			formatless_config =3D true;
>  	}

[Severity: Low]
Can this swallow perf_pmu__config() errors on legacy aliases while leaving
formatless_config false?

When perf_pmu__check_alias() expands a legacy core alias (such as cycles),
config_attr() rewrites attr.type to PERF_TYPE_HARDWARE (or
PERF_TYPE_HW_CACHE).  If the event also carries an extra format or invalid
term (such as cmask=3D1) against an empty format list, try_formatless is tr=
ue
so the error is ignored, yet attr.type =3D=3D pmu->type is false so
formatless_config stays false and the event can falsely match a plain
recorded cycles event.  Requiring attr.type =3D=3D pmu->type in try_formatl=
ess
would prevent silently dropping unconfigured terms.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207043316.1158=
103-1-irogers@google.com?part=3D28
