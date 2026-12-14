Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797286368;
	b=rSFKd3j77+Z6eBR2P/pV1GXjGTcygvFoe1JsNX/+mz3GriV/fQOcyaVXNdP1972gTFaa
	 g8Gqjlufd8GcDNH7Jkj51+eYZNgrlftuwI8UyUwd4JofF34haANrLEWrqAaHeIevBSQf+
	 SYbJGaRnsP8gPvftCRk67qoycjPrU4/AU6svQ0I9VoG9DoiKxpTaBEww8m5YjH1OiS3jc
	 foyOcr2gAKVmpac+xk6zLo+H82AzF+wHGtP6afmyDeuUDxmPPw6yFJqaCdlYmr5h1G2+5
	 pSECo8HjA/4JWPPbLlUfSTiGzPGp1nwRCCFTGOWUekdSv5UHE/JTFgPrIoMgFpRVMZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797286368;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zwlV1IKQy28eJI+4IybALB9ZBeKrgSp7AAg3q3dozGI=;
	b=Nw/06J2QrJbXrbdcYXTXXWXurgtqfL9VIXXlx2b9rvYdBg+4XOZ3BVIbCYfOl+NORQjJ
	 KUd0Io/NfGah1GscsHeYdomXlR82qbUfm3MnYuCVsinlfIGP+0/rA367E1OD7QygVKMAj
	 OJ2AtqwfQ8GFSwS0GA/o+dDzwrc60uwDkUqQEDxuSuvOx4iu5ijC0B1e/X1hsFdnnDgXa
	 ncCaQo411j/7KqrWMv4faNmeRq46q4EEALv6w4GyT3+8w/mnlFob367H0RJ82Iy8WwPZE
	 +ufQcmZnSAO0j9/JfYQ93YfyVPSQScImjLEu5eWJYSP5PM8d5aBAAHBV2QjDfukMu3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jRpoZatD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 453B6606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 22:12:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jRpoZatD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC54B1F01564;
	Mon, 14 Dec 2026 22:12:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797286367;
	bh=zwlV1IKQy28eJI+4IybALB9ZBeKrgSp7AAg3q3dozGI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jRpoZatDv2bBpTVKXgBY/spP3HNYSCABVgkkrs8WI3QFxvcIjjfq6U7dxPIj4d3vM
	 8aZr9FzrNqaoH8KCeiy5J1TMYUjZAHMRWZgvnGxv5Qg0dqEqOPnHUHKb6dHY7OWwS+
	 k03NpEtLZFL1hV1PCWoB3ThnfRaMHk8OC3hwMmJk/VpoiV5dPRwFowtXKijVAf2elN
	 ib5XtHE6F7iDNIm4N/0R+z6dGWigKzwH3T9K+pCTg0dv1zb/dJeNtDvLuYi6bn/Z8L
	 hj38qM7AsJ/6+BMyPQdRZu92ay2qGvkp10F/SoOxf6RiQhA0Hjhk1Sj4pL4kOYDGwJ
	 JmUSuH/Sh0dyA==
Message-ID: <sashiko-outbox-269527@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/3] perf pmu: Implement tool-provided NVMe PMU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org, linux-nvme@lists.infradead.org
In-Reply-To: <20261214215445.1896086-3-irogers@google.com>
References: <20261214215445.1896086-1-irogers@google.com>
 <20261214215445.1896086-3-irogers@google.com>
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
Date: Mon, 14 Dec 2026 22:12:47 +0000

Thank you for your contribution! Sashiko AI review found 13 potential
issues to consider:
- [Medium] perf nvme: NULL dereference of core.fd in
  evsel__nvme_pmu_read() with :R
- [Medium] perf nvme: no-op enable/disable counts disabled-period I/O in
  perf stat
- [Medium] perf nvme_pmu: missing CPU/thread scoping drops -C events and
  multiplies -p
- [Medium] perf nvme_pmu: unsigned underflow in evsel__compute_deltas()
  on counter reset
