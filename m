Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797293823;
	b=W7pl2nY7mmhUkT9TiRPP38emAv6LQyN09cfcU6ZtGn8GxoJ3keVIE+R4dgTnzUHgGw9n
	 W156x04EH5sL7l5KVvuSN+cVGWHsVus8oaaE7/P7UQ7d3ouzhviCeQ40lpHa+ZSLcZa+A
	 P3lAvo1z3nKmaE82rfgEKlwL4R1H4ZqLAMLASBuxIcTiAguSqiBQ1IgRzJ43/C+/0EcKg
	 mq0QpU8HViP1xryIJFGeVE2RfYC40p7/Sr2D7DK9jNZksictEevJaWBbes6QP0mr5u4Gs
	 ROH71ZNYjHQ3dsIYIujek5JPB1/HcQVzvW/cbYEYa1clx5CAmD4WxKzjqYfc6yoGxlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797293823;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ro3+rzH1YNmXqoNDxc4e2x5se8KOHHFsopmfw4I6pv0=;
	b=SI64Q7oQQBi/2CrP/n2O/szOXJRLtBZnC+1TKTo0hG0IsiQ7rbl3/GCucn6bSgmIBQ3U
	 0POv//cpc8OBVoRSNlZPV7jAMujtQ30G5gil1q3oOvKk8ClATwHFdZLYWLmp7V6B1c5J8
	 77irEhr1VlZtYDRWMIt4EmglvkftsL3SGZPIf6qqYW2FjE1Lct4lwVA/qmXAT9EzuVKaq
	 ZnJY2MtQR9uIp5EKUSEOvCWynfmtuCdYvd21ZLzFUFtlpSP266IdsUqUM9Szk4kEu4IqC
	 5sWfKYPJTRpX/cLg/lnHLJGjAeDo04NrvBoUAQ2wYyVgIj2KnmVC4fn4O9M4hg9tgMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oc8xFd2F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64706606A31D
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 00:17:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oc8xFd2F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C25B51F00936;
	Tue, 15 Dec 2026 00:17:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797293823;
	bh=ro3+rzH1YNmXqoNDxc4e2x5se8KOHHFsopmfw4I6pv0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oc8xFd2FFc+Hair8cKt2seX7UpH96rah7kwSbpQG5C6Ko4jAJ1nw+O5PkNuvKZqYN
	 I+E1RecgqggNE3bHxwFTIhsA4IFxjp3CeYXfxnrDWRBRg4m4L0BTsgShi1/PXj5amE
	 FBz/8NleVAC+w/EbGYCSCoBNY4yHb8WyDrbMwTwY8p9Ujn5CnfHPWt9xZfj0Gg+UAG
	 iw5IDLBv/HjSonKwFIHeuSUY/9aK9Js1g2XqC4/gM76YyrL23Tg5UK+CV/su0dN+fs
	 AdAJJUTqq6RiQaNpaEng7zfxzAog6TVWWZFv7r0/NmrRF5eVhdqQGWOz/7G4Wr0277
	 BiWnbt4YK1F1Q==
Message-ID: <sashiko-outbox-269688@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/3] perf pmu: Implement tool-provided NVMe PMU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org, linux-nvme@lists.infradead.org
In-Reply-To: <20261214234435.2843203-3-irogers@google.com>
References: <20261214234435.2843203-1-irogers@google.com>
 <20261214234435.2843203-3-irogers@google.com>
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
Date: Tue, 15 Dec 2026 00:17:02 +0000

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [Medium] perf nvme: pinning pmu.cpus to CPU 0 drops events under -C
  aggregation
- [Medium] perf nvme: evsel__nvme_pmu_read() fabricates values while
  disabled
- [Medium] perf nvme: cpu=3D passthrough multiplies FDs, ioctls, and
  summed counts
- [Medium] perf pmu: perf list probes all NVMe drives due to naming and
  JSON pmu_glob
- [Medium] perf pmu: nvme_ctrl__find_zns_nsid() misses multipath ZNS
  namespaces
- [Medium] perf pmu: hardcoded ENDGID 1 breaks Endurance Group and FDP
  log queries
- [Medium] perf stat: out-of-bounds read in --per-thread display for
  NVMe events
