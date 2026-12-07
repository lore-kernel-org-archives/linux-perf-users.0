Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796620853;
	b=TBaQ4KjMdh++Wyd0rEO5H34LTanhBFVEnfCXtDm9s2Un79T8T2l1x7GMbzKRpi/3N/fa
	 s2pwiVaF/1IPC3edzpch1JEcR/PnXPQ+JROU1W0z6GcEn0RnS4q7T2kR6n3Uff6zEh5qK
	 z0RTpqZ4YwDu9pauZddkArzrmnGFSGqN3wXR4EAJy8x6RFYF9rpy6qhRNRhvrE59W0GMq
	 1eGIkvQMt0BAG/VQlUm3SaljdgNCasysz34Hfc32bKl4U4cq/ASR6qmmue60EXYP6QP14
	 cxGbz60efG59qt9xxZiNVrioftVl6iwcEeaoutsP6/6dYoFKOO1v2GJ9UINGrBNpcUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796620853;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=UiOwE+pB9HMnCOr+T78TnpHURjkC40FL8dyZJOwFNd8=;
	b=guK1sffKHfwKyXctlXn4VnaWPrIjqsJidLcdg0hIOUTGzX4W/LedofJBv+mFxK2TbArn
	 C7H1BQ+7+EPDyQjms57kpQBaLQcU1cDRj3DE8nKH6BIkPwK/pCXOrLxGEbaFnjJepyn3r
	 Ai9+/bAEOi634dTa0/bk+n3srz8axHnapFcT4gU5Au4FQza3UE+qWZdXH6LVGZxg9xgfh
	 dXW/cPdOGh6ZLejdCwF2wVSmzzETDid0HRmgAVUvzpGn1JvwE9Krcg5Kmg96QBhWBuZS8
	 KV7AVPixvfl2KhqV4HRnh3ElNY4zbCVY5JX4gre6bhWlFfRqdLjw8x46+bk9RE7iVSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AGG0U9nD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50049606A33E
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 05:20:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AGG0U9nD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2CBA1F0093B;
	Mon,  7 Dec 2026 05:20:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796620852;
	bh=UiOwE+pB9HMnCOr+T78TnpHURjkC40FL8dyZJOwFNd8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AGG0U9nD0/CwAmMW6ZpJLzHGJYVKFbCWzKH0ZkhRtbWBNJR5I7IkVWdMfLXRcsaWG
	 auBRFYnxaUq7g+F3JVuJyvk7EPmVUHm+LqWyGxD3kyvCDUjlQt6Ayi1eIDe1MCjm/7
	 IEj132ENIpv3elAhx4oNNnju9bUBkYMOhZRYPevoa1CMJb3MXAvHP1+K1rzep38YQQ
	 Zna4DzbrilZseoNXysltC12GAXIcgCdUapapvStKbsZNlh04oyfanf3aipG18tfs8M
	 w5ZZElmZx1HaJkOhpujFS3zaOaPc1B/HfZKCXGEIAQ2tbftdWRElw2L5I7mlqgeGGD
	 b9T1+arB9vN3g==
Message-ID: <sashiko-outbox-253343@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 27/32] perf expr: Support perf_env for literals,
 has_event(), and strcmp_cpuid_str()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261207043316.1158103-28-irogers@google.com>
References: <20261207043316.1158103-1-irogers@google.com>
 <20261207043316.1158103-28-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 05:20:52 +0000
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
- [Medium] perf evsel: evsel__env() returns NULL for detached evsels
  during cross-arch parsing
- [Medium] perf: expr__has_event() falls back to host PMUs for offline
  perf_env
- [Low] perf: runtime slots gating mismatches compile-time stub on
  32-bit ARM
--

commit a4e944068da9aca49634ac6262b92c87f1c84a22
Author: Ian Rogers <irogers@google.com>

perf expr: Support perf_env for literals, has_event(), and strcmp_cpuid_str=
()

This commit adds evlist->env and threads struct perf_env through tool_pmu
and expr evaluation so that tool PMU events, topology literals, has_event(),
and strcmp_cpuid_str() inspect the recorded environment instead of the live
host.