- [Medium] perf nvme_pmu: per-thread FD exhaustion and Admin ioctl
  fan-out on open/read
- [Medium] perf nvme_pmu: wrong 1000000000B scale for endurance group
  data units
- [Medium] perf nvme_pmu: namespace-scoped ZNS log queried with
  NVME_NSID_ALL
- [Medium] perf nvme_pmu: unconditional libnvme 1.4+ FDP API use breaks
  older builds
- [Medium] perf nvme_pmu: unconditional nvme_scan() and Admin ioctls in
  perf list
- [Low] perf nvme: group members bypass get_group_fd() and ignore failed
  leaders
- [Low] perf nvme_pmu: EOPNOTSUPP/EACCES triggers evsel__fallback() name
  mutation
- [Low] perf nvme_pmu: uncached per-event Admin ioctls amplify log page
  reads
- [Low] perf nvme_pmu: nvme_pmu__check_support() hides events on -EACCES
  ioctl
--

commit 0d450abc4d7697791c5d1575d0240f895095d970
Author: Ian Rogers <irogers@google.com>

perf pmu: Implement tool-provided NVMe PMU

This commit adds a libnvme-backed tool PMU that exposes NVMe controller
log page counters under nvme_<ctrl> PMUs for use with perf list and
perf stat.

> diff --git a/tools/perf/util/evsel.c b/tools/perf/util/evsel.c
> index 72f34098e1e56..be74507ab6803 100644
> --- a/tools/perf/util/evsel.c
> +++ b/tools/perf/util/evsel.c

[ ... ]

> @@ -1906,6 +1907,8 @@ int evsel__enable_cpu(struct evsel *evsel, int cpu_=
map_idx)
> =20
>  	if (evsel__is_tool(evsel))
>  		err =3D evsel__tool_pmu_enable_cpu(evsel, cpu_map_idx);
> +	else if (evsel__is_nvme(evsel))
> +		err =3D 0;
>  	else
>  		err =3D perf_evsel__enable_cpu(&evsel->core, cpu_map_idx);
> =20
> @@ -1938,6 +1941,8 @@ int evsel__enable(struct evsel *evsel)
> =20
>  	if (evsel__is_tool(evsel))
>  		err =3D evsel__tool_pmu_enable(evsel);
> +	else if (evsel__is_nvme(evsel))
> +		err =3D 0;
>  	else
>  		err =3D perf_evsel__enable(&evsel->core);
> =20
> @@ -1976,6 +1981,8 @@ int evsel__disable_cpu(struct evsel *evsel, int cpu=
_map_idx)
> =20
>  	if (evsel__is_tool(evsel))
>  		err =3D evsel__tool_pmu_disable_cpu(evsel, cpu_map_idx);
> +	else if (evsel__is_nvme(evsel))
> +		err =3D 0;
>  	else
>  		err =3D perf_evsel__disable_cpu(&evsel->core, cpu_map_idx);
> =20
> @@ -2007,6 +2014,8 @@ int evsel__disable(struct evsel *evsel)
> =20
>  	if (evsel__is_tool(evsel))
>  		err =3D evsel__tool_pmu_disable(evsel);
> +	else if (evsel__is_nvme(evsel))
> +		err =3D 0;
>  	else
>  		err =3D perf_evsel__disable(&evsel->core);

[Severity: Medium]
Should enable and disable update the baseline snapshot rather than
returning 0 as no-ops?

evsel__nvme_pmu_open() captures evsel->nvme.initial_values once at open
time.  When perf stat runs with --delay or toggles counting with
--control, cumulative NVMe counters such as smart_data_units_read will
silently include I/O performed while counters were disabled instead of
re-snapshotting on enable and accumulating on disable like tool_pmu.

[ ... ]

