Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797367319;
	b=nVfB33DwQ0Kxr2lQxOJSDjTfsJBWdXN9OjDtMDq6jxTzjdfgBBU6vgMt9KE9wSpHV2c1
	 +NOdwCh8OHqaOFPtpGjpJR1Nxhh+rmrk9i3e8KDx8iyBfPUElGmrd7eFdOAjslNBa++vQ
	 FfT/wkGCaAx9U9WsL0H8CeO9T/ljBA5y/EtkxE86UBs9tY7SCSNu3kIGdc3Dv4Q+ad94s
	 RsXTEi84jKZ0ZzVIxLExbrvNkfY9GchQYedmyg0LCz2c14iPLnq0njxVoTPpyZznXV3zU
	 s5DCbnvZTEdyg0Z7/WoQy9THrW0fx5/EQSmIs68v21j/uspQoyOxR/u/6DVPiMdBB7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797367319;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oQzCIXwALngYpcMejOgxacD1LHiK2Ta8V96ty9Qk39g=;
	b=Vkbk+65EnuN0yCG5VN3WPgzOxRqcALHx0k9npz8+ZPrSkVSPXoxa+Y1WrkIOB5m/nwbd
	 5PKEcmBZ6pni6Y3ZGVUQHbHss8LniSvwcp2PdPNUddKYGh4RTafd5Av86bjJR9uBMlnBK
	 Wf1OTWEcjVAwl7JSP2oybRogbw6DawhqW1clDiReecMHfR/DNF9nc1S7Vo22IhcZeDNxe
	 LrkexmGiXEzfGDnljTbyH5wCShGkJ4UUOpUng2U+efNryBMd2MYUB4EVMnQ7YABSijDGb
	 I4raRtsVRj8DhxjJ6nS1IGz1v1C4mt4orqB9LYpqb3gM1Wu8IsQqxkaE3nHndTvuyKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hIQZXpTX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 545C1606A31D
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 20:41:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hIQZXpTX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B8511F00936;
	Tue, 15 Dec 2026 20:41:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797367319;
	bh=oQzCIXwALngYpcMejOgxacD1LHiK2Ta8V96ty9Qk39g=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=hIQZXpTXoqDZM4vyvGjZmH21AHpq0vIFYkavq0jeF+ZCoggc4LehkLeq9BgAzs+8I
	 G4neHBUYKwlkeoC4kD39PgQCJzXCSfTZzmxec4opwVU2OBqQYVh7pKMWmkD5Sh8owI
	 b+jUjxI667Uqp1cgh+BdKQqBuAyxnplBJNBCnQiHMi9kJRo65lUsRtxJBFyaRtm4Iq
	 5H+O8V3ZI6IEBRii+vFmRcAqIK9q3w/S5QFRQ3h78Qmow1uduiWCy9nV8aXfsUPj9G
	 hxzT2aicPYFoPbuc5oTOr9AfjDjsB+3TccHRmRSHkMYh+6RjHxgqiWdobw0ZvDr+r8
	 MfnK2oai7C55g==
Message-ID: <sashiko-outbox-271443@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v25 3/3] perf stat: Refuse a group mixing tool and
 kernel events
Reply-To: sashiko-reviews@lists.linux.dev
To: "TAKANO Mitsuhiro" <takano32@gmail.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261215202753.1520091-4-takano32@gmail.com>
References: <20261215160512.1227308-1-takano32@gmail.com>
 <20261215202753.1520091-1-takano32@gmail.com>
 <20261215202753.1520091-4-takano32@gmail.com>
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
Date: Tue, 15 Dec 2026 20:41:58 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] perf stat: evlist__check_cpu_maps() runs before
  check_unopened_in_group()
- [Medium] perf stat: weak-group split breaks evlist group contiguity
- [Medium] perf stat: O(N^2) nested evlist scan in
  check_unopened_in_group()
- [Low] perf stat: weak-group split ignores
  arch_evsel__must_be_in_group() members
- [Low] perf test: over-escaped parentheses in counted() regex in
  stat+tool_group.sh
--

commit ffd28d02d2ca31ba8c9011606648cc5b69d432fd
Author: TAKANO Mitsuhiro <takano32@gmail.com>

perf stat: Refuse a group mixing tool and kernel events

This commit adds a pre-open check in perf stat that refuses strong event
groups mixing kernel events with events perf does not open via
perf_event_open(), and splits weak (:W) mixed groups instead.

> diff --git a/tools/perf/builtin-stat.c b/tools/perf/builtin-stat.c
> index 37752d6bfef45..cec35ed1d7388 100644
> --- a/tools/perf/builtin-stat.c
> +++ b/tools/perf/builtin-stat.c
> @@ -2469,6 +2469,159 @@ static int parse_tpebs_mode(const struct option *=
opt, const char *str,
>  }
>  #endif // HAVE_ARCH_X86_64_SUPPORT

