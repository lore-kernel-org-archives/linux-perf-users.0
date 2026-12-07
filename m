Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796619573;
	b=ePvDztW12j5od5kYmk0glTPNN4U1rsVUKDlutkVdnDGx3uPFF+CMa0An4hcwFuTViKwA
	 9f78ExHewQ20SAR3KCkgLQJj5ridvgnRSRVG340HUF+Cbd7ztPy7fgcXmsH1GLdwGOY2+
	 7ktTCU7BP0q3hqtOR2kBxDUpLeOacNa+exGXXjSbvINs230FfWB2U34yjsW9ijtBytY6+
	 VEtJA31QFLkrO9pY/8YKBFnQiW1IVIv3Y4VX/pfwqFoosVEC6CK6gd/YQqr4SuddlG8iQ
	 2FeD5Wgdg/Jl0zm4u/ck2SgZoHrIIMlcmjqGVqClBi+rsIKXlB9Y2Ca6bJ9Kg0m+zHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796619573;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=yWOpHfAQNa4cFcxyskJHm8w4dMZIFPLyp2Za0NAvbzs=;
	b=rNBOTDN7fI10b41a/1oMklbAYdVbuqrVwi3e8dfbinfLIx9JsgsA01uxOPpLS8ljteON
	 G9BBiw4zeRxMmYbJuN5ynryGrLpC0iDhNn5IU3k34jsYHqltvXnm1L/1NlsgTBfXT9+/u
	 kgj5h4d8K3Fupri3uslBgVD4y/klyt0C2LANv/GBiPygH7JQkD8UoGp1jKWVTXWclKpH9
	 BTnMmKh1yz67jbQBwUgrru7ac+i6g5Kjo5kJJ+tKF6j0kjLwKfMHjxpajmEYQLxJftiS2
	 /p5u8evH0n4ge6REZve0MOL4MVrHzxVHECylAdA1ZfTsgjVZ69uUNfSr3lIzCOFxX2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I8wZzPD9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EC7C606A321
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 04:59:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I8wZzPD9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49D041F0093B;
	Mon,  7 Dec 2026 04:59:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796619573;
	bh=yWOpHfAQNa4cFcxyskJHm8w4dMZIFPLyp2Za0NAvbzs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I8wZzPD9Zokw8gBVy39VTGjrkxbsEH6LNld49c1X7F+rdZTLyVJit+bu7u4Xs8LOT
	 dBqZ1IEkhBXLftuZkIerg1zESb9m5oy1seDfksuxl1V2lecq93BRy/oDQz8SXutX17
	 3S/yY9LlcEz2enxwUFGe0dhlmsVP+UHfZFDwbR3/Cgx39qqHaG2hhjSduK1vUSQJzx
	 pT2ZCQfWoVt21yKS5+07PZ9x3R/BC5gQmYvk8kTiPNNURxPNHjII65obC0clhSv6EA
	 NI6sLOFqcLZr4Ag2p6QRw5zs9t7fbsHGiupDmOkuriBpHX54/3OqY3iu3rQ6JeT+8o
	 i7FwrOweslrug==
Message-ID: <sashiko-outbox-253319@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 08/32] perf pmus: Introduce struct perf_pmus and
 perf_env__pmus()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261207043316.1158103-9-irogers@google.com>
References: <20261207043316.1158103-1-irogers@google.com>
 <20261207043316.1158103-9-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 04:59:32 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf pmus: misleading kernel-doc for perf_pmus__scan_for_event()
--

commit 086c8e6c15a61c62d661b055753d0f994b75bbef
Author: Ian Rogers <irogers@google.com>

perf pmus: Introduce struct perf_pmus and perf_env__pmus()

This commit moves the global PMU lists and related state from pmus.c into a
new struct perf_pmus embedded in struct perf_env, and updates a subset of
perf_pmus__* helpers and their callers to take a struct perf_pmus pointer.

> diff --git a/tools/perf/util/pmus.h b/tools/perf/util/pmus.h
> index 0d55edb3f2fc3..445bce27218e6 100644
> --- a/tools/perf/util/pmus.h
> +++ b/tools/perf/util/pmus.h
> @@ -2,41 +2,226 @@

[ ... ]

> +/**
> + * perf_pmus__scan_for_event() - Iterate over PMUs in @pmus that have @e=
vent.
> + * @pmus: The PMU collection to scan.
> + * @pmu: Previous matching PMU returned, or NULL to start.
> + * @event: Event name to search for.
> + *
> + * Return: Next struct perf_pmu supporting @event, or NULL when done.
> + */
> +struct perf_pmu *perf_pmus__scan_for_event(struct perf_pmus *pmus,
> +					   struct perf_pmu *pmu, const char *event);

[Severity: Low]
Is this kernel-doc accurate about what perf_pmus__scan_for_event() returns?

In tools/perf/util/pmus.c, perf_pmus__scan_for_event() only inspects @event
on the first call to decide whether to load hwmon or drm PMUs, and then
yields every PMU in core_pmus and other_pmus without checking for @event.
Future callers relying on the doc could omit perf_pmu__have_event().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207043316.1158=
103-1-irogers@google.com?part=3D8