> @@ -2308,6 +2319,8 @@ int evsel__read_counter(struct evsel *evsel, int cp=
u_map_idx, int thread)
> =20
>  	if (evsel__is_hwmon(evsel))
>  		return evsel__hwmon_pmu_read(evsel, cpu_map_idx, thread);
> +	if (evsel__is_nvme(evsel))
> +		return evsel__nvme_pmu_read(evsel, cpu_map_idx, thread);
> =20
>  	if (evsel__is_drm(evsel))
>  		return evsel__drm_pmu_read(evsel, cpu_map_idx, thread);

[Severity: Medium]
Can this cause a NULL pointer dereference in evsel__nvme_pmu_read() when
the :R modifier is used on an NVMe event?

In evsel__open_cpu(), evsel__is_retire_lat() is checked before
__evsel__prepare_open(), so evsel__tpebs_open() returns 0 with
evsel->core.fd still NULL and evsel->supported still true.  Because
evsel__read_counter() checks evsel__is_nvme() before
evsel__is_retire_lat(), perf stat -e nvme_nvme0/smart_temperature/:R
dispatches to evsel__nvme_pmu_read() and crashes with SIGSEGV when
FD(evsel, cpu_map_idx, thread) dereferences the NULL evsel->core.fd in
xyarray__entry().

[ ... ]

> @@ -2369,6 +2382,8 @@ static int get_group_fd(struct evsel *evsel, int cp=
u_map_idx, int thread)
> =20
>  	if (!evsel->supported || evsel__is_group_leader(evsel))
>  		return -1;
> +	if (evsel__is_nvme(leader))
> +		return leader->supported ? -1 : -2;
> =20
>  	/*
>  	 * Leader must be already processed/open,

[ ... ]

> @@ -3067,8 +3082,12 @@ static int evsel__open_cpu(struct evsel *evsel, st=
ruct perf_cpu_map *cpus,
>  	}
>  	if (evsel__is_hwmon(evsel)) {
>  		err =3D evsel__hwmon_pmu_open(evsel, threads,
> -					    start_cpu_map_idx,
> -					    end_cpu_map_idx);
> +					    start_cpu_map_idx, end_cpu_map_idx);
> +		goto out;
> +	}
> +	if (evsel__is_nvme(evsel)) {
> +		err =3D evsel__nvme_pmu_open(evsel, threads,
> +					   start_cpu_map_idx, end_cpu_map_idx);
>  		goto out;
>  	}

[Severity: Low]
Is the broken-leader check in get_group_fd() ever reached for NVMe group
members?

Because evsel__compute_group_pmu_name() splits non-NVMe events out of
NVMe groups, an NVMe-led group only contains NVMe members, which jump to
out here before the get_group_fd() loop.  If the group leader fails to
open (for example, an unsupported endurance or FDP log page), later
members still open with supported =3D true, breaking strict-group semantics
and preventing weak-group (:W) reset.

[ ... ]

> diff --git a/tools/perf/util/nvme_pmu.c b/tools/perf/util/nvme_pmu.c
> new file mode 100644
> index 0000000000000..d42cd761363ab
> --- /dev/null
> +++ b/tools/perf/util/nvme_pmu.c

[ ... ]

> +	{ "endurance_data_units_read",
> +	  "Endurance group data units read (in billions of bytes)",
> +	  "1000000000B", NVME_ENDURANCE(16, data_units_read) },
> +	{ "endurance_data_units_written",
> +	  "Endurance group data units written (in billions of bytes)",
> +	  "1000000000B", NVME_ENDURANCE(16, data_units_written) },
> +	{ "endurance_media_units_written",
> +	  "Endurance group media units written (in billions of bytes)",
> +	  "1000000000B", NVME_ENDURANCE(16, media_units_written) },

[Severity: Medium]
Should the scale_unit for endurance_data_units_read,
endurance_data_units_written, and endurance_media_units_written be
"512000B" rather than "1000000000B"?

In the NVMe Endurance Group Information Log Page (Log ID 09h), only
Endurance Estimate is in billions of bytes; Data Units Read, Data Units
Written, and Media Units Written are in thousands of 512-byte units,
matching SMART (and nvmet_execute_get_log_page_endgrp() in
drivers/nvme/target/admin-cmd.c).  Using "1000000000B" over-reports byte
counts for these three events by 1953.125x.

[ ... ]

> +	nvm->pmu.cpus =3D perf_cpu_map__new_int(0);
> +	if (!nvm->pmu.cpus) {
> +		perf_pmu__delete(&nvm->pmu);
> +		return NULL;
> +	}

[Severity: Medium]
Does hardcoding pmu.cpus to CPU 0 without setting is_uncore or
system_wide drop events under perf stat -C and inflate them under -p?

With is_uncore left false, __perf_evlist__propagate_maps() intersects a
user CPU list such as -C 1-3 with pmu_cpus {0} into an empty map and
silently removes the event via perf_evlist__remove().  Likewise, under
perf stat -p on a multi-threaded process, evsel->core.system_wide stays
false so all T target threads are assigned to the evsel; because
evsel__nvme_pmu_read() reads the full controller-wide value for every
thread slot, process_counter_values() sums T copies (reporting T times
the real delta or temperature).

[ ... ]

> +	/* Assume all supported if we can't test. */
> +	memset(nvm->log_supported, 1, sizeof(nvm->log_supported));
> +
> +	snprintf(path, sizeof(path), "/dev/%s", nvm->dev_name);
> +	fd =3D open(path, O_RDONLY | O_CLOEXEC);
> +	if (fd < 0)
> +		return;
> +
> +	if (nvme_get_log_smart(fd, NVME_NSID_ALL, true, &smart_log) !=3D 0)
> +		nvm->log_supported[NVME_LOG_SMART] =3D false;

