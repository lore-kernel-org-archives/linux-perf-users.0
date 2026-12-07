Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796627174;
	b=xjH66b4hvr4OHrhNzeqDsX7zIkJPaiJ1XJJ8saWzj8Q2OA5ikQNuq4RunGfzCdnxJZSs
	 7vWbaxcLoeeOnnQZHeApfyuood6IwbBOWvETLKR2EPnFJ9i5mBFTzzJZLF+Y0AihWn45g
	 yf6wqXkPRzJwGdbB+iadGBY90LGNmXsiOAUG2dkYZiscqmQvMqaz0bqzY7Dozuk/iQNin
	 mgttX8tvGm3ju7qjjqganAwQvQVq00jcPGsywVXQiWynsGWVTba61pfeZGktr7R1ZfQcO
	 f3ReKalyTax8m1WRpe0z0V4f9pJjNY+3mY0C+Klia35Wa162+2HQWze75ieRwX+lKTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796627174;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=n7ExzxiWCfq6DN2Z/XdjZiQhgcD4LKYVeJ/cbq1Qp10=;
	b=ic6aTWUOe4gRmzVw14gILx5Cm4fmMXDY2xoJfob5x+EcZwuMOLJamS4Wgy+wN47CgRrF
	 0jdD0xCTEIM20GgDiHpnP77BPaWNWHysFfeNp0ScopvTlGfP6mRJG6gvor0y99ZrTJQrl
	 OW4Fofw8ezjFv60NeyBVTv6067PjtvlKVS+L3BMghyCFUmqHG6ikS69X25cJKNVS3vL7D
	 5LP+DQeAUOveJS4i6AS84hj8GTnepDbr6N95OtKgtwHU9K83Lxwt0ciuNsSe21QaegjFS
	 n9RbrmSnWu3Wp2ERM2u/pmf5/QHYLmdzZDYSnf07xOAUKNO+Of/t+AdrzyTGOOHvSOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I6RLyoY5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6111606A31D
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 07:06:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I6RLyoY5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26BF01F00936;
	Mon,  7 Dec 2026 07:06:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796627174;
	bh=n7ExzxiWCfq6DN2Z/XdjZiQhgcD4LKYVeJ/cbq1Qp10=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I6RLyoY5+wcPCTuRVl7BCchiBH0os4ZQ2KgJOkqBfDCEMj5eoOFUsHkYeKmqbZezd
	 Ktzz0rHJToOP/oiZhBVpZRgj+k7aHamU9iFJo4CCNxONmKlMzkFpEcRXEojK+1tigC
	 v9xt8fzsTW6kfJof9suazooK3Tiwb6WDDUKCYdzbaRWH1aCCfWghCh+qC2WEYGoUkK
	 ExLte8/MP6ZRfPFA4QWjkJEd8VR4g5sEafES+IGcZH/evyEYy2KA9h1kkb/XT9/+0t
	 IpleAyQJ7VF816Jpy0HIX9tLm0sjOoo59NW90CRcF3L+GFJvAva6Xa+AQK151ZTKfl
	 d90mR2jeVoVQA==
Message-ID: <sashiko-outbox-253444@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 08/16] perf pmu: Probe event group size limits
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261207043534.1163844-9-irogers@google.com>
References: <20261207043534.1163844-1-irogers@google.com>
 <20261207043534.1163844-9-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 07:06:13 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] perf pmu: PERF_IOC_FLAG_GROUP in check_group_active() breaks
  atomic scheduling
- [Low] perf pmu: probe_group_limits() fails and reports 0 for auxtrace
  PMUs
- [Low] perf: uncalibrated barrier() spin and no retry in
  check_group_active()
--

commit 1a119142cdec4e5f1527ce4e54b32a828c81f964
Author: Ian Rogers <irogers@google.com>

perf pmu: Probe event group size limits

This commit extends perf_pmu__probe() to probe the maximum number of events
in a group that can be counted simultaneously without multiplexing, and also
probes general-purpose counter group limits on core PMUs.

