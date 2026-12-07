Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796620926;
	b=ZEiltHZczh5gXoZL7zIHYBqkXZ+D9+AuJPx72uSUy/BaT8WONgR0bbH2WfV75tv3SOiL
	 URebO7iavYi4fsEeoVDNqSD7RMDhvn2EwOnxGycoMveK7u3nd4UGkR1qMP4+GeLd686Ba
	 lTza30hmSp5JCGUxppW9SmQqss7S6FyGUyPspwbTfJW7Vy3WfRmM0jaTvvD8jqUC5UGvF
	 azPzVhieGi7XdkOp9pbO4qHf/VDTGXh3RS86fNeLxhWwVB8eZ3T4WAqfZinuJqBC1UNHc
	 8Ton+yPITo1pQTENT0ht0yBkgnAZKURusVtoom6W5nfr9PmdI4wJI5p4zQZZQS3Kwcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796620926;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=bbocgHJqy9nNntWdGg0iaTDpzQCUy3EypORVxCqdDt4=;
	b=hQ9LAnngkhDAJgYXv4oEI+nT/dcaEGT7d8jtyDZs4nrTScmSrCwu2Q6NvWeSZKz9jTFB
	 tIyIaO3MP1R1++mMOhUTKcdLM3aYKqzMGPeehPscgC+04yztubk8GXY2dYYx3aaAHXjXj
	 S/VH3SPEKr4bCJhc9ABu/YDn+Q39CUEL46/CLQ0FunBSPkY8Z8cWpl4GjqgStqEHMcd7j
	 nXcA+k2nRtvgauOq4Wld0C9rtCrO0ccHr0++Tr8zxXNCQEDvhH5Gia6m5AmzjUd5YF6BL
	 In9QumKSbOCD3zzS7rTT36kZWgdO8ZHIBnDgRzTJEGJc0ySBfeXG26VJZkmnpVaHPTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZDgkkN5q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB38D606A31D
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 05:22:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZDgkkN5q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5072D1F00936;
	Mon,  7 Dec 2026 05:22:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796620926;
	bh=bbocgHJqy9nNntWdGg0iaTDpzQCUy3EypORVxCqdDt4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZDgkkN5q++H3bcXbrbHE0XVawBsoWz3HLt9QDtkqCRInhKqRrwEnZ9x38a2RuhscG
	 /wV5B7Bzcmj/L4laL94jDpuaLsPvlfeay90HmFH1UFoIrOZ77EYLLdxmq19Lq/jc5o
	 i2MovzhgR3svKDLix0fU1Bx75ItHiPhGNOVYw1N0T05SJYnpAICkvl4MoHY1iUfJrO
	 mCX85kzQAXSA6L/71lnSmuI9z6LTNHTTPPFIYBS6iPocwEG0HgSsy/L2nafzDejcuK
	 BJpXlWuQMrgMmsz9aO6nZTpj+B6VxNt7ILW2j4OltP4j/RAcIkpIlc+EUmA9x5rS8a
	 YcahqZFdQj8BQ==
Message-ID: <sashiko-outbox-253345@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 26/32] perf pmus: Add perf_pmus__read_from_env()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261207043316.1158103-27-irogers@google.com>
References: <20261207043316.1158103-1-irogers@google.com>
 <20261207043316.1158103-27-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 05:22:06 +0000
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
- [Medium] perf pmus: from_env PERF_PMU_TYPE_FAKE PMUs broken by
  perf_pmu__is_fake()
- [Medium] perf pmu: perf_pmu__for_each_name_from_config() delegates
  across hosts
- [Medium] perf pmus: unsanitized perf.data PMU names reach host sysfs
  helpers
- [Low] perf pmus: undocumented pmus->lock precondition on
  perf_pmus__read_from_env()
- [Low] perf header: process_pmu_mappings() updates nr_pmu_mappings
  before parsing
--

commit f45e9a7b8494f124f21281af13b362f70a130832
Author: Ian Rogers <irogers@google.com>

perf pmus: Add perf_pmus__read_from_env()

This commit adds perf_pmus__read_from_env() and perf_pmu__add_cap() to
reconstruct core and non-core PMU lists, capabilities, and format
definitions from perf.data header metadata, and lazily populates
env->pmus in perf_env__pmus().

