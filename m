Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797228425;
	b=09HG2jv/azn9ZdIOjsDqc263L3wQ8CgBzMLIxKpn7DHsVzQ5W4/3Q1TIZmgQIW40h95A
	 eSICWWyH4s3m0LjN0bpQwWX9n9OUJE9VHZkT16HbQGrjqIJPN9EGAxfURRtE9ugIs8fQh
	 5472py+x98piYJHQc4uLP7GePxewQ+ZdegY/FGfuKziY8MWQGOHl91pkyh1I0Y9TtOXFH
	 HJfg8aK/l2n6SIET8ihRMeJcMoKOXknWT8JlW2/8323KlGza2yDvamulpCekbhE7qTEfe
	 K7Nya4qet435YEHkQUSvwVkUm9iwZ8+rtUXz6azZXiZ2+mnSbBCYQpe3U+fYsjvJiPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797228425;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=W3V5dq6fLCSV93dSu411rLiS8gaWZy1Pz0fn5Sh5OiQ=;
	b=vVGMvVQnHkI3WtWNGiGhs2cPWXBhJQx8Nl5t6Q9Bn7YLsUCvVtVmA05Gt44ZliWNSrtt
	 y6cGNQexZFVAZsd1UU24zc1LHnYNzLWqkO8EEDY1XOvHFAjaplsOX6IZwnyibmwyesd3j
	 YSiLFs0rJVnz8Km0+9nCjuH/MpwH+DJ7IoUoxfsTbgJr7E2j80WY3TXvPtnaN5zgPmPI8
	 qKA4znx5K2mpf588JioqiPGqGgc2uhr2gEMHtM7GHWNr2Ujj/EPguLlX4hby+GsUQkp1G
	 77vs6XvaCknAET2A00Q3YsptqdmIVUSdDaBChFMquT1Hm6bq2lYKP13qDhcrXLbh+oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WLvB9Brd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BFB8606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 06:07:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WLvB9Brd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13E5A1F00936;
	Mon, 14 Dec 2026 06:07:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797228425;
	bh=W3V5dq6fLCSV93dSu411rLiS8gaWZy1Pz0fn5Sh5OiQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=WLvB9BrdzNNkAOF6JGClloagoXJ4Vo+E1yzGKXw8bn6iCofB7DQMDPSP1K+yn2iKi
	 kL04O35bVIUf3PZQj/MWTjJPMH0rKxrrbbsvNc4MzjpgnrgskbycghCkeulAk5eZ3w
	 ot9gJaXtKORrwa47QMy37DD1613/NB88bYK6YKrbq7xVFUikh64ZLrlJOcOwJ09JOL
	 SFp19jGkQBHV6qIHP3mXXnyVkx2A1316TFecA3i6grM0Nq6SNpfDNW21eZs1tMjFcr
	 RwRfaj0jzYRKJwdgETUZqCDz/I6ILNu1SXrvizpEnvm0bycpHI+K7WtLEYxVujiDSf
	 6w6M9iZMJjNag==
Message-ID: <sashiko-outbox-267881@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v17] perf stat: Refuse a group mixing tool and kernel
 events
Reply-To: sashiko-reviews@lists.linux.dev
To: "TAKANO Mitsuhiro" <takano32@gmail.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261214054839.3680780-1-takano32@gmail.com>
References: <20261212235343.2351837-1-takano32@gmail.com>
 <20261214054839.3680780-1-takano32@gmail.com>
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
Date: Mon, 14 Dec 2026 06:07:04 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] perf stat: check_unopened_in_group() rescans accepted groups
  O(K^2)
- [Low] perf stat: check_unopened_in_group() omits and misclassifies :R
  events
- [Low] perf stat: stale nr_members causes O(C^2) scan in
  check_unopened_in_group()
--

commit 420489b9fb9017921eb719f68261e994e6b7652a
Author: TAKANO Mitsuhiro <takano32@gmail.com>

perf stat: Refuse a group mixing tool and kernel events

This commit refuses event groups in perf stat that mix non-perf_event_open()
events with kernel events, skips NULL fd arrays in evsel enable/disable and
get_group_fd(), stops record__open() from retrying a weak group more than
once, and adds documentation and a shell test.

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

> diff --git a/tools/perf/builtin-stat.c b/tools/perf/builtin-stat.c
> index 37752d6bfef45..db91058aa12f4 100644
> --- a/tools/perf/builtin-stat.c
> +++ b/tools/perf/builtin-stat.c
> @@ -2469,6 +2469,115 @@ static int parse_tpebs_mode(const struct option *=
opt, const char *str,
>  }
>  #endif // HAVE_ARCH_X86_64_SUPPORT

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
Does this outer loop still rescan an accepted group quadratically when it
has multiple non-perf-event-open members?

Every non-perf-event-open member enters the inner walk from leader, so an
accepted group with K such members (such as an all-hwmon or all-tool
group) is walked K times.  Driving the outer loop from group leaders
with nr_members >=3D 2 would visit each group once.

[ ... ]

> +		pos =3D leader;
> +		evlist__for_each_entry_from(evlist, pos) {
> +			if (pos !=3D leader && !evsel__has_leader(pos, leader))
> +				continue;
> +			if (evsel__is_non_perf_event_open_pmu(pos)) {
> +				if (!unopened)
> +					unopened =3D pos;
> +			} else {
> +				has_kernel =3D true;
> +			}

[Severity: Low]
Should this classification also account for retire-latency (:R) events?

evsel__open_cpu() opens retire-latency events via evsel__tpebs_open()
without calling perf_event_open() and leaves core.fd NULL, yet
evsel__is_non_perf_event_open_pmu() returns false for them because they
belong to core hardware PMUs.

A strong group like {cycles:R,cycles} bypasses this check, fails in
get_group_fd(), and exits 0 printing <not supported> instead of being
refused.  Conversely, {user_time,cycles:R} sets has_kernel and is refused
despite having no perf_event_open() event, contradicting perf-stat.txt.

> +			weak |=3D pos->weak_group;
> +			if (++nr_members >=3D leader->core.nr_members)
> +				break;
> +		}

[Severity: Low]
Can leader->core.nr_members be stale here, causing this inner loop to
scan to the end of evlist?

With --for-each-cgroup and -C <core_cpu> on a hybrid system, a group like
{duration_time,cpu_atom/cycles/} has its empty-CPU-map member unlinked by
evlist__create_maps() -> __perf_evlist__propagate_maps() via
perf_evlist__remove(), which does not decrement leader->nr_members.

Because ++nr_members then never reaches leader->core.nr_members, each
cgroup clone scans the rest of evlist, degrading check_unopened_in_group()
to O(C^2).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214054839.3680=
780-1-takano32@gmail.com?part=3D1
