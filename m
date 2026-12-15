Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797293512;
	b=fPFXigyhtkvIDT9ttp1N6n2TblSHOV/N8SG2RIKOtbTvFflVb4Zig1F5PPLr+/+sX4Qq
	 zFu41iDyZQGxIFnlMcfLS05HlWN1OuuGcNHqwStr3Z1KyqU0aHFcxv4w08sGNxhN4qGxO
	 pnoTP0zl0el7v7UywPfLo9AenuQaRYs44ZDY/0PtfI75V1Ee8FGXtsC6HN0i+stamfm1B
	 zIh2ymAUYrx+x2eggsJqKFxRd6Ewe6LPI1KdklYXVzvKSdwxTUQ8ynjkOl36HnMad7R0N
	 HEANG4Vi/qS/hoCNnFNrIiNxNyd5c8iDGNj8ltodMwpXSocWd/wc9WBsI4wfYWv0TLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797293512;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=l7nQzEMgnO4CtbgIFbOS7dzaL76EAHPwiKIMY5b2zx0=;
	b=Mf3NGprwTI8WAc54LuNLQpW/S79CXvZH+fje04gLHFrvXRBhHya61vUJa1WxLmTjqtX1
	 JYuhtaewqJaFOoFLZXTZTq15vPK72FSZLCBdQAYgQdp1ucHovMrR/ieRRzGWT1sJakP/f
	 +H12AIi8ERUYhYoovsRU1J/ZQDSoTFYg1+a+pQLBKpV/Pc07eFagyYqddjiO73jqy2fY9
	 tH+ViRRijAP2SZXbK8t/TrscYJbnuDNL3XYT0VmFytFP8kYER9u3pcZbT/JBkD0WZAWZG
	 QOdxTjg2fbxLbYSgByQXFakVwqhMKH41PCznk6rezduTHPgy1LSK8Kb4jN4o2mpDbCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LDqO3QbE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 637A2606A31D
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 00:11:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LDqO3QbE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D75C81F00936;
	Tue, 15 Dec 2026 00:11:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797293512;
	bh=l7nQzEMgnO4CtbgIFbOS7dzaL76EAHPwiKIMY5b2zx0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LDqO3QbEFeh7r0kFCQzwfLaDtpxVO66luKClIIUlbumFA2PUkWQ1Pavvx45Azdwev
	 9vGisCMivUYihj8IvPV4/Eslf4iXzkKHH9OGpsRl9szcIII5lbkiovJ6gFEkHyis6K
	 RlV2k1o8j2JVBu4zHLfU3YCu+LTPkxVw5CGoGUb1CQTYN12q2dL1oKk3pW+GOzB4ae
	 JuwdEepEOPHWYgBMsaeu8N6VHaQbJAlyAmBZGpSXvmVW+EUqagyeT0vubf/a0sHyHA
	 rAr3eApoF/PDYP8KPdg1G3k+PzXnI7n5ZfjEit7VTAAug7KoxttYLkTQH4A7m4eC8V
	 wbvnCeps+r8WA==
Message-ID: <sashiko-outbox-269680@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 6/9] perf stat bperf cgroup: Decouple cgroup enabled
 runtime and skip inactive event updates
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214235301.2946772-7-irogers@google.com>
References: <20261214235301.2946772-1-irogers@google.com>
 <20261214235301.2946772-7-irogers@google.com>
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
Date: Tue, 15 Dec 2026 00:11:51 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] perf: interval reread amplifies full-CPU lookups and sleeps
  on busy cgroups
- [Medium] perf: global reading flag adds per-switch atomics in
  bperf_cgroup_count()
- [Medium] perf: pinned group sibling as ref_idx drops enabled time and
  writes ena_adj
- [Medium] perf: process_event_val() double-counts coarse ticks for
  multiplexed events
- [Medium] perf: mid-pass ref_idx self-healing in bperf_cgroup_count()
  drops enabled time
--

commit 9f66d09c72262355e2752e93ea85c7158c443457
Author: Ian Rogers <irogers@google.com>

perf stat bperf cgroup: Decouple cgroup enabled runtime and skip inactive e=
vent updates

This commit tracks per-cgroup enabled runtime and a seqlock in a new
cgrp_runtime per-CPU array updated once per monitored ancestor from a
per-CPU reference event, and skips cgrp_readings updates for inactive
events during cgroup switches.  During live interval reads, it brackets
per-cgroup lookups with seqlock checks and re-reads dirty CPUs.

> diff --git a/tools/perf/util/bpf_counter_cgroup.c b/tools/perf/util/bpf_c=
ounter_cgroup.c
> index d930ba2517282..0e4a8649217a0 100644
> --- a/tools/perf/util/bpf_counter_cgroup.c
> +++ b/tools/perf/util/bpf_counter_cgroup.c

[ ... ]

> @@ -377,7 +387,183 @@ static int bperf_cgrp__disable(struct evsel *evsel)

[ ... ]

