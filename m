Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408261;
	b=qEAAzFnKbKRwVr2028rcEz+El+dK+KTNrgc3nHXseJm8kaVjpgoIMjiRaVP2y66JA6N4
	 LSVwN1ljbd1hyjAPMNzPAvt2aQ16TJRKcS6JkZlI/kZft2DByDSJ/T+4ltpLXTmVnqs/o
	 Pusa08Ju43UW+22/W+2zzDvCZQgCVWSizSOGYQd1+lhQIdV/tpq3mm0X+UV0JkevNvjVV
	 +uoc5mmtcV+/fTJF4KhsomX77qlwhx0Ha6OhzoVx23nMPgsXCkeUnaJcgoYpnW+Wovdzq
	 WGRkeErQr8nwait2W6zPmNZotRTRXjJx3eNmUGpW9AjUz0dpl06+lfnlU9G02e8dHsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408261;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sYkVdkKCMnYfnZ8XRfrywwkNcXiKeql5D7tmS79wcro=;
	b=IaLkK8r2uxcdRSqManX2msMGYa7NiYonq1cgTrMqa9Mb42QEusu7nTzHaS+S6VLLb3Hv
	 qdGCU8uvW5eLFl+f6NMcR6YtHsXt0mnD0zTgINlp3p10WXf/mk8qbuzibmyw+BIuq/dUU
	 HsO2KJ0sioLd4NHx/tk1Jw4zQIP4Xqo7jEqq6ZN4d7GGF5STSvbAnislMqfusFksVkv26
	 FJK9ldvvay8G1+AfE5KHuGKuii+TX8PX+3anX1S49Zto2K+CrdXajiYwbv+dr3CYObxUS
	 NKwUGKsqRQFVMvwF4uKd/5r1IpPA3SoBLl5qRFOGB3B460BeXZpllHesu/yKmxVgT0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JhO+vkwG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7748A606C04A
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 08:04:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JhO+vkwG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B19B1F0180E;
	Wed, 16 Dec 2026 08:04:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797408261;
	bh=sYkVdkKCMnYfnZ8XRfrywwkNcXiKeql5D7tmS79wcro=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JhO+vkwGd5r69CQEjWNzK4pCkZP8q7WtBNfofRapD9SacGet9vUzTYFHBFuduAHJE
	 wyyBOTojQpTn5hwW3BP+c2jIAH4WZB1f6D9zSffwnGuliCe9TpRZsiQOqhDq+49F/J
	 WC47QnIN3/EFDY8N7bA0cxTe2ypVm6EAw84jwOhGUnPMFtw7lkxWrKTSQgd4WYyH++
	 +P4J/89x/6W73kjkYgH094brmF5pmzcOnCg6tH7+ME/vT48pJx2rg+WVXFd1q7xJE4
	 pswkcubSFR5G2PAJDEZ+c24VQi38oTQ7Q/J3BmxvToDPCiPXV3NBPD3s95ObI7MFAt
	 gGCKPFyCaZhtg==
Message-ID: <sashiko-outbox-272441@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 05/16] perf parse-events: Split hardware groups when
 event CPUs differ
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261216074458.971558-6-irogers@google.com>
References: <20261216074458.971558-1-irogers@google.com>
 <20261216074458.971558-6-irogers@google.com>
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
Date: Wed, 16 Dec 2026 08:04:20 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] perf parse-events: eager CPU group splitting breaks global -C
  groups
- [Low] perf parse-events: AUX-absorbed member misguides software
  group_pmu_name
- [Low] perf parse-events: stale force_grouped_leader on non-forced CPU
  split
--

commit 56a8a6787bc50bcef914a38672854c624a720254
Author: Ian Rogers <irogers@google.com>

perf parse-events: Split hardware groups when event CPUs differ

This commit adds a refcounted group_cpus map to struct evsel and updates
evlist__cmp() and parse_events__sort_events_and_fix_groups() to sort and
split event groups when event CPU maps differ.

> diff --git a/tools/perf/util/parse-events.c b/tools/perf/util/parse-event=
s.c
> index e6af05528bd4e..c128896dffcaf 100644
> --- a/tools/perf/util/parse-events.c
> +++ b/tools/perf/util/parse-events.c

[ ... ]

> @@ -2070,8 +2112,14 @@ static int evsel__compute_group_pmu_name(struct ev=
sel *evsel,
>  		 * together.
>  		 */
>  		if (leader_pmu && !perf_pmu__is_software(leader_pmu)) {
> -			group_pmu_name =3D leader_pmu->name;
> -		} else if (leader->core.nr_members > 1) {
> +			if (adopt_cpus)
> +				evsel__adopt_group_cpus(&group_cpus, leader);
> +			if (perf_cpu_map__equal(group_cpus, leader->core.cpus)) {
> +				group_pmu_name =3D leader_pmu->name;
> +				matched =3D true;
> +			}
> +		}
> +		if (!matched && perf_pmu__is_software(pmu) && leader->core.nr_members =
> 1) {
>  			list_for_each_entry(pos, head, core.node) {
>  				struct perf_pmu *pos_pmu;
> =20
> @@ -2083,15 +2131,61 @@ static int evsel__compute_group_pmu_name(struct e=
vsel *evsel,
>  					pos_pmu =3D perf_pmus__scan_core(NULL);
>  				}
>  				if (pos_pmu && !perf_pmu__is_software(pos_pmu)) {
> -					group_pmu_name =3D pos_pmu->name;
> -					break;
> +					if (adopt_cpus)
> +						evsel__adopt_group_cpus(&group_cpus, pos);
> +					if (perf_cpu_map__equal(group_cpus, pos->core.cpus)) {
> +						group_pmu_name =3D pos_pmu->name;
> +						break;
> +					}
>  				}
>  			}
>  		}
>  	}

