Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797294018;
	b=0bg2rtsoQ8ZbJpx8ngul9rFdY6YdyOdTwmx5jlf59EaAE1en+r3SpQGo2JNmcsazlf+j
	 zKtmIBq1ZfRHGYxsM623udSsu7Dlj2TK/a3jYHxqDLH+Yomci3sEsnTA3Iq/gAPymimLM
	 X+mb3pDNhcp9WS3ygtxCyM4UGjhwWJqF12WcJ5sjoYfQwiktMFKFZGjglkNjm9DYEd36r
	 rUd+PWZ23uIZfVBjg/kFjSydxjzNCWXYIM0UNdWo8H9tRiQG6mxnOTNhK4TPhxt/6ZwMr
	 6pOyCQtHsTcQYr0mR7lO2CDiESArBMaDWbzEkgRbjf3n7COfvWNa0GEwRvre7a3ipPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797294018;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ubIELh5DKEeJ5REe/w23wIBJ1OycTFdrOC5OKlIRAYU=;
	b=rkDSm6z73CFWAc79aHzSFV1GPKnRjKMOqAb0RD6KgiKQdROI0epcx3KIDVH/Df3IkZua
	 Qzpv5Ha1CYgX7Wt5D/Oty7ErPhnDLJHaPjla2qbTZdrrdNLUbViYFxBMuC5bwQjX1ekST
	 /CDSqNelgX7WN34EqwOxq4kyyiZDIPiC4sNOBrzGC5GYx6nmjQi+gjEs95f+fmfauCdjN
	 RmONzswqpMpzWPHtKScgO/70XIFIr6BLZyetc4RJRqR4zAkuwGZvspcQM2/P5Iiy9zVVl
	 XN1y71bY1qfDqEchMVBRyqqPGCHswlL6KVBm1VFheggNNbe+5gKllCV+wg8XzF9imbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BDjxmHvO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 704C8606A324
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 00:20:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BDjxmHvO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D34B1F00936;
	Tue, 15 Dec 2026 00:20:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797294018;
	bh=ubIELh5DKEeJ5REe/w23wIBJ1OycTFdrOC5OKlIRAYU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=BDjxmHvOYVAcd8cLO64L9AtbF4+sqFGE/mwMvAXcTZ7zDcMwAtfpwiKsIBB7RYYD3
	 LgCesBedr+bLl7sRQN0Dulm3f7CU8BbrjnsiCl0tb+KrVTf/BhQqimeuiDTBS2hcb/
	 drLXe2f/9L7sXn0zGZs+uojHTS3QHroez7Dvk+g6NJdbw/Hc/az2nKFB0qY7OSGXGJ
	 vO07n1A6VZqqdorDm3BKCXm90MWu7EmLftur2iFOU7S51Fgv7iDwISjUCu3tmSDPq7
	 f/0ZO2Q/gdu7byp544M+XoanKmHFiX+5NQlhjsJmQk9sKY/HWV8zW6mfBFu2fVKvaD
	 rhVb/pRlB9VYg==
Message-ID: <sashiko-outbox-269693@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/4] perf tool_pmu: Add memory events
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261214235702.2992429-2-irogers@google.com>
References: <20261214235702.2992429-1-irogers@google.com>
 <20261214235702.2992429-2-irogers@google.com>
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
Date: Tue, 15 Dec 2026 00:20:17 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [Medium] perf stat: wait4 ru_maxrss fallback for memory_rss is
  poisoned by perf RSS
- [Medium] perf tool_pmu: interval --summary sums instantaneous memory
  gauges
- [Medium] perf tool_pmu: hoisted sample_period check makes unwind test
  vacuous
- [Medium] perf tool_pmu: open_memory_pid_dir() fails when thread leader
  exited
- [Medium] perf tool_pmu: memory TTL cache stores read_start and
  self-expires slow scans
- [Low] perf tool_pmu: read_pid_memory_event() err_invalidate allows
  stale reuse
- [Low] perf tool_pmu: unchecked NULL from procfs__mountpoint() in
  memory/stat opens
- [Low] perf tool_pmu: unchecked u64 sum can wrap system-wide
  memory_size
- [Low] perf tool_pmu: tool_pmu__memory_cache_end() frees
  pid_smaps_cache every tick
- [Low] perf tool_pmu: uncached per-PID statm reads and redundant
  lseek() syscalls
--

commit 413c20be4f4e1c833e5343ef0bcd86fb25393e08
Author: Ian Rogers <irogers@google.com>