[Severity: Low]
Will nvme_pmu__check_support() hide all NVMe events when /dev/nvmeX can
be opened read-only without CAP_SYS_ADMIN?

nvme_admin_cmd_allowed() in drivers/nvme/host/ioctl.c requires
CAP_SYS_ADMIN for NVME_IOCTL_ADMIN_CMD and returns -EACCES even on an
O_RDONLY fd.  Checking !=3D 0 treats that kernel permission failure
(ret < 0 with errno =3D=3D EACCES) the same as an unsupported log page
(ret > 0), marking every log page deprecated and hiding all NVMe events
from perf list.

[ ... ]

> +	if (nvme_get_log_zns_changed_zones(fd, NVME_NSID_ALL, true, &zns_log) !=
=3D 0)
> +		nvm->log_supported[NVME_LOG_ZNS] =3D false;

[Severity: Medium]
Can nvme_get_log_zns_changed_zones() succeed when queried with
NVME_NSID_ALL?

Per the NVMe Zoned Namespace Command Set Specification, the Zone
Descriptor Changed Notices Log Page (Log ID BFh) is namespace-scoped, so
spec-compliant controllers reject NVME_NSID_ALL (0xFFFFFFFF) with an NVMe
status error.  Both nvme_pmu__check_support() and nvme_pmu__read_val()
pass NVME_NSID_ALL, which hides zns_nrzid in perf list and causes
explicit reads of zns_nrzid to fail with -EOPNOTSUPP.

[ ... ]

> +	switch (log_type) {
> +	case NVME_LOG_SMART:
> +		ret =3D nvme_get_log_smart(fd, NVME_NSID_ALL, true, &log.smart);
> +		break;
> +	case NVME_LOG_ENDURANCE:
> +		ret =3D nvme_get_log_endurance_group(fd, NVME_DEFAULT_ENDGID, &log.end=
urance);
> +		break;
> +	case NVME_LOG_FDP:
> +		ret =3D nvme_get_log_fdp_stats(fd, NVME_DEFAULT_ENDGID, 0,
> +					     sizeof(log.fdp), &log.fdp);
> +		break;
> +	case NVME_LOG_ERROR:
> +		ret =3D nvme_get_log_error(fd, 1, true, &log.error);
> +		break;
> +	case NVME_LOG_ZNS:
> +		ret =3D nvme_get_log_zns_changed_zones(fd, NVME_NSID_ALL, true, &log.z=
ns);
> +		break;
> +	default:
> +		return -EINVAL;
> +	}

