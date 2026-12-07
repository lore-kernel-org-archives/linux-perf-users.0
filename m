Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796620812;
	b=RgdOJ1tMrX4Ql0KxKqiVhCNrAk36X/gTuH0Q6gMpHWm93R1M5/kr4A94xaWDYidzKa5H
	 QV2Ud3ZA+Lp8QmsWyN4I2al9yI7wCWvN5Vhx+rYhaTJfe5fN78JnkAKlfwxfslNsC+WsL
	 mLdMahtbBpH2OZLbGGkJiczJxCxyTUwwAI8XtNfpnCQs9T3SYTNBUszvSg+KO1wwXItT5
	 sliNblm4mRE7YIuDkJ0/sVTOrH0/yWhR6Y15l/ALaDXZjJ8BYA0gCKUZUMxA8Dl4UA9H2
	 NEwxdlI1r72gJzRa/1FGAniAwEQe0rW4doR2/IDhwlJaHH7sQp5uZQCbfnX0qdwmw3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796620812;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=D4uNtIQsOGEnTV7lb8lqBC7PuPZuoa1y2GaNeevdP4I=;
	b=tAeqkpPB0IdJjVmEsiU6iwcZgVgp+oVK79gNQ/XnUE7rUk6CPiCMbTMCZrv2M3MBsUc/
	 8t2RCXn1GFW7nucK6i8EhubqG+CEr2mdUh3j/XGAtY8UO66PWvTSIrrlSBJM0X+jvmQh9
	 u/Y2K4+Ea5HunRCyg/0slhouY+81ZieRl3TX6KzMnQ+6e+Q9l/wxcU5i0CE0YrT9T4e8f
	 aB4sT8iyrgHERGjwNXZacDor0VuEvIhaqZ9NOD0s7/B1SsI5eqArZ4N7sCAzgHs8enjN2
	 Ppp0PIdychEeGsTI1yJZnaelDHlA4iiDSzmlz1pQ0cX4Qj+qDvS0zWc8cUXJEImk8tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AVXAojsB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 753C1606A33E
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 05:20:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AVXAojsB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4452B1F0093B;
	Mon,  7 Dec 2026 05:20:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796620812;
	bh=D4uNtIQsOGEnTV7lb8lqBC7PuPZuoa1y2GaNeevdP4I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AVXAojsBI4NRVC7wct1piwj0EgAPL5GgG/ZNym+cVNpa/n4lJs08GjU4Rmfn4W0hw
	 21Rn5dwpXYKQvmi4s82bIWHKdQDgckMPC0RwBNJgYDT2kT/cm/Lv0DOh1kQ0ifKvyB
	 xvRdHcCLyvg1gXIKmL4pTmgqN2YfAyRf+VFaaInqpvlm2KBhL9fB5Q8A8NYVgIXUnq
	 3PuSBS6elOAXAgzsz9hU84Dfu5pdZDgXfmUNqkUQ7kmYY/PJeZSNVar1TmO5nBASLt
	 MhZxsa1Lv81H0OAWHC740lAkubPQf6l7/GKjk1U3lp393iDoGdJYe2qbqzJibBnRQ6
	 O8QEoSMCxw3bg==
Message-ID: <sashiko-outbox-253342@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 29/32] perf metricgroup: Add
 metricgroup__add_recorded_metrics()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261207043316.1158103-30-irogers@google.com>
References: <20261207043316.1158103-1-irogers@google.com>
 <20261207043316.1158103-30-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 05:20:11 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] perf: metricgroup__add_recorded_metrics() ignores
  --all-kernel and --all-user
- [Medium] perf: metricgroup__add_recorded_metrics() ignores -C/--cpu
  CPU list
- [Medium] perf: duplicate threshold metrics attached when all_metrics
  is combined with -M
- [Low] perf: metricgroup__add_recorded_metrics() discards explicit -M
  and OOM errors
- [Low] perf: --no-pmu-filter fails to clear rec_pmu_filter in recorded
  cmdline scan
- [Low] perf: recorded cmdline scan mishandles -- before record and
  standalone -
--

commit e07b483481164d11f3dbaa61b362af24ffd5d350
Author: Ian Rogers <irogers@google.com>

perf metricgroup: Add metricgroup__add_recorded_metrics()

This commit adds metricgroup__add_matching_metric_groups() and
metricgroup__add_recorded_metrics() to parse metrics from explicit arguments
or a recorded perf stat command line in perf_env and attach matching metric
expressions to a recorded evlist.

> diff --git a/tools/perf/util/metricgroup.c b/tools/perf/util/metricgroup.c
> index bc4edadac7d1f..5293e724e7a7b 100644
> --- a/tools/perf/util/metricgroup.c
> +++ b/tools/perf/util/metricgroup.c

[ ... ]

