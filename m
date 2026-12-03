Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796337323;
	b=beBNCYeK7gE7cUCfF9zm5UhDB+9uiPQQB6/QUqrNHbgN1kDUDK/ZjyoO1FaXY8vcJ9JU
	 UFfAGesTJ/O6rV9IkTtDhB+q0Oba/aZwSeYo1mV4S36R040mJ7DbJjyHaVAgSqkUtY9yx
	 yh/3Buc9uy/HdxO3rWggfAh1Dnb7Q6r8Db093ooL1aXuUoEra+mbRBi6SYC56hJRErl7V
	 huLfUK0z0PPwQVbwi4pjx0rpYFpn4KJKUaQ77amRDKa0DeoyXOYjzQe/9gU0g9+bOXXH7
	 VXQuxUYCWv5qwAq8Co/mR4s6igegvNqsunJGegmcoSLpchLHfZzaBYcdH+u1c5iz12Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796337323;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Ya/9TopH1ccjQja/UpxIHv7vnXp+OqobjlZGyrfifx4=;
	b=hMFL+vNleKpTuwHOWiHyKoHMBfNlRfEIiv+jSWiMTMl+DWkeyV5Fyb5jau26GrLLro3V
	 31K46bXuvLgqpA/R9TZlisSn//+fEhlmST+kuYu4yf43CIrY6DGNCDt87Y+YQhxTzlrPK
	 +i9OdUw/fn/tvu+K+k37P8LkshgX9CYqGfyXnAKDiHPMjEM8Uvkv9sFRkqLQDfB4TBVG5
	 RAjNEfQfU/RIWxpvOEs6Vfom+MQs3gClLCWOdKzA5ewOGaNNXb/8s1yxNlDZcJ/o1p4YP
	 JgYt8x1C1RZD1o0lEAnRU17koIGXyBTwOUqwUEK3CjW5WrA3cFFVgaoaUHoBk1/Gjqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ia36ea8H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0456F606A32D
	for <linux-perf-users@vger.kernel.org>; Thu,  3 Dec 2026 22:35:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ia36ea8H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82C8D1F000CE;
	Thu,  3 Dec 2026 22:35:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796337322;
	bh=Ya/9TopH1ccjQja/UpxIHv7vnXp+OqobjlZGyrfifx4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ia36ea8HPRR7MVQGB6r0awslYqufdFlsqdoPZpOYxnEQtrQkSt1g059GDuaOapzsd
	 eoEuYLBAFMjkypwC6hHa+36FnpMRrBJfHBRybO2cDKoDsA/YUJvLVOOP1IHSxGKXLh
	 F/pkvTsDuCpvw05vtE47iJ1TFRL/WVSiw8Gh39q6ptlMRWT9K45Oze3Pm0FH+IxJnk
	 a50bAVOhBC/aXRS18LJCZic7OnQ/3SJC/9JoUQ/Lx1y12Gz1w24O35ea7iM5i+lNJY
	 UVu8tv7TJPUFxM8AA+zzA+AlJCW9niw2y8Hc4pZWnc53R+qGiQXx8mYWl1qFjiy7ou
	 4AgWsH1E83SZQ==
Message-ID: <sashiko-outbox-248749@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] libperf evlist: Update group leader and nr_members in
 perf_evlist__remove()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261203221656.1581722-1-irogers@google.com>
References: <20261203221656.1581722-1-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 22:35:22 +0000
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
- [Medium] libperf: perf_evlist__remove() can promote
  non-perf_event_open PMU to leader
- [Low] libperf: Fixes trailer cites refactor 811082e4b668 instead of
  f7e36d02d771
- [Low] perf: leader promotion in perf_evlist__remove() loses evsel
  group_name
--

commit 1f4370e79d45faaeb120a7a4424581fc99b9a03f
Author: Ian Rogers <irogers@google.com>

