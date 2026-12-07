Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796620782;
	b=BTcvbjp+G+6gnD2DsPwkVn3eFtRoCB1c04iis3cDtWjGH9Vv4f8fIpBgP1XDjS5WUWie
	 0W83ZN5jBFJwq2ClUpsJHK1F/YQIipMBQOaPbXRrFTXeVclBFHxogCthUcsLtO9/cXqpQ
	 FDaiWdmWML/VGzWC4DZ0TVwwkibD4NBNihBtWyONWZMXe1G87qE1CaJ4b82ELK5sbjKQb
	 oJybUjs0OOC52JebrLEKpLz87WWBcTQhLXflmkw1T4guq7IcIaGburotuISN0Ncn8Q6p0
	 ap4th74ayUSUyrKpcAFdRS2EM1pZb9qoYAzDJasoZm80h6aga9ZF3p38QXx8y4QFipg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796620782;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=8+9HsziMXg/bqQdrU2jKMKEBnpSbJapOSF/SfhOiJGI=;
	b=jXlxinUduhKYlX9os82IFV5L5atVIbpMaUi68VpbHOir3NCNwqU8ACWo5qPKU9bdBmYh
	 xw+ze3jpHXsufrsq+zUIXmauRR1N9UoDgLLGzYmpz+buC1WLVZlC4d+txpxOLQ1O8Khp7
	 iwkzeHme3H2wAH8GRU9VRhmBRM5AmO0kcaqIaVKeko+1DuwmneCO1onSn9X4n8xoQNKUF
	 X1PEefGXE13doyzG9TirsWTAb70/85WHcYJN4jAWEsf20mvx3UuXRKFhhZjufJPYUujOw
	 hGdqQgH6qUWZLLG6L54deDbgBjqIlPu/uJaQqM/atkUy08EDXJ22ES5LfTI5hC/4I+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y9vKaH1n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6396606A685
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 05:19:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y9vKaH1n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0E231F00936;
	Mon,  7 Dec 2026 05:19:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796620781;
	bh=8+9HsziMXg/bqQdrU2jKMKEBnpSbJapOSF/SfhOiJGI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y9vKaH1ndXxy1SqbpozB9SkJHj5czQPpI78jIz2XMF7/CG+K+opzTy/UcqH6A2Gqj
	 WF/6su3lS4/s1/RaUlyV3C8BzZ0m43KN2XLB6q/hSAzgnd1jn3FteTv1S/7AlTPQca
	 O3BCZ3bDmmm6ybtVanYBJxU8A7ku25eYfGXSLx28TIQhJuslRJRQfhaoZ8t12nPZ7f
	 se5q12QxE4MxvoxhhIAoC2tAYM3buGdD0al1ODbarkNZy3Jk5fij4eNc9doiHn4V9W
	 mWkrLu6TwpvtnKiwZ36ntXOY009iRMbAQ2grP7Bc3nPwXJnvpvp/KPeRwMt/D4LHWv
	 7Rj1ZPfmIRDxw==
Message-ID: <sashiko-outbox-253341@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 30/32] perf stat report: Display metrics for recorded
 events
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261207043316.1158103-31-irogers@google.com>
References: <20261207043316.1158103-1-irogers@google.com>
 <20261207043316.1158103-31-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 05:19:41 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] perf stat: misclassified system_wide/core_wide in
  process_stat_round_event()
- [Medium] perf stat: report -M drops metrics when MetricThreshold
  events unrecorded
- [Medium] perf stat: metric_only crash on empty evlist or NULL aggr_map
  in report
- [Medium] perf stat: OOB aggr_mode read and NULL deref in
  print_metric_headers()
--

commit 6cfacd87522b0682615f62d5605c3de641e1f1c7
Author: Ian Rogers <irogers@google.com>

perf stat report: Display metrics for recorded events

This patch adds metric reporting to perf stat report using the recorded
command line in perf_env, along with -M/--metrics, --all-metrics, and
--metric-only options and the stat.all-metrics config setting.