> @@ -2176,6 +2202,522 @@ int metricgroup__add_matching_metrics(struct evli=
st *evlist, bool system_wide)
>  	return ret;
>  }
> =20
> +int metricgroup__add_matching_metric_groups(struct evlist *evlist,
> +					    const char *pmu,
> +					    bool cputype_filter,
> +					    const char *str,
> +					    bool metric_no_group,
> +					    bool metric_no_merge,
> +					    bool metric_no_threshold,
> +					    bool system_wide,
> +					    bool default_metricgroup)
> +{

[ ... ]

> +	ret =3D metricgroup__parse_groups(metric_evlist,
> +					pmu ?: "all",
> +					cputype_filter,
> +					str,
> +					metric_no_group,
> +					metric_no_merge,
> +					metric_no_threshold,
> +					/*user_requested_cpu_list=3D*/NULL,
> +					system_wide,
> +					/*hardware_aware_grouping=3D*/false);

[Severity: Medium]
Should user_requested_cpu_list be captured from -C/--cpu and passed here
instead of hardcoding NULL?

recorded_stat_long_opts[] ignores "cpu" and the short-option loop discards
-C.  In tool_pmu__read_event_from_env(), both #core_wide and #target_cpu
depend on user_requested_cpu_list.

For perf stat record -C 0 on an SMT machine, passing NULL causes metrics
branching on #core_wide (when system_wide is true) or #target_cpu (when
system_wide is false) to parse the wrong event branch and fail to match
the recorded events.

[ ... ]

> +	{ "all-kernel",          REC_STAT_OPT_IGNORE,              false, false=
 },
> +	{ "all-user",            REC_STAT_OPT_IGNORE,              false, false=
 },

[Severity: Medium]
Doesn't ignoring --all-kernel and --all-user prevent recorded metrics from
matching when those options were used at record time?

In builtin-stat.c, evsel__config_stat() applies --all-kernel by setting
attr->exclude_user =3D 1 on every recorded event (and attr->exclude_kernel =
=3D 1
for --all-user) before writing perf.data headers.

Because these options are dropped, parsed metric evsels have a_priv =3D=3D 0
while recorded --all-kernel events set COUNTER_KEY_EXCLUDE_USER, which
counter_key__equal() rejects in EVSEL_MATCH_RECORDED mode and omits all
metrics.  Similarly, :k metric events fail to match under --all-user.

[ ... ]

> +void metricgroup__add_recorded_metrics(struct evlist *evlist,
> +				       const char *metrics,
> +				       const char *pmu_filter,
> +				       bool cputype_filter,
> +				       bool metric_no_group,
> +				       bool metric_no_merge,
> +				       bool metric_no_threshold,
> +				       bool all_metrics,
> +				       bool system_wide,
> +				       bool default_metricgroup,
> +				       bool *metric_only)

[Severity: Low]
Should metricgroup__add_recorded_metrics() return int instead of void so
callers can observe errors from explicit metrics or -ENOMEM?

Both sibling helpers return int.  Tolerating parse errors from recorded
HEADER_CMDLINE makes sense for cross-version perf.data files, but ignoring
failures when metrics is explicitly passed silently swallows invalid
-M/--metrics arguments and -ENOMEM errors at report time.

[ ... ]

> +	if (metrics) {
> +		metricgroup__add_matching_metric_groups(evlist, pmu_filter,
> +							cputype_filter, metrics,
> +							metric_no_group,
> +							metric_no_merge,
> +							metric_no_threshold,
> +							system_wide,
> +							/*default_metricgroup=3D*/false);
> +		if (all_metrics)
> +			metricgroup__add_matching_metrics(evlist, system_wide);
> +		return;
> +	}

[Severity: Medium]
Can calling both metricgroup__add_matching_metric_groups() and
metricgroup__add_matching_metrics() attach duplicate metric_expr entries
when all_metrics is true?

metricgroup__add_matching_metric_groups() parses with metric_no_threshold
(default false), adding threshold-only events into metric_expr->metric_even=
ts,
whereas metricgroup__add_matching_metrics() hardcodes metric_no_threshold
to true and produces a shorter metric_events array.

Because metric_events__contains() checks for identical metric_events arrays,
it misses the duplicate and attaches both copies for threshold-bearing
metrics such as tma_divider.  The recorded rec_metrics path later in this
function has the same issue when combined with all_metrics.

[ ... ]

> +		if (!strcmp(arg, "--"))
> +			break;
> +
> +		if (arg[0] !=3D '-') {
> +			if (!seen_record && strlen(arg) > 2 && strstarts("record", arg)) {
> +				seen_record =3D true;
> +				continue;
> +			}
> +			break;
> +		}
> +
> +		if (arg[1] !=3D '-') {

[Severity: Low]
Does breaking unconditionally on "--" drop recorded options in invocations
like "perf stat [opts] -- record [opts] <cmd>"?

In builtin-stat.c, cmd_stat() stops its first parse_options_subcommand()
pass at "--" and still dispatches "record" to __cmd_record(), which parses
the options that follow.

Also, parse_options_step() treats a standalone "-" token as a non-option
stop marker, whereas checking only arg[0] !=3D '-' lets "-" fall through to
the short-option loop and continue scanning workload arguments as perf
stat options.

[ ... ]

> +		case REC_STAT_OPT_PMU_FILTER:
> +			if (!unset) {
> +				rec_pmu_filter =3D opt_val;
> +				rec_cputype_filter =3D false;
> +			}
> +			break;

[Severity: Low]
Should --no-pmu-filter clear rec_pmu_filter and rec_cputype_filter here?

In builtin-stat.c, parse_pmu_filter() clears pmu_filter to NULL and
cputype_filter to false when --no-pmu-filter is passed.  Guarding the
assignment with if (!unset) makes --no-pmu-filter a no-op and leaves an
earlier --pmu-filter or --cputype active.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207043316.1158=
103-1-irogers@google.com?part=3D29
