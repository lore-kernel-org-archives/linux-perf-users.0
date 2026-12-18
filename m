Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582179;
	b=myF9cf+mMoTQ/puArE4/bqk+SvBAJuK0BHWJQSuZbA0SFdQ5EE3f+SvfoEgOuzXciePf
	 FAyzRKPjWU3a3sokpxD18hs/vghrPL1c4ClKEwoo/ypMPv1KDx9SovFw1irdUFi8aWQNT
	 6FXzYK+HoTpyZ98ATWfLwmlE2NawGJvMr5pHyRs2fN1TYcxK5D4DWBvPLF+4Ay/+uJPPo
	 /pRYhny9Hdv5q/l9aIexhTIFaNKNDfNL36qKFD8FWRepZcFDwK8OXzZWU7nzo5xwgwJBF
	 OcKIR5V8hSubyBDGX2uQm1LjZfmGai6gP72aPCmwx8ad9uYOCwRfhbr5/EkXp9+1PIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582179;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=t9sccsJoUVoDOnLLTLXEIvjclVGrWO8UKommADqJpyA=;
	b=Yog75rAbsMqttjhgsENx94zntDMue+xkBpxKFDOdU1zpG51vg+l0IaczIOOalUtEykt3
	 7C9h50OLqIAEhDm3rnPT9TGDALpMegXrQm9cwaMvoUMGG8c/uPrnyDaHuxnjK2O9Ndwi5
	 yOWrAW3K2fmlHZ6pcODe0+7PogTEn4+HRRtgw7M1Y1N+s9qLnGSZRglXxSvRxIDvLvdbs
	 WB4RWlqOvatLSuBwIhk2OzS2VnUFSHtikq6Gg/9N5L/RKAqRLO9f4sC297d7vN+LtANOv
	 NTM35MB7usEqAKMu3N9DqnR9yRcKwExTBCpvVVfWu+3+haReMMjIurJWVy8fH9kjBJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=luAuK9XF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4222606A32E;
	Fri, 18 Dec 2026 08:22:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=luAuK9XF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A4A61F000D9;
	Fri, 18 Dec 2026 08:22:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797582179;
	bh=t9sccsJoUVoDOnLLTLXEIvjclVGrWO8UKommADqJpyA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=luAuK9XF0xeGxE6lktUgsSKs+zwh2jwr03d+SSyybymephGlgol7TI3Kwf/+qzSwB
	 SCZQ3itpVObHXobtrUQrAOgc908O8DkBwKaZ+mgh9ENbNOeaWklxPNfuUFEWQ3T0ua
	 jc1+P/OGtdAfk1PP/kpg2G1CB7pj8y9l9Yam1Zy91KJlmG/mDuCVfiHmrwR3QgFSOm
	 vM5mq+JZeS2UL3aub2JRe3S/f0ouEkLiGZSSUUK53yi+OVxk46XKlwu8qRGQ2JRT4V
	 NHudhBxhNdjcwLr1g1ake1Br18I49goYQ570PfOVMnq4okyU5CwaDuQRVLha8AhPtI
	 FAeon1XUvsGxQ==
Date: Fri, 18 Dec 2026 00:22:58 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: Ian Rogers <irogers@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 6/9] perf stat bperf cgroup: Decouple cgroup enabled
 runtime and skip inactive event updates
Message-ID: <ayTtYqlrWlZIx7iy@google.com>
References: <20261216075243.1039370-1-irogers@google.com>
 <20261216075243.1039370-7-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261216075243.1039370-7-irogers@google.com>

On Tue, Dec 15, 2026 at 11:52:40PM -0800, Ian Rogers wrote:
> On every cgroup switch, bperf_cgroup previously updated
> cgrp_readings[cgrp * num_events + idx].enabled for all N events across
> every monitored ancestor even when delta_running == 0.
> 
> Eliminate inactive-event map updates while preserving exact per-event
> enabled/running ratios across switches and live intervals:
> - Track per-cgroup enabled runtime and a seqlock in cgrp_runtime,
>   updated once per monitored ancestor (O(depth) instead of O(N*depth))
>   from a per-CPU non-pinned reference perf_event read first in the pass
>   (staying in perf_clock() with no extra ktime call, automatically
>   excluding CPU offline/hotplug gaps, and self-healing mid-pass with
>   state->delta_ena propagated to end_cgrp_runtime() if the reference
>   event becomes unreadable).
> - Pass a pinned-event bitmask (covering pinned leaders and their group
>   siblings) in frozen .rodata so pinned events are never elected as the
>   reference event, never write ena_adj, and skip cgrp_readings whenever
>   frozen or inactive, while userspace sets ena = run for pinned events.
> - Record per-event exclude_guest flags in a cacheline-aligned .bss
>   event_cfg after opening leader perf_events (when attr.exclude_guest is
>   final). When a session mixes exclude_guest=0 and exclude_guest=1
>   events, each CPU prefers the majority cohort for ref_idx and events in
>   the opposite exclude_guest domain write exact ena_adj on inactive
>   switches whenever delta_ena_ev != delta_ena so guest runtime never
>   leaks across cgroups on KVM hosts with mediated guest PMU.
> - Skip cgrp_readings updates for matching inactive flexible events
>   (delta_run == 0 && delta_cnt == 0), advancing prev_readings[idx].enabled
>   by delta_ena to track accounted enabled time without drift. Clamp each
>   non-skip switch's effective enabled advance to max(delta_ena_ev,
>   delta_run) (and clamp userspace ena against prev_raw_counts->ena) so
>   cumulative enabled time stays monotonic and >= running across coarse
>   clock ticks, loop-offset jitter, and perf stat -I intervals without
>   unsigned delta underflow.
> - Gate seqlock atomics on a cacheline-aligned .bss reading flag toggled
>   only at read start and end during live interval reads (perf stat -I),
>   quiescing CPUs once via sync_counters() (with an EINTR-safe nanosleep
>   fallback if BPF_PROG_TEST_RUN fails) while keeping the reading
>   cacheline shared across CPUs with no false sharing against enabled or
>   event_cfg.
> - Verify cgrp_runtime consistency in batches of up to 16 events to keep
>   the consistency window narrow and limit dirty re-reads to affected
>   batches, yielding once on transient odd-seq hits before sleeping and
>   restoring prev_raw_counts on retry exhaustion so torn counts are never
>   saved.

I'm having hard time to understand this.  Maybe it's too late..  But I
worry about the complexity.  The code change is big and I'm curious how
much maintenance burden it would add.

Anyway, can you please explain the main idea (and the code change) of
this patch briefly?

