Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797228935;
	b=mUh7PA4l16YdH1M+wDhGm+2ns1JuEAph1zw7ZQmpN0W/CZYeYj7GaurBDGYsAmSTeJNP
	 fJ+Dep4T7KeRcevPNQ9PjaiMT21OQjkCAIeF9G8v6KP6NUfG+mvip1XJ6B2GfpMlLoC7r
	 jq8l1iaDUk6q5VJ0JpmcEZmSoXk14Jfgm5qv4nFxBFnNFe7tBSZcf1xnvV1Q33lD9ITGf
	 ZPt2x+KPv3TvVuFyr9rZ3thNmjcLnvUs6GeIWUekooWF6l+nhEi9wQomc2pQCm+jhZ+7L
	 O1bOYBEoRCY3Ql56eAxo4yAaN2DeNfI4DYA1LHgRNES97+3BDP94uurdo/UWyR61YHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797228935;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sW4e1ew04eHYLU+FuNqsH9vI/bde/pAB6YyuWBuTjwM=;
	b=FSNYU3JPh6dpk7BICVFL5JQ2hWoGjZx/kGXPl0q5EWESuGrjJ64btvpR4+B647wtWBBR
	 0TgBHk5lHJKKz0jfdsLQeS+oNJzEZFCa3boH1+TAp6u7fLyUKLCJ7WT9YXNp324lfCPQI
	 X5dgjDFQg4+mNhJr0UR8D3sDsOzSTixZsB2t8mJu3Cdq5zaoNIlH+JHpYbnfTIGD9iJ1b
	 tblcq6PJ8thcDqxa0zAZ2IHKOEQTB3hFgZP80TYsGtwecCvMGuti9m7Jq2uB/0dmgDiOf
	 RTnmsYbJ280t5KSA4yqvb0OsLAHqwNn5AkVnlNaaLo8OSdxGsOd3CM0/sWD9tws9AQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CY+Q5DzG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C52ED606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 06:15:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CY+Q5DzG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D5C21F00936;
	Mon, 14 Dec 2026 06:15:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797228935;
	bh=sW4e1ew04eHYLU+FuNqsH9vI/bde/pAB6YyuWBuTjwM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CY+Q5DzGhQfRO95UaqjneQIa6jtjsLM0dD9FSOkeMr4U/jAlWOpPe4Y1HDuqeg5wv
	 cHGHsXcwThajU83Ir59LfCsnhAZX/iQo5ZmGljODfAvrHzcoiE0dQQSp3tyuQN9B/9
	 keSjobRwpoVlMUBX20TqS/t/hZCqw/opgtSwhBH9TJODkhA6ytg+78KG4Gaek5fAUn
	 DDW94rRrEEWKXKFd/MmXrEKix5sQYCQ08MXo0lGYJav4FwUfjdVlScxXkVHbiMM92R
	 PU/Yacq0dHu6DxE2HBlqdsgwqDkv9MwbUDXrtGp2eWJgwPVhQzXddkaVAbqYX0Hxsa
	 Qql1OObuTr89Q==
Message-ID: <sashiko-outbox-267894@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 4/6] perf stat bperf cgroup: Decouple cgroup enabled
 runtime and skip inactive event updates
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214055428.1575757-5-irogers@google.com>
References: <20261214055428.1575757-1-irogers@google.com>
 <20261214055428.1575757-5-irogers@google.com>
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
Date: Mon, 14 Dec 2026 06:15:34 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] perf stat: bperf_cgrp__reread_dirty() retains stale/torn
  counts after retries
- [Medium] perf: decoupled delta_ena and unclamped accum_run break
  interval scaling
- [Medium] perf: wall-clock delta_ena accumulates on hotplugged CPUs
  with detached events
- [Medium] perf: interval read amplifies all-CPU syscalls and holds
  global reading flag
- [Medium] perf: bperf_process_event_legacy() re-looks up cpu_state per
  event
- [Low] perf stat: ignored sync_counters() errors break seqlock quiesce
  in bperf_cgrp
--

commit dc53e1ea043cce409e4015e73ad89884cb531dbc
Author: Ian Rogers <irogers@google.com>

perf stat bperf cgroup: Decouple cgroup enabled runtime and skip inactive e=
vent updates

This commit consolidates per-CPU bperf cgroup state into a cpu_state
PERCPU_ARRAY, tracks per-cgroup enabled time and a seqlock in a separate
cgrp_runtime map, and skips cgrp_readings updates when an event has no
counter or running delta.