> diff --git a/tools/perf/builtin-stat.c b/tools/perf/builtin-stat.c
> index 3ccc9f4187014..89827e9a44ecd 100644
> --- a/tools/perf/builtin-stat.c
> +++ b/tools/perf/builtin-stat.c
> @@ -2259,6 +2259,30 @@ static int process_stat_round_event(const struct p=
erf_tool *tool __maybe_unused,
>  	struct perf_env *env =3D perf_session__env(session);
>  	const char **argv =3D env->cmdline_argv;
>  	int argc =3D env->nr_cmdline;
> +	static bool metrics_added;
> +
> +	if (!metrics_added) {
> +		struct perf_thread_map *threads =3D evlist__core(session->evlist)->thr=
eads;
> +		bool system_wide =3D !threads || perf_thread_map__nr(threads) < 1 ||
> +				   perf_thread_map__pid(threads, /*idx=3D*/0) =3D=3D -1;
> +
> +		/* Metrics may use system_wide, such as for #target_cpu. */
> +		stat_config.system_wide =3D system_wide;

[Severity: Medium]
Does deriving system_wide solely from threads[0].pid =3D=3D -1 misclassify
-C <cpu-list> and -a --per-thread recordings?

For perf stat record -C 0 (or -a -C 0 on SMT hosts), evlist__create_maps()
creates a dummy thread map with pid 0 set to -1, so system_wide becomes
true while user_requested_cpu_list stays NULL.  env_core_wide() then
evaluates #core_wide as 1, causing metrics such as tma_info_core_clks to
select the wrong branch and fail to match the recorded events.

Conversely, perf stat record -a --per-thread populates threads with
positive PIDs, so system_wide becomes false.  That flips #target_cpu to 0,
breaking Default metrics like CPUs_utilized that expect software/cpu-clock/
instead of software/task-clock/, and disables zero-count thread filtering
in process_counter_values().

> +		metricgroup__add_recorded_metrics(session->evlist, metrics,
> +						  parse_events_option_args.pmu_filter,
> +						  parse_events_option_args.cputype_filter,
> +						  stat_config.metric_no_group,
> +						  stat_config.metric_no_merge,
> +						  stat_config.metric_no_threshold,
> +						  stat_config.all_metrics,
> +						  system_wide,
> +						  /*default_metricgroup=3D*/true,
> +						  (force_metric_only ||
> +						   stat_config.aggr_mode =3D=3D AGGR_THREAD)
> +						  ? NULL : &stat_config.metric_only);

[Severity: Medium]
Can passing stat_config.metric_no_threshold here drop explicitly requested
-M metrics when threshold-only events were not recorded?

When metrics is non-NULL, metricgroup__add_recorded_metrics() calls
metricgroup__add_matching_metric_groups() with metric_no_threshold false
without checking HEADER_CMDLINE (for example, -x or --metric-no-threshold)
or falling back to metric_no_threshold true.  If a metric's MetricThreshold
references events beyond its MetricExpr that are absent from perf.data,
metric_expr__dup_for_data() discards the entire metric.

[ ... ]

> @@ -2291,6 +2315,11 @@ int process_stat_config_event(const struct perf_to=
ol *tool,
>  		stat_config.aggr_mode =3D st->aggr_mode;
>  	}
> =20
> +	if (stat_config.metric_only && stat_config.aggr_mode =3D=3D AGGR_THREAD=
) {
> +		fprintf(stderr, "--metric-only is not supported with --per-thread\n");
> +		return -1;
> +	}
> +
>  	if (perf_stat.data.is_pipe)
>  		perf_stat_init_aggr_mode();
>  	else

[Severity: Medium]
Should process_stat_config_event() validate stat_config.aggr_mode before
allowing metric-only output?

perf_event__read_stat_config() copies aggr_mode from PERF_RECORD_STAT_CONFIG
without bounds checking, and this check only rejects AGGR_THREAD.  With
metric_only enabled via --metric-only or a crafted HEADER_CMDLINE,
print_metric_headers_std() indexes aggr_header_lens[config->aggr_mode] out
of bounds for values outside [0, AGGR_MAX).

In CSV mode (-x), print_metric_headers_csv() indexes
aggr_header_csv[config->aggr_mode] and dereferences *p, causing a NULL
pointer dereference for AGGR_UNSET or an out-of-bounds pointer dereference
for invalid values.

[ ... ]

> @@ -2394,17 +2428,40 @@ static int __cmd_report(int argc, const char **ar=
gv)
>  	OPT_BOOLEAN(0, "per-node", &opt_mode.node, "aggregate counts per numa n=
ode"),
>  	OPT_BOOLEAN('A', "no-aggr", &opt_mode.no_aggr,
>  		    "disable aggregation across CPUs or PMUs"),
> +	OPT_CALLBACK('M', "metrics", &evsel_list, "metric/metric group list",
> +		     "display specified metrics or metric groups (separated by ,)",
> +		     append_metric_groups),
> +	OPT_BOOLEAN(0, "all-metrics", &stat_config.all_metrics,
> +		    "display all metrics matching recorded events"),
> +	OPT_CALLBACK_NOOPT(0, "metric-only", &stat_config.metric_only, NULL,
> +			   "Only print computed metrics. No raw values",
> +			   enable_metric_only),
>  	OPT_END()
>  	};

[Severity: Medium]
Can enabling --metric-only (or auto-enabling stat_config.metric_only from
HEADER_CMDLINE in process_stat_round_event()) crash when evlist is empty
or aggr_map / ps->aggr is unallocated?

process_stat_config_event() ignores errors from perf_stat_init_aggr_mode()
and perf_stat_init_aggr_mode_file(), and PERF_RECORD_STAT_ROUND can also
arrive without a preceding PERF_RECORD_STAT_CONFIG.  In that case
print_metric_begin() still calls evlist__first(evlist) and dereferences
config->aggr_map->map[aggr_idx] and evsel->stats->aggr[aggr_idx] without
checking for an empty evlist or NULL pointers.

Under -A --metric-only, print_no_aggr_metric() also dereferences
config->aggr_map->nr without checking config->aggr_map !=3D NULL, and
prepare_metric() checks !ps but not !ps->aggr before indexing ps->aggr[].

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207043316.1158=
103-1-irogers@google.com?part=3D30
