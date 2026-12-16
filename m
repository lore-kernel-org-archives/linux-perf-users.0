Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398105;
	b=jwLYq48sIYlN6AICJy1U5FS3kyFikydho8t80BsCevvTcYCAqJJOCW5q6Q7tOWiMTVAh
	 7QA+Y600AK+uqcjPkentjOojhlfzGCKLLhmc+F5aiy5xmKQQCiwu3qJAR6YR8LlmAXQhP
	 Vf0+GgH4r21dv8yD6cF/xTuwPF5RHHNb6rFLzOWraM3u8nd4AykY0jkhEDQoQbncL5z4F
	 p/QaqzpZHXyaj1TSK8TemWsnnuMIqj/FiqoPL3SLzWDy5UAVdoSYnjiZpKUbhc2LNgidZ
	 EyhJrwYCTObyoKeX7+GKNMSGGvCL8qvd+WXEptOCRbh6rkxQD2PfA5UtWdg8qFDJmLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398105;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=F2kMHrPcljvtopZd1DGBJcsKDGyO3Mp9kw9qZEDHfoE=;
	b=NDRjAXmuslMVdp6v0CUBu4Jj2Sy1t7g5pc94Jerr8pZvONebZf6L+DS7S79sNDL+wsR6
	 Na3Azc8pNZNapgGzQkUAvEVCu6RNcC1f6dk04MOt2YNJbG6azufWGkcFjX5HBNzPm6N+n
	 XcAxGd0saVtETrdG29qN+ZHlYBXm6I7RvDjoOZqesQvncmw20f20RtFRhlcvLTRTX52Tc
	 1Deceh1R/oaiEgy3ozkNuV/qYuCxot7yoozdc6J7u8C6L7jEYr5c+NhS4UUvuCOB2er5u
	 vXnmkw1BalBSQ8KAy8HOiv98BdM+AqoVQzRghrZcKp2cIY9wmZXBsvr95Zy+BGstBGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cVxNVFM8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB791606A31D
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 05:15:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cVxNVFM8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8E191F00936;
	Wed, 16 Dec 2026 05:15:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797398104;
	bh=F2kMHrPcljvtopZd1DGBJcsKDGyO3Mp9kw9qZEDHfoE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=cVxNVFM8bzpBKpOHILPKzYPVuvDJ9n7EoB5FOvniSkPiCmNpUyKnfIFMLF5Wrq9FP
	 ChaZP4YE2vrDRT6Ycy2KofMVQzvWO5Ixv91YYU2S02thkHKGE13BirhVWjPmT2OFQn
	 tBtJFUcsc3q7A+B6/TBrFnaVO9TLcwiXAK/5cRNtTJXSSqm0d20ygtajH1X2Xkdu5x
	 bej+ZQADK1LUQzo8MDfL4qXVwzqmZ9QfvYik9Mt18b0MZherMFgqQA7Ju9KgPCVmXh
	 iGFrUWKbJYHP2FOBNSEdMDFDZVZ2NUPFxfgfKp47V8iOy8WYogyTyJWA+jK3HCj5KN
	 68qL3RQ6qwPyQ==
Message-ID: <sashiko-outbox-272146@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/4] perf tool_pmu: Add memory events
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261216045751.4034164-2-irogers@google.com>
References: <20261216045751.4034164-1-irogers@google.com>
 <20261216045751.4034164-2-irogers@google.com>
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
Date: Wed, 16 Dec 2026 05:15:04 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] perf tool_pmu: open_memory_pid_dir() selects zombie leader
  when pid =3D=3D tgid
- [Medium] perf tool_pmu: tool_pmu__memory_load_group() overwrites
  earlier group members
- [Medium] perf tool_pmu: u64 sum wraparound corrupts memory interval
  summary means
- [Low] perf tool_pmu: TOCTOU PID-reuse race in open_memory_pid_dir()
- [Low] perf tool_pmu: thread removal drops deduplicated TGID fd across
  evsels
--

commit de0b519e73b5e9432ab5ecb9f29d5f82cc3c3fdd
Author: Ian Rogers <irogers@google.com>

perf tool_pmu: Add memory events

This commit adds 26 tool PMU memory events backed by /proc/<pid>/statm and
/proc/<pid>/smaps_rollup, supporting per-process deduplication by tgid,
system-wide aggregation, group pre-loading, disable snapshots, and mean
reporting in perf stat -I --summary.