> diff --git a/tools/perf/util/bpf_counter_cgroup.c b/tools/perf/util/bpf_c=
ounter_cgroup.c
> index 93936e5cc8d59..106e5998c56db 100644
> --- a/tools/perf/util/bpf_counter_cgroup.c
> +++ b/tools/perf/util/bpf_counter_cgroup.c
> @@ -294,30 +294,175 @@ static int bperf_cgrp__disable(struct evsel *evsel)
[ ... ]
> +		for (retry =3D 0; retry < BPERF_CGRP_REREAD_MAX_RETRIES &&
> +		     remaining > 0; retry++) {
> +			struct bperf_cgrp_runtime *tmp;
> +			int err;
> +
> +			err =3D bpf_map_lookup_elem(reading_map_fd, &idx, values);
> +			if (err)
> +				return err;
> +			err =3D bpf_map_lookup_elem(runtime_map_fd, &cgrp_idx,
> +						  rt_cur);
> +			if (err)
> +				return err;
> +
> +			perf_cpu_map__for_each_cpu(cpu, i, ev->core.cpus) {
> +				struct perf_counts_values *counts;
> +				__u64 ena, run;
> +
> +				if (!pending[cpu.cpu])
> +					continue;
> +				if (!bperf_cgrp__rt_consistent(rt_prev, rt_cur,
> +							       cpu.cpu))
> +					continue;
[ ... ]
> +			tmp =3D rt_prev;
> +			rt_prev =3D rt_cur;
> +			rt_cur =3D tmp;
> +		}
> +
> +		if (k + 1 < num_events)
> +			ev =3D evsel__next(ev);
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
Can bperf_cgrp__reread_dirty() silently retain torn or stale counts in
evsel->counts when all retries are exhausted?

When a busy CPU switches cgroups across every retry, the loop exits with
remaining > 0 and returns 0, leaving the unvalidated initial-pass values
paired with rt_start[cpu].enabled in place.  Because bperf_cgrp__read()
passes rt_end as rt_prev, retry 0 also always fails
bperf_cgrp__rt_consistent() whenever rt_end[cpu].seq is odd, wasting a
lookup and leaving only 3 effective retries.

In perf stat -I, evsel__compute_deltas() saves those unvalidated cumulative
totals into prev_raw_counts, corrupting both the current interval's scaling
and the next interval's deltas.

[ ... ]

> +	/*
> +	 * In interval mode (perf stat -I), enabled remains non-zero during
> +	 * bperf_cgrp__read(). Signal on_cgrp_switch() to bracket cgroup
> +	 * updates with cgrp_runtime.seq atomics before syncing all CPUs;
> +	 * bperf_cgrp__sync_counters() runs trigger_read on every CPU, so any
> +	 * prior unlocked switch has completed before we begin reading maps.
> +	 */
> +	live =3D skel->bss->enabled !=3D 0;
> +	if (live)
> +		__atomic_store_n(&skel->bss->reading, 1, __ATOMIC_RELEASE);
> +
>  	bperf_cgrp__sync_counters(evsel->evlist);

[Severity: Low]
Can bperf_cgrp__read() start reading maps without quiescing remote CPUs when
bperf_cgrp__sync_counters() fails?

bperf_cgrp__sync_counters() discards all errors from bperf_trigger_reading()
and returns 0, and bperf_load_program() logs a warning and continues when
raw_tp BPF_PROG_TEST_RUN is unavailable (such as -ENOTSUPP on kernels built
with CONFIG_NET=3Dn, where raw_tracepoint_prog_ops.test_run is NULL).

CPU0 (bperf_cgrp__read)           CPU1 (on_cgrp_switch)
                                  seqlock =3D cgrp_cnt && reading  (0)
skel->bss->reading =3D 1
bperf_cgrp__sync_counters()
  bperf_trigger_reading() -> -ENOTSUPP (ignored)
bpf_map_lookup_elem(cgrp_runtime)
bpf_map_lookup_elem(cgrp_readings)
                                  cgrp_val->counter +=3D delta_cnt
                                  cgrp_val->running +=3D accum_run  <-- torn
                                  rt->enabled +=3D d_ena

Without an IPI on CPU1, an in-flight on_cgrp_switch() that observed
reading =3D=3D 0 (or enabled =3D=3D 1 on the post-disable read where live i=
s false)
updates cgrp_readings and cgrp_runtime.enabled without bumping rt->seq, so
bperf_cgrp__rt_consistent() passes on torn or mismatched totals.

[ ... ]

> +			if (any_dirty) {
> +				err =3D bperf_cgrp__reread_dirty(reading_map_fd,
> +							       runtime_map_fd,
> +							       cgrp_first,
> +							       num_events,
> +							       cgrp_idx,
> +							       total_cpus,
> +							       values, rt_end,
> +							       rt_start,
> +							       dirty_cpus,
> +							       pending);
> +				if (err)
> +					goto out;
> +			}
>  		}
>  	}
> =20
>  out:
> +	if (live)
> +		__atomic_store_n(&skel->bss->reading, 0, __ATOMIC_RELEASE);

[Severity: Medium]
Does holding the global skel->bss->reading flag across the entire read and
retrying with all-CPU lookups cause significant overhead during perf stat -I
on busy multi-CPU systems?

Each bpf_map_lookup_elem() without BPF_F_CPU copies every possible CPU's
entry in bpf_percpu_array_copy().  If any single CPU switches an active or
ancestor cgroup during the num_events + 2 lookups, bperf_cgrp__reread_dirty=
()
loops over all events for up to 4 retries of two all-CPU lookups each,
amplifying N lookups per cgroup to 3N + 2 up to 9N + 2.