[ ... ]

> +	evlist__for_each_entry(evlist, evsel) {
> +		struct group_check *g;
> +
> +		if (!evsel__is_group_leader(evsel) || evsel->core.nr_members < 2)
> +			continue;
> +		if (evsel->core.idx < 0 || evsel->core.idx >=3D nr_entries)
> +			continue;
> +		g =3D &groups[evsel->core.idx];
> +		if (!g->has_kernel || !g->unopened)
> +			continue;

[ ... ]

> +		if (g->weak) {
> +			struct evsel *c;
> +			bool leader_unopened =3D
> +				evsel__is_non_perf_event_open_pmu(evsel) ||
> +				evsel__is_retire_lat(evsel);
> +
> +			evlist__for_each_entry(evlist, c) {

[Severity: Medium]
Does this nested evlist__for_each_entry() scan make weak-group splitting
O(N^2)?

When --for-each-cgroup expands a weak mixed group like {user_time,cycles}:W
across many cgroups, evlist__expand_cgroup() clones the group once per cgro=
up
and this loop walks the entire evlist for every cloned leader.  Since
groups[] already indexes every leader in O(1) by leader->core.idx, detaching
weak-group members in a separate linear pass after checking for strong-group
errors would keep the whole function O(N).

> +				if (c =3D=3D evsel ||
> +				    !evsel__has_leader(c, evsel))
> +					continue;
> +				if (!leader_unopened &&
> +				    !evsel__is_non_perf_event_open_pmu(c))
> +					continue;
> +				evsel__remove_from_group(c, evsel);
> +			}
> +			continue;
> +		}

[Severity: Medium]
Can detaching only the unopened member from the middle of a kernel-led weak
group break callers that expect group members to be contiguous in
evlist->entries?

For a group such as {cycles,user_time,instructions:R}:W,
evsel__remove_from_group() resets user_time's leader pointer in place
without moving it out of the group's span.  Because for_each_group_evsel()
stops at the first entry with a different leader,
evsel__group_read_nr_members() misses the trailing retire-latency member and
evsel__process_group_data() fails the group read with -EINVAL.

[Severity: Low]
What happens here when an unopened weak-group leader has a member for which
arch_evsel__must_be_in_group() returns true?

evsel__remove_from_group() is a no-op for such events (Intel topdown slots
and metric events).  In a group like {slots:R,topdown-retiring}:W,
arch_evlist__cmp() keeps slots:R as the leader, so topdown-retiring stays
attached after this loop and both open passes fail with -EINVAL instead of
splitting or refusing the group.

[ ... ]

> @@ -2947,6 +3100,12 @@ int cmd_stat(int argc, const char **argv)
> =20
>  	evlist__check_cpu_maps(evsel_list);
> =20
> +	err =3D check_unopened_in_group(evsel_list);
> +	if (err) {
> +		status =3D err;
> +		goto out;
> +	}
> +

[Severity: Medium]
Should check_unopened_in_group() run before evlist__check_cpu_maps()?

__perf_evlist__propagate_maps() narrows reads_only_on_cpu_idx0 tool events
such as duration_time (as well as hwmon and drm events, whose PMU maps have
only CPU 0) to a single CPU.  Under -a or multi-CPU -C, kernel events have
multiple CPUs, so evlist__check_cpu_maps() sees a CPU-map mismatch and
detaches the unopened event before check_unopened_in_group() runs.

Strong mixed groups such as -a -e '{duration_time,cycles}' are then silently
split and exit 0 instead of returning -EINVAL, and on hybrid CPUs the new
stat+tool_group.sh check for -a -e '{user_time,cycles}' hits the same
mismatch against cpu_core/cycles/ and fails.

> diff --git a/tools/perf/tests/shell/stat+tool_group.sh b/tools/perf/tests=
/shell/stat+tool_group.sh
> new file mode 100755
> index 0000000000000..0f3d773397ad5
> --- /dev/null
> +++ b/tools/perf/tests/shell/stat+tool_group.sh

[ ... ]

> +counted() {
> +  local name=3D"$1" pattern
> +
> +  pattern=3D"^[[:space:]]*[0-9][0-9,.]*[[:space:]]+([^/ ]+/)?(${name})"
> +  pattern=3D"${pattern}([/:][^ ]*)?([[:space:]]+\\\\([^)]*%\\\\))?[[:spa=
ce:]]*$"
> +  grep -qE "${pattern}" "${out}"
> +}

[Severity: Low]
Are the parentheses in this pattern over-escaped?

Inside Bash double quotes, \\\\( expands to \\(, which grep -E interprets as
a literal backslash followed by an ERE grouping parenthesis rather than a
literal parenthesis.  If perf stat prints a multiplexing percentage such as
(50.00%), counted() will fail to match it; using \\( and \\) instead passes
\( and \) to grep -E.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215202753.1520=
091-1-takano32@gmail.com?part=3D3
