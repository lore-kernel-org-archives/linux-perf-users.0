Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797367498;
	b=Y0TddglaDVqPY3ezbMGXT5UB0ssxJ0qyvcMsZ4JKW9vyfUpP7+WGsbqRbRxm6LqnyKnP
	 S/37we93wYngJJOjt+UvHVc6QD33Ux9DAZXSuzRxzS5FXOMd68EvWZggFpwlDa0Or8VB0
	 BLt3lxEtkb9Z1hAI1rmubxUwa0Reoh6sctSYXyyXLmSzRpho3L+cvVBe6t7T+g0psN2IF
	 fwA925rCO8yYiLijksDAj1tB3O6uMm07m9HZW4Fwy35sw253Q0rRKhVKhy6eHHu7/mj+1
	 PYjlaMHNapqMdK3BxQoA3AbBTY1mx7eBkKIvH2BBFt/atJwrlykN68jC9FGZbD9ZoYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797367498;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yyvi5WURrzPdvFjgtu3rSxPEab7BGzAc4SAB7ttJagA=;
	b=I7jvpFh2wMLI/A8UgVTZ89XOPadN62jnYTdhdWRCXY1baoNecaOG2+P9iHd0pjkZqFdq
	 4Yz3ZdaNH0IqSRnfl8zgKX9nMcvsYkkYRlcgHgDPRHEu1MtNtYdUcunU5qaz/5GE59/pV
	 FLjBGASmE9j1uj9Fji3kZ9wWXstlw8dKaLhHfwI3Hl2illfWkYoiBk46gvItieH9gx627
	 yFHbmroKp1M7mDXqPSoR1ohgnzuj7WflXlY1tyyPSqFdDDNufNA8d1Y2OndBl+m2IPXMs
	 vJyBBCCond99c2Ut2OlG7W96EvR0wkbT+cYDuxZ46/XmvWG8hKCJ7M8RJST8dRFUwwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eb+ts+Ur;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69F40606A31D
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 20:44:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eb+ts+Ur
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44B4A1F00936;
	Tue, 15 Dec 2026 20:44:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797367497;
	bh=yyvi5WURrzPdvFjgtu3rSxPEab7BGzAc4SAB7ttJagA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=eb+ts+UrIMR18Ct5Ie9M7hLIpN5JZfExBIPQHfamc6BY2CHcgDXaRr0oohyouURj3
	 06x0J1eiAkP5S6V55RUdjVcLkJNNdqvfsGJq7T6cuU2hBFXRz2keJo89PMCfyn4jkW
	 5UX8oSi3/qtAi72Mss8mszmjOObq6IjE05fPG6HITvqw/M7FITuTeym1OyZFy0FOeB
	 SYj2Sy6RmGdoRJBx1pm+BYBjpsH1gIwH80v/Nz2e5HWsjAzJ91wZOdiqZnPNbHRVor
	 aREMzV7VqGxnpVLgunWGlt/YUc7ExynsX2ZcvP0Qys2WMov/u/SoTVfhH0qtPlU0jO
	 +hl3TWpAirssg==
Message-ID: <sashiko-outbox-271445@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v25 1/3] perf evsel: Handle a group leader without a
 descriptor
Reply-To: sashiko-reviews@lists.linux.dev
To: "TAKANO Mitsuhiro" <takano32@gmail.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261215202753.1520091-2-takano32@gmail.com>
References: <20261215160512.1227308-1-takano32@gmail.com>
 <20261215202753.1520091-1-takano32@gmail.com>
 <20261215202753.1520091-2-takano32@gmail.com>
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
Date: Tue, 15 Dec 2026 20:44:56 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] perf: early return on NULL core.fd skips group-member
  enable/disable
- [Low] perf: missing Fixes trailer for commit 0b18bced5444 in
  enable/disable fix
- [Low] perf: get_group_fd() errno contract overwritten on OOM or
  clobbered by pr_debug
--

commit 2420accc18e2228fad5baeb998084de5681be33b
Author: TAKANO Mitsuhiro <takano32@gmail.com>