> +		for (retry =3D 0; retry < BPERF_CGRP_REREAD_MAX_RETRIES &&
> +		     remaining > 0; retry++) {
> +			struct bperf_cgrp_runtime *tmp;
> +			bool any_odd =3D false, any_even =3D false;
> +			int slot, err;
> +
> +			for (slot =3D 0; slot < nr_possible; slot++) {
> +				if (pending[slot] && (rt_prev[slot].seq & 1)) {
> +					any_odd =3D true;
> +					break;
> +				}
> +			}
> +
> +			if (any_odd) {
> +				err =3D bpf_map_lookup_elem(runtime_map_fd,
> +							  &cgrp_idx, rt_prev);
> +				if (err)
> +					return err;
> +				for (slot =3D 0; slot < nr_possible; slot++) {
> +					if (pending[slot] &&
> +					    !(rt_prev[slot].seq & 1)) {
> +						any_even =3D true;
> +						break;
> +					}
> +				}
> +				if (!any_even) {
> +					bperf_cgrp__sleep_us(20);
> +					continue;
> +				}
> +			}
> +
> +			__atomic_thread_fence(__ATOMIC_ACQUIRE);
> +			err =3D bpf_map_lookup_elem(reading_map_fd, &idx, values);
> +			if (err)
> +				return err;
> +			__atomic_thread_fence(__ATOMIC_ACQUIRE);
> +			err =3D bpf_map_lookup_elem(runtime_map_fd, &cgrp_idx,
> +						  rt_cur);
> +			if (err)
> +				return err;

[ ... ]

> +		if (remaining > 0) {
> +			if (!ev->prev_raw_counts)
> +				return -EAGAIN;
> +			perf_cpu_map__for_each_cpu(cpu, i, ev->core.cpus) {
> +				int slot =3D bperf_cgrp__cpu_slot(cpu);
> +
> +				if (slot < 0 || !pending[slot])
> +					continue;
> +				*perf_counts(ev->counts, i, 0) =3D
> +					*perf_counts(ev->prev_raw_counts, i, 0);
> +			}
> +		}

[Severity: Medium]
Can this retry loop heavily amplify full-CPU map lookups and latency during
perf stat -I on busy shared ancestor cgroups?

bperf_cgrp__read() checks cgrp_runtime consistency only after reading all
num_events for a cgroup, so on multi-CPU systems a shared ancestor cgroup
sees switches across many CPUs during that N-event window.  Each retry in
bperf_cgrp__reread_dirty() then issues two or three full-CPU
bpf_map_lookup_elem() calls, which copy every possible CPU's slice in
bpf_percpu_array_copy(), plus optional 20 us sleeps.

With up to 8 retries per event, a busy cgroup can trigger 3x to 25x more
full-CPU lookups and milliseconds of stalls, and if a hot CPU switches
faster than two full-CPU lookups, retry exhaustion restores prev_raw_counts
and drops the interval update.

> diff --git a/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c b/tools/perf/uti=
l/bpf_skel/bperf_cgroup.bpf.c
> index c22af4ec71eda..a0438f9861fdb 100644
> --- a/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c
> +++ b/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c

[ ... ]

> @@ -307,47 +326,152 @@ static __noinline __u32 get_cgroup_ancestors(struc=
t bperf_cgrp_ancestors *out,

[ ... ]

> +		cgrp =3D state->anc.idx[c];
> +		rt =3D bpf_map_lookup_elem(&cgrp_runtime, &cgrp);
> +		if (rt) {
> +			/* Full barrier orders seq (odd) before cgrp_readings */
> +			__u64 seq =3D __sync_fetch_and_add(&rt->seq, 1);
> +
> +			barrier_var(seq);
> +		}
> +	}
> +}
> +
> +/*
> + * Accumulate enabled runtime once per monitored ancestor (O(depth)) and=
 close
> + * the seqlock write section if begin_cgrp_runtime() opened it.
> + */
> +static __always_inline void
> +end_cgrp_runtime(struct bperf_cpu_state *state, __u32 cgrp_cnt,
> +		 __u64 d_ena, bool seqlock)
> +{
> +	__u32 c;
> +
> +	for (c =3D 0; c < BPERF_CGROUP__MAX_LEVELS; c++) {
> +		struct bperf_cgrp_runtime *rt;
> +		__u32 cgrp;
> +
> +		barrier_var(c);
> +		if (c >=3D cgrp_cnt)
> +			break;
> +
> +		cgrp =3D state->anc.idx[c];
> +		rt =3D bpf_map_lookup_elem(&cgrp_runtime, &cgrp);
> +		if (rt) {
> +			if (d_ena)
> +				rt->enabled +=3D d_ena;
> +			if (seqlock) {
> +				/* Full barrier orders updates before seq (even) */
> +				__u64 seq =3D __sync_fetch_and_add(&rt->seq, 1);
> +
> +				barrier_var(seq);
> +			}
> +		}
> +	}
> +}