> diff --git a/tools/perf/util/evsel.c b/tools/perf/util/evsel.c
> index 72f34098e1e56..8b0f36999ac19 100644
> --- a/tools/perf/util/evsel.c
> +++ b/tools/perf/util/evsel.c

[ ... ]

> @@ -2406,10 +2403,16 @@ static int update_fds(struct evsel *evsel,
>  	if (cpu_map_idx >=3D nr_cpus || thread_idx >=3D nr_threads)
>  		return -EINVAL;
> =20
> +	if (!evsel->evlist) {
> +		evsel__remove_fd(evsel, cpu_map_idx, nr_threads, thread_idx);
> +		return 0;
> +	}
> +
>  	evlist__for_each_entry(evsel->evlist, pos) {
> -		nr_cpus =3D pos !=3D evsel ? nr_cpus : cpu_map_idx;
> +		int pos_cpus =3D pos !=3D evsel ? (pos->core.fd ? xyarray__max_x(pos->=
core.fd) : 0)
> +					    : cpu_map_idx;
> =20
> -		evsel__remove_fd(pos, nr_cpus, nr_threads, thread_idx);
> +		evsel__remove_fd(pos, pos_cpus, nr_threads, thread_idx);

[Severity: Low]
Can update_fds() drop and leak an earlier memory evsel's /proc directory
fd when a missing thread is removed?

In open_memory_pid_dir(), sibling threads sharing a tgid are deduplicated
via seen_tgids so only the first thread slot holds the open /proc
directory fd while later sibling slots store -1.  In a multi-event evlist
where later evsels have ignore_missing_thread set (such as via
evsel__config() in perf record -n -p), if that first thread exits between
opening evsel1 and evsel2, evsel2 hits -ESRCH and calls update_fds().
evsel__remove_fd() then shifts evsel1's fd array left, overwriting the
sole directory fd with the sibling's -1 without closing or transferring
it.  As a result, evsel1 leaks the directory fd, silently reports 0 bytes
for the still-running process, and fails group compatibility checks.

[ ... ]

> diff --git a/tools/perf/util/stat.c b/tools/perf/util/stat.c
> index 2f3dce698d1fa..421a27e647d5d 100644
> --- a/tools/perf/util/stat.c
> +++ b/tools/perf/util/stat.c

[ ... ]

> @@ -250,14 +251,22 @@ void evlist__reset_prev_raw_counts(struct evlist *e=
vlist)
> =20
>  static void evsel__copy_prev_raw_counts(struct evsel *evsel)
>  {
> +	bool is_memory =3D evsel__is_tool(evsel) &&
> +		tool_pmu__is_memory_event(evsel__tool_event(evsel));
>  	int nthreads =3D perf_thread_map__nr(evsel->core.threads);
> =20
>  	for (int thread =3D 0; thread < nthreads; thread++) {
>  		unsigned int idx;
> =20
>  		perf_cpu_map__for_each_idx(idx, evsel__cpus(evsel)) {
> -			*perf_counts(evsel->counts, idx, thread) =3D
> -				*perf_counts(evsel->prev_raw_counts, idx, thread);
> +			struct perf_counts_values *dst =3D
> +				perf_counts(evsel->counts, idx, thread);
> +			struct perf_counts_values *src =3D
> +				perf_counts(evsel->prev_raw_counts, idx, thread);
> +
> +			*dst =3D *src;
> +			if (is_memory && src->run > 0)
> +				dst->val /=3D src->run;
>  		}
>  	}
>  }

[Severity: Medium]
Can prev_raw_counts->val wrap around in 64-bit arithmetic before
evsel__copy_prev_raw_counts() divides by src->run?

On each interval read, evsel__tool_pmu_read() passes the byte-scale
memory reading to perf_counts__update(), which accumulates
old_count->val + val without overflow protection.  At the ~104 TB
memory_size baseline shown in the commit message, a u64 sum wraps after
about 177,000 intervals (under 30 minutes at -I 10).  Worse, if
tool_pmu__aggregate_memory_all() saturates a single snapshot to
UINT64_MAX, wraparound occurs on the very next interval, silently
corrupting the mean reported by perf stat -I --summary.

> diff --git a/tools/perf/util/tool_pmu.c b/tools/perf/util/tool_pmu.c
> index d2f7591747d94..97846f36411bf 100644
> --- a/tools/perf/util/tool_pmu.c
> +++ b/tools/perf/util/tool_pmu.c

[ ... ]

> +static int open_memory_pid_dir(enum tool_pmu_event ev, int pid,
> +			       int *seen_tgids, size_t seen_tgids_cap, int *out_fd)
> +{
> +	const char *procfs =3D procfs__mountpoint();
> +	const char *file =3D tool_pmu__is_statm_event(ev) ? "statm" : "smaps_ro=
llup";
> +	int dir_fd, test_fd, tgid =3D -1;
> +	char buf[PATH_MAX];
> +
> +	*out_fd =3D -1;
> +	if (!procfs)
> +		return -ENOENT;
> +
> +	snprintf(buf, sizeof(buf), "%s/%d", procfs, pid);
> +	dir_fd =3D open(buf, O_RDONLY | O_DIRECTORY | O_CLOEXEC);
> +	if (dir_fd < 0)
> +		return errno =3D=3D ENOENT ? -ESRCH : -errno;
> +
> +	if (seen_tgids && seen_tgids_cap) {
> +		int err =3D read_pid_tgid(dir_fd, &tgid);
> +		size_t mask =3D seen_tgids_cap - 1;
> +		size_t slot;
> +
> +		if (err) {
> +			close(dir_fd);
> +			return err;
> +		}
> +		if (tgid > 0) {
> +			slot =3D ((size_t)tgid * 2654435761U) & mask;
> +			while (seen_tgids[slot]) {
> +				if (seen_tgids[slot] =3D=3D tgid) {
> +					close(dir_fd);
> +					return 0;
> +				}
> +				slot =3D (slot + 1) & mask;
> +			}
> +		}
> +		if (tgid > 0 && tgid !=3D pid) {
> +			int tgid_fd;
> +
> +			snprintf(buf, sizeof(buf), "%s/%d", procfs, tgid);
> +			tgid_fd =3D open(buf, O_RDONLY | O_DIRECTORY | O_CLOEXEC);
> +			if (tgid_fd >=3D 0) {
> +				if (memory_dir_has_live_mm(tgid_fd, file)) {
> +					close(dir_fd);
> +					dir_fd =3D tgid_fd;
> +				} else {
> +					close(tgid_fd);
> +				}
> +			}
> +		}
> +	}

[Severity: Low]
Is there a pid-reuse race when redirecting a non-leader thread from
dir_fd to /proc/<tgid>?

perf                                 target / new process
open("/proc/<pid>") -> dir_fd
read_pid_tgid(dir_fd) -> tgid
                                     target exits and is reaped
                                     new unrelated process gets <tgid>
open("/proc/<tgid>") -> tgid_fd
memory_dir_has_live_mm(tgid_fd)
close(dir_fd); dir_fd =3D tgid_fd      <-- attached to wrong process

Holding dir_fd pins struct pid memory, but it does not stop the kernel
from recycling the numeric pid once the thread group is reaped.  Because
open_memory_pid_dir() never re-checks that dir_fd is still alive or
belongs to tgid_fd after opening tgid_fd, the event can silently report
memory statistics from an unrelated process instead of failing with
-ESRCH.

> +	test_fd =3D openat(dir_fd, file, O_RDONLY | O_CLOEXEC);
> +	if (test_fd < 0) {
> +		int err =3D -errno;
> +
> +		if (err =3D=3D -ENOENT && faccessat(dir_fd, "stat", F_OK, 0) < 0)
> +			err =3D -ESRCH;
> +		close(dir_fd);
> +		return err;
> +	}
> +	close(test_fd);
> +
> +	if (seen_tgids && seen_tgids_cap && tgid > 0) {
> +		size_t mask =3D seen_tgids_cap - 1;
> +		size_t slot =3D ((size_t)tgid * 2654435761U) & mask;
> +
> +		while (seen_tgids[slot] && seen_tgids[slot] !=3D tgid)
> +			slot =3D (slot + 1) & mask;
> +		seen_tgids[slot] =3D tgid;
> +	}

[Severity: Medium]
Does open_memory_pid_dir() select a zombie thread-group leader when
pid =3D=3D tgid and deduplicate all live worker threads to -1?

When a process's main thread exits via pthread_exit() while worker
threads keep running, thread_map__new_by_pid() still lists the zombie
leader (pid =3D=3D tgid, task->mm =3D=3D NULL) first from /proc/<tgid>/task.
Because memory_dir_has_live_mm() is only called in the tgid !=3D pid
branch, it is skipped for the leader.  For statm-backed events
(memory_size, memory_rss, memory_data, memory_text), proc_pid_statm()
succeeds on a NULL mm by emitting all zeroes, so openat() succeeds,
records tgid in seen_tgids, and causes every live sibling thread to be
deduplicated to -1, permanently reporting 0 bytes.

In addition, because perf stat only sets ignore_missing_thread on the
first evsel, placing a statm event before a smaps_rollup event (e.g.
-e memory_rss,memory_pss) leaves the zombie leader in the thread map,
causing the smaps_rollup event to fail open with -ESRCH.

[ ... ]

> +static void tool_pmu__memory_load_group(struct evsel *evsel, int cpu_map=
_idx,
> +					int thread, int dir_fd,
> +					const u64 vals[NR_MEMORY_EVENTS],
> +					u32 present_mask)
> +{
> +	struct evsel *leader =3D evsel__leader(evsel);
> +	struct evsel *member;
> +	struct stat st;
> +	const struct stat *evsel_st =3D NULL;
> +
> +	if (!(evsel->core.attr.read_format & PERF_FORMAT_GROUP) ||
> +	    !leader || !leader->evlist || leader->core.nr_members <=3D 1)
> +		return;
> +
> +	if (evsel->pid_stat) {
> +		if (dir_fd < 0 || fstat(dir_fd, &st) < 0)
> +			return;
> +		evsel_st =3D &st;
> +	}
> +
> +	for_each_group_evsel(member, leader) {
> +		struct perf_counts_values *m_count, *m_old_count =3D NULL;
> +		int m_idx;
> +
> +		if (member->disabled ||
> +		    !tool_pmu__memory_events_compatible(evsel, member, thread, evsel_s=
t))
> +			continue;
> +
> +		if (!member->counts ||
> +		    cpu_map_idx < 0 || cpu_map_idx >=3D xyarray__max_x(member->counts-=
>values) ||
> +		    thread < 0 || thread >=3D xyarray__max_y(member->counts->values))
> +			continue;
> +
> +		if (perf_counts__is_loaded(member->counts, cpu_map_idx, thread))
> +			continue;
> +
> +		m_idx =3D tool_pmu__memory_event_idx(evsel__tool_event(member));
> +		if (!(present_mask & (1U << m_idx)))
> +			continue;
> +
> +		m_count =3D perf_counts(member->counts, cpu_map_idx, thread);
> +		if (member->prev_raw_counts &&
> +		    cpu_map_idx < xyarray__max_x(member->prev_raw_counts->values) &&
> +		    thread < xyarray__max_y(member->prev_raw_counts->values))
> +			m_old_count =3D perf_counts(member->prev_raw_counts,
> +						  cpu_map_idx, thread);
> +
> +		perf_counts__update(m_count, m_old_count, /*raw=3D*/false, vals[m_idx]=
);
> +		perf_counts__set_loaded(member->counts, cpu_map_idx, thread, true);
> +	}
> +}

[Severity: Medium]
Can tool_pmu__memory_load_group() revisit and corrupt earlier group
members whose loaded flag has already been cleared?

read_tool_counters() walks evsel_list in order, and read_counter_cpu()
clears perf_counts__set_loaded(..., false) right after reading each
counter.  Consider a group like {memory_pss,memory_ksm} on a kernel whose
smaps_rollup omits KSM: reading memory_pss skips preloading memory_ksm
because its bit is missing from present_mask, and read_counter_cpu() then
clears memory_pss's loaded flag.  When memory_ksm is read next,
evsel__tool_pmu_read() calls tool_pmu__memory_load_group() before
checking present_mask for memory_ksm.

Because for_each_group_evsel(member, leader) starts from leader, it
revisits memory_pss, calls perf_counts__update() a second time, and
leaves memory_pss's loaded flag set to true into the next cycle.  On the
next interval or final post-disable read, read_counter_cpu() skips
reading memory_pss, missing disable snapshots and causing
evsel__compute_deltas() to produce 0 or 64-bit unsigned underflow.
Starting the loop after evsel would avoid revisiting already-read earlier
members.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216045751.4034=
164-1-irogers@google.com?part=3D1
