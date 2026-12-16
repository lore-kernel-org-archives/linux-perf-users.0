Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408519;
	b=SXrv5La0qzgrG+KyrFTLkkTeiL+Dv2cySLn+xARiBOq8x29IZhCeJDkx+qF5QuhLIqM5
	 Eh3K4fjyG1f9H39dLVaiqjfUrYkk+UbLG6MjUQBShtIIbu6SUzk8jBn7nlZ8m7py0mnqq
	 QwBU7HxUM9dGTs1/dE/JANGtswp6Z+Sc1Dr174h+UjUf+F1XOCUdtCgutnQSZO3XwvQa3
	 OCwDLsJysJVo+SWE9s/Xz1oGJDLfL1emTIk2gVBdLqUtIrUPYuEytTl09LsA+kUx04Cqr
	 WAl/rq7e24pMwvq0phOJtdWlKu+lKGyXKouLqlW9J+9T2vDaeCz/L1zz1RZ3MxRbErQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408519;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pRuQBIAPMxHoHyhKgl1ZvTCsAj3qlxIowIdyDz3KcHE=;
	b=SGp/ZqxPtx95apiARnqImr0FNBw7HmmNIzoDGBf0pBHpk5xv9O7mSP2XCVvibiIg1z0r
	 sxWHj9ubQKJpGfTT033WAy9pMtkLBTnX1DQ6VPrkopoK/sGqjHonQyW15Igw7d60V2X/O
	 dk3eE3vUBUQQN56tjROag7yFaSijR0ycVXmP0qQeqpxAaT4NQTSpW1lFK6A8li7z5vl0a
	 5HKLXdo4+qD6unIJ6Bo9VTcXKNnMbLfQvAc4M4yd9af4OIdFD4WS6U468jvx+N8+YBPM5
	 JshkuRiweyHcHijHtzlWyxuKzIKb0Wu2FDDTE+B1CPAJllEcsRS88MYA7pzfNoH4jxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aa20iitx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CD68606A31D
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 08:08:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aa20iitx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7FF11F00936;
	Wed, 16 Dec 2026 08:08:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797408518;
	bh=pRuQBIAPMxHoHyhKgl1ZvTCsAj3qlxIowIdyDz3KcHE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aa20iitxUDKozUX262EwOAIq/B6menPxOWgf8Rk8sBTmQCimW428ka7IxkcLmh4na
	 UHeQQ+K6En+USCTgO/QWCoYiFPr+ttYqqSsMgBvRzOVb0YQ2myJ0Qj8Cc/h/A45d96
	 loCkM3n7hApL5/6lcJxMVy5+YKycjhdJISxcdf40wK0VqJgl8qWd0Ny8pqre/6jCSu
	 jxWTDTpzcV/TToj7PyaBTWxMr0YIwB/p2eqjqtZ8E3rFIbp1VpOp5DyPCRVy9P0vJk
	 kf8LZftjgzBNcTAxCBvUAxKSZts8jVP05JEpHDwpgbpvUKJKe2Tm9BmffAJTXAuyin
	 HSRa1T7oLk5Fw==
Message-ID: <sashiko-outbox-272451@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 12/16] perf stat: Check metric constituent events in
 should_skip_zero_counter()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261216074458.971558-13-irogers@google.com>
References: <20261216074458.971558-1-irogers@google.com>
 <20261216074458.971558-13-irogers@google.com>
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
Date: Wed, 16 Dec 2026 08:08:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf stat: should_skip_zero_counter() unskips primary on
  secondary PMU buckets
--

commit 81260b742db7250a0f1a9c53d18d7754941e9d36
Author: Ian Rogers <irogers@google.com>

perf stat: Check metric constituent events in should_skip_zero_counter()

This commit caches per-evsel aggregation map bitmaps and updates
should_skip_zero_counter() to keep a zero-valued primary metric counter
when a compatible constituent metric event monitors the queried
aggregation bucket.

