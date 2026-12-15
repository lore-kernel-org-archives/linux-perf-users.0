Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797293506;
	b=TxkmOSdAHG3QJWIxwAaPsZ1myDNrXjT6YF3GFQWfWGZdWSmzOwAozMl9oGD1WtyjIkq0
	 8xSbtSPDrkVMeNimqG/Tb0NiMXvQNwdIPSR/u4nWGbaebETOi7oXfW/HqXuwvdBRBZH5z
	 XXWH6do0MrzkQEtywXCNAL909K5mGI2/OtOaG1FAhcV6FY5IvxL1ghYlkwgzoy6CrbsXq
	 iB8U+RNasg40GhZ5biIymkLlJNpA2WBuUDSNnN6ls9b8Ahke2Xo3nousotMovLgRPf142
	 t9ovC+mGNI154ot2tGFhGGsvFJcMU/6nmuBWlf/ITOJy0+oHjefnft+oBBtjyHvm+Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797293506;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Vxcre0hbtBHlvQgIzzAV2OxNIuSbvPnxcTi2e2j3zgQ=;
	b=MHPSG8TDG/C9jgbOOZBiC+uLOcJAys9x0o5+Ne1WB4OChO2blLf3w1SlUrG9F6TcuGrA
	 kpTEWzpyARh8iiaIHdfYOxs4OH93zP/PMt3JmG1oi4qNV8KtlbDdtvhvyIXO5i7ftBTat
	 TsTuUjvTbkGjr8vd6mrnge4DJiYwRQqlU1/vvpt/WryAi/Bkqmzolkf3kzj9jHv5d0+Vj
	 U1jZ4yBiTkRJHPS6hGQTYO0bpxnY7OLKSFURgEvTsnohxlrbVmROrOdkm07f3+6tvPpbm
	 jAes88qGka3kNOqTq1vCtXCuNyiBaiqL8epcWc+aCLL6Y5ngkmq8ZubTY0ZLBhYM/+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cWoWxBvx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3C61606A32C
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 00:11:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cWoWxBvx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DA311F00936;
	Tue, 15 Dec 2026 00:11:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797293506;
	bh=Vxcre0hbtBHlvQgIzzAV2OxNIuSbvPnxcTi2e2j3zgQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cWoWxBvx/NLupRAq+jyiWU81cz9dcbqGJvuVQc1eUEJU+5QatO+kBo0Up4fa5Mvyt
	 Xmu0U5YBtpV0bmgoWFtiNZdGSWhtrjw8vNt2qdxSjDPFe6+GvHCS9e/t3BlNHl+Oq6
	 T29kx3XII0Zo3UDjJfetfEFL5jPq7PKgpoGM7c0BTYHR5Z6KlKDdw8728XqbBPY7bf
	 nNFrEJhOebaHQGC1I+uSCa+X82VqnwJJzeZYGA+bShb8hpQPN8iAIKloavd0J+hxOH
	 OMhDa/fsPV6LhwtmKHZGosHF3MYe7OQ5fmp+sGHTn/N6mX6hqYlmIv3SSQeGkVoFJ7
	 nKHhLQwxNGLUQ==
Message-ID: <sashiko-outbox-269679@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 07/16] perf pmus: Pass struct perf_pmus to scan
 helpers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214234747.2858617-8-irogers@google.com>
References: <20261214234747.2858617-1-irogers@google.com>
 <20261214234747.2858617-8-irogers@google.com>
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
Date: Tue, 15 Dec 2026 00:11:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf tools: host_env() fallback in
  arch_evsel__must_be_in_group() during sort
--

commit 5005468f20e956f05c5aa68224b8e483c0205cce
Author: Ian Rogers <irogers@google.com>

perf pmus: Pass struct perf_pmus to scan helpers

This commit updates perf_pmus__scan() and perf_pmus__scan_core() to take a
struct perf_pmus * argument and converts callers to pass the appropriate
PMUs.  It also looks up missing evsel->pmu entries directly against the
passed struct perf_pmus in evsel__compute_group_pmu_name() instead of
falling back to host_env().

> diff --git a/tools/perf/util/parse-events.c b/tools/perf/util/parse-event=
s.c
> index 4b795aeefa90b..f36590c25f5ae 100644
> --- a/tools/perf/util/parse-events.c
> +++ b/tools/perf/util/parse-events.c

[ ... ]

> @@ -2178,7 +2199,7 @@ static int parse_events__sort_events_and_fix_groups=
(struct list_head *list)
>  	list_for_each_entry(pos, list, core.node) {
>  		const struct evsel *pos_leader =3D evsel__leader(pos);
> =20
> -		ret =3D evsel__compute_group_pmu_name(pos, list);
> +		ret =3D evsel__compute_group_pmu_name(pos, list, pmus);
>  		if (ret)
>  			return ret;

[Severity: Low]
Can parse_events__sort_events_and_fix_groups() still fall back to host_env()
and cache a host struct perf_pmu in pos->pmu via
arch_evsel__must_be_in_group()?

If perf_pmus__find_by_attr(pmus, &pos->core.attr) returns NULL for a
non-host pmus (for example, a software event absent from that pmus),
evsel__find_pmu_in() leaves pos->pmu as NULL while
evsel__compute_group_pmu_name() still succeeds via perf_pmus__scan_core().

Later in the same loop, parse_events__sort_events_and_fix_groups() calls
arch_evsel__must_be_in_group(pos) before __parse_events() splices the list
into evlist, so pos->evlist is still NULL.

On x86 with topdown perf metrics, arch_evsel__must_be_in_group() ->
evsel__sys_has_perf_metrics() calls evsel__find_pmu(pos), which falls back
to host_env() and caches a host struct perf_pmu pointer into pos->pmu:

tools/perf/arch/x86/util/evsel.c:arch_evsel__must_be_in_group() {
	if (!evsel__sys_has_perf_metrics(evsel))
		return false;

	return arch_is_topdown_metrics(evsel) || arch_is_topdown_slots(evsel);
}

Checking arch_is_topdown_metrics(evsel) || arch_is_topdown_slots(evsel)
before evsel__sys_has_perf_metrics(evsel), or passing pmus, would avoid
this host_env() fallback.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214234747.2858=
617-1-irogers@google.com?part=3D7
