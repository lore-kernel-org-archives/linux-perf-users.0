Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797397759;
	b=aoJkl3z+RaEWqj53+gANiFwDqFNIQh206CEQN2qmXK2vFxNKPVl5ZLwVVFDbIeHyjT/v
	 ylGEswqLf71/evXHCCeAiILKH7NaBFBn625Uv5bP/Nh84OEtfl0V8WfCO6caY17AEs+mX
	 IRgtin0xnIIII/H7O04CrswbSPNm7cM3Nwmr1ubats+pLy2IMag1oOVo0sSciDDRFLy3e
	 i+6DB7n5XHNPvm5tJfZ7WbUg1CJjF+wajiNfUhoOsGr1Hro5tEwsAJdMnKx3rR2ESrZjz
	 RUtNcFSXtc6mF7nooL1Wmz/vnHKIGWCTF4gDc2Gjf2fvKP29CuLU1MHB905Ch7mxj+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397759;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8aASLmylCsG6GHRryFW8B3qMPFM0MGUYejCiLZ9c5OY=;
	b=b43jItM8rVts7/Q30L0+hlL/SUTYI6/TcLuB+j2bXj1J6oDFuDMqaeeR4RSuFSfSTRmJ
	 VD10M4g+jlWbVD3w4xoRSw4YUHRQv068/QohkYA982Wu2M/j5z+ZPQ0OEhgD2amkMQyuB
	 2/Aeefg43ukMuMuN5XQ51qbl3nuOf6yj7wgyArjlmr08BrdryGPrGJBmUdVRA3o21SG8Q
	 4wO56fpPam4sM6ttNacAfZgbdDcGHsKiKFNbY65M9II9VcY0AJgXD5waYdJD3xJpw3l0D
	 6rFhYhgaoWQJ/JqAxDYOrVNcd1QZ/TTBMuJxUCfDmawBA431jvo35siSCR1MMDkeKQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AWK9t4cK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EC19606A322
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 05:09:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AWK9t4cK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A77681F01568;
	Wed, 16 Dec 2026 05:09:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797397758;
	bh=8aASLmylCsG6GHRryFW8B3qMPFM0MGUYejCiLZ9c5OY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=AWK9t4cKWlbwuVMQ63+kj+3sfu2LxI2NIOxF6bdQ9Gn1w80TPJVHTVq30FcKv4Ci+
	 6Iz8qX0NQNsqH5gNpDPgQHECqNHJmnf7PITrGXmHOoDFDd5lEBkceBJcdS4ABO7un0
	 HDzoVFt5yEDYsnJa1tX0zMX0Pzbv5imKfRcie/BoX7Nv/gVNX2ktrI73q1SEEXJ1az
	 vxJYEuGiQsC1OT2JDpvUr9Ax77lveR/rJRL+zl8S2pBoy99sPpeC+biCn8B+NFpkuj
	 2VepkygR90JpYKzGrqlIKMdgSsZOT/Ap6MDT1/fwbM8egB8IIKC5zG7ZY4JQu8eCtb
	 UzW+4MxbTogFA==
Message-ID: <sashiko-outbox-272136@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/4] perf test tool_pmu: Add memory, network and
 schedstat tests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261216045751.4034164-5-irogers@google.com>
References: <20261216045751.4034164-1-irogers@google.com>
 <20261216045751.4034164-5-irogers@google.com>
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
Date: Wed, 16 Dec 2026 05:09:18 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] perf test: stale evlist all_cpus in
  test__tool_pmu_schedstat_events()
- [Low] perf test: dereference before invalid NULL check in
  check_disabled_memory()
--

commit 823850829e2f8ff9817bc7c6f69e80ca3f5d4b7d
Author: Ian Rogers <irogers@google.com>

perf test tool_pmu: Add memory, network and schedstat tests

This commit extends the tool_pmu unit test suite with subtests for
memory, network, schedstat, and mixed CPU-map tool groups.

> diff --git a/tools/perf/tests/tool_pmu.c b/tools/perf/tests/tool_pmu.c
> index 667160f9e2cde..4e35a23bbd1b8 100644
> --- a/tools/perf/tests/tool_pmu.c
> +++ b/tools/perf/tests/tool_pmu.c

[ ... ]

> +static int check_disabled_memory(struct perf_cpu_map *cpus)
> +{

[ ... ]

> +	leader =3D evlist__first(evlist);
> +	member =3D evsel__next(leader);
> +	if (!leader || !member)
> +		goto out;
> +
> +	leader->core.attr.disabled =3D 1;

[Severity: Low]
Can this NULL check ever catch a short evlist?

Both evlist__first() and evsel__next() compute container_of() on an
intrusive circular list_head and never return NULL.  evsel__next(leader)
also dereferences leader before the !leader check.

If evlist has fewer than two entries, leader or member is an invalid
non-NULL pointer relative to &evlist->core.entries, bypassing the guard
and corrupting memory when leader->core.attr.disabled is written.

Checking evlist__core(evlist)->nr_entries < 2 before calling
evlist__first() avoids both issues.

[ ... ]

> +static int test__tool_pmu_schedstat_events(struct test_suite *test __may=
be_unused,
> +					   int subtest __maybe_unused)
> +{

[ ... ]

> +	cpus =3D perf_cpu_map__new("0,1");

[ ... ]

> +	perf_evlist__set_maps(evlist__core(evlist), cpus, sys_threads);
> +	leader->core.attr.disabled =3D 1;
> +	evlist__for_each_entry(evlist, evsel) {
> +		int fd;
> +
> +		evsel->supported =3D true;
> +		evsel->core.system_wide =3D true;
> +		evsel->core.attr.read_format |=3D PERF_FORMAT_ID | PERF_FORMAT_GROUP;
> +		perf_cpu_map__put(evsel->core.cpus);
> +		evsel->core.cpus =3D perf_cpu_map__get(cpus);

[ ... ]

> +	evlist__enable(evlist);

[Severity: Low]
Does replacing evsel->core.cpus here leave evlist->core.all_cpus stale?

With evlist__core(evlist)->has_user_cpus false,
__perf_evlist__propagate_maps() ignores user_requested_cpus (0,1) for
schedstat events (which return false from
perf_pmu__reads_only_on_cpu_idx0()) and fills all_cpus with online CPUs.

evlist__enable() and evlist__disable() iterate all_cpus and skip any CPU
missing from evsel->core.cpus.  If neither CPU 0 nor CPU 1 is online on
the host or container, evsel__enable_cpu() and evsel__disable_cpu() never
run, leaving counts at 0 and failing the test despite synthetic data.

Setting evlist__core(evlist)->has_user_cpus =3D true before
perf_evlist__set_maps() keeps all_cpus aligned with evsel->core.cpus.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216045751.4034=
164-1-irogers@google.com?part=3D4
