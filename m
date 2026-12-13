Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797120547;
	b=o64Y2Mvt1dSt474L/zRzRsidnuHYXecO9x4l5nbQOV+rnREDZZ5W39RaN5ETylRtIyzp
	 nYJRhGTIFt6N5JgKB0oGnsRqzqsHEe2Xn+PwnOt0FZdhjStVGp0dh1hSPmux3Fb7r0jTQ
	 oqKwfJw+JjigwUoOX2PIdH9g3H1Nyepn+Zmou2Ll/c9y8Yy1y27UmINSfbZrBNToL54bq
	 no3LX/iDkm8P0cLnRiF0qVsMYSnaauZoz5QFsXpO22/2l9LPSWmVlvsrPBMBeYJUbVRtf
	 VulTqq6sv0n/cICoQ6PZkZREfU+aoTGaOV6ynVfVgKmri7oV47A0Fq2/Bj26IbXQqbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797120547;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+RxCROETNqk77igDP8PuAkrtUUKFagE9NV+3TWJ809c=;
	b=GN1e6Z1OV57jit9LKPa+p9AhPKgurg0FKX5/MFQkQ9bZTVhnXDiX0fr1F4399yY8F7kS
	 0Rtjz+72MI2D7mfkgaFGrSjdFV7h6o6Vw0cRzmyO+D0lI2CS/sa+P2lkc0wfgdHDIUJvv
	 M+Smmx56FtHWbO960sAem/0lBYp20R6B9hzckB/X2JKnxwPbzhPua9n+N0HtOPT2/02hA
	 x+wBlvO1IPMmOu6HM8OPYg0r3C+r+fpvv6bFwU6uUwlb2tHVyNdpRAkg1ryqyIxuUz+nI
	 RexJ55RJNhAseQVR0Al0y8ztprwG7VeBnXP64lCxoPOuy/JqganClbmG3sOVDujZbPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vl8XO5+0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C404E606A31A
	for <linux-perf-users@vger.kernel.org>; Sun, 13 Dec 2026 00:09:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vl8XO5+0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40EA31F00936;
	Sun, 13 Dec 2026 00:09:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797120547;
	bh=+RxCROETNqk77igDP8PuAkrtUUKFagE9NV+3TWJ809c=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Vl8XO5+0qKmvbY1kZROvKT9Mmg6WYmHSheK/YpRLWfnIMCOtjTOrMOT55u2Qw4LtH
	 ipJY0elu6PE3twTantxmL9nNKgcgYG8Pq7C6HvgtqlK52eulFSHh1PQZpB8Qi274ad
	 vEYW8sHFR1jp7UuoFKZ+cmVCOYgnH24HTGbQzC/ypLE+F5vFMWrvOZoD9saEMsWm0C
	 V282ICPs1dBBh4SIeEIZrfNTBK9Q6qDH3+s/VVJ6ZirM5pfLpVkqGn1f1d8Zn7/5i1
	 asLIdnkxKHLHM9aXqJxmlVjl0kIKN02b9vb/+gO8uqea3bWXcCZiCtx95JkDl2I0vH
	 K0OeaG23DIVgA==
Message-ID: <sashiko-outbox-266137@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16] perf stat: Refuse a group mixing tool and kernel
 events
Reply-To: sashiko-reviews@lists.linux.dev
To: "TAKANO Mitsuhiro" <takano32@gmail.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261212235343.2351837-1-takano32@gmail.com>
References: <20261212185803.2192814-1-takano32@gmail.com>
 <20261212235343.2351837-1-takano32@gmail.com>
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
Date: Sun, 13 Dec 2026 00:09:06 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Low] perf stat: commit message misattributes parser split to weak
  hardware groups
- [Low] perf stat: check_unopened_in_group() remains O(N^2) after cgroup
  expansion
- [Low] perf stat: order-dependent weak-group refusal in
  check_unopened_in_group()
- [Low] perf stat: retire-latency events omitted in
  check_unopened_in_group()
--

commit bfed638e90d042d4da85c87d9c41558745c15d3d
Author: TAKANO Mitsuhiro <takano32@gmail.com>

perf stat: Refuse a group mixing tool and kernel events

This commit makes perf stat refuse event groups that mix kernel events with
non-perf_event_open events (tool, hwmon, drm), guards NULL fd arrays in
get_group_fd() and enable/disable helpers, and adds documentation and a she=
ll
test.

