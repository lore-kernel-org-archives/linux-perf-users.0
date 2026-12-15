Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797294018;
	b=evNLIZUbZhGtBKbilIUAGDo8H72/i1+5dEVatsNtjs5fGoy4DviibDxkq5FGrAH4tr4P
	 W3crXhm2iPEBfTjO78c4wvVuYUWwTjZK5iGsPfY1Ow2nBNTGISh8FmGJOdVCNdGe6UvQh
	 zhwHVdh71gLi6kn5TNZGK8HW6vAjjGQnCy+Nk3OVdeWMcWC21TPv5kaMG6vGAjNqsSkko
	 pNLcUj5LJrI+Y4kDvQ1kCjDVaBy9mZmCx7AdVSZ0lW/Mi6vHklpWRAvN8rNbLdYKTh1oG
	 vSEB3o9OIwuDz44NjjNLIg7eHHZEIBLEj5o44fwwEb+AVDQpbVfU3pBj42eRLBHNsHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797294018;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sadcvpR5cbA7IXhLEGdgR345nAAO1TfPGTBj0wuiwPk=;
	b=wxBHctZxHVOEKY5sdDKXonWLjSIWcfGNh/M+STPexi+YzfyxbLbQNeqk4yUy/7xEA4J8
	 Nd2ntc/ZzhK1t777flzg+pg9WeiXeY67u9eOT3J1XDNhO3ZF3xX81tdiOkI8X0JODBf/r
	 Jcyfzb1EUygT32I+ovyLUMEaSUAEsM9NLsWUjI2fGqpdjZi/Dj962MIAyqdRSaQhjyXWs
	 TVESyWJN5oSZVcfoDvynpIbPB5dSoU08tkzqFyxsGDTanK8DwNYSSavZ+GYxbwQZn8eev
	 Oq3PWxJXzWBHzgZEeCZurLFiwZT25baL1SWaOPsO+xxvE03YpRYXG3WfF1vt9q4f21A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n0ecGUch;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21415606A31F
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 00:20:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n0ecGUch
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 936971F01564;
	Tue, 15 Dec 2026 00:20:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797294017;
	bh=sadcvpR5cbA7IXhLEGdgR345nAAO1TfPGTBj0wuiwPk=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=n0ecGUchmN51ldplkm0kTtqlvY+VzAslK89ERNsGM/zDXG0CNJUHurXaKdUrBQlvF
	 dcNGj9lGXH4r68mIPECRZzO2/fbt1PwW4e3KmglK4ac7jBFiARKm1KGdAN+61XVGPl
	 4Cdweqe+3tYej8W7pvK2CbR9z8wUqkouqzuYo/Z/Q/bpuW08pgp6EEOoa5LqiFgqWg
	 TA4jSIYm4vAA+KNO+yg8V9Ej7KiY7YHNcEGFh3dL5jDybNHLj/FijTmBDJHd61FGJb
	 11IFchODVGE+5mHVA+0RdKyjxt6yvQ6J2CPFu8cKOgxs3RDpZCYa+D9gOKAoxFIO9S
	 gNAAGa4t/gQaA==
Message-ID: <sashiko-outbox-269692@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/4] perf tool_pmu: Add network events
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261214235702.2992429-3-irogers@google.com>
References: <20261214235702.2992429-1-irogers@google.com>
 <20261214235702.2992429-3-irogers@google.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] perf tool_pmu: 64-bit underflow in net_* interval reads on
  interface removal
- [Low] perf evsel: O(C^2) CPU-map equality scan in
  evsel__group_member_cpu_action()
- [Low] perf tool_pmu: uncached /proc/net/dev reads amplify multi-event
  overhead
- [Low] perf: evsel__tool_pmu_open_one() opens /proc/net/dev without
  O_CLOEXEC
--

commit ca93c1e703a902c67fcfc4624871f2941df80fe7
Author: Ian Rogers <irogers@google.com>

perf tool_pmu: Add network events

This commit adds system-wide network tool PMU events backed by /proc/net/dev
and updates group enable/disable and CPU-map handling for grouped tool even=
ts.

> diff --git a/tools/perf/util/evsel.c b/tools/perf/util/evsel.c
> index 6cfe26a5d7782..4d06095d1d6be 100644
> --- a/tools/perf/util/evsel.c
> +++ b/tools/perf/util/evsel.c
> @@ -1899,6 +1899,68 @@ int evsel__append_addr_filter(struct evsel *evsel,=
 const char *filter)
