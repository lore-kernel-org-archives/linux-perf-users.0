Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797102909;
	b=Wp6BurHVGUN1hWbI91ONSDSEm4tgYwMfIXeh7QdzCPe2Xu/ZkRhWRF70FF9cRS2vW4w2
	 nEmqWl1UVbVTVOLPHZrLmYcdnd4H0uRmf0PLaOD1xjSle34LCXTLoQpvdw6wtj4PXND8h
	 oUPUEbP/XyI46ZO/3PiMgrYnLAeY9cyjcdf/PhPXcBoeElxLR5nZ5qqmaQ2CSjmdHyt8P
	 fTqp+q5OIeOlcPILHYDO91EmWlqalj7RQqkUdP0ivYg6+3crdJZuP5MHPHdir1fUaqRku
	 Qf/HwT5V9JrxHdukK0lUG6xRf+2V5ISCAmppMvMaILMWgjcX9wqFspSJ/j13jOL3J2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797102909;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=e14nVM8PSPH5cq2Ji9O72NGSNaxilZEkkmCg9qI5+0Q=;
	b=Gvs4hHuqBnJoKhWplwZFuH3VZe5uxU2QdLnaESgaV6sw7eKSJ1vITgTsxG6omp60KDbt
	 OU5j487F8qQoynqvZPjjB9qRPF7SkOWec8ovVvp9ZpUbxZeaXlCthBViUfcD5t/gZYxK/
	 GEdjPJVpwTaf52lcXL1dAvr53sg7f4M1PVRuFN34qi2BtXEmhDZQKPHrjE1KTIJTwipEY
	 xsaLbcrKd9ND+2iJYQ9na2IWO67mOA1FjC0p8stnGC+U2ZCICvmPuC/a0X8zrsCfld60q
	 Hyfci3X0OFgzre8IqT+9X7xQ406cpKuESxejySUkqfYAuF/VJZ9MxFcJDDu6ynh3ZTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J7A880Oz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF9E4606A32C
	for <linux-perf-users@vger.kernel.org>; Sat, 12 Dec 2026 19:15:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J7A880Oz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91B961F00936;
	Sat, 12 Dec 2026 19:15:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797102909;
	bh=e14nVM8PSPH5cq2Ji9O72NGSNaxilZEkkmCg9qI5+0Q=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=J7A880OzNnbS+akMXAmWvzNAryOkY56uQeHiUXetZZfFTmOkghRlEzNQ7qSg8V3D2
	 4idAIava6Iq60LGCtxzbMU6Y14Nii8T/yKpcEVaoy9G8QYMSgVkL7KMBm99H3yb5cQ
	 79LEF/HpYiaKWRzleMXeAWWp/geezWKDuFne6Gh/5RCESHyo9y9ib2D3houPHW5hYA
	 P9LBPXwpgZxa/y9pC9Iz4lRXcB116Uujpm7iq5jOSIKzdZgYEqp39EzEbb/pY8GrEz
	 VhAMnRWwjJR8E6ie/Gga7JtkMSiLiyrMlbnNmEq4dwlO2fM+5+DgWmCXMFidupLpMR
	 KHvNYWCS0mNTA==
Message-ID: <sashiko-outbox-265944@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15] perf stat: Refuse a group mixing tool and kernel
 events
Reply-To: sashiko-reviews@lists.linux.dev
To: "TAKANO Mitsuhiro" <takano32@gmail.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261212185803.2192814-1-takano32@gmail.com>
References: <20261210032436.123293-1-takano32@gmail.com>
 <20261212185803.2192814-1-takano32@gmail.com>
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
Date: Sat, 12 Dec 2026 19:15:09 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Low] perf stat: order-dependent weak-group refusal in
  check_unopened_in_group()
- [Low] perf stat: retire-latency events omitted from
  check_unopened_in_group()
- [Low] perf stat: O(N^2) scan in check_unopened_in_group() after cgroup
  expansion
- [Low] perf test: stale comments and permissive rc=3D22 checks in
  stat+tool_group.sh
- [Low] perf stat: commit message misstates tracepoint-led group parsing
--

commit ede9e5eca81dffcf3b842c03c17fa1ce72453f07
Author: TAKANO Mitsuhiro <takano32@gmail.com>

perf stat: Refuse a group mixing tool and kernel events

This commit rejects perf stat event groups that mix kernel events with
non-perf_event_open PMU events such as tool, hwmon, and drm events, and
guards group fd lookup and enable/disable paths against missing descriptors.

Link: https://lore.kernel.org/all/20261111-tool-pmu-leader-v2-1-3faa0fb98c5=
1@gmail.com/
Link: https://lore.kernel.org/all/awC_aZXD5FBGu4mO@google.com/
Link: https://lore.kernel.org/all/awTXdgY38s2bijW5@google.com/
Link: https://lore.kernel.org/all/20261123071913.653315-7-irogers@google.co=
m/
Link: https://lore.kernel.org/all/CAP-5=3DfUOaOWU2bk5tzYGcbbY30-py9een3R7Ai=
tMw8eTN13+aA@mail.gmail.com/

> Every group is checked, not only one led by an event perf does not open: a
> member from a software PMU takes the PMU name of a leader that is not, so=
 a
> group led by a hardware, uncore or tracepoint event keeps the tool event
> and the parser does not split it either.

