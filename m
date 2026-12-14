Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797250522;
	b=GeDt5I0yZEGenzyY4YpinnfM87ZP6uRgidziLKg0SYAhSttWvF+sSnp4ZmNTcNerTwaJ
	 eUJS77u4WGkC9nq0+qUMOZ3xCTtiP89fff5zadS6cCNVwmVvIUu1GEISkMR9+z0NPtUoZ
	 A65pLYqU3EQZM8KvFhNOuRHr5ACfYxbNcKH4hmQ5KM34Kf6QhAZmDv4OfGXe8R/jx2pi6
	 kwM8802LB08fQT9Gjyf6SAa4lUTKFRPjXePWAij0GrBVs6mdbcgkri7TtcvakDkha+wIZ
	 pHXWJ7pJmHblJ5KnXnMwpxKEzwwE4N4cKLJQmG7uUKAXNrhYIF2fUCntaa4+FM/03xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797250522;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1fNHBlkdQTpMuXrlg9PAx5gEq5vhZg1305DJiMEPWPg=;
	b=ED7I+C4e6QeERSv4FaLjuNcQAga5ti7h+KyzSDTutBp7zb6/VO1elF2WqndJt9oqEXcd
	 bESWhyP9YMCyKIrZ0h2W+4vDUP2svTQxOU2i9kaPoGQH04lLqviWWwO2Z907eiGkSYDAx
	 +FuYujzYAPZb6p0wSwndLa+aTpHXgtcZdA+6T4I/4eE5FKyvZMmbZWds+HauvrnXNLnRZ
	 jHOCYPIAodXrtdhm4iIgxBSWIXgBksv2U53CFf8UPxSXHdhez8TpB7AAFF7auafN41uhM
	 wN95stCym449MxLKDdLlyj9gego+5d/SEhttFQq3Ihk+qENKeWq08YwSOgSwtL6yigQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Gu/BPKoe";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06CE0606A32E
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 12:15:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gu/BPKoe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DCD81F00936;
	Mon, 14 Dec 2026 12:15:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797250521;
	bh=1fNHBlkdQTpMuXrlg9PAx5gEq5vhZg1305DJiMEPWPg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Gu/BPKoeLSDLQlXKRJkMO3kKZwpV0TwMyAlRhB42IsDkIrwcNjuTGjmTg7Lj+cpod
	 FoK9E9insPtTkD1V7YkfrE3PEcA/dSGXFA56XUuxSRzRZ86BCv6MHSSxSsdxxCJ+qF
	 lVlcgE0TIFJJfRBe1ARUAuJP10lNIUPZpFiYGXCR2pGlUZUA7VFDxbVybglpYmWHGW
	 dabw6Ppx9xCyPM0XJkEwFvz+cHr+k1D/0TTqUFIvtRiTZ6G6pAfpRRh4sNtknZlSba
	 cYf481zYNPbkjT5XdyA2Q+M6awbqMOu+9dp9/p2nAbzVWOh5ldElIOTuHBQgksq5vs
	 JSWBV179UvD+g==
Message-ID: <sashiko-outbox-268515@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v22] perf stat: Refuse a group mixing tool and kernel
 events
Reply-To: sashiko-reviews@lists.linux.dev
To: "TAKANO Mitsuhiro" <takano32@gmail.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261214115858.4161360-1-takano32@gmail.com>
References: <20261214103822.4062332-1-takano32@gmail.com>
 <20261214115858.4161360-1-takano32@gmail.com>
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
Date: Mon, 14 Dec 2026 12:15:21 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf test: undefined hybrid_core_types() call in
  stat+tool_group.sh
- [Low] perf stat: O(N^2) scan in check_unopened_in_group() with stale
  nr_members
--

commit 929667ccad876a3b5cc3334d1ddf7378060a76ab
Author: TAKANO Mitsuhiro <takano32@gmail.com>

perf stat: Refuse a group mixing tool and kernel events

This commit adds a pre-open check in perf stat that refuses event groups
mixing kernel events with events perf does not open via perf_event_open(),
guards NULL fd arrays during enable/disable and group fd lookup, and adds a
shell test for tool event grouping.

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

[ ... ]

> diff --git a/tools/perf/builtin-stat.c b/tools/perf/builtin-stat.c
> index 37752d6bfef45..f01bf7aaa5e9b 100644
> --- a/tools/perf/builtin-stat.c
> +++ b/tools/perf/builtin-stat.c
> @@ -2469,6 +2469,142 @@ static int parse_tpebs_mode(const struct option *=
opt, const char *str,
>  }
>  #endif // HAVE_ARCH_X86_64_SUPPORT
> =20
> +static int check_unopened_in_group(struct evlist *evlist)
> +{

[ ... ]

> +		pos =3D leader;
> +		evlist__for_each_entry_from(evlist, pos) {
> +			if (pos !=3D leader && !evsel__has_leader(pos, leader))
> +				continue;

[ ... ]

> +			/*
> +			 * nr_members is an upper bound, not an exact
> +			 * count: perf_evlist__remove() unlinks a member
> +			 * without decrementing it, as the CPU map check
> +			 * does on a hybrid system, so such a group is
> +			 * walked to the end of the evlist instead.
> +			 */
> +			if (++nr_members >=3D leader->core.nr_members)
> +				break;
> +		}

[Severity: Low]
Can this loop degrade to O(N^2) with --for-each-cgroup when
leader->core.nr_members is stale?

On a hybrid system, a group like -e '{task-clock,cpu_atom/cycles/}' keeps
task-clock as leader with nr_members =3D=3D 2 and evlist__expand_cgroup()
clones it for every cgroup.

If -C excludes cpu_atom, __perf_evlist__propagate_maps() unlinks each
hybrid member via perf_evlist__remove() without decrementing nr_members.
Every cloned leader then scans to the tail of evlist here, defeating the
linear-time bound claimed in the comment and commit message.

[ ... ]

> diff --git a/tools/perf/tests/shell/stat+tool_group.sh b/tools/perf/tests=
/shell/stat+tool_group.sh
> new file mode 100755
> index 0000000000000..9015a6e63f114
> --- /dev/null
> +++ b/tools/perf/tests/shell/stat+tool_group.sh
> @@ -0,0 +1,438 @@

[ ... ]

> +  elif grep -q "<not counted>" "${out}"; then
> +    if [ "${kernel_events}" =3D 1 ] && hybrid_core_types; then
> +      echo "perf stat counted only one core type of ${group}  [Skipped]"
> +      skipped=3D$((skipped + 1))
> +    else
> +      echo "perf stat did not count an event in ${group}  [Failed]"
> +      cat "${out}"
> +      err=3D1
> +    fi
> +  fi

[Severity: Medium]
Where is hybrid_core_types defined?  The script never defines it or sources
a helper file, so on a hybrid system when an unqualified cycles case prints
<not counted>, bash fails with command not found and takes the else branch
to fail the test instead of skipping.

The commit message also describes a two-pass check that strips the running
percentage and matches names appearing both counted and uncounted, which is
not in the script.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214115858.4161=
360-1-takano32@gmail.com?part=3D1
