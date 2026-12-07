Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634152;
	b=2zJecAbhQ69rOOblxvAK9UaSuNl+A6305FBK/WhbFbAuFyOv16Qdg0AGO3GyNOPNUbVm
	 o4rRMe3vBLfKneWT2Cbcur6gvl0/A5dm3Qs8HamqswVmKH4iginuF1/GmsoV9/KEhcKkL
	 W+BmBCv9vTZb4ljeCIoafPJ4VS6QScJAIqu0xRbJbe8uJuocC+usQPH/NtSQne4JRocCJ
	 w2O/1JIihtyhDJMwhe5EktBHBSJG6GHJqmmh9pxn40sDc15151QQadZClETrvragEGGMH
	 vRQkoEE5wWXOZtBefUZtzv7ZcmMK9zHmBcxthuHJDSVnMJOQRz0ph/7BKK6aePTW2bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634152;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=yxFxJBUnBAHAc0ymx5Bq3ha0LNMu+037N1noaG5BBSA=;
	b=ObFCooHjaLFhrMk6OrSbn6anBgOWuxpN8S5h1KVneBhsDQtdweCtLPX+VNr+y8e8TzxA
	 KKIQJuM/3gKBhTzSe8FXx4PgLZEXOlgFXaGCbn6n2iIw1aoR6gw0lHLIzTDmFxPsIwSur
	 OwJk316C23Wilb7Ms7vl9jGXN6n7WDcdQWbBNhPT6QGoihQ6LVXmjLkuQpbgtnyAnZazT
	 LQpEhflezixH6WHue39OGAvJ1mhENt/pQe0Eq75YCzozcAwQDS5oQG/WMh9rPeRS7TTUg
	 VgTGZ4qjhiF2OnSbdnUh74hbu9KRSrBwAGLWukXT9eWLV4ghoR5IInk+pkDH6I4Yidg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hwj5vjv4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0F80606A31D
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 09:02:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hwj5vjv4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EB671F00936;
	Mon,  7 Dec 2026 09:02:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796634152;
	bh=yxFxJBUnBAHAc0ymx5Bq3ha0LNMu+037N1noaG5BBSA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hwj5vjv4c4q1dejMfAiw59pfWqEHoQwkKzr8q5uu09752y83iqhcdW19+LfgBFhAm
	 H5vjkz7RUnx0s7FH3hYgai3tZ0aTh9key3JdEQBT8F8oUbq2xc9oVmRsn93Tzmy5tJ
	 ehDbNKtwR8SbDfbkdJF/ZNMHMwNLboctfH3M1KXNX7/mXKo5TYnfS/Ckp9J3JoS/cq
	 1eTGUmTx22EQDRYH1slpV17y1I2DOgRNMS4Wjvr1wYr/GUoZ80Dr96D83uAXe36kPB
	 +S7v+3FAfKJb5ThK7ajmFVHsJ9ZRv1A9NaL1Z3QeM3EkEMxLfyo2ILsRLjomWTbv8T
	 HAdj3z92THH/Q==
Message-ID: <sashiko-outbox-253648@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 14/16] perf sysinfo: Add sysinfo subcommand
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261207043534.1163844-15-irogers@google.com>
References: <20261207043534.1163844-1-irogers@google.com>
 <20261207043534.1163844-15-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 09:02:32 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] perf sysinfo: shared e->supported flag leaks memory events
  across PMUs
- [Medium] perf sysinfo: failed live PMU probe misreported as missing
  hardware features
- [Low] perf sysinfo: pmu_event_counts() misclassifies selectable PMU
  event as JSON
- [Low] perf sysinfo: missing explicit sys/types.h include for ssize_t
- [Low] perf sysinfo: Advanced rating claims user rdpmc when probing is
  disabled
- [Low] perf sysinfo: uncached O(P^2*E) PMU lookups in
  print_recorded_events()
--

commit b247df2421a84de5ef6233d7d42ff1c555de6f9f
Author: Ian Rogers <irogers@google.com>

perf sysinfo: Add sysinfo subcommand

This commit adds the perf sysinfo subcommand to display and probe PMU
and system performance monitoring capabilities on a live system or from
a perf.data file.

> diff --git a/tools/perf/builtin-sysinfo.c b/tools/perf/builtin-sysinfo.c
> new file mode 100644
> index 0000000000000..1ee28cd4b437b
> --- /dev/null
> +++ b/tools/perf/builtin-sysinfo.c
> @@ -0,0 +1,2077 @@

[ ... ]

