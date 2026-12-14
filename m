Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269493;
	b=v3FUi/oifM8/Cfqsnv+/wHW9voFnRorK1frdyrc1UZWgmmgVs9tYmnR2GuV9qgLRWEsJ
	 zDZ/CnU37DhY3enttVGcDjVqBZ/BhCCDtcR0AxPl/Lns6F3Tentx/xaHQiBnOF8ywpp16
	 tl0Q5xa02k+u1uDgi19Gk7diE9+bVwNShnzTygRUWQbV+ihdrKOrxSAJyvzQdXX16BmH1
	 w3Gq81Ny2aKdRhhUK+G0rVvvCbn337vfs+E31ragl38J4A4nqDHb9CY/7nE0W+pXvScKH
	 SenTNVcJSOr6m3hvolTCe0Ao2qigNgzxLUZBTjf3s2Sm7TL1sZMkF9M64r/hECgqF1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269493;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZarAWF198x60fxOy1erFqt4aRS4nJVS3Pygm1DyrD08=;
	b=VkpbKQpoCuZrEcLzLPSYP/9iznstGrpMzSRRaHkN82+NSkMDFeZxkVQrgmWPgISnOpzX
	 SUzcWAORthdB2Xu+2wZiH9AsywNoDqNa6+lcWdmCJtUxXjMUrfZB/p0PhRZMhLx+j7gJo
	 MQ6BP4dQY4E6G6mboMFm9s6dJDCT1OE4U6EwwkFaRl65uZH80Wwy5+IvGxTR3JgX/5qhT
	 nWN4A9itLIuIdvy5tLiZJVwQcBLW1ZGll7hVjJJ3nO3cdWfBXsNynwZAJFeKkNsC47vG0
	 03UaH/juT8kMfnr5EmPVpAYN2hg4oTtpvwn86ZMCoKqAZfXlgsN4J6PtHMwmxR0ikow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MDDfQOg9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E26FD606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 17:31:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MDDfQOg9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB4261F01564;
	Mon, 14 Dec 2026 17:31:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797269492;
	bh=ZarAWF198x60fxOy1erFqt4aRS4nJVS3Pygm1DyrD08=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MDDfQOg9ycSlqo+ld3HkIW8C36mCfFKZMXeIOPp3ieVvPZzh9iMU2GkzlhJqv5th4
	 LqMjBEHF3DKCcIktOwFiTmyLRA5PyIAXiCdeXjAlukmni3KxG3j/3TFe9joSIAseEy
	 s/xg6avWN1S2oelLBlzGU44jyc9KOY0iEHFdWQ9LDGj3aYl42MOI137a2bMfXczZGD
	 HeNBPwIPx6aGoYeNThT/nUTX6bTNItbes2674pVvTZA6DCGj1+Fw1/vG/CYQbbSLth
	 plI5c+KVYHRM8eRAjDSCiGBBFmX/xe4xH3FfrNsEBIUOjIxYrmfCSoDmTAzFyfhTCY
	 Q4tMeeMwrAMKg==
Message-ID: <sashiko-outbox-269159@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 04/16] perf pmu: Add from_env parameter to
 perf_pmu__init()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214171845.152676-5-irogers@google.com>
References: <20261214171845.152676-1-irogers@google.com>
 <20261214171845.152676-5-irogers@google.com>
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
Date: Mon, 14 Dec 2026 17:31:32 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf pmu: size_t underflow in perf_pmu__num_events() for
  from_env tool PMUs
- [Medium] perf pmu: from_env PMUs still access live host sysfs via
  unguarded helpers
--

commit aefd6ac7a18db2d7e5dbe33ab980d4d5691ebf31
Author: Ian Rogers <irogers@google.com>

perf pmu: Add from_env parameter to perf_pmu__init()

This commit adds a from_env boolean to struct perf_pmu initialized via
perf_pmu__init() to mark PMUs reconstructed from perf_env headers, and
guards tracepoint, hwmon, and drm PMU callbacks against accessing live
host state or casting plain struct perf_pmu allocations.