>  	return evsel__append_filter(evsel, "%s,%s", filter);
>  }
> =20
> +static int evsel__group_member_cpu_action(struct evsel *leader, struct e=
vsel *member,
> +					  int cpu_map_idx, bool enable)
> +{
> +	struct perf_cpu cpu;
> +	int m_idx, err =3D 0;
> +
> +	if (perf_cpu_map__equal(leader->core.cpus, member->core.cpus))
> +		return enable ? evsel__enable_cpu(member, cpu_map_idx)
> +			      : evsel__disable_cpu(member, cpu_map_idx);

[Severity: Low]
Can perf_cpu_map__equal() here turn group enable/disable into O(C^2) over
C CPUs?

In system-wide mode (-a without -C), __perf_evlist__propagate_maps()
allocates a separate online CPU map for tool events with empty pmu_cpus.
For per-CPU tool members like user_time or system_time in a mixed group
such as {cycles,user_time}, leader->core.cpus and member->core.cpus hold
the same CPUs in distinct allocations, so perf_cpu_map__equal() misses
the pointer fast path and scans all C CPUs on every cpu_map_idx.

[ ... ]

> diff --git a/tools/perf/util/tool_pmu.c b/tools/perf/util/tool_pmu.c
> index ea4edb6864763..ee45f9157d7ff 100644
> --- a/tools/perf/util/tool_pmu.c
> +++ b/tools/perf/util/tool_pmu.c

[ ... ]

> +static int read_net_dev(int fd, enum tool_pmu_event ev, __u64 *val)
> +{
> +	struct io io;
> +	char buf[4096];
> +	int index =3D ev - TOOL_PMU__EVENT_NET_RX_BYTES;
> +
> +	io__init(&io, fd, buf, sizeof(buf));
> +	lseek(fd, 0, SEEK_SET);

[Severity: Low]
Should /proc/net/dev reads be cached across net_* events within a read
batch?

Each net_* event currently rewinds and parses the entire /proc/net/dev
file only to keep one column and discard the other 15.  Monitoring
multiple net_* events together in perf stat -a -I repeats the kernel's
dev_get_stats() per-device, per-CPU aggregation up to 16 times per
interval and introduces snapshot skew between sibling counters, unlike
memory_* events which read_tool_counters() batches via
tool_pmu__memory_cache_begin() and tool_pmu__memory_cache_end().

[ ... ]

> @@ -842,40 +963,58 @@ static int open_memory_pid_dir(enum tool_pmu_event =
ev, int pid,

[ ... ]

> +		if (tool_pmu__is_net_event(ev)) {
> +			if (pid > -1 || evsel->cgrp)
> +				return -EINVAL;
> +			if (idx =3D=3D 0 && thread =3D=3D 0) {
> +				snprintf(buf, sizeof(buf), "%s/net/dev", procfs__mountpoint());
> +				fd =3D open(buf, O_RDONLY);
> +				if (fd < 0)
> +					return -errno;
> +			}

[Severity: Low]
Is O_CLOEXEC missing on this open() of /proc/net/dev?

In perf stat record with --post, __run_perf_stat() leaves evsel_list open
while run_perf_stat() executes system(post_cmd), so the child inherits
the /proc/net/dev descriptor across exec() and pins a struct net
reference.

[ ... ]

> @@ -1442,11 +1606,29 @@ int evsel__tool_pmu_read(struct evsel *evsel, int=
 cpu_map_idx, int thread)
>  		}
>  		break;
>  	case TOOL_PMU__EVENT_USER_TIME:
> -	case TOOL_PMU__EVENT_SYSTEM_TIME: {
> -		__u64 accumulated =3D *(__u64 *)xyarray__entry(evsel->process_time.acc=
umulated_times,
> -							     cpu_map_idx, thread);
> -
> -		if (evsel->disabled) {
> +	case TOOL_PMU__EVENT_SYSTEM_TIME:
> +	case TOOL_PMU__EVENT_NET_RX_BYTES:

[ ... ]

> +	case TOOL_PMU__EVENT_NET_TX_COMPRESSED: {
> +		__u64 *accumulated_ptr =3D evsel->process_time.accumulated_times ?
> +			xyarray__entry(evsel->process_time.accumulated_times, cpu_map_idx, th=
read) :
> +			NULL;
> +		__u64 accumulated =3D accumulated_ptr ? *accumulated_ptr : 0;
> +
> +		if (!accumulated_ptr || evsel->disabled) {
>  			delta_start =3D accumulated;
>  		} else {
>  			__u64 *start_time =3D xyarray__entry(evsel->process_time.start_times,
> @@ -1455,13 +1637,14 @@ int evsel__tool_pmu_read(struct evsel *evsel, int=
 cpu_map_idx, int thread)
> =20
>  			err =3D tool_pmu__read_stat(evsel, cpu_map_idx, thread, &cur_time);
>  			if (!err) {
> -				if (*start_time !=3D INVALID_START_TIME && cur_time >=3D *start_time)
> +				if (start_time && *start_time !=3D INVALID_START_TIME &&
> +				    cur_time >=3D *start_time)
>  					delta_start =3D accumulated + (cur_time - *start_time);
>  				else
>  					delta_start =3D accumulated;
>  			}
>  		}
> -		adjust =3D true;
> +		adjust =3D (ev =3D=3D TOOL_PMU__EVENT_USER_TIME || ev =3D=3D TOOL_PMU_=
_EVENT_SYSTEM_TIME);
>  		break;
>  	}

[Severity: Medium]
Can removing a network interface between intervals cause an unsigned
64-bit underflow in net_* counts?

read_net_dev() sums counters across all interfaces currently present in
/proc/net/dev, so deleting an interface (such as a container veth)
causes delta_start to drop below the previously recorded old_count->val.
Because perf_counts__update() is called with raw=3Dtrue, count->val is
stored directly without clamping, and evsel__compute_deltas() then
computes count->val - tmp.val in unsigned 64-bit arithmetic, wrapping
the reported interval count to ~2^64.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214235702.2992=
429-1-irogers@google.com?part=3D2