> libperf evlist: Update group leader and nr_members in perf_evlist__remove=
()
>
> perf_evlist__remove() deletes the evsel from evlist->entries via
> list_del_init() without updating group leadership or member counts:
>
> 1. If the removed evsel is a group leader, remaining members in the
>    evlist keep a dangling leader pointer to the detached evsel whose
>    list_head now points to itself. Subsequent group walks such as
>    for_each_group_evsel() in evsel__group_desc() then spin in an
>    infinite loop.
>
>    This can be triggered directly on hybrid x86 systems (for example,
>    with cpu_core on CPUs 0-15 and cpu_atom on CPUs 16-27):
>
>      $ perf stat -C 0 -e '{cycles,duration_time}' -- true
>
>    The parser regroups this into '{cpu_atom/cycles/,duration_time},
>    cpu_core/cycles/', __perf_evlist__propagate_maps() removes
>    cpu_atom/cycles/ because its CPU intersection with -C 0 is empty,
>    leaving duration_time->core.leader pointing to the removed
>    cpu_atom/cycles/, and evlist__check_cpu_maps() hangs forever in
>    evsel__group_desc().
>
> 2. If the removed evsel is a non-leader group member, its leader's
>    nr_members is never decremented, leaving stale group sizes.
>
> Update perf_evlist__remove() to promote the first remaining group member
> to leader (reparenting all remaining members and updating nr_members)
> when removing a group leader, decrement leader->nr_members when removing
> a non-leader member, and reset the removed evsel's leader and nr_members.
>
> Add unit tests in tools/lib/perf/tests/test-evlist.c covering direct
> removal and empty-CPU map propagation removal for both group leaders and
> group members.
>
> Fixes: 811082e4b668 ("perf parse-events: Support user CPUs mixed with thr=
eads/processes")
> Signed-off-by: Ian Rogers <irogers@google.com>

[Severity: Low]
Should the Fixes tag cite f7e36d02d771 ("libperf: evlist: Fix --cpu argument
on hybrid platform") or 52e22fb8af77 ("libperf: Add perf_evlist__remove()
function") instead?  __perf_evlist__propagate_maps() already removed evsels
with empty CPU intersections before 811082e4b668 ("perf parse-events: Suppo=
rt
user CPUs mixed with threads/processes"), so citing the later refactor can
prevent older stable trees from picking up this fix.

> diff --git a/tools/lib/perf/evlist.c b/tools/lib/perf/evlist.c
> index c1c5b0684eedb..65a88e6d767e5 100644
> --- a/tools/lib/perf/evlist.c
> +++ b/tools/lib/perf/evlist.c
> @@ -188,8 +188,31 @@ void perf_evlist__add(struct perf_evlist *evlist,
>  void perf_evlist__remove(struct perf_evlist *evlist,
>  			 struct perf_evsel *evsel)
>  {
> +	struct perf_evsel *pos;
> +
>  	list_del_init(&evsel->node);
>  	evlist->nr_entries -=3D 1;
> +
> +	if (evsel->leader =3D=3D evsel) {
> +		struct perf_evsel *new_leader =3D NULL;
> +		int nr_members =3D 0;
> +
> +		perf_evlist__for_each_evsel(evlist, pos) {
> +			if (pos->leader =3D=3D evsel) {
> +				if (!new_leader)
> +					new_leader =3D pos;
> +				pos->leader =3D new_leader;
> +				nr_members++;
> +			}
> +		}
> +		if (new_leader)
> +			new_leader->nr_members =3D nr_members;

[Severity: Medium]
Can this promote a tool PMU event such as duration_time to group leader for
remaining kernel or software events?

On a hybrid system, perf stat -C 0 -e '{cycles,duration_time,task-clock}'
removes cpu_atom/cycles/ in __perf_evlist__propagate_maps() and promotes
duration_time as the leader of task-clock.

evsel__tool_pmu_open() returns 0 for duration_time with leader->supported s=
et
and its fd left at -1, so opening task-clock hits BUG_ON(fd =3D=3D -1 &&
leader->supported) in get_group_fd().  Promoting user_time or system_time
similarly passes a /proc fd as group_fd to sys_perf_event_open().

[Severity: Low]
Does promoting new_leader at the libperf level lose struct evsel->group_nam=
e?

parse_events__set_leader() stores group_name only on the leader evsel, and
neither perf_evlist__remove() nor evlist__remove() transfers it to
new_leader the way unleader_evsel() does.  When a named group loses its
leader, new_leader->group_name stays NULL and it becomes an anonymous group.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203221656.1581=
722-1-irogers@google.com?part=3D1