Link: https://lore.kernel.org/all/sashiko-outbox-227849@kernel.org/
Link: https://lore.kernel.org/all/sashiko-outbox-231330@kernel.org/
Link: https://lore.kernel.org/all/sashiko-outbox-232396@kernel.org/
Link: https://lore.kernel.org/all/sashiko-outbox-249097@kernel.org/
Link: https://lore.kernel.org/all/sashiko-outbox-249088@kernel.org/
Link: https://lore.kernel.org/all/sashiko-outbox-260106@kernel.org/
Link: https://lore.kernel.org/all/sashiko-outbox-265944@kernel.org/
Link: https://lore.kernel.org/all/20261111-tool-pmu-leader-v2-1-3faa0fb98c5=
1@gmail.com/
Link: https://lore.kernel.org/all/awC_aZXD5FBGu4mO@google.com/
Link: https://lore.kernel.org/all/awTXdgY38s2bijW5@google.com/
Link: https://lore.kernel.org/all/20261123071913.653315-7-irogers@google.co=
m/
Link: https://lore.kernel.org/all/CAP-5=3DfUOaOWU2bk5tzYGcbbY30-py9een3R7Ai=
tMw8eTN13+aA@mail.gmail.com/

> exits 0 for {user_time,system_time}, {task-clock,user_time},
> {user_time,task-clock}, {duration_time,cycles}:W and
> {system_time,cycles}:W.  The last two of those print "events were
> regrouped to match PMUs", which is the parser splitting them.

[Severity: Low]
Are the last two groups really split by the parser?  In
evsel__compute_group_pmu_name(), tool events adopt the non-software PMU name
of cycles, so {duration_time,cycles}:W and {system_time,cycles}:W stay
grouped through parsing and are split later during open by weak-group
handling.  The pairs split by the parser are {task-clock,user_time} and
{user_time,task-clock}, since both task-clock and tool events are software
PMUs.

> diff --git a/tools/perf/builtin-stat.c b/tools/perf/builtin-stat.c
> index 37752d6bfef45..daa66f1d069c5 100644
> --- a/tools/perf/builtin-stat.c
> +++ b/tools/perf/builtin-stat.c
> @@ -2469,6 +2469,110 @@ static int parse_tpebs_mode(const struct option *=
opt, const char *str,

[ ... ]

> +static int check_unopened_in_group(struct evlist *evlist)
> +{
> +	struct evsel *evsel, *leader;

[ ... ]

> +	evlist__for_each_entry(evlist, evsel) {
> +		struct evsel *pos, *unopened =3D NULL;
> +		bool has_kernel =3D false, weak =3D false;
> +		int nr_members =3D 0;
> +
> +		if (!evsel__is_non_perf_event_open_pmu(evsel))
> +			continue;

[Severity: Low]
Should check_unopened_in_group() also classify retire-latency (:R) events as
unopened?  evsel__open_cpu() routes evsel__is_retire_lat() to
evsel__tpebs_open() with core.fd left NULL, but
evsel__is_non_perf_event_open_pmu() is false for them.

Because of this, a strong group like {cycles:R,cycles} bypasses the check,
fails in get_group_fd(), and exits 0 with <not supported> instead of being
refused.  Meanwhile, {user_time,cycles:R} sets has_kernel in the inner loop
and is refused even though neither event uses perf_event_open().

[ ... ]

> +		evlist__for_each_entry(evlist, pos) {
> +			if (pos !=3D leader && !evsel__has_leader(pos, leader))
> +				continue;
> +			if (evsel__is_non_perf_event_open_pmu(pos)) {
> +				if (!unopened)
> +					unopened =3D pos;
> +			} else {
> +				has_kernel =3D true;
> +			}
> +			weak |=3D pos->weak_group;
> +			if (++nr_members >=3D leader->core.nr_members)
> +				break;
> +		}

[Severity: Low]
Does this inner loop still scale quadratically with --for-each-cgroup?
Although it breaks once nr_members are seen, evlist__for_each_entry() still
restarts from the head of evlist for every grouped unopened member.

After evlist__expand_cgroup() clones a valid group such as
{user_time,system_time} across many cgroups, each copy walks all preceding
cgroups before reaching its leader.  Starting the inner walk at leader with
evlist__for_each_entry_from() would keep the check linear.

[ ... ]

> +		if (weak && evsel__is_non_perf_event_open_pmu(leader))
> +			continue;

[Severity: Low]
Is this weak-group exemption intentionally order-dependent?  Because it only
skips groups led by a non-perf_event_open event, {duration_time,cycles}:W
succeeds by splitting while {cycles,duration_time}:W is refused with EINVAL,
even though :W is documented in perf-list.txt as a group-level fallback.

Relying on open-time get_group_fd() failures to split tool-led weak groups
also leaves {user_time,cycles:R}:W unsplit, since evsel__open_cpu() handles
cycles:R via evsel__tpebs_open() before reaching get_group_fd().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212235343.2351=
837-1-takano32@gmail.com?part=3D1
