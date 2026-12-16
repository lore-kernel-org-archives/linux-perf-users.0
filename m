Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408665;
	b=GcrN4gdLad8Yg9h79/+PCbTGj9IA8p0m4LHxgO+J/61ve0PutFnUOx9DfInyLz08vQqt
	 qf7oyOI/9n56sDxiTZ+Pq1VgE4nGoqPmMDpGd4AixJBrC40GWt0p4G+iVr2hWVU2eVoj1
	 uF96roQ8j8XaisZaERsl10eB+PrCMwN5aP9gY/5uYoKaNO9FOfQL9kscm+YZVJm80lYSj
	 DMnI/k3LLIPlqsezL4t9F8y5OAV/eQOpmLUS4KlYJZB2RNpSrFnn2u+G4UL9onOY6HSzy
	 1nHr5BRfcG96VWC7S2DU/vZ8eWtbYN2I9e/61CgzpPmCt+awo7EiIJmuf93PfSJC47A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408665;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=H8+5u93ahbggeYjG20zM8KODwOHJnNIeE7TGO1yN6h0=;
	b=lP6aALq0zCr7lqs8+J3KP5nBE9sdP1D7eb7XEN4cwh2TBFgbyWc3VKDzMMq3SZ5FrXkK
	 tVopC1q8vX6MzoiIk1zlATAObO0xkaVuCnQH7cJLrsVRH8g9CXICfDlBpaunM7tqmpjQg
	 0FesY4672C2TYFL0l8eng//pVw82nbxTF6ByTdu10NHNrxVj10LxlHghHNHAxOyS5qXBG
	 XA79uM4d2nVBNYgLb6KjpUOwO0H5AbaSr+9YoTt/dNA9cMG95DVrsPmL2WSz+kRFRpSOO
	 boocAbtqfhULOummxtdYqn3NrudQt8ITfvY940amAAMaDqWXZo6897ObFQ4jiq6L0Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RVpFrPsH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EEB6606A31F
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 08:11:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RVpFrPsH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31F0C1F00936;
	Wed, 16 Dec 2026 08:11:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797408665;
	bh=H8+5u93ahbggeYjG20zM8KODwOHJnNIeE7TGO1yN6h0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RVpFrPsHkmQLZ3sRy7OdY5vcQtJGH+swyw+HZvKWVfAcrEC/LlNisDFYwmQJNv59a
	 jMQUAgxHukAeMmTIz8FzVjT/IVz6C2Btt2jGYSKs9tV0QYhS2hDMXc+lKmNDPP4coS
	 3xEKqHzM11KJw0Nk/0so24AnpQf2NKjuADc0fONxtIqfB4OxkqqVGy5ul8JjKdhJyP
	 Un/VjvNG1gFUepc23BWjwpkh+vIqZTOHf+S5dU48LT8tXhKjTHpb5isSWgd06UgS5S
	 GAkKzRvRf6UnLPajZ+NA7FVitXWwdALiM/IVzJCrHqJlqkLeoO6M67qDRHyfxizpF5
	 iQNFzDHh/9YAQ==
Message-ID: <sashiko-outbox-272456@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 6/9] perf stat bperf cgroup: Decouple cgroup enabled
 runtime and skip inactive event updates
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261216075243.1039370-7-irogers@google.com>
References: <20261216075243.1039370-1-irogers@google.com>
 <20261216075243.1039370-7-irogers@google.com>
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
Date: Wed, 16 Dec 2026 08:11:04 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf stat: global reading flag adds per-switch atomics in
  bperf_cgroup_count()
- [Medium] perf stat: interval reread amplifies full-CPU lookups and
  sleeps on busy cgroups
--

commit 89395f8a61cf6ad1d5398c8caad1e6eebf5d9764
Author: Ian Rogers <irogers@google.com>

perf stat bperf cgroup: Decouple cgroup enabled runtime and skip inactive e=
vent updates

This commit tracks per-cgroup enabled runtime in a separate cgrp_runtime
per-CPU map with a seqlock so on_cgrp_switch() can skip cgrp_readings
updates for inactive flexible events while keeping enabled/running ratios
accurate during perf stat -I interval reads.

> diff --git a/tools/perf/util/bpf_counter_cgroup.c b/tools/perf/util/bpf_c=
ounter_cgroup.c
> index 1b0504486ff3c..882c609094691 100644
> --- a/tools/perf/util/bpf_counter_cgroup.c
> +++ b/tools/perf/util/bpf_counter_cgroup.c

[ ... ]

> @@ -383,7 +463,187 @@ static int bperf_cgrp__disable(struct evsel *evsel)

[ ... ]