> +static bool evsel_matches_pmu(const struct evsel *evsel,
> +			      const struct perf_pmu *pmu, bool show_all)
> +{
> +	struct perf_pmu *ev_pmu =3D evsel->pmu;
> +	const char *ev_pmu_name;
> +
> +	if (!ev_pmu || ev_pmu->pmus !=3D pmu->pmus) {
> +		ev_pmu =3D pmu->pmus ? perf_pmus__find_by_attr(pmu->pmus, &evsel->core=
.attr)
> +				   : evsel__find_pmu(evsel);
> +	}

[Severity: Low]
Can this lookup become O(P^2 * E) when printing PMUs from a perf.data file
with -p, -a, -v, or -j?

Evsels loaded from perf.data start with evsel->pmu as NULL, and pmu->pmus
is non-NULL, so evsel_matches_pmu() always calls perf_pmus__find_by_attr()
without caching the result on evsel->pmu.  Because print_recorded_events()
iterates over all evsels for each printed PMU and perf_pmus__find_by_attr()
linearly walks the PMU lists, large multi-socket perf.data files with many
PMUs and evsels will repeat the same linear scans.

Caching the resolved PMU on evsel->pmu (as evsel__find_pmu() does) or
grouping evsels by PMU before the print loop would avoid the repeated scans.

[ ... ]

> +static void pmu_event_counts(struct perf_pmu *pmu, size_t *out_total,
> +			     size_t *out_sysfs, size_t *out_json)
> +{
> +	size_t total =3D perf_pmu__num_events(pmu);
> +	size_t sysfs;
> +
> +	if (pmu->type =3D=3D PERF_TYPE_TRACEPOINT ||
> +	    (pmu->type >=3D PERF_PMU_TYPE_DRM_START &&
> +	     pmu->type <=3D PERF_PMU_TYPE_DRM_END) ||
> +	    (pmu->type >=3D PERF_PMU_TYPE_HWMON_START &&
> +	     pmu->type <=3D PERF_PMU_TYPE_HWMON_END))
> +		sysfs =3D total;
> +	else
> +		sysfs =3D pmu->sysfs_aliases;
> +
> +	*out_total =3D total;
> +	*out_sysfs =3D sysfs;
> +	*out_json =3D total > sysfs ? total - sysfs : 0;
> +}

[Severity: Low]
Does pmu_event_counts() misclassify the selectable PMU event as a JSON
event?

perf_pmu__num_events() adds 1 to total when pmu->selectable is set, but
that extra event is not included in pmu->sysfs_aliases.  For selectable
PMUs such as intel_pt or arm_spe_0 with no JSON events, subtracting only
sysfs from total reports 1 JSON event per PMU and inflates
total_json_events in the summary.

> +
> +static void print_mem_events_static(FILE *fp, struct strbuf *buf,
> +				    const struct perf_pmu *pmu, bool json)
> +{
> +	bool first =3D true;
> +
> +	if (!pmu->mem_events)
> +		return;
> +
> +	perf_pmu__mem_events_init_pmu((struct perf_pmu *)pmu);
> +
> +	for (int j =3D 0; j < PERF_MEM_EVENTS__MAX; j++) {
> +		struct perf_mem_event *e =3D perf_pmu__mem_events_ptr((struct perf_pmu=
 *)pmu, j);
> +		char ev_buf[256];
> +		const char *s;
> +
> +		if (!e || !e->tag || !e->supported)
> +			continue;

[Severity: Medium]
Can reading e->supported here leak memory events from an earlier PMU into
later PMUs that share the same static perf_mem_event table?

perf_pmu__mem_events_init_pmu() updates e->supported with bitwise OR and
never clears bits set by earlier PMUs.  When multiple PMUs share a static
table such as perf_mem_events_intel, any event supported by an earlier PMU
stays marked supported and is falsely printed in text and JSON output for
later PMUs whose sysfs directories do not expose it.

print_system_summary() has the same pattern of calling
perf_pmu__mem_events_init_pmu() and reading e->supported instead of using
perf_pmu__has_mem_events(), which checks per-PMU sysfs availability without
mutating the shared table.

[ ... ]

> +	if (perf_data__is_pipe(session->data)) {
> +		while (remaining > 0) {
> +			size_t chunk =3D min_t(size_t, remaining, sizeof(buf));
> +			ssize_t ret =3D perf_data__read(session->data, buf, chunk);

[Severity: Low]
This uses ssize_t without an explicit #include <sys/types.h> at the top of
tools/perf/builtin-sysinfo.c.  It currently relies on a transitive include
from util/strbuf.h, which can break if headers change across glibc/musl
builds.

[ ... ]

> +			if (probed && pmu->probed.checked) {
> +				core_probed =3D true;
> +				if (pmu->probed.open_supported && pmu->probed.can_sample)
> +					core_can_sample =3D true;
> +				if (pmu->probed.open_supported && pmu->probed.max_precise > 0) {
> +					core_precise =3D true;
> +					if (pmu->probed.max_precise > max_precise)
> +						max_precise =3D pmu->probed.max_precise;
> +				}
> +				if (pmu->probed.open_supported && pmu->probed.can_user_rdpmc)
> +					core_rdpmc =3D true;
> +				if (pmu->probed.open_supported && pmu->probed.can_branch_stack)
> +					core_branch_stack =3D true;
> +				if (pmu->probed.open_supported && pmu->probed.can_leader_sampling)
> +					core_leader_sampling =3D true;
> +			} else {

[Severity: Medium]
When perf_event_open() fails during live probing (for example with EACCES
or EPERM under kernel.perf_event_paranoid >=3D 2), does this misreport core
hardware capabilities as missing?

__perf_pmu__probe() still sets pmu->probed.checked =3D true when
open_supported is false.  Entering the probed branch without checking
pmu->probed.open_supported skips the static sysfs fallback, omits the
probe error reason, and reports sampling, precise events, branch stack,
rdpmc, and leader sampling as missing, downgrading the system rating to
Basic.

The pmu->mem_events check right below has the same issue, leaving
core_mem_events false instead of falling back to static detection when
open_supported is false.

[ ... ]

> +	} else if (core_precise && core_branch_stack && (!core_probed || core_r=
dpmc) &&
> +		   !strlist__empty(mem_bw_pmus) && max_drill_lvl >=3D 2) {
> +		const char *core_adv =3D "precise sampling, branch stack (LBR), user r=
dpmc";
> +		const char *sys_adv =3D "bus PMUs, and metric drill-down";
> +
> +		fprintf(fp, " ");
> +		color_fprintf(fp, PERF_COLOR_GREEN, "Advanced");
> +		fprintf(fp, " (core PMU with %s, %s)\n", core_adv, sys_adv);

[Severity: Low]
Should the Advanced rating text omit "user rdpmc" when core_probed is
false?

With --no-probe or -i perf.data, rdpmc support is never checked and the
rdpmc feature line is skipped, so claiming user rdpmc in the rating
description is misleading.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207043534.1163=
844-1-irogers@google.com?part=3D14