- [Low] perf nvme: nvme_pmu__check_support() advertises ZNS when
  zns_nsid is 0
- [Low] perf nvme: group enable/disable error aborts remaining NVMe
  members
- [Low] perf nvme: log cache bypassed on open, enable, and disable paths
- [Low] perf pmu: NVMe probing and reads misclassify all positive NVMe
  status codes
--

commit b57e1f6db0fa0bd49d2b0fbaf237838e522ef4a5
Author: Ian Rogers <irogers@google.com>

perf pmu: Implement tool-provided NVMe PMU

This commit adds a tool-provided PMU backed by libnvme that exposes NVMe
controller log page counters (SMART, Endurance Group, FDP, Error, and ZNS)
for /dev/nvmeX devices in perf list and perf stat.

> diff --git a/tools/perf/builtin-list.c b/tools/perf/builtin-list.c
> index 47668d66c395a..36ff39264f7a6 100644
> --- a/tools/perf/builtin-list.c
> +++ b/tools/perf/builtin-list.c

[ ... ]

> @@ -540,6 +541,25 @@ static bool default_skip_duplicate_pmus(void *ps)
>  	return !print_state->long_desc;
>  }
> =20
> +static bool default_skip_pmu(void *ps, const struct perf_pmu *pmu)
> +{
> +	struct print_state *print_state =3D ps;
> +
> +	if (!perf_pmu__is_nvme(pmu))
> +		return false;
> +
> +	if (print_state->pmu_glob &&
> +	    (!pmu->name || !strglobmatch(pmu->name, print_state->pmu_glob)))
> +		return true;
> +
> +	if (print_state->event_glob &&
> +	    !strglobmatch_nocase("nvme", print_state->event_glob) &&
> +	    !nvme_pmu__has_matching_event(pmu, print_state->event_glob))
> +		return true;
> +
> +	return false;
> +}
> +

[ ... ]