perf tool_pmu: Add memory events

This commit adds 26 tool PMU memory events backed by /proc/<pid>/statm and
/proc/<pid>/smaps_rollup for per-process and system-wide counting, along
with per-PID and system-wide read caching and a wait4() ru_maxrss fallback
for memory_rss when a forked workload exits before counter read time.

> diff --git a/tools/perf/builtin-stat.c b/tools/perf/builtin-stat.c
> index 2647878b87114..34d5b1a7ca36a 100644
> --- a/tools/perf/builtin-stat.c
> +++ b/tools/perf/builtin-stat.c

[ ... ]

> @@ -299,10 +302,15 @@ static int read_single_counter(struct evsel *counte=
r, int cpu_map_idx, int threa
> =20
>  		if (evsel__tool_event(counter) =3D=3D TOOL_PMU__EVENT_USER_TIME)
>  			val =3D ru_stats.ru_utime_usec_stat.mean;
> -		else
> +		else if (evsel__tool_event(counter) =3D=3D TOOL_PMU__EVENT_SYSTEM_TIME)
>  			val =3D ru_stats.ru_stime_usec_stat.mean;
> +		else
> +			val =3D (u64)stat_config.ru_data.ru_maxrss * 1024ULL;

[Severity: Medium]
Can wait4() ru_maxrss report perf's own RSS instead of the workload's?

evlist__prepare_workload() spawns workloads with fork() followed by
execvp().  During fork(), dup_mm() initializes the child's pre-exec
mm->hiwater_rss to perf's own RSS, and exec_mm_put_old() merges that into
current->signal->maxrss during execve().  Because signal->maxrss is never
reset across execve(), any workload whose peak RSS is smaller than perf's
own footprint will have memory_rss floored at perf's pre-exec RSS (and
ru_maxrss also folds in peak RSS of waited-for descendants).

> diff --git a/tools/perf/util/tool_pmu.c b/tools/perf/util/tool_pmu.c
> index d2f7591747d94..ea4edb6864763 100644
> --- a/tools/perf/util/tool_pmu.c
> +++ b/tools/perf/util/tool_pmu.c

[ ... ]

