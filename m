Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521027;
	b=U8OG/xTCU9/ygV6Twz8n3qgBL8df/uyDksrknlMoHs2kAC28BynL/OHYyAI8jubKz1vQ
	 abSfD1ClygfEdd2AG31+tgg+Q7k2oxudXVW60eC2paO5ujZ+UJp1CPWWac92NT/6W9e54
	 UgEPeDCoOE6XL9pIgFnxJR85tci49OZU+XlwZRqd1pT65DdosyMgcGHAq6LuWudTUK8BD
	 nn6gJ09eWUnbHRixaVyBqhCCncgMYGRfxbD0w9mqMx/O9jtuu8V2TreOnSamt7GAJ7clE
	 /J9ZucT7+KEPWeUMfT5Bp/lPHzz+5pa+agmYur50s8POKA8IGdZi3DfNPvp5Raa6wig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521027;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=y9KqqbD8d9kCuh3fXPeYiCJfwtoZoHGzZAKMvak8X8k=;
	b=5ft4xqTZOEI8aco7WSBE+RhRcC76DObQUyBoOfoZGXbU6eF6KHtLkVmgtIC3cSLSqyw9
	 yrFRxtggjWlnHwNsPSjc1gIDt7zFteN35JeSLJjEJtZIqOEhFw4brrBuVeNQQAaisg0Gj
	 9Ps5SFlHzvvwo8qwAN70UGuFh3QvTbtjueNDIqwJE+lI/oRGl523gZSEEiEAltavv5rBf
	 BZj2wixSXi0rphl5P3fpM8tmIaNG9UYv7QFe/b9hE2SVflnRENRk7IVTThhnZXkIU1001
	 DQTNln4weeFXSk2lcq/ky632BUxv/tnuE6f/Zpy8Mc6BvBkZGh1eva0VWlFHfgS90hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AfxI+IM3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31308606A32C
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 15:23:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AfxI+IM3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE7391F000D9;
	Thu, 17 Dec 2026 15:23:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797521027;
	bh=y9KqqbD8d9kCuh3fXPeYiCJfwtoZoHGzZAKMvak8X8k=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=AfxI+IM3opjFT6Ej7x3Y7ww61bP3BvT+7Tl4fEPKHmnCnNuyujEplamxDQZ0lBOuJ
	 sT1H0TlTxgs8QW993JLDVM0mnVYRGk1zq8Ixw/xeZTSPrTbM0nE8BCNgEYCxdi10QD
	 yoptk5qkCvGrP4dTwxNuhuP9u0FK+o52qSYHASiKn1RvHzSBvcgS2h6ckvuWo2MVpy
	 CUbQcit/x7Y+GVcs/2YC7WIgJXESnH+rT58FPIVgXJoiSHRuyWTRSl6am68fCSaLWg
	 PkAFa5pfp7TNBCVn56NAhsQgTtW2fCNQRzDQSIw6G2bhD8R63DVqEcXpn3zW0BBQIt
	 45a7/z63hHLQg==
Message-ID: <sashiko-outbox-275561@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v30 3/3] perf stat: Refuse a group mixing tool and
 kernel events
Reply-To: sashiko-reviews@lists.linux.dev
To: "TAKANO Mitsuhiro" <takano32@gmail.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261217150919.51959-4-takano32@gmail.com>
References: <20261217100702.3502292-1-takano32@gmail.com>
 <20261217150919.51959-1-takano32@gmail.com>
 <20261217150919.51959-4-takano32@gmail.com>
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
Date: Thu, 17 Dec 2026 15:23:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf stat: perf-stat.txt omits cross-PMU parser group splitting
  exception
--

commit 2684b96a56f31dfa56138ccf91594a3c95c40d3b
Author: TAKANO Mitsuhiro <takano32@gmail.com>

perf stat: Refuse a group mixing tool and kernel events

This commit makes perf stat refuse strong event groups that mix tool,
hwmon, or drm events with kernel events opened via perf_event_open(), and
splits such groups when marked weak (:W).  It also updates perf-stat.txt
and adds a shell test for mixed tool event groups.

> diff --git a/tools/perf/Documentation/perf-stat.txt b/tools/perf/Document=
ation/perf-stat.txt
> index 8ea17da89976d..c833a177c802d 100644
> --- a/tools/perf/Documentation/perf-stat.txt
> +++ b/tools/perf/Documentation/perf-stat.txt
> @@ -65,6 +65,16 @@ report::
>  	Multiple PMU instances are typical for uncore PMUs, so the prefix
>  	'uncore_' is also ignored when performing this match.
> =20
> +	Tool events such as duration_time and user_time are read by perf
> +	stat itself and have no event in the kernel; a hwmon event reads a
> +	sysfs file and a drm event reads /proc/<pid>/fdinfo.  None of them
> +	is opened with perf_event_open().  A strong group that mixes one
> +	of them with an event perf opens with perf_event_open() is
> +	refused, whatever the order, as in -e '{user_time,cycles}' and
> +	-e '{cycles,duration_time}'; a weak group (:W) that mixes them is
> +	split, so the events are counted separately.  Put the event
> +	outside the braces instead, as in
> +	-e '{cycles,instructions},duration_time'.

[Severity: Low]
Is this unconditional claim accurate for strong groups that the event
parser already splits across PMUs?

perf_pmu__is_software() returns false for hwmon, drm, and hardware PMUs,
and evsel__compute_group_pmu_name() only lets a software PMU adopt a
non-software PMU name.  A strong group mixing a hwmon or drm event with
cycles therefore keeps distinct group_pmu_name values.

parse_events__sort_events_and_fix_groups() splits such a group before
check_unopened_in_group() runs, so perf stat counts the events separately
and exits 0 instead of refusing it.  Noting the cross-PMU parser-splitting
exception here would match the commit message and actual behavior.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217150919.5195=
9-1-takano32@gmail.com?part=3D3
