Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874394;
	b=5Gby4GsT+hoW0NHSEf4HKf7UKxWT1MXYphL+KMQaP2Nz9bkpsV405t7D4l2ra1azGkXX
	 Nw5xPScslvTnoATZh8eNxKiWB0+Rbz9iyCaKUhtJG5KqX63we0xhEBeSdFiI9BdgI2r6p
	 wEWzW3syp0sQ0O7uPGLEJ/zeiLDlL77siUueZ7MpYNGb+n5vSN5pSh+psKvWV4p7H4aJr
	 6HYLnve9X+9o6yvuEtyGYzCLnZ/agKFTtUr5wAPRoMu5kVn3dyapyIwD3v9QQ4joUfFDA
	 MNesToiJn40h6pW5llawM68EuS9ACAtvmSAMBaM4q0w+6pLWdPEqY5LNKbML7ZEQ3Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874394;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aHBaBv7Ns1I7IQamSXfKO/7x1nifR/Vwd2pUUDU7A04=;
	b=1YkE3RQvBaLlsm+hQxMxd53pEiz1KtCRRu0tJnQLyYln9/utu8M8P5KdKT0p8bpGPhbA
	 rtRpfFjWkDScvNG7SzzW5BPdcGfsKCJNu4PFiuWZMCGcLqdRRBS2DPO03xWZy0RqP5T65
	 nFXvrw3CA51hOTNC0Qju+6/9VdZowAuYvf/nXPfdjzn0YGHQ8ObB+b6FPR1q+Wzm3fK61
	 4/L69qwbf8WLQtEixrCeJvCmPA6Wh1b5d6MwKdUJJRzszK2QLrmuF9LbUKLDZynJV83Z1
	 vq9o0mKbZeHXTJoI+RXLte6x9klsLDfYkpSncdQfv+IbsE8YlOwgGefnC4SOho7g+EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YntUsla+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0B7A606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 03:46:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YntUsla+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95DA61F0092B;
	Thu, 10 Dec 2026 03:46:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796874394;
	bh=aHBaBv7Ns1I7IQamSXfKO/7x1nifR/Vwd2pUUDU7A04=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=YntUsla+yuznfYCfjI8mKLYJkM8eIscRWQlyVaDCIpzS2ki4ypKKws8w/vNvLEDsX
	 8ILopDwxmeFWodOL96+xSilCnionzOlwBv8OfXFSZr2/BBe+w7PuqvmW4gmj7zfQQA
	 +Om7Jds2rXRcKFyUgQ7BUYu7ikfX5k7r8lAP8Kk2/QSZ2T5SvEYLlvgU0tto4QtAfB
	 gxRnsZiSJoTO0wiFOT4wbX6hlJh9WaE+c0sDqBWU/3+/djTVYvC5GWEIVp9s3t3v/l
	 hsxLaIsGevO2eDUmYY2O1uPGqKRGlXcDYcvA1fgjEc5Xrx9tIefZWQSYqwSplZrcXo
	 mY1GXaD0XgG2Q==
Message-ID: <sashiko-outbox-260106@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14] perf stat: Refuse a group mixing tool and kernel
 events
Reply-To: sashiko-reviews@lists.linux.dev
To: "TAKANO Mitsuhiro" <takano32@gmail.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261210032436.123293-1-takano32@gmail.com>
References: <20261204041444.1078407-1-takano32@gmail.com>
 <20261210032436.123293-1-takano32@gmail.com>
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
Date: Thu, 10 Dec 2026 03:46:34 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] perf stat: check_unopened_in_group() skips kernel-led mixed
  groups
- [Medium] perf stat: check_unopened_in_group() stops after first
  matching group
- [Medium] perf test: counted() in stat+tool_group.sh fails on hybrid
  PMU names
- [Low] perf stat: commit message and comments contradict weak-group
  handling
--

commit e0f6652d2ab5fd4cb4262ca321f4a564e3684c8c
Author: TAKANO Mitsuhiro <takano32@gmail.com>

perf stat: Refuse a group mixing tool and kernel events

This commit adds check_unopened_in_group() to refuse event groups that mix
non-perf_event_open PMU events with kernel events before opening, updates
get_group_fd() and evsel enable/disable helpers to handle leaders and membe=
rs
without a kernel descriptor, limits weak-group retries in record__open(), a=
nd
adds documentation and a shell test.

Link: https://lore.kernel.org/all/sashiko-outbox-227849@kernel.org/
Link: https://lore.kernel.org/all/sashiko-outbox-231330@kernel.org/
Link: https://lore.kernel.org/all/sashiko-outbox-232396@kernel.org/
Link: https://lore.kernel.org/all/sashiko-outbox-249097@kernel.org/
Link: https://lore.kernel.org/all/sashiko-outbox-249088@kernel.org/
Link: https://lore.kernel.org/all/20261111-tool-pmu-leader-v2-1-3faa0fb98c5=
1@gmail.com/
Link: https://lore.kernel.org/all/awC_aZXD5FBGu4mO@google.com/
Link: https://lore.kernel.org/all/awTXdgY38s2bijW5@google.com/
Link: https://lore.kernel.org/all/20261123071913.653315-7-irogers@google.co=
m/
Link: https://lore.kernel.org/all/CAP-5=3DfUOaOWU2bk5tzYGcbbY30-py9een3R7Ai=
tMw8eTN13+aA@mail.gmail.com/