> +void tool_pmu__memory_cache_end(void)
> +{
> +	pthread_mutex_lock(&pid_smaps_cache.lock);
> +	if (pid_smaps_cache.batch_depth > 0 && --pid_smaps_cache.batch_depth =
=3D=3D 0) {
> +		pid_smaps_cache.gen++;
> +		free(pid_smaps_cache.entries);
> +		pid_smaps_cache.entries =3D NULL;
> +		pid_smaps_cache.cap =3D 0;
> +		pid_smaps_cache.count =3D 0;
> +	}
> +	pthread_mutex_unlock(&pid_smaps_cache.lock);

[Severity: Low]
Does freeing pid_smaps_cache.entries here defeat the in-place table reuse
in tool_pmu__memory_cache_begin()?

read_tool_counters() brackets every perf stat -I interval tick with
tool_pmu__memory_cache_begin() and tool_pmu__memory_cache_end().  Freeing
entries and resetting cap to 0 on every tick forces repeated calloc(),
rehashes, and mmap/munmap churn when monitoring many processes, even though
tool_pmu__memory_cache_begin() already zeroes the table in place and
pid_smaps_cache__exit() frees it at exit.

[ ... ]

> +static int read_pid_memory_event(int dir_fd, enum tool_pmu_event ev, u64=
 *val)
> +{

[ ... ]

> +	if (tool_pmu__is_statm_event(ev)) {
> +		fd =3D openat(dir_fd, "statm", O_RDONLY);
> +		if (fd < 0)
> +			return -errno;
> +		ret =3D read_statm_all(fd, vals, &present_mask);
> +		close(fd);
> +		if (ret)
> +			return ret;
> +		*val =3D vals[idx];
> +		return 0;
> +	}

[Severity: Low]
Should per-process statm reads also be cached like sys_statm_cache and
pid_smaps_cache?

read_statm_all() parses all four statm events (memory_size, memory_rss,
memory_data, memory_text), but this path discards the other three and
repeats openat/read/close up to four times per PID, which can also produce
inconsistent cross-event snapshots within a single batch.

Separately, both read_statm_all() and read_smaps_rollup_all() call
lseek(fd, 0, SEEK_SET) even though every caller passes a freshly opened
descriptor already at offset 0.

[ ... ]

> +		if (e && (!e->present_mask || read_start >=3D e->time_ns)) {
> +			e->dev =3D st.st_dev;
> +			e->ino =3D st.st_ino;
> +			e->time_ns =3D read_start;
> +			memcpy(e->vals, vals, sizeof(vals));
> +			e->present_mask =3D present_mask;
> +			e->seen_mask =3D ev_bit;
> +			e->occupied =3D true;
> +		}

[ ... ]

> +err_invalidate:
> +	pthread_mutex_lock(&pid_smaps_cache.lock);
> +	if (pid_smaps_cache.gen =3D=3D gen_before) {
> +		e =3D pid_smaps_cache__find(&pid_smaps_cache, st.st_dev, st.st_ino);
> +		if (e && e->present_mask && read_start >=3D e->time_ns)
> +			e->present_mask =3D 0;
> +	}
> +	pthread_mutex_unlock(&pid_smaps_cache.lock);
> +	return ret;

[Severity: Low]
Can an older concurrent read resurrect a cache entry that err_invalidate
just cleared?

Because err_invalidate clears e->present_mask without advancing e->time_ns
to read_start, and the writeback path skips the timestamp check whenever
!e->present_mask is true, two concurrent callers on the same dir_fd can
interleave as follows:

CPU0 (read at T2)                 CPU1 (read at T1 < T2)
read_pid_memory_event()           read_pid_memory_event()
                                    read_start =3D T1
                                    read_smaps_rollup_all() -> old vals
  read_start =3D T2
  openat("smaps_rollup") -> err
  lock(&pid_smaps_cache.lock)
  e->present_mask =3D 0
  unlock(&pid_smaps_cache.lock)
                                    lock(&pid_smaps_cache.lock)
                                    !e->present_mask is true
                                    e->present_mask =3D present_mask  <-- s=
tale
                                    unlock(&pid_smaps_cache.lock)

Subsequent reads within the same batch or TTL window would then return
stale pre-exit counts instead of an error.  Advancing e->time_ns to
read_start in err_invalidate and checking (!e->occupied ||
read_start >=3D e->time_ns) on writeback would prevent this.

[ ... ]

> +static int open_memory_pid_dir(enum tool_pmu_event ev, int pid,
> +			       int *seen_tgids, size_t seen_tgids_cap, int *out_fd)
> +{
> +	const char *file =3D "smaps_rollup";
> +	int dir_fd, test_fd, tgid =3D -1;
> +	char buf[PATH_MAX];
> +
> +	*out_fd =3D -1;
> +	snprintf(buf, sizeof(buf), "%s/%d", procfs__mountpoint(), pid);
> +	dir_fd =3D open(buf, O_RDONLY | O_DIRECTORY);

[Severity: Low]
Can procfs__mountpoint() return NULL here?

When procfs is not mounted and PROCFS_PATH is unset, procfs__mountpoint()
returns NULL.  Passing it unchecked to snprintf("%s/...", ...) here, in
evsel__tool_pmu_open_one(), and in open_memory_pid_dir() for tgid is
undefined behavior (formatting a relative "(null)/..." path on glibc/musl),
and tool_pmu__aggregate_memory_event() passes NULL directly to open(),
failing with -EFAULT instead of -ENOENT.

[ ... ]

> +		if (tgid > 0 && tgid !=3D pid) {
> +			int tgid_fd;
> +
> +			snprintf(buf, sizeof(buf), "%s/%d", procfs__mountpoint(), tgid);
> +			tgid_fd =3D open(buf, O_RDONLY | O_DIRECTORY);
> +			if (tgid_fd >=3D 0) {
> +				close(dir_fd);
> +				dir_fd =3D tgid_fd;
> +			}
> +		}
> +	}
> +
> +	if (tool_pmu__is_statm_event(ev))
> +		file =3D "statm";
> +
> +	test_fd =3D openat(dir_fd, file, O_RDONLY);
> +	if (test_fd < 0) {
> +		int err =3D -errno;
> +
> +		if (err =3D=3D -ENOENT && faccessat(dir_fd, "stat", F_OK, 0) < 0)
> +			err =3D -ESRCH;
> +		close(dir_fd);
> +		return err;
> +	}
> +	close(test_fd);

[Severity: Medium]
What happens here when a multi-threaded process's thread-group leader has
exited via pthread_exit() while worker threads are still running?

In that state, /proc/<tgid> remains as a zombie directory with task->mm =3D=
=3D
NULL, while live worker threads under /proc/<tid> still have a valid mm.
Unconditionally replacing dir_fd with tgid_fd causes smaps_rollup_open() to
fail with -ESRCH with no fallback to the worker's dir_fd.  For statm
events, openat() succeeds on the zombie leader, records tgid in seen_tgids
(deduplicating all live workers to -1), and proc_pid_statm() then
permanently reports 0 bytes for the live process.

[ ... ]

>  int evsel__tool_pmu_open(struct evsel *evsel,
>  			 struct perf_thread_map *threads,
>  			 int start_cpu_map_idx, int end_cpu_map_idx)
>  {
>  	enum tool_pmu_event ev =3D evsel__tool_event(evsel);
> -	int pid =3D -1, idx =3D 0, thread =3D 0, nthreads, err =3D 0, old_errno;
> +	enum rlimit_action set_rlimit =3D NO_CHANGE;
> +	int pid =3D -1, idx =3D 0, thread =3D 0, nthreads, err =3D 0;
> +	int *seen_tgids =3D NULL;
> +	size_t seen_tgids_cap =3D 0;
> +
> +	if (evsel->core.attr.sample_period) { /* no sampling */
> +		errno =3D EINVAL;
> +		return -EINVAL;
> +	}

[Severity: Medium]
Does hoisting the sample_period check above the open loop make
test__tool_pmu_incremental_open_unwind() pass vacuously?

In tools/perf/tests/tool_pmu.c, test__tool_pmu_incremental_open_unwind()
opens CPU index 0 of user_time, sets sample_period =3D 1, and calls
evsel__open_per_cpu_and_thread() at CPU index 1 specifically to enter the
loop, jump to out_close, and verify that CPU index 0's descriptor is not
closed or overwritten.  Returning early here bypasses out_close completely.

[ ... ]

> +		for (int i =3D 0; i < NR_MEMORY_EVENTS; i++) {
> +			if (pid_present & (1U << i)) {
> +				totals[i] +=3D pid_vals[i];
> +				total_present |=3D 1U << i;
> +			}
> +		}

[Severity: Low]
Can totals[i] wrap around 64 bits for system-wide memory_size?

On 5-level paging systems (LA57), a single process can reserve up to ~64 PB
of virtual address space with MAP_NORESERVE, so ~257 processes suffice to
overflow a u64 sum and report a wrapped small value.  Saturating at
UINT64_MAX would avoid silent wraparound.

> +	pthread_mutex_lock(&cache->lock);
> +	if (cache->gen =3D=3D gen_before &&
> +	    (!cache->valid || read_start >=3D cache->time_ns)) {
> +		memcpy(cache->vals, totals, sizeof(totals));
> +		cache->present_mask =3D total_present;
> +		cache->seen_mask =3D ev_bit;
> +		cache->time_ns =3D read_start;
> +		cache->valid =3D true;
> +	}
> +	pthread_mutex_unlock(&cache->lock);

[Severity: Medium]
Won't storing read_start in cache->time_ns immediately expire the TTL cache
whenever a /proc scan takes longer than TOOL_PMU_CACHE_TTL_NS (10 ms)?

Non-batched callers such as prepare_metric() in tools/perf/util/python.c
rely on the 10 ms TTL check (now - cache->time_ns <=3D TOOL_PMU_CACHE_TTL_N=
S).
A full /proc/*/smaps_rollup walk (or a large per-PID smaps_rollup read in
read_pid_memory_event()) routinely exceeds 10 ms, so the entry is inserted
already expired and every event repeats the full scan.  Separating the
freshness-ordering timestamp (read_start) from the TTL completion timestamp
would avoid this.

[ ... ]

> @@ -690,6 +1464,54 @@ int evsel__tool_pmu_read(struct evsel *evsel, int c=
pu_map_idx, int thread)

[ ... ]

> +		perf_counts__update(count, old_count, /*raw=3D*/false, val);
> +		return 0;
> +	}

[Severity: Medium]
Does updating memory events with raw=3Dfalse cause perf stat -I <ms>
--summary to sum instantaneous memory gauges across all intervals?

Because evsel->snapshot is false, process_counter_values() stores the
running sum (old_count->val + val) into evsel->prev_raw_counts on each
interval (and read_single_counter() likewise adds the memory_rss ru_maxrss
fallback onto old_count->val).  At the end of a --summary run,
__run_perf_stat() calls evlist__copy_prev_raw_counts() and prints that
cumulative sum across all N intervals instead of a memory footprint.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214235702.2992=
429-1-irogers@google.com?part=3D1