[Severity: Low]
Could sibling events from the same log page share a cached log-page
snapshot instead of issuing a full Get Log Page ioctl per event?

Monitoring multiple SMART or Endurance Group events together currently
submits a separate synchronous Admin ioctl for each field (up to 13x for
SMART) and discards the rest of the 512-byte log page, multiplying Admin
Queue traffic and reading sibling fields from non-atomic snapshots.

> +	if (ret < 0)
> +		return -errno ?: -EIO;
> +	if (ret > 0)
> +		return -EOPNOTSUPP;

[Severity: Low]
Does returning -EOPNOTSUPP or -EACCES from evsel__nvme_pmu_open() cause
stat_handle_error() to retry through evsel__fallback() with a mutated
event name?

evsel__fallback() does not skip NVMe PMUs, so on -EOPNOTSUPP (for an
unsupported log page) it appends H and sets exclude_guest =3D 1, and on
-EACCES (when perf_event_paranoid > 1) it appends u and sets
exclude_kernel =3D 1, triggering a redundant failing open and printing
misleading fallback warnings.  Returning false early in evsel__fallback()
for NVMe PMUs would avoid this.

[ ... ]

> +	for (idx =3D start_cpu_map_idx; idx < end_cpu_map_idx; idx++) {
> +		for (thread =3D 0; thread < nthreads; thread++) {
> +			uint64_t *initial_val;
> +			int fd =3D open(path, O_RDONLY | O_CLOEXEC);
> +
> +			FD(evsel, idx, thread) =3D fd;
> +			if (fd < 0) {
> +				err =3D -errno ?: -EIO;
> +				goto out_close;
> +			}
> +			initial_val =3D xyarray__entry(evsel->nvme.initial_values, idx, threa=
d);
> +			err =3D nvme_pmu__read_val(fd, evsel->core.attr.config, initial_val);

[Severity: Medium]
Can opening one /dev/nvmeX fd per target thread exhaust RLIMIT_NOFILE and
fan out redundant Admin ioctls on multi-threaded workloads?

Because NVMe evsels inherit the full thread map when system_wide is
false, profiling a T-thread target with E NVMe events opens E * T
descriptors without hitting the EMFILE rlimit__increase_nofile() path in
evsel__open_cpu() (failing once E * T exceeds 1024), and submits E * T
identical synchronous Admin ioctls on open and on every interval read
even though NVMe log pages are controller-global.

[ ... ]

> +	delta =3D val >=3D base ? val - base : val;
> +
> +	if (old_count) {
> +		if (nvme_pmu__is_gauge(evsel->core.attr.config))
> +			count->val =3D old_count->val + val;
> +		else
> +			count->val =3D delta;

[Severity: Medium]
Can assigning delta directly to count->val in interval mode underflow in
evsel__compute_deltas() if a cumulative counter resets or decreases?

In perf stat -I, evsel__compute_deltas() computes count->val - tmp.val as
unsigned 64-bit integers.  If interval 1 reports delta =3D 50 and a
controller reset before interval 2 causes val < base so delta =3D 10,
count->val - tmp.val wraps to UINT64_MAX - 39, producing a bogus ~2^64
spike (and multi-zettabyte output after 512000B scaling).

[ ... ]

> diff --git a/tools/perf/util/nvme_pmu.h b/tools/perf/util/nvme_pmu.h
> new file mode 100644
> index 0000000000000..707ee362c81f0
> --- /dev/null
> +++ b/tools/perf/util/nvme_pmu.h

[ ... ]

> +#ifdef HAVE_LIBNVME_SUPPORT
> +#include <libnvme.h>
> +
> +#define NVME_CONFIG(log, size, offset) \
> +	(((uint64_t)(log) << 24) | ((uint64_t)(size) << 16) | (offset))

[ ... ]

> +#define NVME_FDP(size, field) \
> +	NVME_CONFIG(NVME_LOG_FDP, size, offsetof(struct nvme_fdp_stats_log, fie=
ld))

[Severity: Medium]
Will unconditional use of struct nvme_fdp_stats_log and
nvme_get_log_fdp_stats() break builds against libnvme 1.0 through 1.3?

tools/build/feature/test-libnvme.c only probes nvme_scan() and
nvme_free_tree(), so HAVE_LIBNVME_SUPPORT is enabled on distributions
shipping libnvme 1.0-1.3 where the libnvme 1.4+ FDP APIs do not exist,
causing default perf builds to fail unless NO_LIBNVME=3D1 is passed.
Also, including <libnvme.h> and the NVME_* macros in nvme_pmu.h pulls
libnvme headers into unrelated core files (builtin-stat.c, evsel.c,
parse-events.c, pmu.c, pmus.c) that do not use them.

[ ... ]

> diff --git a/tools/perf/util/pmus.c b/tools/perf/util/pmus.c
> index 8d3238fd23f10..a831e4f81606e 100644
> --- a/tools/perf/util/pmus.c
> +++ b/tools/perf/util/pmus.c

[ ... ]

> @@ -45,18 +46,21 @@ enum perf_tool_pmu_type {
>  	PERF_TOOL_PMU_TYPE_PE_OTHER,
>  	PERF_TOOL_PMU_TYPE_TOOL,
>  	PERF_TOOL_PMU_TYPE_HWMON,
> +	PERF_TOOL_PMU_TYPE_NVME,
>  	PERF_TOOL_PMU_TYPE_DRM,
> =20
>  #define PERF_TOOL_PMU_TYPE_PE_CORE_MASK (1 << PERF_TOOL_PMU_TYPE_PE_CORE)
>  #define PERF_TOOL_PMU_TYPE_PE_OTHER_MASK (1 << PERF_TOOL_PMU_TYPE_PE_OTH=
ER)
>  #define PERF_TOOL_PMU_TYPE_TOOL_MASK (1 << PERF_TOOL_PMU_TYPE_TOOL)
>  #define PERF_TOOL_PMU_TYPE_HWMON_MASK (1 << PERF_TOOL_PMU_TYPE_HWMON)
> +#define PERF_TOOL_PMU_TYPE_NVME_MASK (1 << PERF_TOOL_PMU_TYPE_NVME)
>  #define PERF_TOOL_PMU_TYPE_DRM_MASK (1 << PERF_TOOL_PMU_TYPE_DRM)
> =20
>  #define PERF_TOOL_PMU_TYPE_ALL_MASK (PERF_TOOL_PMU_TYPE_PE_CORE_MASK |	\
>  					PERF_TOOL_PMU_TYPE_PE_OTHER_MASK | \
>  					PERF_TOOL_PMU_TYPE_TOOL_MASK |	\
>  					PERF_TOOL_PMU_TYPE_HWMON_MASK | \
> +					PERF_TOOL_PMU_TYPE_NVME_MASK | \
>  					PERF_TOOL_PMU_TYPE_DRM_MASK)
>  };

[Severity: Medium]
Does adding PERF_TOOL_PMU_TYPE_NVME_MASK to PERF_TOOL_PMU_TYPE_ALL_MASK
trigger nvme_scan() and Admin ioctls on unrelated perf commands?

Every perf_pmus__scan() and perf_pmus__scan_skip_duplicates() caller
(including perf record via write_pmu_mappings() and filtered commands
like perf list hw or perf list --unit cpu) passes
PERF_TOOL_PMU_TYPE_ALL_MASK, running nvme_scan(NULL) even when no NVMe
events were requested, which contradicts the commit message.  Worse,
perf_pmus__print_pmu_events() calls nvme_pmu__for_each_event() ->
nvme_pmu__check_support() on every non-deduplicated nvme_nvmeX PMU before
pmu_glob/event_glob filtering, issuing 5 blocking Admin Get Log Page
ioctls per controller on unrelated perf list invocations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214215445.1896=
086-1-irogers@google.com?part=3D2