> diff --git a/tools/perf/builtin-stat.c b/tools/perf/builtin-stat.c
> index 37752d6bfef45..6bf609194d5a4 100644
> --- a/tools/perf/builtin-stat.c
> +++ b/tools/perf/builtin-stat.c
> @@ -2469,6 +2469,101 @@ static int parse_tpebs_mode(const struct option *=
opt, const char *str,
>  }
>  #endif // HAVE_ARCH_X86_64_SUPPORT

[ ... ]

> +static int check_unopened_in_group(struct evlist *evlist)
> +{
> +	struct evsel *leader =3D NULL, *evsel, *unopened =3D NULL;
> +	bool has_kernel =3D false, weak =3D false;

[ ... ]

> +	evlist__for_each_entry(evlist, evsel) {
> +		if (!evsel__is_non_perf_event_open_pmu(evsel) ||
> +		    !evsel__is_group_leader(evsel) || evsel->core.nr_members < 2)
> +			continue;
> +
> +		leader =3D evsel;
> +		break;
> +	}

[Severity: Medium]
Does filtering only for non-perf_event_open leaders let kernel-led mixed
groups such as {cycles,instructions,duration_time} bypass this check?

perf_pmu__is_software() returns true for PERF_PMU_TYPE_TOOL, so
evsel__compute_group_pmu_name() gives the tool member the kernel leader's P=
MU
name and parse_events__sort_events_and_fix_groups() keeps them in the same
group instead of splitting them.

Because those groups are skipped here, they open and then fail
evsel__read_group() with ENOSPC since evsel__group_read_nr_members() still
counts the tool member, leaving the kernel events as "<not counted>" (the
regression from 6828d6929b76 ("perf evsel: Refactor tool events")).

For the same reason, the new accepted cases for kernel-led mixed groups in
stat+tool_group.sh fail whenever hardware events can be opened, and the new
note in Documentation/perf-stat.txt saying kernel-led groups are split is
inaccurate.

> +	if (!leader)
> +		return 0;

[ ... ]

> +	if (!has_kernel)
> +		return 0;

[Severity: Medium]
What happens if an accepted non-perf_event_open-led group appears before a
disallowed mixed group, such as -e '{user_time,system_time},{duration_time,=
cycles}'?

Because the first loop breaks on the first matching leader and this check
returns 0 when that group has no kernel events (or is weak), any later
disallowed group in the evlist is never checked, so perf stat runs the
workload and reports "<not supported>" with exit 0 instead of refusing it.

Checking all groups does not require quadratic scanning: each evsel already
points to its leader via evsel__leader(), so a linear pass can validate eve=
ry
group.

> +	/*
> +	 * A weak group led by an event perf does not open is left to the
> +	 * weak group handling in the open loop for the kernel events in it:
> +	 * get_group_fd() returns -2 for such a leader, the open fails with
> +	 * EINVAL, and that is what splits the group.  Any other weak group
> +	 * does not get that far, so it is refused like a strong one.
> +	 */
> +	if (weak && evsel__is_non_perf_event_open_pmu(leader))
> +		return 0;

[Severity: Low]
Is this weak-group return consistent with the commit message and test
comments?

Both the commit message and the weak tool group comment in stat+tool_group.=
sh
state that a weak group led by a non-perf_event_open event is refused before
open, whereas this check accepts it.  In addition,
evsel__is_non_perf_event_open_pmu(leader) is always true here because of the
earlier leader filter, making the documented refusal of other mixed weak
groups unreachable.

> diff --git a/tools/perf/tests/shell/stat+tool_group.sh b/tools/perf/tests=
/shell/stat+tool_group.sh
> new file mode 100755
> index 0000000000000..7590617839c5e
> --- /dev/null
> +++ b/tools/perf/tests/shell/stat+tool_group.sh
> @@ -0,0 +1,448 @@

[ ... ]

> +counted() {
> +  local name=3D"$1" pattern
> +
> +  pattern=3D"^[[:space:]]*[0-9][0-9,.]*[[:space:]]+(${name})"
> +  pattern=3D"${pattern}([/:][^ ]*)?([[:space:]]+\\([^)]*%\\))?[[:space:]=
]*$"
> +  grep -qE "${pattern}" "${out}"
> +}
> +
> +# Whether this kernel lets the user open a hardware event decides whether
> +# the accepted cases can show a measured value at all.  An event that is
> +# not supported prints a "<not supported>" line even when perf stat exit=
s 0.
> +kernel_events=3D1
> +if ! perf stat -e cycles -o "${out}" -- true 2> /dev/null ||
> +   grep -q "<not supported>" "${out}" ||
> +   ! counted cycles; then
> +  kernel_events=3D0
> +fi

[Severity: Medium]
Can counted() match PMU-prefixed event names like cpu_core/cycles/u on hybr=
id
systems?

Without an optional PMU prefix before ${name}, counted cycles fails in the
kernel_events probe on hybrid CPUs where evsel__should_uniquify() prefixes
the PMU name, forcing kernel_events=3D0.  That in turn prevents accepted() =
from
calling hybrid_core_types, causing valid accepted cases to fail whenever the
idle core type prints "<not counted>".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210032436.1232=
93-1-takano32@gmail.com?part=3D1