Thanks,
Namhyung

> 
> Signed-off-by: Ian Rogers <irogers@google.com>
> ---
>  tools/perf/util/bpf_counter_cgroup.c        | 442 ++++++++++++++++++--
>  tools/perf/util/bpf_skel/bperf_cgroup.bpf.c | 351 ++++++++++++++--
>  tools/perf/util/bpf_skel/bperf_cgroup.h     |  29 ++
>  3 files changed, 764 insertions(+), 58 deletions(-)
> 
> diff --git a/tools/perf/util/bpf_counter_cgroup.c b/tools/perf/util/bpf_counter_cgroup.c
> index 1b0504486ff3..882c60909469 100644
> --- a/tools/perf/util/bpf_counter_cgroup.c
> +++ b/tools/perf/util/bpf_counter_cgroup.c
> @@ -6,9 +6,12 @@
>  #include <assert.h>
>  #include <errno.h>
>  #include <limits.h>
> +#include <sched.h>
>  #include <stdbool.h>
>  #include <stdio.h>
>  #include <stdlib.h>
> +#include <string.h>
> +#include <time.h>
>  #include <unistd.h>
>  #include <sys/file.h>
>  #include <sys/time.h>
> @@ -129,19 +132,44 @@ static inline int bperf_cgrp__cpu_slot(struct perf_cpu cpu)
>  
>  #define FD(evt, cpu) (*(int *)xyarray__entry(evt->core.fd, cpu, 0))
>  
> -static void setup_rodata(struct bperf_cgroup_bpf *sk, int evlist_size)
> +/*
> + * Pinned events and their group siblings are never multiplexed: they are either
> + * active (running == enabled) or frozen in PERF_EVENT_STATE_ERROR. Pairing them
> + * with shared cgrp_runtime.enabled would spuriously scale counts after an error.
> + */
> +static bool bperf_cgrp__is_pinned(const struct evsel *evsel)
>  {
> +	const struct evsel *leader = evsel__leader(evsel);
> +
> +	return evsel->core.attr.pinned || (leader && leader->core.attr.pinned);
> +}
> +
> +static void setup_rodata(struct bperf_cgroup_bpf *sk, struct evlist *evlist)
> +{
> +	int evlist_size = evlist__nr_entries(evlist);
> +	int num_events = evlist_size / nr_cgroups;
>  	int map_size, total_cpus = cpu__max_cpu().cpu;
> +	struct evsel *evsel;
>  
> -	sk->rodata->num_events = evlist_size / nr_cgroups;
> +	sk->rodata->num_events = num_events;
>  
>  	if (cgroup_is_v2("perf_event") > 0)
>  		sk->rodata->use_cgroup_v2 = 1;
>  
>  	BUG_ON(evlist_size % nr_cgroups != 0);
>  
> +	evlist__for_each_entry(evlist, evsel) {
> +		int idx = evsel->core.idx;
> +
> +		if (idx < 0 || idx >= num_events)
> +			continue;
> +		if (bperf_cgrp__is_pinned(evsel) &&
> +		    idx < BPERF_CGROUP__MAX_EVENTS)
> +			sk->rodata->pinned_mask[idx >> 6] |= 1ULL << (idx & 63);
> +	}
> +
>  	/* we need one copy of events per cpu for reading */
> -	map_size = total_cpus * evlist_size / nr_cgroups;
> +	map_size = total_cpus * num_events;
>  	bpf_map__set_max_entries(sk->maps.events, map_size);
>  	bpf_map__set_max_entries(sk->maps.cgrp_idx, nr_cgroups);
>  	/*
> @@ -153,9 +181,10 @@ static void setup_rodata(struct bperf_cgroup_bpf *sk, int evlist_size)
>  		map_size <<= 1;
>  	sk->rodata->cgrp_cache_mask = map_size - 1;
>  	bpf_map__set_max_entries(sk->maps.cgrp_ancestors, map_size);
> -	/* previous result is saved in a per-cpu array */
> -	map_size = evlist_size / nr_cgroups;
> -	bpf_map__set_max_entries(sk->maps.prev_readings, map_size);
> +	/* previous result is saved in a per-cpu array sized to num_events */
> +	bpf_map__set_max_entries(sk->maps.prev_readings, num_events);
> +	/* per-cgroup enabled runtime is stored once per cgroup (per-cpu) */
> +	bpf_map__set_max_entries(sk->maps.cgrp_runtime, nr_cgroups);
>  	/* cgroup result needs all events (per-cpu) */
>  	map_size = evlist_size;
>  	bpf_map__set_max_entries(sk->maps.cgrp_readings, map_size);
> @@ -168,15 +197,21 @@ static void test_max_events_program_load(void)
>  	 * Test that the program verifies with the maximum number of events. If
>  	 * this test fails unfortunately perf needs recompiling with a lower
>  	 * BPERF_CGROUP__MAX_EVENTS to avoid BPF verifier issues.
> +	 *
> +	 * Verification depends only on rodata->num_events and use_cgroup_v2, so
> +	 * leave per-CPU/hash maps at minimal max_entries to avoid large
> +	 * transient per-CPU allocations when nr_cgroups is high.
>  	 */
> -	int err, max_events = BPERF_CGROUP__MAX_EVENTS * nr_cgroups;
> +	int err;
>  	struct bperf_cgroup_bpf *test_skel = bperf_cgroup_bpf__open();
>  
>  	if (!test_skel) {
>  		pr_err("Failed to open cgroup skeleton\n");
>  		return;
>  	}
> -	setup_rodata(test_skel, max_events);
> +	test_skel->rodata->num_events = BPERF_CGROUP__MAX_EVENTS;
> +	if (cgroup_is_v2("perf_event") > 0)
> +		test_skel->rodata->use_cgroup_v2 = 1;
>  	err = bperf_cgroup_bpf__load(test_skel);
>  	if (err) {
>  		pr_err("Failed to load cgroup skeleton with max events %d.\n",
> @@ -186,6 +221,43 @@ static void test_max_events_program_load(void)
>  #endif
>  }
>  
> +/*
> + * Populate per-event exclude_guest flags after leader perf_events are opened
> + * (since evsel__open_per_cpu() can adjust attr.exclude_guest per PMU) and
> + * before attaching on_cgrp_switch.
> + */
> +static void bperf_cgrp__init_excl_guest_cfg(struct bperf_cgroup_bpf *sk,
> +					    struct evlist *evlist,
> +					    int num_events)
> +{
> +	struct evsel *evsel;
> +	unsigned int nr_excl_guest = 0, nr_incl_guest = 0;
> +
> +	evlist__for_each_entry(evlist, evsel) {
> +		int idx = evsel->core.idx;
> +
> +		if (idx < 0 || idx >= num_events ||
> +		    idx >= BPERF_CGROUP__MAX_EVENTS)
> +			continue;
> +		if (!evsel->supported || bperf_cgrp__is_pinned(evsel))
> +			continue;
> +
> +		if (evsel->core.attr.exclude_guest) {
> +			sk->bss->event_cfg.excl_guest_mask[idx >> 6] |=
> +				1ULL << (idx & 63);
> +			nr_excl_guest++;
> +		} else {
> +			nr_incl_guest++;
> +		}
> +	}
> +
> +	if (nr_excl_guest && nr_incl_guest) {
> +		sk->bss->event_cfg.has_mixed_excl_guest = 1;
> +		sk->bss->event_cfg.prefer_excl_guest =
> +			nr_excl_guest >= nr_incl_guest;
> +	}
> +}
> +
>  static int bperf_load_program(struct evlist *evlist)
>  {
>  	struct bpf_link *link;
> @@ -216,7 +288,7 @@ static int bperf_load_program(struct evlist *evlist)
>  		err = -1;
>  		goto out;
>  	}
> -	setup_rodata(skel, evlist__nr_entries(evlist));
> +	setup_rodata(skel, evlist);
>  
>  	err = bperf_cgroup_bpf__load(skel);
>  	if (err) {
> @@ -288,6 +360,8 @@ static int bperf_load_program(struct evlist *evlist)
>  		}
>  	}
>  
> +	bperf_cgrp__init_excl_guest_cfg(skel, evlist, num_events);
> +
>  	err = -1;
>  	cgrp_switch = evsel__new(&cgrp_switch_attr);
>  	if (evsel__open_per_cpu(cgrp_switch, evlist__core(evlist)->all_cpus, -1) < 0) {
> @@ -358,11 +432,17 @@ static int bperf_cgrp__sync_counters(struct evlist *evlist)
>  	struct perf_cpu cpu;
>  	unsigned int idx;
>  	int prog_fd = bpf_program__fd(skel->progs.trigger_read);
> +	int ret = 0;
>  
> -	perf_cpu_map__for_each_cpu(cpu, idx, evlist__core(evlist)->all_cpus)
> -		bperf_trigger_reading(prog_fd, cpu.cpu);
> +	perf_cpu_map__for_each_cpu(cpu, idx, evlist__core(evlist)->all_cpus) {
> +		int err = bperf_trigger_reading(prog_fd, cpu.cpu);
>  
> -	return 0;
> +		/* Ignore offline CPUs; flag real test_run failures for quiesce. */
> +		if (err && err != -ENXIO)
> +			ret = err;
> +	}
> +
> +	return ret;
>  }
>  
>  static int bperf_cgrp__enable(struct evsel *evsel)
> @@ -372,7 +452,7 @@ static int bperf_cgrp__enable(struct evsel *evsel)
>  
>  	bperf_cgrp__sync_counters(evsel->evlist);
>  
> -	skel->bss->enabled = 1;
> +	__atomic_store_n(&skel->bss->enabled, 1, __ATOMIC_RELEASE);
>  	return 0;
>  }
>  
> @@ -383,7 +463,187 @@ static int bperf_cgrp__disable(struct evsel *evsel)
>  
>  	bperf_cgrp__sync_counters(evsel->evlist);
>  
> -	skel->bss->enabled = 0;
> +	__atomic_store_n(&skel->bss->enabled, 0, __ATOMIC_RELEASE);
> +	return 0;
> +}
> +
> +static void bperf_cgrp__sleep_us(long usec)
> +{
> +	struct timespec rem = {
> +		.tv_sec = usec / 1000000,
> +		.tv_nsec = (usec % 1000000) * 1000,
> +	};
> +
> +	while (nanosleep(&rem, &rem) == -1 && errno == EINTR)
> +		;
> +}
> +
> +static void bperf_cgrp__reread_backoff(int retry)
> +{
> +	if (retry == 0)
> +		sched_yield();
> +	else
> +		bperf_cgrp__sleep_us(20);
> +}
> +
> +static void bperf_cgrp__store_counts(struct evsel *evsel, int cpu_map_idx,
> +				     const struct bperf_cgroup_val *val,
> +				     __u64 rt_enabled)
> +{
> +	struct perf_counts_values *counts = perf_counts(evsel->counts,
> +							cpu_map_idx, 0);
> +	__u64 run = val->running;
> +	__u64 ena;
> +
> +	if (bperf_cgrp__is_pinned(evsel)) {
> +		ena = run;
> +	} else {
> +		if (val->ena_adj >= 0) {
> +			ena = rt_enabled + (__u64)val->ena_adj;
> +		} else {
> +			__u64 neg = (__u64)(-(val->ena_adj + 1)) + 1;
> +
> +			ena = rt_enabled > neg ? rt_enabled - neg : 0;
> +		}
> +		if (run > ena)
> +			ena = run;
> +		if (evsel->prev_raw_counts) {
> +			__u64 prev_ena = perf_counts(evsel->prev_raw_counts,
> +						     cpu_map_idx, 0)->ena;
> +
> +			if (ena < prev_ena)
> +				ena = prev_ena;
> +		}
> +	}
> +
> +	counts->val = val->counter;
> +	counts->ena = ena;
> +	counts->run = run;
> +}
> +
> +static bool bperf_cgrp__rt_consistent(const struct bperf_cgrp_runtime *rt_start,
> +				      const struct bperf_cgrp_runtime *rt_end,
> +				      int slot)
> +{
> +	return !(rt_start[slot].seq & 1) &&
> +	       rt_start[slot].seq == rt_end[slot].seq &&
> +	       rt_start[slot].enabled == rt_end[slot].enabled;
> +}
> +
> +#define BPERF_CGRP_REREAD_MAX_RETRIES	8
> +#define BPERF_CGRP_SEQ_BATCH		16
> +
> +/*
> + * Re-read a batch of events on CPUs whose cgrp_runtime.seq changed during the
> + * initial pass, refreshing odd-seq runtime snapshots before reading counts and
> + * restoring prev_raw_counts on retry exhaustion so torn counts are never saved.
> + */
> +static int bperf_cgrp__reread_dirty(int reading_map_fd, int runtime_map_fd,
> +				    struct evsel *batch_first, int batch_events,
> +				    __u32 cgrp_idx, int nr_possible,
> +				    struct bperf_cgroup_val *values,
> +				    struct bperf_cgrp_runtime *rt_prev,
> +				    struct bperf_cgrp_runtime *rt_cur,
> +				    const bool *dirty_cpus, bool *pending)
> +{
> +	struct evsel *ev = batch_first;
> +	int k;
> +
> +	for (k = 0; k < batch_events; k++) {
> +		__u32 idx = ev->core.idx;
> +		unsigned int i;
> +		struct perf_cpu cpu;
> +		int remaining = 0, retry;
> +
> +		if (ev->supported) {
> +			memset(pending, 0, nr_possible * sizeof(*pending));
> +			perf_cpu_map__for_each_cpu(cpu, i, ev->core.cpus) {
> +				int slot = bperf_cgrp__cpu_slot(cpu);
> +
> +				if (slot >= 0 && dirty_cpus[slot]) {
> +					pending[slot] = true;
> +					remaining++;
> +				}
> +			}
> +		}
> +
> +		for (retry = 0; retry < BPERF_CGRP_REREAD_MAX_RETRIES &&
> +		     remaining > 0; retry++) {
> +			struct bperf_cgrp_runtime *tmp;
> +			bool any_odd = false, any_even = false;
> +			int slot, err;
> +
> +			for (slot = 0; slot < nr_possible; slot++) {
> +				if (pending[slot] && (rt_prev[slot].seq & 1)) {
> +					any_odd = true;
> +					break;
> +				}
> +			}
> +
> +			if (any_odd) {
> +				err = bpf_map_lookup_elem(runtime_map_fd,
> +							  &cgrp_idx, rt_prev);
> +				if (err)
> +					return err;
> +				for (slot = 0; slot < nr_possible; slot++) {
> +					if (pending[slot] &&
> +					    !(rt_prev[slot].seq & 1)) {
> +						any_even = true;
> +						break;
> +					}
> +				}
> +				if (!any_even) {
> +					bperf_cgrp__reread_backoff(retry);
> +					continue;
> +				}
> +			}
> +
> +			__atomic_thread_fence(__ATOMIC_ACQUIRE);
> +			err = bpf_map_lookup_elem(reading_map_fd, &idx, values);
> +			if (err)
> +				return err;
> +			__atomic_thread_fence(__ATOMIC_ACQUIRE);
> +			err = bpf_map_lookup_elem(runtime_map_fd, &cgrp_idx,
> +						  rt_cur);
> +			if (err)
> +				return err;
> +
> +			perf_cpu_map__for_each_cpu(cpu, i, ev->core.cpus) {
> +				slot = bperf_cgrp__cpu_slot(cpu);
> +				if (slot < 0 || !pending[slot])
> +					continue;
> +				if (!bperf_cgrp__rt_consistent(rt_prev, rt_cur,
> +							       slot))
> +					continue;
> +
> +				bperf_cgrp__store_counts(ev, i, &values[slot],
> +							 rt_cur[slot].enabled);
> +				pending[slot] = false;
> +				remaining--;
> +			}
> +
> +			tmp = rt_prev;
> +			rt_prev = rt_cur;
> +			rt_cur = tmp;
> +		}
> +
> +		if (remaining > 0) {
> +			if (!ev->prev_raw_counts)
> +				return -EAGAIN;
> +			perf_cpu_map__for_each_cpu(cpu, i, ev->core.cpus) {
> +				int slot = bperf_cgrp__cpu_slot(cpu);
> +
> +				if (slot < 0 || !pending[slot])
> +					continue;
> +				*perf_counts(ev->counts, i, 0) =
> +					*perf_counts(ev->prev_raw_counts, i, 0);
> +			}
> +		}
> +
> +		if (k + 1 < batch_events)
> +			ev = evsel__next(ev);
> +	}
> +
>  	return 0;
>  }
>  
> @@ -391,9 +651,15 @@ static int bperf_cgrp__read(struct evsel *evsel)
>  {
>  	struct evlist *evlist = evsel->evlist;
>  	int nr_possible;
> +	int num_events = evlist__nr_entries(evlist) / nr_cgroups;
>  	struct perf_counts_values *counts;
> -	struct bpf_perf_event_value *values;
> -	int reading_map_fd, err = 0;
> +	struct bperf_cgroup_val *values = NULL;
> +	struct bperf_cgrp_runtime *rt_start = NULL, *rt_end = NULL;
> +	bool *dirty_cpus = NULL, *pending = NULL;
> +	struct evsel *batch_first = NULL;
> +	int batch_count = 0;
> +	bool live, reading_set = false;
> +	int reading_map_fd, runtime_map_fd, err = 0;
>  
>  	if (evsel->core.idx)
>  		return 0;
> @@ -403,19 +669,66 @@ static int bperf_cgrp__read(struct evsel *evsel)
>  	if (!bperf_possible_cpus || nr_possible <= 0)
>  		return -EINVAL;
>  
> -	bperf_cgrp__sync_counters(evsel->evlist);
> +	live = __atomic_load_n(&skel->bss->enabled, __ATOMIC_ACQUIRE) != 0;
>  
>  	values = calloc(nr_possible, sizeof(*values));
> -	if (values == NULL)
> -		return -ENOMEM;
> +	rt_start = calloc(nr_possible, sizeof(*rt_start));
> +	if (live) {
> +		rt_end = calloc(nr_possible, sizeof(*rt_end));
> +		dirty_cpus = calloc(nr_possible, sizeof(*dirty_cpus));
> +		pending = calloc(nr_possible, sizeof(*pending));
> +	}
> +	if (!values || !rt_start ||
> +	    (live && (!rt_end || !dirty_cpus || !pending))) {
> +		err = -ENOMEM;
> +		goto out;
> +	}
> +
> +	/*
> +	 * In interval mode (perf stat -I), enabled remains non-zero during
> +	 * bperf_cgrp__read(). Signal on_cgrp_switch() to bracket cgroup
> +	 * updates with cgrp_runtime.seq atomics before syncing all CPUs;
> +	 * bperf_cgrp__sync_counters() runs trigger_read on every CPU once so
> +	 * any prior unlocked switch has completed without repeating per-CPU
> +	 * IPIs for every cgroup. Keep reading toggled only at read start/end so
> +	 * its cacheline stays shared across CPUs during interval reads. If
> +	 * BPF_PROG_TEST_RUN fails (e.g. CONFIG_NET=n), wait briefly for
> +	 * in-flight IRQ-disabled switches to complete before reading maps.
> +	 */
> +	if (live) {
> +		__atomic_store_n(&skel->bss->reading, 1, __ATOMIC_RELEASE);
> +		reading_set = true;
> +	}
> +
> +	if (bperf_cgrp__sync_counters(evsel->evlist))
> +		bperf_cgrp__sleep_us(2000);
>  
>  	reading_map_fd = bpf_map__fd(skel->maps.cgrp_readings);
> +	runtime_map_fd = bpf_map__fd(skel->maps.cgrp_runtime);
>  
>  	evlist__for_each_entry(evlist, evsel) {
>  		__u32 idx = evsel->core.idx;
> +		__u32 cgrp_idx = idx / num_events;
> +		int ev_in_cgrp = idx % num_events;
>  		unsigned int i;
>  		struct perf_cpu cpu;
>  
> +		if (ev_in_cgrp == 0) {
> +			batch_first = evsel;
> +			batch_count = 0;
> +			err = bpf_map_lookup_elem(runtime_map_fd, &cgrp_idx,
> +						  rt_start);
> +			if (err) {
> +				pr_err("bpf runtime lookup failed: cgrp_idx=%u, cgrp=%s\n",
> +				       cgrp_idx, evsel->cgrp->name);
> +				goto out;
> +			}
> +			if (live)
> +				__atomic_thread_fence(__ATOMIC_ACQUIRE);
> +		} else if (!batch_first) {
> +			batch_first = evsel;
> +		}
> +
>  		err = bpf_map_lookup_elem(reading_map_fd, &idx, values);
>  		if (err) {
>  			pr_err("bpf map lookup failed: idx=%u, event=%s, cgrp=%s\n",
> @@ -424,19 +737,100 @@ static int bperf_cgrp__read(struct evsel *evsel)
>  		}
>  
>  		perf_cpu_map__for_each_cpu(cpu, i, evsel->core.cpus) {
> -			int slot = bperf_cgrp__cpu_slot(cpu);
> +			int slot;
> +
> +			if (!evsel->supported) {
> +				counts = perf_counts(evsel->counts, i, 0);
> +				counts->val = 0;
> +				counts->ena = 0;
> +				counts->run = 0;
> +				continue;
> +			}
>  
> +			slot = bperf_cgrp__cpu_slot(cpu);
>  			if (slot < 0)
>  				continue;
>  
> -			counts = perf_counts(evsel->counts, i, 0);
> -			counts->val = values[slot].counter;
> -			counts->ena = values[slot].enabled;
> -			counts->run = values[slot].running;
> +			bperf_cgrp__store_counts(evsel, i, &values[slot],
> +						 rt_start[slot].enabled);
> +		}
> +
> +		batch_count++;
> +
> +		/*
> +		 * Verify runtime seq stayed even and unchanged across each
> +		 * batch of up to BPERF_CGRP_SEQ_BATCH events. In interval mode
> +		 * (perf stat -I), batching keeps the consistency window narrow
> +		 * for large event sets and limits dirty re-reads to only the
> +		 * affected batch.
> +		 */
> +		if (live && (batch_count == BPERF_CGRP_SEQ_BATCH ||
> +			     ev_in_cgrp + 1 == num_events)) {
> +			bool any_dirty = false;
> +			int slot;
> +
> +			__atomic_thread_fence(__ATOMIC_ACQUIRE);
> +			err = bpf_map_lookup_elem(runtime_map_fd, &cgrp_idx,
> +						  rt_end);
> +			if (err) {
> +				pr_err("bpf runtime lookup failed: cgrp_idx=%u, cgrp=%s\n",
> +				       cgrp_idx, evsel->cgrp->name);
> +				goto out;
> +			}
> +
> +			for (slot = 0; slot < nr_possible; slot++) {
> +				dirty_cpus[slot] = !bperf_cgrp__rt_consistent(rt_start,
> +									      rt_end,
> +									      slot);
> +				if (dirty_cpus[slot])
> +					any_dirty = true;
> +			}
> +
> +			if (any_dirty) {
> +				err = bperf_cgrp__reread_dirty(reading_map_fd,
> +							       runtime_map_fd,
> +							       batch_first,
> +							       batch_count,
> +							       cgrp_idx,
> +							       nr_possible,
> +							       values, rt_end,
> +							       rt_start,
> +							       dirty_cpus,
> +							       pending);
> +				if (err)
> +					goto out;
> +				if (ev_in_cgrp + 1 < num_events) {
> +					err = bpf_map_lookup_elem(runtime_map_fd,
> +								  &cgrp_idx,
> +								  rt_start);
> +					if (err) {
> +						pr_err("bpf runtime lookup failed: cgrp_idx=%u, cgrp=%s\n",
> +						       cgrp_idx,
> +						       evsel->cgrp->name);
> +						goto out;
> +					}
> +					__atomic_thread_fence(__ATOMIC_ACQUIRE);
> +				}
> +			} else if (ev_in_cgrp + 1 < num_events) {
> +				struct bperf_cgrp_runtime *tmp = rt_start;
> +
> +				rt_start = rt_end;
> +				rt_end = tmp;
> +				__atomic_thread_fence(__ATOMIC_ACQUIRE);
> +			}
> +
> +			batch_first = NULL;
> +			batch_count = 0;
>  		}
>  	}
>  
>  out:
> +	if (reading_set)
> +		__atomic_store_n(&skel->bss->reading, 0, __ATOMIC_RELEASE);
> +	free(pending);
> +	free(dirty_cpus);
> +	free(rt_end);
> +	free(rt_start);
>  	free(values);
>  	return err;
>  }
> diff --git a/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c b/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c
> index 8140c0e8c882..7c1e63d19eb9 100644
> --- a/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c
> +++ b/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c
> @@ -7,6 +7,10 @@
>  #include <bpf/bpf_tracing.h>
>  #include <bpf/bpf_core_read.h>
>  
> +#ifndef __aligned
> +#define __aligned(x) __attribute__((aligned(x)))
> +#endif
> +
>  // NOTE: many of map and global data will be modified before loading
>  //       from the userspace (perf tool) using the skeleton helpers.
>  
> @@ -47,9 +51,25 @@ struct {
>  
>  /**
>   * struct bperf_cpu_state - Per-CPU scratch state for cgroup switches.
> - * @anc: Monitored ancestor cgroups for the current cgroup switch.
> + * @delta_ena: Reference enabled-time delta for the current pass (may be
> + *             populated mid-pass if @ref_idx self-heals).
> + * @ref_idx:   Event index used as this CPU's reference enabled-time clock.
> + * @seeded:    Non-zero once at least one valid event has seeded prev_readings
> + *             on this CPU.
> + * @ref_valid: Non-zero once @ref_idx holds a valid non-pinned reference event.
> + * @ref_ok:         Non-zero if @ref_idx was readable in the current pass
> + *                  (otherwise healed to the first readable non-pinned event).
> + * @ref_excl_guest: exclude_guest flag of @ref_idx when mixed exclude_guest
> + *                  events are present.
> + * @anc:            Monitored ancestor cgroups for the current cgroup switch.
>   */
>  struct bperf_cpu_state {
> +	__u64 delta_ena;
> +	__u32 ref_idx;
> +	__u8 seeded;
> +	__u8 ref_valid;
> +	__u8 ref_ok;
> +	__u8 ref_excl_guest;
>  	struct bperf_cgrp_ancestors anc;
>  };
>  
> @@ -61,12 +81,21 @@ struct {
>  	__uint(max_entries, 1);
>  } cpu_state SEC(".maps");
>  
> +/* per-cgroup enabled runtime and seqlock (updated O(depth) per switch) */
> +struct {
> +	__uint(type, BPF_MAP_TYPE_PERCPU_ARRAY);
> +	__uint(key_size, sizeof(__u32));
> +	__uint(value_size, sizeof(struct bperf_cgrp_runtime));
> +	__uint(max_entries, 1);
> +} cgrp_runtime SEC(".maps");
> +
>  // aggregated event values for each cgroup (per-cpu)
>  // will be read from the user-space
>  struct {
>  	__uint(type, BPF_MAP_TYPE_PERCPU_ARRAY);
>  	__uint(key_size, sizeof(__u32));
> -	__uint(value_size, sizeof(struct bpf_perf_event_value));
> +	__uint(value_size, sizeof(struct bperf_cgroup_val));
> +	__uint(max_entries, 1);
>  } cgrp_readings SEC(".maps");
>  
>  /* new kernel cgroup definition */
> @@ -84,9 +113,50 @@ struct cgroup___old {
>  const volatile __u32 num_events = 1;
>  const volatile __u32 cgrp_cache_mask;
>  const volatile int use_cgroup_v2 = 0;
> +/* Bitmask of pinned events and pinned group siblings (set before load). */
> +const volatile __u64 pinned_mask[BPERF_CGROUP__MASK_WORDS];
>  
> -int enabled = 0;
> +int enabled __aligned(64);
>  int perf_subsys_id = -1;
> +/*
> + * Set to 1 while userspace reads cgroup maps in live interval mode (perf stat
> + * -I) so on_cgrp_switch() brackets updates with cgrp_runtime.seq atomics.
> + * Placed on its own cacheline away from enabled and event_cfg to avoid false
> + * sharing and toggled only at read start/end so the line stays shared during
> + * interval reads.
> + */
> +int reading __aligned(64);
> +
> +/*
> + * Per-event exclude_guest configuration populated once after opening leader
> + * perf_events (because evsel__open_per_cpu() can adjust attr.exclude_guest
> + * per PMU) and before attaching on_cgrp_switch.
> + */
> +struct {
> +	__u64 excl_guest_mask[BPERF_CGROUP__MASK_WORDS];
> +	__u8 has_mixed_excl_guest;
> +	__u8 prefer_excl_guest;
> +} event_cfg __aligned(64);
> +
> +static __always_inline bool is_pinned_event(__u32 idx)
> +{
> +	__u32 word = idx >> 6;
> +
> +	barrier_var(word);
> +	if (word >= BPERF_CGROUP__MASK_WORDS)
> +		return false;
> +	return (pinned_mask[word] & (1ULL << (idx & 63))) != 0;
> +}
> +
> +static __always_inline __u8 is_excl_guest_event(__u32 idx)
> +{
> +	__u32 word = idx >> 6;
> +
> +	barrier_var(word);
> +	if (word >= BPERF_CGROUP__MASK_WORDS)
> +		return 0;
> +	return (event_cfg.excl_guest_mask[word] & (1ULL << (idx & 63))) != 0;
> +}
>  
>  /* Keep out-of-line so compilers do not hoist CO-RE relocations out of loops. */
>  static __noinline __u64 get_cgroup_v1_ancestor_id(struct cgroup *cgrp, int level)
> @@ -313,52 +383,216 @@ static __noinline __u32 get_cgroup_ancestors(struct bperf_cgrp_ancestors *out,
>  	}
>  }
>  
> +/*
> + * Open a per-cgroup seqlock write section before updating cgrp_readings when
> + * userspace is actively reading during interval mode (reading != 0).
> + */
>  static __always_inline void
> -process_event(struct bperf_cpu_state *state, __u32 cgrp_cnt,
> -	      __u32 base, __u32 idx)
> +begin_cgrp_runtime(struct bperf_cpu_state *state, __u32 cgrp_cnt)
>  {
> -	struct bpf_perf_event_value val, delta, *prev_val, *cgrp_val;
> -	__u32 c, key, cgrp;
> -	long err;
> +	__u32 c;
>  
> -	if (idx >= BPERF_CGROUP__MAX_EVENTS)
> -		return;
> +	for (c = 0; c < BPERF_CGROUP__MAX_LEVELS; c++) {
> +		struct bperf_cgrp_runtime *rt;
> +		__u32 cgrp;
> +
> +		barrier_var(c);
> +		if (c >= cgrp_cnt)
> +			break;
> +
> +		cgrp = state->anc.idx[c];
> +		rt = bpf_map_lookup_elem(&cgrp_runtime, &cgrp);
> +		if (rt) {
> +			/* Full barrier orders seq (odd) before cgrp_readings */
> +			__u64 seq = __sync_fetch_and_add(&rt->seq, 1);
> +
> +			barrier_var(seq);
> +		}
> +	}
> +}
> +
> +/*
> + * Accumulate enabled runtime once per monitored ancestor (O(depth)) and close
> + * the seqlock write section if begin_cgrp_runtime() opened it.
> + */
> +static __always_inline void
> +end_cgrp_runtime(struct bperf_cpu_state *state, __u32 cgrp_cnt,
> +		 __u64 d_ena, int do_seq)
> +{
> +	__u32 c;
> +
> +	for (c = 0; c < BPERF_CGROUP__MAX_LEVELS; c++) {
> +		struct bperf_cgrp_runtime *rt;
> +		__u32 cgrp;
> +
> +		barrier_var(c);
> +		if (c >= cgrp_cnt)
> +			break;
> +
> +		cgrp = state->anc.idx[c];
> +		rt = bpf_map_lookup_elem(&cgrp_runtime, &cgrp);
> +		if (rt) {
> +			if (d_ena)
> +				rt->enabled += d_ena;
> +			if (do_seq) {
> +				/* Full barrier orders updates before seq (even) */
> +				__u64 seq = __sync_fetch_and_add(&rt->seq, 1);
> +
> +				barrier_var(seq);
> +			}
> +		}
> +	}
> +}
> +
> +static __always_inline void
> +process_event_val(struct bperf_cpu_state *state, __u32 cgrp_cnt,
> +		  __u32 idx, const struct bpf_perf_event_value *val)
> +{
> +	struct bpf_perf_event_value *prev_val;
> +	__u64 delta_cnt, delta_run;
> +	__u64 eff_delta_ena = 0;
> +	__s64 ena_adj = 0;
> +	bool pinned;
> +	__u32 key = idx;
> +	__u32 c;
>  
> -	/* this is per-cpu array for diff */
> -	key = idx;
>  	prev_val = bpf_map_lookup_elem(&prev_readings, &key);
>  	if (!prev_val)
>  		return;
>  
> -	/* read from global perf_event array */
> -	err = bpf_perf_event_read_value(&events, base + idx, &val, sizeof(val));
> -	if (err)
> +	pinned = is_pinned_event(idx);
> +
> +	if (cgrp_cnt == 0) {
> +		prev_val->counter = val->counter;
> +		prev_val->running = val->running;
> +		if (val->enabled > prev_val->enabled)
> +			prev_val->enabled = val->enabled;
> +		state->seeded = 1;
> +		if (!pinned) {
> +			__u8 ev_excl_guest = event_cfg.has_mixed_excl_guest ?
> +					     is_excl_guest_event(idx) : 0;
> +
> +			if (!state->ref_valid ||
> +			    (event_cfg.has_mixed_excl_guest &&
> +			     state->ref_excl_guest != event_cfg.prefer_excl_guest &&
> +			     ev_excl_guest == event_cfg.prefer_excl_guest)) {
> +				state->ref_idx = idx;
> +				state->ref_excl_guest = ev_excl_guest;
> +				state->ref_valid = 1;
> +			}
> +		}
>  		return;
> +	}
> +
> +	delta_cnt = val->counter - prev_val->counter;
> +	delta_run = val->running - prev_val->running;
> +
> +	if (pinned) {
> +		/*
> +		 * Pinned events and their group siblings are never multiplexed
> +		 * (userspace sets ena = run), so skip cgrp_readings whenever
> +		 * counter and running are unchanged and never write ena_adj.
> +		 */
> +		if (delta_run == 0 && delta_cnt == 0)
> +			return;
> +	} else {
> +		__s64 delta_ena_ev = (__s64)(val->enabled - prev_val->enabled);
> +		__u8 ev_excl_guest = event_cfg.has_mixed_excl_guest ?
> +				     is_excl_guest_event(idx) : 0;
> +		bool diff_guest;
> +		__u64 delta_ena;
> +
> +		if (!state->ref_ok) {
> +			state->ref_idx = idx;
> +			state->ref_excl_guest = ev_excl_guest;
> +			state->ref_valid = 1;
> +			state->ref_ok = 1;
> +			state->delta_ena = delta_ena_ev > 0 ?
> +					   (__u64)delta_ena_ev : 0;
> +		}
> +		delta_ena = state->delta_ena;
> +		diff_guest = event_cfg.has_mixed_excl_guest &&
> +			     ev_excl_guest != state->ref_excl_guest;
> +
> +		if (delta_run == 0 && delta_cnt == 0) {
> +			if (!diff_guest) {
> +				/*
> +				 * Inactive events sharing ref_idx's
> +				 * exclude_guest clock domain skip cgrp_readings
> +				 * updates and inherit cgrp_runtime.enabled.
> +				 * Advance prev_val->enabled by delta_ena to
> +				 * track accounted enabled time without
> +				 * cumulative drift; if accounted time already
> +				 * reached val->enabled while delta_ena > 0
> +				 * (e.g., a coarse clock tick or loop-offset
> +				 * overshoot from a prior pass), continue once
> +				 * with eff_delta_ena = 0 to cancel delta_ena
> +				 * via ena_adj without decreasing cumulative
> +				 * enabled time.
> +				 */
> +				if (delta_ena_ev > 0 || !delta_ena) {
> +					prev_val->enabled += delta_ena;
> +					return;
> +				}
> +			} else if (delta_ena_ev == (__s64)delta_ena) {
> +				prev_val->enabled += delta_ena;
> +				return;
> +			}
> +		}
>  
> -	if (cgrp_cnt) {
> -		delta.counter = val.counter - prev_val->counter;
> -		delta.enabled = val.enabled - prev_val->enabled;
> -		delta.running = val.running - prev_val->running;
> +		/*
> +		 * Keep cumulative (cgrp_runtime.enabled + ena_adj) monotonic
> +		 * and >= running on every switch so perf stat -I interval
> +		 * deltas never underflow, advancing prev_val->enabled by the
> +		 * exact enabled time credited to this cgroup.
> +		 */
> +		eff_delta_ena = delta_ena_ev > 0 ? (__u64)delta_ena_ev : 0;
> +		if (eff_delta_ena < delta_run)
> +			eff_delta_ena = delta_run;
> +		ena_adj = (__s64)eff_delta_ena - (__s64)delta_ena;
> +	}
>  
> -		for (c = 0; c < BPERF_CGROUP__MAX_LEVELS; c++) {
> -			barrier_var(c);
> -			if (c >= cgrp_cnt)
> -				break;
> +	for (c = 0; c < BPERF_CGROUP__MAX_LEVELS; c++) {
> +		struct bperf_cgroup_val *cgrp_val;
>  
> -			cgrp = state->anc.idx[c];
> +		barrier_var(c);
> +		if (c >= cgrp_cnt)
> +			break;
>  
> -			/* aggregate the result by cgroup */
> -			key = cgrp * num_events + idx;
> -			cgrp_val = bpf_map_lookup_elem(&cgrp_readings, &key);
> -			if (cgrp_val) {
> -				cgrp_val->counter += delta.counter;
> -				cgrp_val->enabled += delta.enabled;
> -				cgrp_val->running += delta.running;
> -			}
> +		key = state->anc.idx[c] * num_events + idx;
> +		cgrp_val = bpf_map_lookup_elem(&cgrp_readings, &key);
> +		if (cgrp_val) {
> +			cgrp_val->counter += delta_cnt;
> +			cgrp_val->running += delta_run;
> +			if (ena_adj)
> +				cgrp_val->ena_adj += ena_adj;
>  		}
>  	}
>  
> -	*prev_val = val;
> +	prev_val->counter = val->counter;
> +	prev_val->running = val->running;
> +	if (pinned)
> +		prev_val->enabled = val->enabled;
> +	else
> +		prev_val->enabled += eff_delta_ena;
> +}
> +
> +static __always_inline void
> +process_event(struct bperf_cpu_state *state, __u32 cgrp_cnt,
> +	      __u32 base, __u32 idx)
> +{
> +	struct bpf_perf_event_value val;
> +	long err;
> +
> +	if (idx >= BPERF_CGROUP__MAX_EVENTS)
> +		return;
> +
> +	/* read from global perf_event array */
> +	err = bpf_perf_event_read_value(&events, base + idx, &val, sizeof(val));
> +	if (err)
> +		return;
> +
> +	process_event_val(state, cgrp_cnt, idx, &val);
>  }
>  
>  /*
> @@ -388,26 +622,75 @@ static __always_inline int bperf_cgroup_count(bool allow_insert)
>  	__u32 cpu = bpf_get_smp_processor_id();
>  	__u32 base = cpu * num_events;
>  	struct bperf_cpu_state *state;
> +	struct bpf_perf_event_value ref_val;
>  	__u32 cgrp_cnt = 0;
> +	__u32 ref_idx = BPERF_CGROUP__MAX_EVENTS;
> +	int do_seq;
> +	bool have_ref = false;
>  
>  	state = bpf_map_lookup_elem(&cpu_state, &zero);
>  	if (!state)
>  		return 0;
>  
> -	if (enabled) {
> +	if (enabled && state->seeded) {
>  		cgrp_cnt = get_cgroup_ancestors(&state->anc, allow_insert);
>  		if (cgrp_cnt > BPERF_CGROUP__MAX_LEVELS)
>  			cgrp_cnt = BPERF_CGROUP__MAX_LEVELS;
>  	}
>  	state->anc.cnt = cgrp_cnt;
> +	state->delta_ena = 0;
> +	state->ref_ok = 0;
> +
> +	/*
> +	 * Read this CPU's non-pinned reference perf_event first to obtain the
> +	 * shared enabled-time delta in perf_clock() without an extra ktime
> +	 * call, automatically excluding CPU offline/hotplug gaps.
> +	 */
> +	if (state->seeded && state->ref_valid) {
> +		__u32 ridx = state->ref_idx;
> +
> +		barrier_var(ridx);
> +		if (ridx < BPERF_CGROUP__MAX_EVENTS && ridx < num_events) {
> +			struct bpf_perf_event_value *prev_ref;
> +
> +			prev_ref = bpf_map_lookup_elem(&prev_readings, &ridx);
> +			if (prev_ref &&
> +			    !bpf_perf_event_read_value(&events, base + ridx,
> +						       &ref_val,
> +						       sizeof(ref_val))) {
> +				__u64 prev_ena = prev_ref->enabled;
> +
> +				state->delta_ena = ref_val.enabled > prev_ena ?
> +						   ref_val.enabled - prev_ena : 0;
> +				ref_idx = ridx;
> +				have_ref = true;
> +				state->ref_ok = 1;
> +			}
> +		}
> +	}
> +
> +	/* Snapshot once so begin/end seqlock increments always stay paired. */
> +	do_seq = (cgrp_cnt && reading) ? 1 : 0;
> +	barrier_var(do_seq);
> +
> +	if (do_seq)
> +		begin_cgrp_runtime(state, cgrp_cnt);
> +
> +	if (have_ref)
> +		process_event_val(state, cgrp_cnt, ref_idx, &ref_val);
>  
>  	for ( ; idx < BPERF_CGROUP__MAX_EVENTS; idx++) {
>  		barrier_var(idx);
>  		if (idx == num_events)
>  			break;
> +		if (idx == ref_idx)
> +			continue;
>  
>  		bperf_process_event_legacy(state, base, idx);
>  	}
> +
> +	if (cgrp_cnt && (state->delta_ena || do_seq))
> +		end_cgrp_runtime(state, cgrp_cnt, state->delta_ena, do_seq);
>  	return 0;
>  }
>  
> diff --git a/tools/perf/util/bpf_skel/bperf_cgroup.h b/tools/perf/util/bpf_skel/bperf_cgroup.h
> index 34c8bd3d2a4b..d500077e9188 100644
> --- a/tools/perf/util/bpf_skel/bperf_cgroup.h
> +++ b/tools/perf/util/bpf_skel/bperf_cgroup.h
> @@ -11,6 +11,8 @@
>  #define BPERF_CGROUP__MAX_LEVELS  10
>  // max events per cgroup: arbitrary
>  #define BPERF_CGROUP__MAX_EVENTS  128
> +/* 64-bit words needed for per-event bitmaps */
> +#define BPERF_CGROUP__MASK_WORDS  ((BPERF_CGROUP__MAX_EVENTS + 63) / 64)
>  
>  /**
>   * struct bperf_cgrp_ancestors - Cached monitored ancestor cgroups for a leaf.
> @@ -44,4 +46,31 @@ struct bperf_cgrp_cache_set {
>  	__u32 pad;
>  };
>  
> +/**
> + * struct bperf_cgroup_val - Per-cgroup per-event counter reading.
> + * @counter: Accumulated event counter value for this (cgroup, event, cpu).
> + * @running: Accumulated event running time in nanoseconds.
> + * @ena_adj: Signed delta between this event's enabled time and the shared
> + *           cgrp_runtime.enabled on active switches (and inactive switches when
> + *           exclude_guest differs from the CPU's reference event), keeping
> + *           per-event enabled time exact without touching matching inactive
> + *           events in cgrp_readings.
> + */
> +struct bperf_cgroup_val {
> +	__u64 counter;
> +	__u64 running;
> +	__s64 ena_adj;
> +};
> +
> +/**
> + * struct bperf_cgrp_runtime - Per-cgroup enabled runtime and reader seqlock.
> + * @enabled: Accumulated cgroup enabled time in nanoseconds on this CPU.
> + * @seq:     Seqlock counter (odd while a switch is updating this cgroup's
> + *           events during a live interval read; even when quiescent).
> + */
> +struct bperf_cgrp_runtime {
> +	__u64 enabled;
> +	__u64 seq;
> +};
> +
>  #endif /* __BPERF_CGROUP_H */
> -- 
> 2.98.0.rc1.278.g4ba0cf19fe-goog
> 