> diff --git a/tools/perf/util/stat-display.c b/tools/perf/util/stat-displa=
y.c
> index ec2a77dbe444c..e7e7b50bedba9 100644
> --- a/tools/perf/util/stat-display.c
> +++ b/tools/perf/util/stat-display.c

[ ... ]

> @@ -1019,11 +1189,61 @@ static bool should_skip_zero_counter(struct perf_=
stat_config *config,
>  		return !aggr_cpu_id__equal(id, &own_id);
>  	}
> =20
> +	if (aggr_idx < 0 || aggr_idx >=3D config->aggr_map->nr)
> +		return !evsel_or_alias_matches_aggr_id(config, counter, id);
> +
> +	if (counter->evlist && counter->stats && !evsel_has_valid_aggr_mask(con=
fig, counter))
> +		evlist__ensure_aggr_masks(config, counter->evlist);
> +
> +	if (!evsel_has_valid_aggr_mask(config, counter))
> +		return !evsel_or_alias_matches_aggr_id(config, counter, id);
> +
> +	if (test_bit(aggr_idx, counter->stats->aggr_mask))
> +		return false;
> +
>  	/*
> -	 * Skip value 0 when the counter's cpumask (or any merged alias)
> -	 * doesn't match the given aggr id.
> +	 * A metric attached to counter may reference events scoped to a
> +	 * different CPU/socket (for example via socket=3D or cpu=3D modifiers).
> +	 * Only check when counter is the primary display evsel (not a
> +	 * redirected secondary PMU instance) and skip wider-scope events.
>  	 */
> -	return !evsel_or_alias_matches_aggr_id(config, counter, id);
> +	if (counter->evlist &&
> +	    (!counter->metric_leader || counter->metric_leader =3D=3D counter))=
 {
> +		struct metric_event *me =3D
> +			metricgroup__lookup(evlist__metric_events(counter->evlist),
> +					    counter, /*create=3D*/false);
> +
> +		if (me) {
> +			bool counter_is_sw =3D counter->pmu &&
> +				perf_pmu__is_software(counter->pmu);
> +			int nr =3D config->aggr_map->nr;
> +			struct metric_expr *mexp;
> +
> +			list_for_each_entry(mexp, &me->head, nd) {
> +				if (!mexp->metric_events)
> +					continue;
> +				for (int i =3D 0; mexp->metric_events[i]; i++) {
> +					struct evsel *mev =3D mexp->metric_events[i];
> +
> +					if (mev =3D=3D counter || evsel__is_tool(mev) ||
> +					    (mev->pmu && perf_pmu__is_software(mev->pmu)))
> +						continue;
> +					if (!counter_is_sw && counter->pmu && mev->pmu &&
> +					    counter->pmu->is_core !=3D mev->pmu->is_core)
> +						continue;
> +					if (!evsel_has_valid_aggr_mask(config, mev))
> +						continue;
> +					if (!test_bit(aggr_idx, mev->stats->aggr_mask))
> +						continue;
> +					if (!bitmap_subset(counter->stats->aggr_mask,
> +							   mev->stats->aggr_mask, nr))
> +						return false;
> +				}
> +			}
> +		}
> +	}

[Severity: Medium]
Can this unskip the primary counter on buckets already covered by an
unmerged secondary PMU instance?

When a metric expands a wildcard event across hybrid PMUs without
--hybrid-merge, evsel_merges_aliases() is false.  The secondary PMU
instance keeps its own aggr_mask, is printed by print_counter_aggrdata(),
and redirects via metric_leader to evaluate the metric on its buckets.

If another constituent event mev monitors one of those secondary
buckets, this loop returns false for the primary counter as well.  That
prints a spurious <not counted> line with a broken metric value
alongside the secondary instance's own metric output on the same bucket.

Checking whether an unmerged secondary instance with
metric_leader =3D=3D counter already has aggr_idx set in its aggr_mask
before unskipping counter would avoid the duplicate output.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216074458.9715=
58-1-irogers@google.com?part=3D12