> perf evsel: Handle a group leader without a descriptor
>
> get_group_fd() required the leader to be already open and asserted
> BUG_ON(!leader->core.fd).  A tool event keeps at most a procfs
> descriptor, hwmon keeps a sysfs one and drm keeps none, and a
> retire-latency event keeps none either: none of them is opened with
> perf_event_open(), so such a leader has no group fd to hand to the
> members.
>
> Return -2 with errno set to EINVAL for a leader perf does not
> open, and for a leader whose descriptor array is NULL, as the open loop
> does for a leader that was skipped.  Keep the errno of a leader that was
> skipped: a strong group whose leader failed with EACCES has to keep
> reporting the perf_event_paranoid diagnostic, and a weak group whose
> leader was skipped is not split by an open that never ran.
>
> evsel__enable*() and evsel__disable*() walk the members of a mixed PMU
> group in userspace.  A member that was never opened, or whose open
> failed and freed its descriptor array, has nothing to enable or disable.
> Return early for a non-tool event without a descriptor array in these
> four functions, so the check covers leaders and members alike instead
> of repeating it in each member loop.
>
> Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>

[Severity: Low]
This fixes the NULL core.fd dereference in the mixed-PMU group member
walks introduced by commit 0b18bced5444 ("perf tool_pmu: Make tool PMU
events respect enable/disable").  Should this include:

  Fixes: 0b18bced5444 ("perf tool_pmu: Make tool PMU events respect enable/=
disable")

> diff --git a/tools/perf/util/evsel.c b/tools/perf/util/evsel.c
> index d060fca8090f6..0837c627ecc15 100644
> --- a/tools/perf/util/evsel.c
> +++ b/tools/perf/util/evsel.c
> @@ -1906,6 +1906,8 @@ int evsel__enable_cpu(struct evsel *evsel, int cpu_=
map_idx)
> =20
>  	if (evsel__is_tool(evsel))
>  		err =3D evsel__tool_pmu_enable_cpu(evsel, cpu_map_idx);
> +	else if (!evsel->core.fd)
> +		return 0;
>  	else
>  		err =3D perf_evsel__enable_cpu(&evsel->core, cpu_map_idx);
> =20
> @@ -1936,6 +1938,11 @@ int evsel__enable(struct evsel *evsel)
>  {
>  	int err;
> =20
> +	if (!evsel__is_tool(evsel) && !evsel->core.fd) {
> +		evsel->disabled =3D false;
> +		return 0;
> +	}
> +
>  	if (evsel__is_tool(evsel))
>  		err =3D evsel__tool_pmu_enable(evsel);
>  	else
> @@ -1976,6 +1983,8 @@ int evsel__disable_cpu(struct evsel *evsel, int cpu=
_map_idx)
> =20
>  	if (evsel__is_tool(evsel))
>  		err =3D evsel__tool_pmu_disable_cpu(evsel, cpu_map_idx);
> +	else if (!evsel->core.fd)
> +		return 0;
>  	else
>  		err =3D perf_evsel__disable_cpu(&evsel->core, cpu_map_idx);
> =20
> @@ -2005,6 +2014,11 @@ int evsel__disable(struct evsel *evsel)
>  {
>  	int err;
> =20
> +	if (!evsel__is_tool(evsel) && !evsel->core.fd) {
> +		evsel->disabled =3D true;
> +		return 0;
> +	}
> +
>  	if (evsel__is_tool(evsel))
>  		err =3D evsel__tool_pmu_disable(evsel);
>  	else

[Severity: Medium]
Does returning early here skip the group-member enable/disable loops
when evsel is a group leader with a NULL core.fd?

In all four functions, the for_each_group_member() walk and
member->disabled updates run after the leader.  A non-tool leader like
a retire-latency event in {instructions:R, duration_time} has a NULL
core.fd with open tool members, leaving them un-enabled or un-disabled.

Setting err =3D 0 instead of returning early would skip the libperf ioctl
on the NULL-fd event while still running the member loop for leaders.

> @@ -2371,10 +2385,33 @@ static int get_group_fd(struct evsel *evsel, int =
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
> +	 */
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
>  	 */
> -	BUG_ON(!leader->core.fd);
> +	if (!leader->core.fd) {
> +		errno =3D EINVAL;
> +		return -2;
> +	}

[Severity: Low]
Can setting errno =3D EINVAL for any NULL leader->core.fd mask an earlier
failure from __evsel__prepare_open()?  If a regular leader fails before
perf_evsel__alloc_fd() with ENOMEM, overwriting errno with EINVAL loses
the OOM error and triggers weak-group splitting.

Also, evsel__open_cpu() calls pr_debug() on group_fd =3D=3D -2 before
out_close saves old_errno =3D errno, and veprintf() does not preserve
errno across fprintf_time() and vfprintf(), so verbose logging (such as
with --debug-file) can clobber errno before callers check it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215202753.1520=
091-1-takano32@gmail.com?part=3D1