[Severity: Low]
Is "tracepoint" accurate in this sentence?  perf_pmu__is_software() returns
true for PERF_TYPE_TRACEPOINT, so evsel__compute_group_pmu_name() does not
let a tool member adopt a tracepoint leader's PMU name and the parser splits
that group apart.  Dropping "tracepoint" here would match both the parser
and perf-stat.txt.

> diff --git a/tools/perf/builtin-stat.c b/tools/perf/builtin-stat.c
> index 37752d6bfef45..5e7e7a61402de 100644
> --- a/tools/perf/builtin-stat.c
> +++ b/tools/perf/builtin-stat.c
> @@ -2469,6 +2469,102 @@ static int parse_tpebs_mode(const struct option *=
opt, const char *str,

[ ... ]

> +static int check_unopened_in_group(struct evlist *evlist)
> +{
> +	struct evsel *evsel, *leader;

[ ... ]

> +	evlist__for_each_entry(evlist, evsel) {
> +		struct evsel *pos, *unopened =3D NULL;
> +		bool has_kernel =3D false, weak =3D false;
> +
> +		if (!evsel__is_non_perf_event_open_pmu(evsel))
> +			continue;

[ ... ]

> +		leader =3D evsel__leader(evsel);
> +		if (leader->core.nr_members < 2)
> +			continue;

[ ... ]

> +		evlist__for_each_entry(evlist, pos) {
> +			if (pos !=3D leader && !evsel__has_leader(pos, leader))
> +				continue;

[Severity: Low]
Can this nested evlist__for_each_entry() scan become quadratic after
--for-each-cgroup expansion?

evlist__expand_cgroup() clones every event group once per matched cgroup
before check_unopened_in_group() runs, and this loop rescans the entire
evlist for every grouped non-perf_event_open member without deduplicating
by leader or stopping after leader->core.nr_members matches.  On a host
with thousands of cgroups, valid groups such as {user_time,system_time}
turn startup into an O(N^2) traversal; scanning each leader once and
stopping once nr_members are seen would keep it linear.

> +			if (evsel__is_non_perf_event_open_pmu(pos)) {
> +				if (!unopened)
> +					unopened =3D pos;
> +			} else {
> +				has_kernel =3D true;
> +			}
> +			weak |=3D pos->weak_group;
> +		}

[Severity: Low]
Should check_unopened_in_group() also account for retire-latency (:R)
events?

evsel__open_cpu() handles evsel__is_retire_lat() via evsel__tpebs_open()
without calling perf_event_open(), leaving core.fd NULL, yet
evsel__is_non_perf_event_open_pmu() is false for them because they belong
to a core PMU.  As a result, a strong group like {cycles:R,cycles} bypasses
this check, fails in get_group_fd() with -2/EINVAL, and exits 0 with
<not supported>.

Conversely, a strong group combining only tool and retire-latency events
such as {user_time,cycles:R} sets has_kernel on cycles:R and is refused
even though neither event is opened with perf_event_open().

[ ... ]

> +		if (weak && evsel__is_non_perf_event_open_pmu(leader))
> +			continue;

[Severity: Low]
Should weak-group (:W) handling here depend on which event is listed first?

Exempting only groups led by a non-perf_event_open PMU makes
'{duration_time,cycles}:W' succeed by splitting in the open loop while
'{cycles,duration_time}:W' fails with exit 22, even though both request the
same weak group.  Relying on open-time get_group_fd() failures also leaves
'{user_time,cycles:R}:W' unsplit because cycles:R opens via
evsel__tpebs_open() before reaching get_group_fd().

Splitting any mixed weak group here with evlist__reset_weak_group() (or
refusing all mixed groups regardless of leader order) would avoid
order-dependent CLI behavior.

> diff --git a/tools/perf/tests/shell/stat+tool_group.sh b/tools/perf/tests=
/shell/stat+tool_group.sh
> new file mode 100755
> index 0000000000000..5805c136accc8
> --- /dev/null
> +++ b/tools/perf/tests/shell/stat+tool_group.sh

[ ... ]

> +# A group led by a kernel event is split by the parser before the check:
> +# the tool event is from a software PMU and takes the PMU name of the
> +# leader, which leaves the two members in different groups.  The cases
> +# below put the tool event first, which is the group the check refuses.

[ ... ]

> +# A weak group led by a tool event.  The check refuses it before the ope=
n,
> +# and on a machine where the parser splits it instead the run is free to
> +# leave the kernel event unopened -- what it must not do is crash on a
> +# member whose descriptor was freed.

[ ... ]

> +  elif [ "${rc}" -eq 22 ]; then
> +    if ! grep -q "cannot be grouped with kernel events" "${stderr}"; then
> +      echo "perf stat refused a weak tool group without the message  [Fa=
iled]"
> +      cat "${stderr}"
> +      err=3D1
> +    fi

[Severity: Low]
Do these two comments and the rc=3D22 branches contradict the implemented
behavior?

The header comment says a kernel-led group is split by the parser before
the check, whereas this script later asserts that '{cycles,user_time}' and
'{cycles,duration_time}' are refused by check_unopened_in_group().  The
weak-group comment likewise says a weak group led by a tool event is
refused before open, whereas check_unopened_in_group() exempts it and the
non--a cases later assert it is accepted.

Accepting rc=3D22 as a pass here (and in the '{user_time,cycles:R}:W' case
below it) would mask a regression where check_unopened_in_group() wrongly
refuses tool-led weak groups under -a, and would skip exercising the
NULL-fd enable/disable guards.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212185803.2192=
814-1-takano32@gmail.com?part=3D1