> diff --git a/tools/perf/util/pmu.c b/tools/perf/util/pmu.c
> index ebeeb36a4cd4f..872c44ebe2116 100644
> --- a/tools/perf/util/pmu.c
> +++ b/tools/perf/util/pmu.c
> @@ -3234,6 +3234,219 @@ static bool try_open_attr_variants(struct perf_ev=
ent_attr *attr,
>  	return false;
>  }
> =20
> +/*
> + * Enable @leader_fd's group briefly and verify that both the group lead=
er and
> + * @last_fd run for 100% of their enabled time without multiplexing.
> + */
> +static bool check_group_active(int leader_fd, int last_fd)
> +{

[ ... ]

> +	if (ioctl(leader_fd, PERF_EVENT_IOC_ENABLE, PERF_IOC_FLAG_GROUP) < 0)
> +		return false;
> +
> +	for (int spin =3D 0; spin < 20000; spin++)
> +		barrier();
> +
> +	ioctl(leader_fd, PERF_EVENT_IOC_DISABLE, PERF_IOC_FLAG_GROUP);

[Severity: Medium]
Should check_group_active() pass 0 instead of PERF_IOC_FLAG_GROUP to the
enable and disable ioctls?

open_group_follower() opens followers with disabled =3D 0, so toggling
leader_fd with flags =3D 0 already controls the whole group atomically while
siblings stay inactive.  With PERF_IOC_FLAG_GROUP, perf_event_for_each()
marks each sibling off on disable and re-enables them one by one.

Each sibling then triggers a separate event_function_call() and
ctx_resched(), causing O(N^2) IPIs and O(N^3) pmu->add()/del() calls on
unlimited PMUs such as RAPL.

Because context time unfreezes between sibling enables, partial subsets also
accumulate delta_run =3D=3D delta_ena > 0 before the failing sibling rolls =
the
group back, which can yield false positives on a coarse perf_clock().

> +	if (read(leader_fd, after, sizeof(after)) !=3D sizeof(after))
> +		return false;
> +
> +	if (check_follower && read(last_fd, f_after, sizeof(f_after)) !=3D size=
of(f_after))
> +		return false;
> +
> +	delta_ena =3D after[1] - before[1];
> +	delta_run =3D after[2] - before[2];
> +	if (delta_ena =3D=3D 0 || delta_run !=3D delta_ena)
> +		return false;

[Severity: Low]
Can the fixed 20,000-iteration barrier() loop fail spuriously on platforms
with a coarse perf_clock() or under concurrent multiplexing?

barrier() emits no instructions, so 20,000 iterations finish in a few
microseconds on a fast CPU, shorter than a coarse sched_clock() tick (such
as a 32.768 kHz timer or jiffies fallback).  When perf_clock() does not
advance before disable, delta_ena is 0 and max_group_size ends up as 0.

Similarly, a single transient rotation from a competing profiler makes
delta_run !=3D delta_ena, which permanently sets skip_wrap[cand] or stops
probing early and undercounts max_group_size.  Spinning for a measured
elapsed time and retrying on a mismatch would avoid both.

[ ... ]

> @@ -4146,6 +4364,101 @@ static void __perf_pmu__probe(struct perf_pmu *pm=
u, int pmu_cpu)
>  		}
>  	}
> =20
> +	/* 6. Max number of events in a group counted simultaneously. */
> +	if (pmu->name && (!strcmp(pmu->name, "kprobe") || !strcmp(pmu->name, "u=
probe"))) {
> +		if (pmu->probed.can_leader_sampling || pmu->probed.can_sw_grouping) {
> +			pmu->probed.max_group_size =3D MAX_PROBE_GROUP_SIZE;
> +			pmu->probed.max_group_capped =3D true;
> +		} else {
> +			pmu->probed.max_group_size =3D 1;
> +		}
> +	} else {
> +		probe_group_limits(group_attrs, nr_group_attrs, pid, cpu, flags,
> +				   &pmu->probed.max_group_size,
> +				   &pmu->probed.max_group_capped);
> +	}

[Severity: Low]
Will probe_group_limits() always report max_group_size as 0 for auxtrace
PMUs?

Drivers such as intel_pt, intel_bts, and arm_spe fail pmu->add() with
-EINVAL when no AUX ring buffer is mmap'd, so event_sched_in() rolls the
event back to inactive and delta_run stays 0.  open_active_group_leader()
then fails every attempt, leaving pmu->probed.max_group_size at 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207043534.1163=
844-1-irogers@google.com?part=3D8