Because skel->bss->reading stays 1 from before bperf_cgrp__sync_counters()
until all cgroups and retries finish, every CPU's IRQ-disabled
on_cgrp_switch() path executes 2 * cgrp_cnt __sync_fetch_and_add() atomics
and extra cgrp_runtime lookups even for unrelated cgroups, further extending
the read window.

> diff --git a/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c b/tools/perf/uti=
l/bpf_skel/bperf_cgroup.bpf.c
> index 6d2ef9cc9f436..fdf255946ce39 100644
> --- a/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c
> +++ b/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c
> @@ -276,66 +294,209 @@ static __noinline __u32 get_cgroup_ancestors(struc=
t bperf_cgrp_ancestors *out)
[ ... ]
> +/*
> + * Compute elapsed monotonic time since the previous call on this CPU.
> + * Reserve 0 as the unseeded sentinel so the first call seeds prev_now o=
nly.
> + */
> +static __always_inline __u64
> +bperf_cgroup_delta_ena(struct bperf_cpu_state *state)
> +{
> +	__u64 now =3D bpf_ktime_get_ns();
> +	__u64 prev_now =3D state->prev_now;
> +
> +	if (!now)
> +		now =3D 1;
> +	state->prev_now =3D now;
> +	return (prev_now && now > prev_now) ? now - prev_now : 0;
> +}

[Severity: Medium]
Does bperf_cgroup_delta_ena() keep accumulating cgrp_runtime.enabled on a C=
PU
that has been offlined and brought back online?

When a CPU goes offline, __perf_event_exit_context() detaches all CPU-wide
perf events on that CPU, permanently freezing their counter, enabled, and
running values even after the CPU comes back online.  Because
bperf_cgrp__sync_counters() still runs trigger_read on every online CPU in
all_cpus and state->prev_now was already seeded before offline,
bperf_cgroup_count() adds the offline and post-online wall-clock delta_ena
to cgrp_runtime.enabled while all detached events report zero deltas.

Pairing continuously growing enabled time with frozen running time silently
inflates scaled counts in perf_counts_values__scale() and distorts running
percentages.

[ ... ]

> +		/*
> +		 * For active never-multiplexed events (delta_run > 0 and
> +		 * running =3D=3D enabled), use the shared delta_ena when available
> +		 * so run =3D=3D ena stays exact despite microsecond loop-offset
> +		 * skew across separate reads.
> +		 */
> +		__u64 accum_run =3D (delta_ena && delta_run &&
> +				   val.running =3D=3D val.enabled) ?
> +				  delta_ena : delta_run;

[Severity: Medium]
Can falling back to unclamped delta_run here break interval scaling and cau=
se
a SIGFPE divide-by-zero in perf stat -I?

delta_ena is sampled once via bpf_ktime_get_ns() before the event loop, whi=
le
val.running is timestamped by perf_clock() inside each event read.  Once an
event is multiplexed even once, val.running =3D=3D val.enabled stays false =
for
the rest of the session so accum_run always uses raw delta_run; if two calls
see now <=3D prev_now, delta_ena is 0 and even never-multiplexed events fall
back to delta_run > 0.

Because bperf_cgrp__read() only clamps cumulative ena >=3D run, an event wi=
th
cumulative run < ena passes per-interval delta.run > delta.ena or
delta.ena =3D=3D 0 with delta.run > 0 through evsel__compute_deltas().  In
perf stat -I, print_running_csv() and print_running_json() divide
100 * run / ena whenever run !=3D ena, crashing perf with SIGFPE when ena =
=3D=3D 0,
and alternating between shallow and deep monitored cgroups biases scaling as
loop-offset latency shifts delta_run relative to delta_ena.

[ ... ]

> +__noinline int bperf_process_event_legacy(__u64 base, __u64 idx,
> +					  __u64 delta_ena)
> +{
> +	struct bperf_cpu_state *state;
> +	__u32 zero =3D 0, cgrp_cnt;
> +
> +	if (idx >=3D BPERF_CGROUP__MAX_EVENTS)
> +		return 0;
> +
> +	state =3D bpf_map_lookup_elem(&cpu_state, &zero);
> +	if (!state)
> +		return 0;

[Severity: Medium]
Does bperf_process_event_legacy() re-introduce the per-event PERCPU_ARRAY
lookup that this commit aims to remove?

bperf_cgroup_count() looks up cpu_state once and then calls
bperf_process_event_legacy() on every event, which looks up cpu_state again
each iteration (N + 1 lookups plus N subprog calls per cgroup switch).  Even
after commit "perf stat bperf cgroup: Use bpf_for() to scale beyond 128
events", kernels older than 6.4 still take this legacy path and lack JIT
inlining for PERCPU_ARRAY lookups, paying N + 1 full helper calls to
percpu_array_map_lookup_elem() on every switch.

Passing struct bperf_cpu_state *state directly to bperf_process_event_legac=
y()
would avoid the repeated lookup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214055428.1575=
757-1-irogers@google.com?part=3D4