> +		for (retry =3D 0; retry < BPERF_CGRP_REREAD_MAX_RETRIES &&
> +		     remaining > 0; retry++) {

[ ... ]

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

> @@ -424,19 +737,100 @@ static int bperf_cgrp__read(struct evsel *evsel)

[ ... ]

> +		if (live && (batch_count =3D=3D BPERF_CGRP_SEQ_BATCH ||
> +			     ev_in_cgrp + 1 =3D=3D num_events)) {
> +			bool any_dirty =3D false;
> +			int slot;
> +
> +			__atomic_thread_fence(__ATOMIC_ACQUIRE);
> +			err =3D bpf_map_lookup_elem(runtime_map_fd, &cgrp_idx,
> +						  rt_end);
> +			if (err) {
> +				pr_err("bpf runtime lookup failed: cgrp_idx=3D%u, cgrp=3D%s\n",
> +				       cgrp_idx, evsel->cgrp->name);
> +				goto out;
> +			}
> +
> +			for (slot =3D 0; slot < nr_possible; slot++) {
> +				dirty_cpus[slot] =3D !bperf_cgrp__rt_consistent(rt_start,
> +									      rt_end,
> +									      slot);
> +				if (dirty_cpus[slot])
> +					any_dirty =3D true;
> +			}
> +
> +			if (any_dirty) {
> +				err =3D bperf_cgrp__reread_dirty(reading_map_fd,
> +							       runtime_map_fd,
> +							       batch_first,
> +							       batch_count,
> +							       cgrp_idx,
> +							       nr_possible,
> +							       values, rt_end,
> +							       rt_start,
> +							       dirty_cpus,
> +							       pending);

[Severity: Medium]
Can the per-batch dirty check and reread loop amplify full-CPU map lookups
and drop interval counts on busy shared ancestor cgroups?

Each bpf_map_lookup_elem() without BPF_F_CPU copies every possible CPU's
slice in bpf_percpu_array_copy().  On a 64- to 256-CPU host running perf
stat -I on a busy ancestor like system.slice, switches during a 16-event
batch mark CPUs dirty and send all 16 events into bperf_cgrp__reread_dirty(=
).

That retries each event up to 8 times with 2 to 3 full-CPU lookups per retry
(up to 24x syscall amplification per batch) and 20 us sleeps on odd-seq
retries.  If a busy CPU invalidates all 8 retries, bperf_cgrp__reread_dirty=
()
restores prev_raw_counts and drops the interval update.

Limiting the dirty check to CPUs in ev->core.cpus and using single-CPU
BPF_F_CPU lookups where supported would avoid full-CPU cacheline snooping
during rereads.

[ ... ]

> diff --git a/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c b/tools/perf/uti=
l/bpf_skel/bperf_cgroup.bpf.c
> index 8140c0e8c882d..7c1e63d19eb9c 100644
> --- a/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c
> +++ b/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c

[ ... ]

> @@ -313,52 +383,216 @@ static __noinline __u32 get_cgroup_ancestors(struc=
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

[ ... ]

> +		cgrp =3D state->anc.idx[c];
> +		rt =3D bpf_map_lookup_elem(&cgrp_runtime, &cgrp);
> +		if (rt) {
> +			if (d_ena)
> +				rt->enabled +=3D d_ena;
> +			if (do_seq) {
> +				/* Full barrier orders updates before seq (even) */
> +				__u64 seq =3D __sync_fetch_and_add(&rt->seq, 1);
> +
> +				barrier_var(seq);
> +			}
> +		}

[ ... ]

> @@ -388,26 +622,75 @@ static __always_inline int bperf_cgroup_count(bool =
allow_insert)

[ ... ]

> +	/* Snapshot once so begin/end seqlock increments always stay paired. */
> +	do_seq =3D (cgrp_cnt && reading) ? 1 : 0;
> +	barrier_var(do_seq);
> +
> +	if (do_seq)
> +		begin_cgrp_runtime(state, cgrp_cnt);

[Severity: Medium]
Does gating the seqlock on the single global reading flag add excessive
atomic overhead to context switches across all CPUs and cgroups?

bperf_cgrp__read() sets skel->bss->reading =3D 1 before syncing counters and
keeps it set across the entire nr_cgroups * num_events readout loop,
including any reread retries and sleeps.  With many cgroups and events,
reading stays set for tens to hundreds of milliseconds per interval.

While reading is non-zero, on_cgrp_switch() runs begin_cgrp_runtime() and
end_cgrp_runtime() on every cross-cgroup switch on every CPU, even for
cgroups not currently being read.

Because on_cgrp_switch() runs synchronously in perf_event_task_sched_out()
under the runqueue lock with IRQs disabled, this injects up to
2 * BPERF_CGROUP__MAX_LEVELS (20) full-barrier __sync_fetch_and_add()
atomics and duplicate cgrp_runtime lookups into the scheduler fast path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216075243.1039=
370-1-irogers@google.com?part=3D6