> diff --git a/tools/perf/util/evsel.c b/tools/perf/util/evsel.c
> index f4c6eaf9760a5..cd443f05c4035 100644
> --- a/tools/perf/util/evsel.c
> +++ b/tools/perf/util/evsel.c
> @@ -4864,9 +4864,7 @@ struct perf_session *evsel__session(struct evsel *e=
vsel)
> =20
>  struct perf_env *evsel__env(struct evsel *evsel)
>  {
> -	struct perf_session *session =3D evsel__session(evsel);
> -
> -	return session ? perf_session__env(session) : NULL;
> +	return evsel && evsel->evlist ? evlist__env(evsel->evlist) : NULL;
>  }

[Severity: Medium]
Can evsel__env() return NULL for detached evsels during cross-architecture
event parsing?

During __parse_events(), evsels stay detached from the evlist until
evlist__splice_list_tail() runs.  When __add_event() calls
evsel__warn_user_requested_cpus() on an arm64 slots event on an x86 host,
evsel__name() -> evsel__tool_pmu_event_name() gets NULL from evsel__env().

tool_pmu__event_to_str_for_env() then falls back to host_env() and returns
NULL, which evsel__name() passes directly to %s in scnprintf() and
permanently caches in evsel->name.

__add_event() and evsel__clone() also call evsel__add_metric_id() before
setting evsel->pmu or evsel->evlist, causing evsel__implicit_metric_id()
to miss the implicit name and add a duplicate entry to evsel->metric_ids[].

Falling back to evsel->pmu->pmus->env in evsel__env() and setting
evsel->pmu before evsel__add_metric_id() would cover both paths.

[ ... ]

> diff --git a/tools/perf/util/expr.c b/tools/perf/util/expr.c
> index 09dad66e38354..a96c7b3f12e78 100644
> --- a/tools/perf/util/expr.c
> +++ b/tools/perf/util/expr.c

[ ... ]

> @@ -438,6 +439,8 @@ double expr__has_event(const struct expr_parse_ctx *c=
tx, bool compute_ids, const
>  	tmp =3D evlist__new();
>  	if (!tmp)
>  		return NAN;
> +	if (ctx->sctx.env)
> +		evlist__set_env(tmp, ctx->sctx.env);
> =20
>  	if (strchr(id, '@')) {
>  		char *tmp_id, *p;

[Severity: Medium]
Will expr__has_event() silently fall back to live host PMUs when
ctx->sctx.env is an offline environment without PMU header metadata?

__parse_events() resolves PMUs via perf_env__pmus(), which returns
&host->pmus whenever perf_env__has_pmu_metadata(env) is false.  On an x86
host analyzing an arm64 recording without PMU metadata, has_event() then
matches x86 host events like system_tsc_freq and rejects arm64 slots.

env_cpu_slots_per_cycle() in this patch guards against this with
pmus->env !=3D env; should expr__has_event() add an equivalent check for
offline environments?

[ ... ]

> diff --git a/tools/perf/util/tool_pmu.c b/tools/perf/util/tool_pmu.c
> index d09361999b829..991ba66a20979 100644
> --- a/tools/perf/util/tool_pmu.c
> +++ b/tools/perf/util/tool_pmu.c

[ ... ]

> @@ -38,48 +42,61 @@ static const char *const tool_pmu__event_names[TOOL_P=
MU__EVENT_MAX] =3D {
>  	"target_cpu",
>  };
> =20
> -bool tool_pmu__skip_event(const char *name __maybe_unused)
> +bool tool_pmu__skip_event_for_env(const char *name, struct perf_env *env)
>  {
> -#if !defined(__aarch64__)
>  	/* The slots event should only appear on arm64. */
>  	if (strcasecmp(name, "slots") =3D=3D 0)
> -		return true;
> -#endif
> -#if !defined(__i386__) && !defined(__x86_64__)
> +		return perf_env__e_machine(env ?: host_env(), /*e_flags=3D*/NULL) !=3D=
 EM_AARCH64;

[Severity: Low]
Does gating slots on perf_env__e_machine() mismatch
tool_pmu__cpu_slots_per_cycle() for a 32-bit ARM binary on an aarch64
kernel?

For host_env(), __perf_env__e_machine_nocache() uses uname().machine and
returns EM_AARCH64, so slots and #slots are now exposed at runtime.
However, tool_pmu__cpu_slots_per_cycle() is still gated by
#if !defined(__aarch64__) and always returns 0, causing live reads to fail.

Since tools/perf/arch/arm64/util/pmu.c only reads sysfs caps/slots,
moving that reader into generic code (or keeping the gating consistent)
would avoid advertising an unreadable event.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207043316.1158=
103-1-irogers@google.com?part=3D27
