Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797294000;
	b=XOLcQorVq4pWIl8ZvO3fmPefNaYSIGnp8uC0m1a9pLzqoJK/AP8rb2ArG6A6i9asz0+l
	 tXoyOlAO3jWMYoSmL2NUoNlibcFivR5b43qnU1kRFSrlCe3bF9YzMmXf1mi6E2RvsZLN8
	 Rjh0DkLF941SAbfduf2RlPX/99293Lu4jKgIHdtnNrQrZn4rKVQulIWoG7y2DpmhSgw2a
	 sqbsk0wfb1w9PzyOnWgb9rF8B/iSYx/nriIHH8FyLUInTLByV2oXv6MO+G4kewt8pqu6H
	 2yuGzgKvrhECg2fE0Fds/9bKoSAhIZb9ngzmsS+a8YrwHSgv6XpS3JGadU+NJSdtEXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797294000;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/lCUqO1s8pCz8C7/y+us3XJuO8FSj/oBAf2OkAFIbio=;
	b=Y77aoiKIUa2JE8+GENr5FvgHikP/MyXEdXDkBSQF+kOC36GmVkBgsW0EcWY5W8JcDvzy
	 4x0gcRYSw1gmJuNVV3itSfvU1fYg/c7W0ngQOADRI/vOLr7mDpYhtFil9OVKcQ803+jbY
	 ww8kE7y6ksRIvkCtiaWfwRKj67odU1l234KypKkbbYdA36oLebXNH9dOxwOu/F3nHRghm
	 aNlOGuNC/kxzzgRseeR08fPdfYyYX6fIWvF7kzVf4qhwP/+hSaAGnarSSWj8yOYDR08tu
	 6lDzTFu1gqzwEL9ihaOM05LrO1P4qp6w4Kl2iPDxE9zCCghNG4P8Ikoz1SOPEOEPvlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k5QIjq2j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18276606A31D
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 00:19:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k5QIjq2j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28ACC1F00936;
	Tue, 15 Dec 2026 00:19:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797293999;
	bh=/lCUqO1s8pCz8C7/y+us3XJuO8FSj/oBAf2OkAFIbio=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=k5QIjq2jMdsd7SEJedDiBjKq0Tm+j1MgfBQmT15126Plkh0la5A28bz33Mr8sccr5
	 4h7W0APVQ/VHjhZ5kCm+CBb+4CNcyJYYMa/tl0sk8mrNOvn9TaSEkfMnIOdi/69aGu
	 sEn23+pbqQgKybzdGbyS1z1wNsYaxNstAdDuzvfam5adEj1J3cp1xQuvGOsB9TdTVc
	 dcjLKAEpZD6kRb5hItNpOPDIaBTUf+J/rAnl1hP8nZDH4541IcuyDgGvPd2QhLW+Ln
	 hG37oLfd0w8TKva+AlIM+ZyRbqvH/HVVDb/GPjd9RRniQ/iAkOXNR7euKrNzxtCJqs
	 lyoy7HWoDVqnA==
Message-ID: <sashiko-outbox-269691@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/4] perf tool_pmu: Add schedstat events
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261214235702.2992429-4-irogers@google.com>
References: <20261214235702.2992429-1-irogers@google.com>
 <20261214235702.2992429-4-irogers@google.com>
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
Date: Tue, 15 Dec 2026 00:19:58 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Medium] perf: five schedstat tool events silently report 0 when
  sched_schedstats=3D0
- [Medium] perf tool_pmu: stale schedstat snapshot reuse within 10 ms
  TTL in read_sched_stat()
- [Medium] perf tool_pmu: 32-bit schedstat wraparound underflows
  evsel__compute_deltas()
- [Medium] perf tool_pmu: CPU hot-unplug permanently poisons schedstat
  counts->scaled
- [Medium] perf tool_pmu: read_sched_stat() pre-scan TTL and missing
  batch pin collapse cache
- [Low] perf: read_sched_stat_all() ignores /proc/schedstat version
  header