[Severity: Low]
Can this member scan assign a split-off software follower the PMU name of a
sibling that was itself absorbed into an AUX leader?

In an AUX-led group such as {intel_pt//, uncore_imc_0/cas_count_read/,
cpu/cycles,cpu=3D0/, software/task-clock,cpu=3D0/} on a multi-CPU system wh=
ere
uncore_imc_0 has cpumask 0, the unrestricted uncore event adopts intel_pt's
PMU name and CPUs while its pos->core.cpus remains CPU 0.

For software/task-clock,cpu=3D0/, matching against intel_pt fails so execut=
ion
enters this loop and compares group_cpus against uncore_imc_0's raw
pos->core.cpus.  That matches and breaks before reaching cpu/cycles,cpu=3D0=
/,
splitting the software event into its own group under uncore_imc_0's PMU na=
me.

[ ... ]

> @@ -2248,11 +2346,12 @@ static int parse_events__sort_events_and_fix_grou=
ps(struct list_head *list)
>  				force_grouped_leader =3D pos;
>  		}
>  		cur_leader_pmu_name =3D cur_leader->group_pmu_name;
> -		if (strcmp(cur_leader_pmu_name, pos_pmu_name)) {
> -			/* PMU changed so the group/leader must change. */
> +		if (strcmp(cur_leader_pmu_name, pos_pmu_name) ||
> +		    !perf_cpu_map__equal(cur_leader->group_cpus, pos->group_cpus)) {
> +			/* PMU or CPUs changed so the group/leader must change. */
>  			cur_leader =3D pos;
>  			cur_leaders_grp =3D pos->core.leader;
> -			if (pos_force_grouped && force_grouped_leader =3D=3D NULL)
> +			if (pos_force_grouped)
>  				force_grouped_leader =3D pos;
>  		} else if (cur_leaders_grp !=3D pos->core.leader) {

[Severity: Medium]
Does splitting groups here by parse-time group_cpus break valid hardware
groups when global -C is passed?

__parse_events() runs parse_events__sort_events_and_fix_groups() before
evlist__create_maps() processes target->cpu_list.  For a command such as
perf stat -C 0 -e {cycles/cpu=3D0/,instructions} on a multi-CPU system,
cycles/cpu=3D0/ has CPU 0 while instructions still has all online CPUs at p=
arse
time, so they are split here and a regrouping warning is emitted.

Later, evlist__create_maps() -> perf_evlist__set_maps() ->
__perf_evlist__propagate_maps() replaces evsel->cpus with CPU 0 for every
non-system_wide event.  Both events end up on CPU 0, yet the group remains
broken, losing hardware co-scheduling (and breaking :S leader sampling in
perf record).

[ ... ]

> @@ -2282,7 +2384,11 @@ static int parse_events__sort_events_and_fix_group=
s(struct list_head *list)
>  			}
>  			if (!last_event_was_forced_leader || split_even_if_last_leader_was_fo=
rced) {
>  				if (pos_force_grouped) {
> -					if (force_grouped_leader) {
> +					if (force_grouped_leader &&
> +					    !strcmp(force_grouped_leader->group_pmu_name,
> +						    pos_pmu_name) &&
> +					    perf_cpu_map__equal(force_grouped_leader->group_cpus,
> +								pos->group_cpus)) {
>  						cur_leader =3D force_grouped_leader;
>  						cur_leaders_grp =3D force_grouped_leader->core.leader;
>  					} else {

[Severity: Low]
Could force_grouped_leader remain stale from an earlier CPU partition and
cause a forced-grouped event to be split out of its group here?

Consider {cpu/slots,cpu=3D0/, cpu/instructions,cpu=3D1/,
cpu/topdown-retiring,cpu=3D1/}, cpu/topdown-fe-bound,cpu=3D1/ on an x86
perf-metrics system.  When instructions(cpu=3D1) enters the PMU/CPU change
branch above, pos_force_grouped is false so force_grouped_leader stays on
slots(cpu=3D0).

Next, topdown-retiring(cpu=3D1) matches cur_leader's PMU, group_cpus, and
cur_leaders_grp, so it skips both branches without updating
force_grouped_leader.  When topdown-fe-bound(cpu=3D1) reaches this check,
force_grouped_leader->group_cpus is still CPU 0 instead of CPU 1, so it
starts a separate group instead of joining topdown-retiring(cpu=3D1).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216074458.9715=
58-1-irogers@google.com?part=3D5