> @@ -651,6 +672,7 @@ int cmd_list(int argc, const char **argv)
>  			.print_event =3D json_print_event,
>  			.print_metric =3D json_print_metric,
>  			.skip_duplicate_pmus =3D json_skip_duplicate_pmus,
> +			.skip_pmu =3D default_skip_pmu,
>  		};
>  	} else {
>  		ps->last_topic =3D strdup("");

[Severity: Medium]
Does perf list still end up probing every NVMe controller in JSON mode and
in default output?

In JSON mode ps points to &json_ps.common, but cmd_list() only sets
ps->pmu_glob for --unit and --cputype inside the non-JSON else branch, and
the tracepoint branch sets default_ps.pmu_glob instead of ps->pmu_glob.
Queries such as perf list -j tracepoint or perf list -j --unit cpu therefore
reach default_skip_pmu() with both pmu_glob and event_glob NULL and issue up
to five synchronous Admin Get Log Page ioctls per controller.

In addition, nvme_pmu__new() names controllers nvme_nvme0, nvme_nvme1, and
so on without an underscore before the numeric index, so
pmu_name_len_no_suffix() cannot strip the suffix and
perf_pmus__scan_skip_duplicates() probes every NVMe controller on default
perf list.

[ ... ]

> diff --git a/tools/perf/util/evsel.c b/tools/perf/util/evsel.c
> index 72f34098e1e56..c23a86303c9f6 100644
> --- a/tools/perf/util/evsel.c
> +++ b/tools/perf/util/evsel.c

[ ... ]

> @@ -1906,6 +1906,8 @@ int evsel__enable_cpu(struct evsel *evsel, int cpu_=
map_idx)
> =20
>  	if (evsel__is_tool(evsel))
>  		err =3D evsel__tool_pmu_enable_cpu(evsel, cpu_map_idx);
> +	else if (evsel__is_nvme(evsel))
> +		err =3D evsel__nvme_pmu_enable_cpu(evsel, cpu_map_idx);
>  	else
>  		err =3D perf_evsel__enable_cpu(&evsel->core, cpu_map_idx);

[ ... ]

> @@ -1976,6 +1980,8 @@ int evsel__disable_cpu(struct evsel *evsel, int cpu=
_map_idx)
> =20
>  	if (evsel__is_tool(evsel))
>  		err =3D evsel__tool_pmu_disable_cpu(evsel, cpu_map_idx);
> +	else if (evsel__is_nvme(evsel))
> +		err =3D evsel__nvme_pmu_disable_cpu(evsel, cpu_map_idx);
>  	else
>  		err =3D perf_evsel__disable_cpu(&evsel->core, cpu_map_idx);

[Severity: Low]
If an NVMe Admin ioctl fails while disabling or enabling one member of a
multi-event NVMe group, does this leave the remaining members out of sync
with evsel->disabled?

Unlike tool PMU callbacks, evsel__nvme_pmu_disable_cpu() and
evsel__nvme_pmu_enable_cpu() can return negative errors, but
evsel__disable_cpu() and evsel__disable() gate the for_each_group_member()
loop on !err and return on the first member error.  __evlist__disable()
discards that return value and marks every member disabled =3D true, leaving
skipped NVMe members with nvme.state->active still true so they keep reading
live values while marked disabled.  The same early abort happens in
evsel__enable_cpu() and evsel__enable().

[ ... ]

> diff --git a/tools/perf/util/nvme_pmu.c b/tools/perf/util/nvme_pmu.c
> new file mode 100644
> index 0000000000000..0cc8b2b576686
> --- /dev/null
> +++ b/tools/perf/util/nvme_pmu.c
> @@ -0,0 +1,1069 @@

[ ... ]

> +/* Valid NVMe Endurance Group Identifiers start at 1 (0 is reserved). */
> +#define NVME_DEFAULT_ENDGID 1

[Severity: Medium]
Does hardcoding NVME_DEFAULT_ENDGID to 1 break Endurance Group and FDP
events on controllers whose active Endurance Group ID is not 1?

Both nvme_pmu__check_support() and nvme_pmu__read_val() pass
NVME_DEFAULT_ENDGID unconditionally, with no discovery from Identify
Namespace and no event term to select an ENDGID.  For example, Linux nvmet
maps the requested LSI directly to NSID in
nvmet_execute_get_log_page_endgrp(), so any target without NSID 1 rejects
LSI 1 and marks all Endurance Group and FDP events unsupported; on
multi-endurance-group drives, groups other than 1 are silently omitted.

[ ... ]

> +	nvm->pmu.cpus =3D perf_cpu_map__new_int(0);
> +	if (!nvm->pmu.cpus) {
> +		perf_pmu__delete(&nvm->pmu);
> +		return NULL;
> +	}
> +	nvm->pmu.is_uncore =3D true;

[Severity: Medium]
Does pinning nvm->pmu.cpus to CPU 0 together with setting
evsel->core.system_wide =3D true in __add_event() drop NVMe events under -C
with CPU-scoped aggregation?

Because evsel->core.system_wide is true, __perf_evlist__propagate_maps()
skips replacing evsel->core.cpus with user_requested_cpus, leaving the NVMe
event on CPU 0.  When perf stat runs with -C <cpu> excluding CPU 0's domain
and an aggregation mode such as -A or --per-core, perf_stat_init_aggr_mode()
builds stat_config.aggr_map from user_requested_cpus only, so
process_counter_values() discards the CPU 0 reading and
should_skip_zero_counter() omits the event from output.

[ ... ]

> +static bool nvme_pmu__probe_unsupported(int ret, int saved_errno)
> +{
> +	return ret > 0 ||
> +	       (ret < 0 && (saved_errno =3D=3D ENOTTY || saved_errno =3D=3D EOP=
NOTSUPP));
> +}

[Severity: Low]
Can treating every ret > 0 from libnvme as unsupported misclassify transient
controller errors?

nvme_user_cmd() returns the positive 16-bit NVMe completion status for all
non-zero controller completions, including transient errors such as
NVME_SC_INTERNAL, NVME_SC_ABORT_REQ, and NVME_SC_ANA_TRANSITION.  Masking
the status code to distinguish unsupported log/field errors from runtime I/O
errors would avoid permanently marking a supported log page deprecated in
nvme_pmu__check_support() and reporting -EOPNOTSUPP instead of -EIO/-EAGAIN
in nvme_pmu__read_val().

[ ... ]

> +	/* Assume all supported if we can't test. */
> +	memset(nvm->log_supported, 1, sizeof(nvm->log_supported));
> +
> +	snprintf(path, sizeof(path), "/dev/%s", nvm->dev_name);
> +	fd =3D open(path, O_RDONLY | O_CLOEXEC);
> +	if (fd < 0)
> +		return;

[Severity: Low]
Should nvm->log_supported[NVME_LOG_ZNS] be cleared when !nvm->zns_nsid
before open() is attempted?

For an unprivileged perf list on a non-ZNS controller, open() fails (or an
earlier probe hits EACCES/EPERM) and returns before the !nvm->zns_nsid check
at the end of nvme_pmu__check_support(), advertising zns_nrzid as supported
even though nvme_pmu__read_val() unconditionally returns -EOPNOTSUPP when
zns_nsid is 0.

[ ... ]

> +static bool nvme_pmu__is_passthrough_term(const struct parse_events_term=
 *term)
> +{
> +	return term->type_term =3D=3D PARSE_EVENTS__TERM_TYPE_NAME ||
> +	       term->type_term =3D=3D PARSE_EVENTS__TERM_TYPE_METRIC_ID ||
> +	       term->type_term =3D=3D PARSE_EVENTS__TERM_TYPE_CPU;
> +}

[Severity: Medium]
Does allowing PARSE_EVENTS__TERM_TYPE_CPU on controller-wide NVMe events
multiply both reported counts and Admin ioctls when a multi-CPU mask is
passed (for example cpu=3D0-3)?

Because perf_pmu__reads_only_on_cpu_idx0() only returns true for
PERF_PMU_TYPE_TOOL and is_pmu_uncore is true,
__perf_evlist__propagate_maps() preserves all C CPUs from cpu=3D.
evsel__nvme_pmu_open() then opens C FDs to /dev/nvmeX, nvme_pmu__read_val()
misses log_cache on cpu_map_idx 1..C-1 because consumed_mask keys only on
event_idx, and AGGR_GLOBAL sums all C copies together, multiplying
smart_temperature and I/O counters by C.

[ ... ]

> +static uint32_t nvme_ctrl__find_zns_nsid(nvme_ctrl_t c)
> +{
> +	nvme_ns_t n;
> +
> +	nvme_ctrl_for_each_ns(c, n) {
> +		if (nvme_ns_get_csi(n) =3D=3D NVME_CSI_ZNS) {
> +			int nsid =3D nvme_ns_get_nsid(n);
> +
> +			if (nsid > 0)
> +				return (uint32_t)nsid;
> +		}
> +	}
> +	return 0;
> +}

[Severity: Medium]
Does nvme_ctrl__find_zns_nsid() miss ZNS namespaces on multipath
controllers?

With CONFIG_NVME_MULTIPATH active, libnvme attaches multipath namespaces to
the subsystem and exposes them on the controller via paths rather than
c->namespaces, so nvme_ctrl_for_each_ns() finds nothing and returns 0.
Checking nvme_ctrl_for_each_path() with nvme_path_get_ns() as well would
prevent zns_nrzid from being marked unsupported and failing with -EOPNOTSUPP
on multipath ZNS drives.

[ ... ]

> +	nvme_pmu__invalidate_cache(nvm, evsel->core.attr.config);
> +	start_disabled =3D evsel->core.attr.disabled ||
> +			 evsel__leader(evsel)->core.attr.disabled;

[ ... ]

> +			err =3D nvme_pmu__read_val(nvm, fd, evsel->core.attr.config,
> +						 &initial_val, /*allow_cache=3D*/false);

[Severity: Low]
Does invalidating log_cache and passing allow_cache=3Dfalse in
evsel__nvme_pmu_open(), evsel__nvme_pmu_enable_cpu(), and
evsel__nvme_pmu_disable_cpu() defeat sibling snapshot sharing in
non-interval perf stat?

Because create_perf_stat_counter() starts events disabled and
__run_perf_stat() calls disable_counters() before read_counters(), all
sibling events on a log page do their open, enable, and final disable reads
uncached, and evsel__nvme_pmu_read() never hits the allow_cache=3Dtrue path.
For all 13 SMART events this issues 38 synchronous Admin ioctls instead of
2 to 3, even though consumed_mask already prevents the same event from
reusing its own snapshot.

[ ... ]

> +	if (!state->active && !state->has_data) {
> +		count->val =3D old_count ? old_count->val : 0;
> +		count->run =3D old_count ? old_count->run : 0;
> +		count->ena =3D old_count ? old_count->ena : 0;
> +		count->lost =3D old_count ? old_count->lost : 0;
> +		return 0;
> +	}
> +
> +	if (nvme_pmu__is_gauge(evsel->core.attr.config)) {
> +		if (state->active) {
> +			err =3D nvme_pmu__read_val(nvm, fd, evsel->core.attr.config,
> +						 &val, /*allow_cache=3D*/true);
> +			if (err) {
> +				count->lost =3D (old_count ? old_count->lost : count->lost) + 1;
> +				errno =3D -err;
> +				return err;
> +			}
> +			state->accumulated =3D val;
> +			state->last_val =3D val;
> +			state->has_data =3D true;
> +		} else {
> +			val =3D state->accumulated;
> +		}
> +		count->val =3D old_count ? old_count->val + val : val;
> +	} else {

[ ... ]

> +	if (old_count) {
> +		count->run =3D old_count->run + 1;
> +		count->ena =3D old_count->ena + 1;
> +		count->lost =3D old_count->lost;
> +	} else {
> +		count->run++;
> +		count->ena++;
> +		count->lost =3D 0;
> +	}

[Severity: Medium]
Does evsel__nvme_pmu_read() fabricate live readings on every interval tick
after an NVMe counter is disabled via --control during perf stat -I?

evsel__nvme_pmu_disable_cpu() snapshots state->accumulated and leaves
state->has_data true.  After process_evlist() flushes the final active
window on EVLIST_CTL_CMD_DISABLE, every subsequent disabled interval still
bypasses the (!state->active && !state->has_data) early return: gauge events
re-add the stale state->accumulated to old_count->val (inflating interval
and --summary totals), and count->run and count->ena keep incrementing
instead of leaving the paused intervals as not counted.  Clearing a pending
snapshot flag on the first post-disable read so later disabled reads copy
old_count unchanged would fix this.

[ ... ]

> diff --git a/tools/perf/util/parse-events.c b/tools/perf/util/parse-event=
s.c
> index aada1ca55b454..ec89237579314 100644
> --- a/tools/perf/util/parse-events.c
> +++ b/tools/perf/util/parse-events.c
> @@ -270,6 +271,8 @@ __add_event(struct list_head *list, int *idx,
>  	evsel->core.requires_cpu =3D pmu ? pmu->is_uncore : false;
>  	evsel->core.is_pmu_core =3D is_pmu_core;
>  	evsel->core.is_pmu_uncore =3D pmu ? pmu->is_uncore : false;
> +	if (perf_pmu__is_nvme(pmu))
> +		evsel->core.system_wide =3D true;
>  	evsel->core.reads_only_on_cpu_idx0 =3D perf_pmu__reads_only_on_cpu_idx0=
(attr);
>  	evsel->pmu =3D pmu;
>  	evsel->alternate_hw_config =3D alternate_hw_config;

[Severity: Medium]
Does setting evsel->core.system_wide =3D true cause an out-of-bounds read in
perf stat --per-thread when monitoring multiple PIDs or a multithreaded
process (for example perf stat --per-thread -p <pid1,pid2>)?

Because evsel->core.system_wide is true, __perf_evlist__propagate_maps()
replaces evsel->core.threads with a 1-entry dummy thread map (pid -1, comm
NULL), while perf_stat_init_aggr_mode() sizes stat_config.aggr_map from
evlist->core.threads with T entries and leaves aggr_get_id NULL.  In
stat-display.c, should_skip_zero_counter() returns false when aggr_get_id is
NULL, so print_aggr_id_std() (and the CSV/JSON equivalents) index the
1-entry evsel->core.threads with id.thread_idx up to T - 1 without bounds
checking, reading past the heap allocation and crashing on %s formatting
(and passing NULL comm for thread_idx 0).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214234435.2843=
203-1-irogers@google.com?part=3D2