> diff --git a/tools/perf/util/pmu.c b/tools/perf/util/pmu.c
> index adf85d0c26c2e..ff2b33b45c738 100644
> --- a/tools/perf/util/pmu.c
> +++ b/tools/perf/util/pmu.c
> @@ -1200,9 +1200,10 @@ static bool aliases__equal(long key1, long key2, v=
oid *ctx __maybe_unused)
>  	return strcasecmp((const char *)key1, (const char *)key2) =3D=3D 0;
>  }
> =20
> -int perf_pmu__init(struct perf_pmu *pmu, __u32 type, const char *name)
> +int perf_pmu__init(struct perf_pmu *pmu, __u32 type, const char *name, b=
ool from_env)
>  {
>  	pmu->type =3D type;
> +	pmu->from_env =3D from_env;
>  	INIT_LIST_HEAD(&pmu->format);
>  	INIT_LIST_HEAD(&pmu->caps);

[Severity: Medium]
Can a from_env PMU still read live host sysfs files for core or uncore PMUs?

perf_pmu__init() leaves sysfs_aliases_loaded and caps_initialized false, and
pmu_aliases_parse(), perf_pmu__caps_parse(), and perf_pmu__open_file() do n=
ot
check pmu->from_env.  Calling perf_pmu__num_events() or perf_pmu__caps_pars=
e()
on a from_env PMU opens live paths under /sys/bus/event_source/devices/.

This mixes host sysfs events and caps into cross-platform perf.data analysi=
s.
Because process_pmu_mappings() reads PMU names from perf.data without
rejecting '/' or '..', an untrusted perf.data file can also traverse outside
/sys/bus/event_source/devices/.

Setting sysfs_aliases_loaded and caps_initialized to from_env here and
guarding the sysfs file helpers on pmu->from_env would keep reconstructed
PMUs isolated from host sysfs.

[ ... ]

> @@ -2151,11 +2152,11 @@ size_t perf_pmu__num_events(struct perf_pmu *pmu)
>  	size_t nr;
> =20
>  	if (perf_pmu__is_tracepoint(pmu))
> -		return tp_pmu__num_events(pmu);
> +		return pmu->from_env ? 0 : tp_pmu__num_events(pmu);
>  	if (perf_pmu__is_hwmon(pmu))
> -		return hwmon_pmu__num_events(pmu);
> +		return pmu->from_env ? 0 : hwmon_pmu__num_events(pmu);
>  	if (perf_pmu__is_drm(pmu))
> -		return drm_pmu__num_events(pmu);
> +		return pmu->from_env ? 0 : drm_pmu__num_events(pmu);
> =20
>  	pmu_aliases_parse(pmu);
>  	nr =3D pmu->sysfs_aliases + pmu->sys_json_aliases;

[Severity: Medium]
Does perf_pmu__num_events() underflow nr for a from_env tool PMU?

A tool PMU reconstructed via perf_pmu__init() has no events_table, so nr is=
 0
when perf_pmu__num_events() reaches the tool PMU check below:

tools/perf/util/pmu.c:perf_pmu__num_events() {
    ...
	if (perf_pmu__is_tool(pmu))
		nr -=3D tool_pmu__num_skip_events();
    ...
}

Since tool_pmu__num_skip_events() returns 1 or 2, size_t nr wraps to SIZE_M=
AX
or SIZE_MAX - 1.  In perf_pmus__print_pmu_events(), adding that to int len
decrements len; if len turns negative, calloc() fails out of memory.
Guarding perf_pmu__is_tool(pmu) on !pmu->from_env avoids the underflow.

Separately, evsel__tool_pmu_open() and evsel__tool_pmu_read() lack
evsel->pmu->from_env checks unlike the hwmon and drm callbacks, so they wou=
ld
still read host /proc/stat or clocks on a from_env tool PMU.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214171845.1526=
76-1-irogers@google.com?part=3D4
