Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796620460;
	b=rYFzSgkIdtR8LqLGz/1yNDvzP6HhKKH1bxqPHedvWr3UY3L/sRkLQfAzEOjn1DhiiNm5
	 REv6rbTrm+xTxtLGnexEA01DSmkRpNt1QzmsQhyxowtKSItqinNQEDKOAQ6zxYTcpZenm
	 PqLOTS/Tu0dSI6voZAnI57VmW4oeSAsRv4SLWdVTMb82zwQ9lKbNnwS2jLkyfQZVomaNp
	 gtv3f/4T85vYp298t7WcQTBh+MoXjZnsjzF4e5HF3AR4hARG2UDQNCCg/HJhderFHzzft
	 AOEQMr0NpIqfjLj79SmFGz7JzBU6PvXPDxhTN8rfj+rxHAw0yLjB/yUgdoR/fxZJ7+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796620460;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Eywzzl6Pf4dQM5A4lyBW9TIYjyhz3MwMdmX9fbUBY6Y=;
	b=PluEYOtco5dfjoSN1+3AGYWCWYiK/DLVzVYtuUHjtE7eqJIflJ4uhGMP1UDmrdNSrkn2
	 6v+i5IboRgg9iD5DS016S5iBM3N9rf58xetQ6ova56q05s+t8MncNdKcckgmyAPZKBtJx
	 sHJ+lzo/yNIYpIPbRFsTqg9X6ZDj8gZ515XW7u/davO+72bB9BVfak/aNZ3ZcTvDn/sr8
	 OL9wT0VTiHkCOjnnvePKtk3UbVRtwE+u6X1pi/xRUzBhIO95ozA6PQ+VzrEF04zYZ6f5a
	 ONgS0sjSBQRkJ/yvozhF80ZjSIS5y0SV4Lqv8P/5mf3tK/lBRdiyq6wrZ9nYYV9n1rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O3TsZt3b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE5FD606A31F
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 05:14:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O3TsZt3b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBFEE1F0093B;
	Mon,  7 Dec 2026 05:14:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796620459;
	bh=Eywzzl6Pf4dQM5A4lyBW9TIYjyhz3MwMdmX9fbUBY6Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O3TsZt3bSGyDfvX0EBKMaAaPBHAniNPHCZcEn3UeIOEVsgIYONjVHfkWqHIwiA9KN
	 wKehgHzSF+jJdSqd85hI9Lt1GiOC2KDZ7rGCeluq3ZWXnTaROkownsRvxMtljYMK6U
	 kwNIcyxC1ijiWjqQpGUSFTxDxbM5aogVFN3JwRBf2yDKSUy1CpnVCv14vnRtrDBLb3
	 czU3FKW3ep1d1c7W9+2j+nBwLOfeJoYp4HvulPLktOdvj7MQViMq56x/ErHkwcsqln
	 p/JaGbAZefs1zLvvDG0XuBXm73VqNJKy7YUQxA8WaCTMHeSZfgjqdp0M5DN8sr5uLw
	 Z3orlEwX3e+SA==
Message-ID: <sashiko-outbox-253331@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 24/32] perf stat: Share events between metrics and
 command line events
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261207043316.1158103-25-irogers@google.com>
References: <20261207043316.1158103-1-irogers@google.com>
 <20261207043316.1158103-25-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 05:14:19 +0000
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
- [Medium] perf stat: preserving me->is_default in parse_groups() drops
  shared metrics
--

commit b01e150f7440efe5b72671ffe2141820060f999f
Author: Ian Rogers <irogers@google.com>

perf stat: Share events between metrics and command line events

This commit parses the metrics added by -T, --smi-cost, --topdown, and
the Default metric groups directly into evsel_list so they can share
events with command line events and each other, removing the separate
evlist and metricgroup__copy_metric_events() copies.

> diff --git a/tools/perf/util/metricgroup.c b/tools/perf/util/metricgroup.c
> index 853f48548f441..0ea1bf866e826 100644
> --- a/tools/perf/util/metricgroup.c
> +++ b/tools/perf/util/metricgroup.c
> @@ -3018,7 +3018,8 @@ static int parse_groups(struct evlist *perf_evlist,
>  		m->metric_events =3D NULL;
>  		expr->runtime =3D m->pctx->sctx.runtime;
>  		expr->default_metricgroup_name =3D m->default_metricgroup_name;
> -		me->is_default =3D is_default;
> +		if (is_default)
> +			me->is_default =3D true;
>  		list_add(&expr->nd, &me->head);
>  	}

[Severity: Medium]
Can preserving me->is_default here drop Default metrics when a
non-Default metric shares the same display evsel?

With "perf stat -M Default --topdown --td-level=3D2 --no-metric-only" on
Alder Lake (cpu_atom), -M Default sets me->is_default on the
TOPDOWN_BE_BOUND.ALL evsel for tma_backend_bound (default_metricgroup_name
"TopdownL1") while leaving evsel->default_metricgroup false.

add_default_events() then parses TopdownL2 into evsel_list, sharing that
evsel for tma_resource_bound (default_metricgroup_name "") and prepending
it onto me->head while me->is_default stays true.

During display, printout() sees counter->default_metricgroup is false and
calls perf_stat__print_shadow_stats(), which ignores the continuation
pointer returned by perf_stat__print_shadow_stats_metricgroup().

Because me->is_default is true and !config->metric_only, it prints a blank
metricgroup header for tma_resource_bound and returns early on the
default_metricgroup_name mismatch at tma_backend_bound, silently dropping
tma_backend_bound and any remaining metrics on me->head.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207043316.1158=
103-1-irogers@google.com?part=3D24
