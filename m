Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796620724;
	b=Y5duGnkVFlIPD4EFiyAzpFaBVzO3KDK2sGB2OEgGwCiisYw9wQDPxKau4btDXeVR3ozD
	 FdfuhWMDCdk0+tZAydrSQ96sIB3EseZvsjfHLpTnESVAl3FySdeqoMUhkl7XrIwWTrY3t
	 EqA6uKrjpZSI+4oe5MoP1oNr8aEj37sjM2Tu6+1KuCsyA9OIAv2NDZcylmthxFCdOSkdF
	 8awUoTItI4dqom9I99Lp2h2SmC9+BKzHAkBZMovQJPe9e32/9dTRsB81wlOJdEP1ct3eg
	 J8vBF2QV515dsKji/kqIAnAyYXd1ue7CmTn5RYm+wFZ6vWeA/o1JI/iOYLkYA1C7oEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796620724;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=1rZYoG+h4E9xuweLYgK7V+rAohtvHHDwp5xorY3htMQ=;
	b=ZUFgEIjOAHa6nnLG3wY9zV0rHvt3UIk4xZCH+aPft61btTO7Fvvz9UdxZzhdao8olzKg
	 o9x+UNpZ0An2khyc9mJRAAOGgy87FXYFjJZnn/x8j3VPjNee2r8Wg/rlS8rkIwKeHWNlk
	 JDBna7OoMWTQvWxMJyO+TmPT8RNs7KK8m80tmQ3+HHb3EcaCytpQWiAZASPLeCpaw0rDG
	 0NpXZu9x0L6JaP9NDfchU5JlMdE82lTU2u6PQrfP6DWwMrxFoqCialdYTfx0oP2DiSf49
	 fUQjNsa93+MvQHXp8jPNweAuiE8vWpOMZmbzeNmCDiBdKfEfUVmpJLG1K3Bp7Q2nqvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hWPoFjUm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90A31606A33D
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 05:18:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hWPoFjUm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27E2F1F00936;
	Mon,  7 Dec 2026 05:18:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796620724;
	bh=1rZYoG+h4E9xuweLYgK7V+rAohtvHHDwp5xorY3htMQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hWPoFjUmwQiAhdDH401yEfPa+WifeZT1qG391bvTmMC6SdCimEtWGAFsTAxHTvlpa
	 Mg7IpYdTXuXMFicdItO2Z2WxNmqul65QChJQ7IA17vrKm9u7bMUPEQKfT/MeKnB+PS
	 SqbYQmnFKeVMRdN7NnSkMcQnShUpTSSV+eXIJHICOA2YzNpdhF82VwrbSZmIzSPcle
	 O6El8/zGJ+LltUDsNCUKNuyUF06HunE8WufWZdOTZRciYMWrU/5Jhpgcu1kdLzgCVM
	 O0k1OlB0xE+a+WElSETrVIRVd1QiWwl5zJohLDdEBmCSqnRzzVZdfQaNSUc1oWCY8z
	 SWEyTSV6SQH1A==
Message-ID: <sashiko-outbox-253337@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 31/32] perf script: Display metrics for perf stat
 record data
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261207043316.1158103-32-irogers@google.com>
References: <20261207043316.1158103-1-irogers@google.com>
 <20261207043316.1158103-32-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 05:18:43 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] perf script: NULL evsel->stats deref in
  evlist__reset_aggr_stats()
- [Low] perf script: late STAT_CONFIG resets aggr_mode with show_metrics
  active
- [Low] perf script: stat_config.output =3D stdout interleaves verbose
  lines on stdout
--

commit 68c49db2e338dafd8357a2d2f531f4794b591f85
Author: Ian Rogers <irogers@google.com>

perf script: Display metrics for perf stat record data

This commit adds support for computing and printing metrics after each
stat round when running perf script on perf stat record data, along with
an --all-metrics option to display all matching metrics.

> diff --git a/tools/perf/builtin-script.c b/tools/perf/builtin-script.c
> index 00f5bf9077d8a..f3b5af488dadb 100644
> --- a/tools/perf/builtin-script.c
> +++ b/tools/perf/builtin-script.c

[ ... ]

> @@ -3788,26 +3793,130 @@ static void script__setup_sample_type(struct per=
f_script *script)

[ ... ]

> +	if (!stat_config.output)
> +		stat_config.output =3D stdout;
> +	stat_config.aggr_mode =3D AGGR_GLOBAL;
> +	return true;
> +}

[Severity: Low]
Should stat_config.output default to stderr instead of stdout here?

With aggr_mode set to AGGR_GLOBAL, perf_stat_process_counter() prints
verbose counter lines to config->output when verbose > 0.  Running
perf script -v now interleaves those debug lines into stdout before the
header and between table rows, unlike perf stat which uses stderr.

[ ... ]

>  static int process_stat_round_event(const struct perf_tool *tool __maybe=
_unused,
>  				    struct perf_session *session,
>  				    union perf_event *event)
>  {
>  	struct perf_record_stat_round *round =3D &event->stat_round;
>  	struct evsel *counter;
> +	static int show_metrics =3D -1;
> +
> +	if (show_metrics < 0)
> +		show_metrics =3D script_stat_metrics_init(session->evlist) ? 1 : 0;
> +
> +	if (show_metrics)
> +		evlist__reset_aggr_stats(session->evlist);

[Severity: Medium]
Can evlist__reset_aggr_stats() dereference a NULL evsel->stats if a new
evsel is added after the first stat round?

A PERF_RECORD_HEADER_ATTR record arriving after the first
PERF_RECORD_STAT_ROUND causes perf_event__process_attr() to append an
evsel with evsel->stats =3D=3D NULL.  Since show_metrics stays 1, the next
round reaches evsel__reset_aggr_stats() and crashes on ps->aggr.

[ ... ]

>  static int process_stat_config_event(const struct perf_tool *tool __mayb=
e_unused,
> -				     struct perf_session *session __maybe_unused,
> +				     struct perf_session *session,
>  				     union perf_event *event)
>  {
> +	struct evsel *counter;
> +
>  	perf_event__read_stat_config(&stat_config, &event->stat_config);
> =20
>  	/*
> @@ -3816,6 +3925,13 @@ static int process_stat_config_event(const struct =
perf_tool *tool __maybe_unused
>  	 */
>  	stat_config.aggr_mode =3D AGGR_NONE;

[Severity: Low]
What happens if a PERF_RECORD_STAT_CONFIG arrives after the first
PERF_RECORD_STAT_ROUND?

process_stat_config_event() resets stat_config.aggr_mode to AGGR_NONE
while show_metrics stays 1 and AGGR_GLOBAL is never restored.  In later
rounds, evsel__count_has_error() treats any idle CPU or thread as an error
and zeroes the global aggregate bucket, dropping metrics.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207043316.1158=
103-1-irogers@google.com?part=3D31