[Severity: Medium]
Should the seqlock atomics in begin_cgrp_runtime() and end_cgrp_runtime() be
scoped more tightly than a single global reading flag?

bperf_cgrp__read() sets skel->bss->reading =3D 1 across the entire evlist
readout and dirty-retry loop, while on_cgrp_switch() runs synchronously in
perf_event_task_sched_out() under rq->__lock with IRQs disabled.  For every
cross-cgroup switch on every CPU while reading is set, this performs up to
2 * BPERF_CGROUP__MAX_LEVELS full-barrier __sync_fetch_and_add() operations
and looks up the same cgrp_runtime entries twice.

When events are not multiplexed, no cgrp_readings updates are skipped to
offset this cost, extending rq->__lock hold times and widening the odd-seq
window seen by bperf_cgrp__reread_dirty().

[ ... ]

> +	if (!state->seeded) {
> +		state->ref_idx =3D idx;
> +		state->seeded =3D 1;
> +		state->ref_ok =3D delta_ena_ev > 0;
> +	} else if (!state->ref_ok && delta_ena_ev) {
> +		state->ref_idx =3D idx;
> +		state->ref_ok =3D 1;
> +	}

[Severity: Medium]
Can electing a pinned group sibling as state->ref_idx drop enabled time for
inactive flexible events and waste per-switch ena_adj updates?

parse_events__modifier_list() sets attr.pinned only on group leaders.  When
a pinned group enters PERF_EVENT_STATE_ERROR, bpf_perf_event_read_value()
still succeeds for its siblings with frozen val->running =3D=3D val->enable=
d.

If that sibling is state->ref_idx and its leader errors mid-interval,
bperf_cgroup_count() sees a partial positive delta_ena and keeps
state->ref_ok set, so inactive flexible events permanently lose the rest of
the interval's enabled time.

Even when the sibling is not state->ref_idx, val->running =3D=3D val->enabl=
ed
bypasses the early return below and writes ena_adj across all monitored
ancestors on every switch, even though bperf_cgrp__store_counts() ignores
ena_adj for pinned groups.

> +	delta_cnt =3D val->counter - prev_val->counter;
> +	delta_run =3D val->running - prev_val->running;
> +
> +	if (delta_run =3D=3D 0 && delta_cnt =3D=3D 0) {
> +		/*
> +		 * Inactive events skip cgrp_readings updates and inherit
> +		 * cgrp_runtime.enabled. On coarse clocks where a tick fell
> +		 * between ref_idx and idx on the previous pass, adjust ena_adj
> +		 * once for an active never-multiplexed event whose enabled time
> +		 * stayed unchanged so ena =3D=3D running remains exact.
> +		 */
> +		if (delta_ena_ev || !delta_ena || !val->enabled ||
> +		    val->running !=3D val->enabled)
> +			return;
> +	}

[Severity: Medium]
Does checking val->running !=3D val->enabled here double-count coarse clock
ticks for multiplexed events?

If a coarse perf_clock() tick falls between ref_idx and an active
multiplexed event idx on pass N, idx adds +tick to ena_adj.  On pass N+1
before the next tick, ref_idx catches up with delta_ena =3D=3D tick while i=
dx
sees delta_ena_ev =3D=3D 0, delta_run =3D=3D 0, and delta_cnt =3D=3D 0.

Because idx is multiplexed, val->running !=3D val->enabled triggers the ear=
ly
return without subtracting tick from ena_adj.  end_cgrp_runtime() still adds
delta_ena to cgrp_runtime.enabled, double-counting the tick and spuriously
upscaling counts.

[ ... ]

> @@ -377,26 +502,78 @@ static __always_inline int bperf_cgroup_count(bool =
allow_insert)

[ ... ]

>  	for ( ; idx < BPERF_CGROUP__MAX_EVENTS; idx++) {
>  		barrier_var(idx);
>  		if (idx =3D=3D num_events)
>  			break;
> +		if (idx =3D=3D ref_idx)
> +			continue;
> =20
> -		bperf_process_event_legacy(state, base, idx);
> +		bperf_process_event_legacy(state, base, idx, delta_ena);
>  	}
> +
> +	if (cgrp_cnt)
> +		end_cgrp_runtime(state, cgrp_cnt, delta_ena, seqlock);
>  	return 0;

[Severity: Medium]
When state->ref_idx self-heals mid-pass, does passing the stale delta_ena
value of 0 to end_cgrp_runtime() permanently drop that pass's enabled time?

If the reference event fails bpf_perf_event_read_value() or stops advancing,
delta_ena stays 0 and state->ref_ok is cleared.  In the loop,
process_event_val() elects the first advancing event as state->ref_idx and
updates its prev[idx].enabled without propagating delta_ena_ev back here.

end_cgrp_runtime() then adds 0 to cgrp_runtime.enabled, and the next switch
starts from the already-advanced prev[ref_idx].enabled, permanently losing
that interval's enabled time for cgrp_runtime and all inactive events.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214235301.2946=
772-1-irogers@google.com?part=3D6
