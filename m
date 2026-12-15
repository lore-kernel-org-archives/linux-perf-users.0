Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797316298;
	b=zWD969ZmOeYuFXo5AKKcRDMcGVrw0XTw1y+mtbe5dqokOBiTW1V5InEKDCpjnFW5lmMu
	 cw5IkmzP86FK+XcTDRnl77uLe7gvE/H+FfVRT0L501peZHJw4UcyKfQghqIYa9nrW8lWm
	 vzVmU0JVznD6s0f1jfiF+Af1Q0yuL35a3z8oAiuLWWiTiXvY+u8RAx7m8I3cAOdu3ZFIA
	 GVHKZXnA9v6KNX3olTVY6iU9AA/nWLDiCuaFYu3oqakkMb6ccj9K2+qvPTjtkm2nMFdPO
	 3d7cF3eJhHBo5QjqjO8RTXVskH6+t7V5CW1WHaspKa0GPu9kxmdXBqL05px7UdN0OJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316298;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=r1FFm3zR6oTPs8jZihP+Gas/5q4BBwhvRjYTTmyqPKg=;
	b=F2EBSnhHcu8Muwc+/1A5QYJxawa6K99CoPciTxZarnbeoJ1xtOGSz0UdKYv9mkGOip/1
	 GLkqGi5oTVbOR4DTNIWecOXEExJaSqoiNhCLvBZtOOCCtDWjQ+ihJ16Iu4C0A0lhQZXRe
	 fexOiAYBAzJJGf+1b6ApPojuR+7EXuQyUd552ad/+wJI/+syQiBVr+IlahF9fo9BJi9My
	 8fRH2JngblwIJvQzkxi4WaZFdVyPtph5M9Xs5PpBxsDebm3xG/ajGALys4rXvkjD03JyF
	 TKa8ebzuWAg5aJZPvagJTEO8evfpJcbwJ+4hEMEvbcws2Rf7hfNyEYN4fZjPyKg6oCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Simk6Lj/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6710A606A31F
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 06:31:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Simk6Lj/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E242A1F01564;
	Tue, 15 Dec 2026 06:31:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797316298;
	bh=r1FFm3zR6oTPs8jZihP+Gas/5q4BBwhvRjYTTmyqPKg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Simk6Lj/ooB4ZfO/HqzTuUX5EsFl9Tka9DTfD8mTcxrPOtsliWRy7Y/mXzq/SiFiQ
	 W2ipPvCAqAywuIZXk4LRCgp8wqg7m0HRGfzznnxoBSQijrGctkT7+8l4QBnU6mW8/I
	 t3dSW41m1DGBUooRpkPWIt4zwDCAaQ2XamE9/svSpon25d682in/kfuWLZcagxktOh
	 Pprc2uyJYjwdPtwz2mz8gZ87MJic3f3f9NWX9PqZT6tUaVDBP1ERnw4OTFRu3KcLAS
	 TE1GGeDD/OMAhC2dHzWGivSC5SEjZmeP4lE7/8P6Kh+yGwf2OITwQY6xbuyK1Xu+P4
	 PNDnP14+5EDVg==
Message-ID: <sashiko-outbox-270059@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v23] perf stat: Refuse a group mixing tool and kernel
 events
Reply-To: sashiko-reviews@lists.linux.dev
To: "TAKANO Mitsuhiro" <takano32@gmail.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261215061340.253331-1-takano32@gmail.com>
References: <20261214115858.4161360-1-takano32@gmail.com>
 <20261215061340.253331-1-takano32@gmail.com>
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
Date: Tue, 15 Dec 2026 06:31:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf record: infinite loop in record__open() on unlinked weak
  group leader
--

commit 6dc7e9fed082f077129b6c95a24946d361894560
Author: TAKANO Mitsuhiro <takano32@gmail.com>

perf stat: Refuse a group mixing tool and kernel events

This commit refuses perf stat event groups that mix kernel events with
events perf does not open via perf_event_open(), adds NULL fd checks in
evsel enable/disable and get_group_fd(), and avoids repeated weak-group
resets in record__open().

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

> diff --git a/tools/perf/util/evsel.c b/tools/perf/util/evsel.c
> index d060fca8090f6..06c2be7c22dc9 100644
> --- a/tools/perf/util/evsel.c
> +++ b/tools/perf/util/evsel.c

[ ... ]

> @@ -2371,10 +2418,33 @@ static int get_group_fd(struct evsel *evsel, int =
cpu_map_idx, int thread)
>  		return -1;
> =20
>  	/*
> -	 * Leader must be already processed/open,
> -	 * if not it's a bug.
> +	 * Leader must already be processed/open, unless it is one of the
> +	 * events perf reads itself: a tool event keeps a procfs descriptor
> +	 * or none, and a retire-latency event keeps none.  Both are refused
> +	 * below rather than treated as a bug.
>  	 */
> -	BUG_ON(!leader->core.fd);
> +	if (evsel__is_non_perf_event_open_pmu(leader)) {
> +		/*
> +		 * A tool event has no perf_event_open() descriptor, or has
> +		 * only a procfs one (user_time, system_time); hwmon keeps a
> +		 * sysfs one and drm keeps none.  None of them can be a group
> +		 * fd for the members.  builtin-stat.c decides on the weak
> +		 * group split from errno.
> +		 */
> +		errno =3D EINVAL;
> +		return -2;
> +	}
> +	/*
> +	 * A leader that was never opened, or whose open freed its
> +	 * descriptor, has no group fd to hand out.  A retire-latency
> +	 * leader is read by the TPEBS reader rather than opened, and a
> +	 * weak group keeps it, so report it the way the open loop
> +	 * expects instead of reading the NULL array.
> +	 */
> +	if (!leader->core.fd) {
> +		errno =3D EINVAL;
> +		return -2;
> +	}

[Severity: Medium]
Can returning -2 with errno =3D EINVAL for a NULL leader->core.fd put
record__open() into an infinite loop when the leader was unlinked from
the evlist?

On a hybrid system, perf record -C <ecore_cpu> -e
'{cpu_core/cycles/,cpu-clock}:W' keeps cpu-clock grouped under a leader
that __perf_evlist__propagate_maps() unlinks for an empty CPU map,
leaving leader->core.node self-linked and leader->core.fd NULL.

When record__open() opens cpu-clock, get_group_fd() now returns -2 with
EINVAL and triggers pos =3D evlist__reset_weak_group().  That returns the
unlinked leader unconditionally, trapping evlist__for_each_entry() on
the self-linked node in an infinite loop that floods stderr.

Should evlist__reset_weak_group() return evsel instead when
list_empty(&leader->core.node), so record__open() does not point its
loop cursor at a removed node?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215061340.2533=
31-1-takano32@gmail.com?part=3D1