- [Low] perf tool_pmu: broken line resync after io__get_dec() consumes
  newline
- [Low] perf tool_pmu: unconditional per-lookup fstat() syscall in
  read_sched_stat()
- [Low] perf tool_pmu: evsel__tool_pmu_exit() does not clear
  schedstat_cache
--

commit adc99910958d8882bdeb859596fd9d8b7da6fa33
Author: Ian Rogers <irogers@google.com>

perf tool_pmu: Add schedstat events

This commit adds eight per-CPU tool PMU events backed by /proc/schedstat,
using a single-pass snapshot cache and delta tracking across enable/disable
transitions.

> diff --git a/tools/perf/util/tool_pmu.c b/tools/perf/util/tool_pmu.c
> index ee45f9157d7ff..8ffab4c16033d 100644
> --- a/tools/perf/util/tool_pmu.c
> +++ b/tools/perf/util/tool_pmu.c

[ ... ]

> @@ -214,6 +222,245 @@ static int read_stat_field(int fd, struct perf_cpu =
cpu, int field, __u64 *val)
>  	return -EINVAL;
>  }

[ ... ]

> +static int parse_sched_stat_cpu_line(struct io *io, __u64 vals[NR_SCHEDS=
TAT_EVENTS])
> +{
> +	__u64 v;
> +	int sep;
> +
> +	for (int i =3D 1; i <=3D 9; i++) {
> +		sep =3D io__get_dec(io, &v);
> +		if (sep < 0 || (sep !=3D ' ' && sep !=3D '\n')) {
> +			if (!(sep =3D=3D -1 && io->eof))
> +				read_until_char(io, '\n');
> +			return -EINVAL;
> +		}

[Severity: Low]
Can this line-resync skip the next valid cpuN line when a malformed line en=
ds
with a newline where a digit is expected?

In tools/lib/api/io.h, io__get_dec() consumes the first character even if it
is '\n' and returns -2 instead of '\n'.  Calling read_until_char(io, '\n') =
on
-2 then discards the following line; the same check after
io__get_dec(&io, &cpu_num) in read_sched_stat_all() has the same problem on=
 a
line like "cpu\n".

[ ... ]

> +static int read_sched_stat_all(int fd, struct schedstat_cache *cache)
> +{
> +	size_t max_cpu =3D 0;
> +	char buf[8192];
> +	struct io io;
> +	int ch;
> +
> +	for (size_t i =3D 0; i < cache->cap; i++)
> +		cache->cpus[i].present =3D false;
> +
> +	io__init(&io, fd, buf, sizeof(buf));
> +	lseek(fd, 0, SEEK_SET);
> +
> +	while (!((ch =3D io__get_char(&io)) =3D=3D -1 && io.eof)) {
> +		__u64 cpu_num, vals[NR_SCHEDSTAT_EVENTS];
> +		int c;
> +
> +		if (ch !=3D 'c') {
> +			if (ch !=3D '\n')
> +				read_until_char(&io, '\n');
> +			continue;
> +		}

[Severity: Low]
Should read_sched_stat_all() validate the /proc/schedstat version header
before parsing cpu lines?

Right now every line not starting with 'c' is skipped and
parse_sched_stat_cpu_line() assumes the v15-v17 nine-field layout, discardi=
ng
any trailing columns.  Unlike perf_event__synthesize_schedstat() in
tools/perf/util/synthetic-events.c, an incompatible schedstat version would
silently map unrelated fields to the wrong events instead of failing.

[ ... ]

> +static int read_sched_stat(const struct evsel *evsel, int fd,
> +			   struct perf_cpu cpu, enum tool_pmu_event ev,
> +			   enum schedstat_read_phase phase, __u64 *val)
> +{
> +	int ev_idx =3D ev - TOOL_PMU__EVENT_SCHEDSTAT_YIELD;
> +	u64 now, read_start;
> +	struct stat st;
> +	int ret;
> +
> +	if (!tool_pmu__is_sched_stat_event(ev) || cpu.cpu < 0)
> +		return -EINVAL;
> +
> +	if (fstat(fd, &st) < 0)
> +		return -errno;

[Severity: Low]
Is it necessary to call fstat(fd, &st) on every per-CPU lookup?

Every cpu_map_idx for a schedstat evsel shares the same fd stored at slot
(0, 0), and on procfs st_size is 0 so mtim is not checked anyway.  On
high-CPU-count systems this adds O(N_events * N_cpus) redundant fstat()
syscalls per enable, disable, and interval read pass.

> +	pthread_mutex_lock(&schedstat_cache.lock);
> +	now =3D rdclock();
> +	if (schedstat_cache.nr_cpus &&
> +	    schedstat_cache.phase =3D=3D phase &&
> +	    schedstat_cache.dev =3D=3D st.st_dev &&
> +	    schedstat_cache.ino =3D=3D st.st_ino &&
> +	    schedstat_cache.size =3D=3D st.st_size &&
> +	    (st.st_size =3D=3D 0 ||
> +	     (schedstat_cache.mtim.tv_sec =3D=3D st.st_mtim.tv_sec &&
> +	      schedstat_cache.mtim.tv_nsec =3D=3D st.st_mtim.tv_nsec)) &&
> +	    now >=3D schedstat_cache.time_ns &&
> +	    now - schedstat_cache.time_ns <=3D TOOL_PMU_CACHE_TTL_NS &&
> +	    !(schedstat_cache.first_evsel =3D=3D evsel &&
> +	      schedstat_cache.first_cpu =3D=3D cpu.cpu) &&
> +	    !(schedstat_cache.last_evsel =3D=3D evsel &&
> +	      schedstat_cache.last_cpu =3D=3D cpu.cpu)) {

[Severity: Medium]
Can this cache-hit check serve stale snapshots to a different schedstat evs=
el
enabled or disabled separately within 10 ms?

In perf stat --control, evlist__ctlfd_enable() enables or disables individu=
al
evsels one at a time.  Enabling a second schedstat event within
TOOL_PMU_CACHE_TTL_NS sees the same phase and a different evsel pointer, so
it reuses the earlier event's /proc/schedstat snapshot as its baseline (and
similarly drops counts on separate disables).

> +		schedstat_cache.last_evsel =3D evsel;
> +		schedstat_cache.last_cpu =3D cpu.cpu;
> +		if ((size_t)cpu.cpu >=3D schedstat_cache.nr_cpus ||
> +		    !schedstat_cache.cpus[cpu.cpu].present) {
> +			pthread_mutex_unlock(&schedstat_cache.lock);
> +			return -EINVAL;
> +		}

[Severity: Medium]
What happens when a monitored CPU is hot-unplugged during a perf stat -I ru=
n?

/proc/schedstat omits offline CPUs, so read_sched_stat() returns -EINVAL and
evsel__tool_pmu_read() propagates it to read_counter_cpu().  There, any
non-zero error sets counter->counts->scaled =3D -1 and aborts reads for the
remaining online CPUs, permanently reporting <not counted> for the entire
evsel across all subsequent intervals even if the CPU comes back online.

[ ... ]

> +	read_start =3D rdclock();
> +	ret =3D read_sched_stat_all(fd, &schedstat_cache);
> +	if (ret) {
> +		pthread_mutex_unlock(&schedstat_cache.lock);
> +		return ret;
> +	}
> +
> +	schedstat_cache.phase =3D phase;
> +	schedstat_cache.dev =3D st.st_dev;
> +	schedstat_cache.ino =3D st.st_ino;
> +	schedstat_cache.size =3D st.st_size;
> +	schedstat_cache.mtim =3D st.st_mtim;
> +	schedstat_cache.time_ns =3D read_start;

[Severity: Medium]
Will recording the pre-scan timestamp and relying only on a 10 ms TTL defeat
the snapshot cache on large systems?

Because /proc/schedstat scales with O(N_cpus * N_domains), a scan that takes
more than 10 ms publishes an entry that is already expired when the next CPU
lookup runs, collapsing back to O(N_events * N_cpus^2) rescans.  Unlike the
memory tool caches pinned by tool_pmu__memory_cache_begin()/end() across
read_tool_counters(), schedstat_cache has no batch pin, so interleaved
memory_* reads or CPU-major enable/disable sweeps can also expire it mid-pa=
ss.

> +	schedstat_cache.first_evsel =3D evsel;
> +	schedstat_cache.first_cpu =3D cpu.cpu;
> +	schedstat_cache.last_evsel =3D evsel;
> +	schedstat_cache.last_cpu =3D cpu.cpu;

[Severity: Low]
Does evsel__tool_pmu_exit() need to invalidate schedstat_cache when a
schedstat evsel is destroyed?

evsel__put() frees the evsel without clearing first_evsel or last_evsel,
leaving dangling pointers in process-global state.  In callers that create
and destroy evsels within one process (such as the perf Python bindings), a
new schedstat evsel allocated at a different address within 10 ms will not
match either saved pointer and can receive stale counts from the destroyed
evsel.

[ ... ]

> @@ -989,6 +1251,15 @@ static int evsel__tool_pmu_open_one(struct evsel *e=
vsel, enum tool_pmu_event ev,
>  				if (fd < 0)
>  					return -errno;
>  			}
> +		} else if (tool_pmu__is_sched_stat_event(ev)) {
> +			if (pid > -1 || evsel->cgrp)
> +				return -EINVAL;
> +			if (idx =3D=3D 0 && thread =3D=3D 0) {
> +				snprintf(buf, sizeof(buf), "%s/schedstat", procfs__mountpoint());
> +				fd =3D open(buf, O_RDONLY);
> +				if (fd < 0)
> +					return -errno;
> +			}
>  		} else {

[Severity: Medium]
Should opening schedstat_yield, schedstat_schedule, schedstat_schedule_idle,
schedstat_wake, or schedstat_wake_local check
/proc/sys/kernel/sched_schedstats?

Those five runqueue counters are gated on the sched_schedstats static key,
which defaults to 0 in the kernel.  Without checking or enabling that sysctl
(as enable_sched_schedstats() in tools/perf/builtin-sched.c does) or
documenting the requirement in tool.json, perf stat silently reports 0 for
all five events on default kernels, as seen in the commit message example.

[ ... ]

> @@ -1635,11 +1926,12 @@ int evsel__tool_pmu_read(struct evsel *evsel, int=
 cpu_map_idx, int thread)
>  							   cpu_map_idx, thread);
>  			__u64 cur_time;
> =20
> -			err =3D tool_pmu__read_stat(evsel, cpu_map_idx, thread, &cur_time);
> +			err =3D tool_pmu__read_stat(evsel, cpu_map_idx, thread,
> +						  SCHEDSTAT_PHASE_READ, &cur_time);
>  			if (!err) {
> -				if (start_time && *start_time !=3D INVALID_START_TIME &&
> -				    cur_time >=3D *start_time)
> -					delta_start =3D accumulated + (cur_time - *start_time);
> +				if (start_time && *start_time !=3D INVALID_START_TIME)
> +					delta_start =3D accumulated +
> +						tool_pmu__counter_delta(ev, cur_time, *start_time);
>  				else
>  					delta_start =3D accumulated;
>  			}

[Severity: Medium]
Can 32-bit schedstat counters wrap and underflow evsel__compute_deltas()
during long perf stat -I runs?

tool_pmu__counter_delta() truncates (cur - start) to __u32 for the five
32-bit schedstat counters, and evsel__tool_pmu_read() never folds the delta
into *accumulated_ptr or advances *start_time.  Once cumulative events since
enable reach 2^32, delta_start wraps back near 0 and the 64-bit unsigned
subtraction in evsel__compute_deltas() underflows to ~0xffffffff00000000ULL;
folding each read's delta into *accumulated_ptr and updating
*start_time =3D cur_time would keep the total monotonic.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214235702.2992=
429-1-irogers@google.com?part=3D3