> diff --git a/tools/perf/util/pmu.c b/tools/perf/util/pmu.c
> index abb54342b3c9d..61434aedfcbad 100644
> --- a/tools/perf/util/pmu.c
> +++ b/tools/perf/util/pmu.c

[ ... ]

> @@ -2935,6 +2994,29 @@ int perf_pmu__for_each_name_from_config(struct per=
f_pmu *pmu, __u32 type, u64 co
>  	    (type =3D=3D PERF_TYPE_HARDWARE || type =3D=3D PERF_TYPE_HW_CACHE))
>  		goto legacy_names;
> =20
> +	/*
> +	 * PMUs reconstructed from older perf.data headers without
> +	 * HEADER_PMU_FORMATS lack format definitions, so format-based JSON
> +	 * aliases cannot be parsed directly. Delegate to the matching live
> +	 * host PMU when available, otherwise only resolve legacy hardware and
> +	 * cache encodings.
> +	 */
> +	if (pmu->from_env && list_empty(&pmu->format) &&
> +	    pmu->events_table !=3D perf_pmu__default_core_events_table()) {
> +		struct perf_pmu *host_pmu =3D
> +			perf_pmus__find(perf_env__pmus(host_env()), pmu->name);
> +
> +		if (host_pmu && !host_pmu->from_env &&
> +		    host_pmu->events_table =3D=3D pmu->events_table &&
> +		    (pmu->events_table || !pmu->is_core)) {
> +			__u32 match_type =3D (type =3D=3D pmu->type) ? host_pmu->type : type;
> +
> +			return perf_pmu__for_each_name_from_config(host_pmu, match_type,
> +								   config, cb, data);
> +		}
> +		goto legacy_names;
> +	}

[Severity: Medium]
Can this delegate to an incompatible host PMU when both events_table
pointers are NULL?

For sysfs-only non-core PMUs without a JSON events table, both
pmu->events_table and host_pmu->events_table are NULL, so the check
succeeds without comparing the recorded e_machine or cpuid against
host_env().  For example, both arch/x86/events/rapl.c and
arch/x86/events/amd/power.c register a non-core "power" PMU where
event=3D0x01 means energy-cores on Intel RAPL and power-pkg on AMD, so
analyzing an older AMD perf.data on an Intel host resolves recorded
configs to the wrong event names.

> diff --git a/tools/perf/util/pmus.c b/tools/perf/util/pmus.c
> index ca770d380ac9a..95d1362d9de35 100644
> --- a/tools/perf/util/pmus.c
> +++ b/tools/perf/util/pmus.c

[ ... ]

> @@ -1013,3 +1020,441 @@ struct perf_pmu *perf_pmus__fake_pmu(void)
> =20
>  	return &fake;
>  }
> +

[ ... ]

> +	if (!env || e_machine__same_arch(e_machine,
> +					 perf_env__e_machine(host_env(), /*e_flags=3D*/NULL)))
> +		return is_pmu_core(name);
> +
> +	return false;
> +}

[Severity: Medium]
Should perf.data PMU names be validated to reject path separators and
traversal components before they reach host sysfs helpers?

Unsanitized PMU names from perf.data headers are passed to is_pmu_core()
here and to perf_pmus__find(perf_env__pmus(host_env()), pmu->name) in
perf_pmu__for_each_name_from_config().  A crafted name containing a
leading slash or ".." escapes /sys/bus/event_source/devices/ in
perf_pmu__pathname_fd() -> openat() to probe or open arbitrary host
files.

If that host lookup loads attacker-controlled aliases into
perf_pmu_format__load(), a long traversal pmu->name can fill path[] near
PATH_MAX so the unchecked strcat(path, "/") and
strcat(path, format->name) abort in debug builds or overflow the stack
buffer in NDEBUG builds.  Validating reconstructed PMU names to reject
empty strings, slashes, and "."/".." components (and bounding the format
path construction) avoids both issues.

[ ... ]

> +	/* 1. Populate from HEADER_PMU_MAPPINGS */
> +	if (env->nr_pmu_mappings > 0 && env->pmu_mappings) {
> +		char *str =3D env->pmu_mappings;
> +
> +		for (int i =3D 0; i < env->nr_pmu_mappings; i++) {
> +			char *colon =3D NULL;
> +			unsigned long type =3D strtoul(str, &colon, 0);
> +
> +			if (!colon || *colon !=3D ':')
> +				break;
> +			str =3D colon + 1;
> +			env_pmu_find_or_add(pmus, &by_name, &by_name_complete,
> +					    str, (__u32)type, env, env_e_machine,
> +					    core_table);
> +			str +=3D strlen(str) + 1;
> +		}
> +	}

[Severity: Low]
Can this loop read past the end of env->pmu_mappings after a failed
HEADER_PMU_MAPPINGS parse?

In tools/perf/util/header.c, process_pmu_mappings() overwrites
env->nr_pmu_mappings before parsing the entries and returns -1 on error
without restoring it, leaving the previous shorter env->pmu_mappings
buffer intact:

tools/perf/util/header.c:process_pmu_mappings() {
    ...
	env->nr_pmu_mappings =3D pmu_num;
	if (strbuf_init(&sb, 128) < 0)
		return -1;
    ...
	free(env->pmu_mappings);
	env->pmu_mappings =3D strbuf_detach(&sb, NULL);
	return 0;

error:
	strbuf_release(&sb);
	return -1;
}

When the Python binding in tools/perf/util/python.c catches OSError from
session.process_events() and later calls evsel.open() ->
evsel__find_pmu() -> perf_env__pmus(), perf_pmus__read_from_env()
advances str past the heap allocation.  Updating env->nr_pmu_mappings
only alongside env->pmu_mappings on success would keep the count and
buffer consistent.

[ ... ]

> +	/*
> +	 * 4. Populate/enrich formats from HEADER_PMU_FORMATS before attaching
> +	 * unnamed HEADER_CPU_PMU_CAPS so non-"cpu" core PMUs present only in
> +	 * HEADER_PMU_FORMATS are created first.
> +	 */
> +	for (int i =3D 0; i < env->nr_pmus_with_formats; i++) {
> +		struct pmu_formats *pf =3D &env->pmu_formats[i];
> +
> +		if (!pf->pmu_name)
> +			continue;
> +		pmu =3D env_pmu_find_or_add(pmus, &by_name, &by_name_complete,
> +					  pf->pmu_name, PERF_PMU_TYPE_FAKE,
> +					  env, env_e_machine, core_table);

[Severity: Medium]
Does assigning PERF_PMU_TYPE_FAKE here break config encoding and alias
lookup for these env-backed PMUs?

perf_pmu__is_fake() only checks pmu->type =3D=3D PERF_PMU_TYPE_FAKE, which
conflates from_env PMUs created from HEADER_HYBRID_TOPOLOGY,
HEADER_PMU_CAPS, or HEADER_PMU_FORMATS (without HEADER_PMU_MAPPINGS)
with the formatless test singleton perf_pmus__fake_pmu().

As a result, perf_pmu__config() returns 0 without applying any format
terms (leaving attr->config as 0 even when formats were parsed or
cloned), perf_pmu__check_alias() skips JSON alias expansion, and
perf_pmu__for_each_name_from_config() fails to match non-zero configs.

> diff --git a/tools/perf/util/pmus.h b/tools/perf/util/pmus.h
> index c3d603f0d0f20..b7b0dd40939ea 100644
> --- a/tools/perf/util/pmus.h
> +++ b/tools/perf/util/pmus.h

[ ... ]

> @@ -81,6 +91,16 @@ void perf_pmus__clear(struct perf_pmus *pmus);
>   */
>  void perf_pmus__exit(struct perf_pmus *pmus);
> =20
> +/**
> + * perf_pmus__read_from_env() - Populate @pmus from perf.data header met=
adata.
> + * @pmus: The PMU collection to populate.
> + * @env: The perf_env containing header PMU mappings, hybrid topology, c=
aps, and
> + * formats.
> + *
> + * Return: 0 on success, negative error code on failure.
> + */
> +int perf_pmus__read_from_env(struct perf_pmus *pmus, struct perf_env *en=
v);

[Severity: Low]
Should this declaration document that callers must hold pmus->lock and
carry a __must_hold(&pmus->lock) annotation?

struct perf_pmus::lock documents that it protects
perf_pmus__read_from_env(), and perf_env__pmus() acquires env->pmus.lock
around the call, but the exported API leaves that requirement
undocumented for future callers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207043316.1158=
103-1-irogers@google.com?part=3D26
