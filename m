Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796622394;
	b=KcG0Kf5N7IRnvD0z4B/Eq29FsmdU5mMk6sWi2r2wVh0M1N4Rd6yl58P1AwkMshItz8XU
	 zjL6fur36oDGcD000ErsMVGCGiL9LapezUxB3GeqnjZAkbkvaXmcDByVIQhzSv8h+9FJt
	 N8QsiufvT+qyt5l48MQ6JTf2Szd6C54JnQrIealcY5KkeDVnMEK40Zy9NnUcQtwUzv2Qs
	 q56pyP/2xOiXgu5ZolUv/p2k9DcR/4qHUSHvdv5OsB1X1kntkQiGI2jxgDGjeYehhqrXS
	 58rVHleyuZhjAsEZYmWrOmxPLPdzm690f8ovc3oQ/FPzUsmaJNWhGDb/24l1lxkhA1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796622394;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=K0rGnpokzFofTtcRBAtF6nSgMv2y+U+0vSF8MK+ksPk=;
	b=5n3zOyNatqK5W4bIGoeCsceHgxpit2ACuGHRuJKZEcA4YHT7+zmDeMDy2XYQ+iugKJqf
	 VRefpapvqk5flVkFUaAI+PO8PPpPGMVT8a/gODY5bZV/3+svDkQzj243lRDYanmRBze1Q
	 9bNHogLN9TAw3YW+g7slM4p+i00/u9emRm+tsPZvZ+JWzxWWaOMJGZeZwGrljr2PiyNKC
	 eyPZMDB9wpWhKvWBvq6YkYx5Z8KMN9VKeHagBpr4vEbnIZWOsecNyYbG4nQt8wLtP1gHb
	 y5vwp357bQQd/I4Y3GrJ/DI5uPuZ3PmKtKgj7p8mpaPXfsuKGvYkNTdKTYyTAtbt4GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=feXllPVF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77610606A31D
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 05:46:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=feXllPVF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB6FB1F0093B;
	Mon,  7 Dec 2026 05:46:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796622394;
	bh=K0rGnpokzFofTtcRBAtF6nSgMv2y+U+0vSF8MK+ksPk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=feXllPVFFV/kzZSwISzQJj7xvKaRpxAeiwUfNDzjcGprhiTUN/xlX7pGOW5UdcCVb
	 X9uuUau62Jevwno7WpxjoDwi0IMFxvznx4VhAZdiKBjNeJn1r9OX5WWje5ZibYQGyy
	 POUNDMJjMngkfwVS5efMgBrRLKdFdG9DAd5rVCQjs1qpgZ8TaKxA4CYIRAaZ7TD6qR
	 9EH45/vXVcRvwnUv2x5A/weDSuLAm4ShTtyEuJFxWbbGeNqvacjYIysYNLXqvcjGFu
	 vzTf/RaTx5MY/hYZPBvaiPN/QcVsWutJ2Puq/CSKUAeoL9WoYtDkdDN44pz3CbYVgm
	 v0u7Y0NpMUZ9Q==
Message-ID: <sashiko-outbox-253373@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 04/16] perf pmu: Probe supported sample_type flags
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261207043534.1163844-5-irogers@google.com>
References: <20261207043534.1163844-1-irogers@google.com>
 <20261207043534.1163844-5-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 05:46:33 +0000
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
- [Medium] perf pmu: probe_sample_types() falsely probes AUX-only trace
  PMUs
- [Medium] perf pmu: probe_sample_types() misses AMD Zen 3 BRS branch
  stack
- [Low] perf pmu: probe_sample_types() has dead duplicated branch
  fallback
--

commit 0b3fb55fc6fec4e4e8d47c591f9a1ca7e137bb73
Author: Ian Rogers <irogers@google.com>

perf pmu: Probe supported sample_type flags

This commit adds probe_sample_types() to perf_pmu__probe() to detect
which enum perf_event_sample_format flags a PMU supports, populating
pmu->probed.sample_types and related convenience booleans.

> diff --git a/tools/perf/util/pmu.c b/tools/perf/util/pmu.c
> index ca7443fd301a0..869a76029dc34 100644
> --- a/tools/perf/util/pmu.c
> +++ b/tools/perf/util/pmu.c
> @@ -3233,6 +3233,162 @@ static bool try_open_attr_variants(struct perf_ev=
ent_attr *attr,

[ ... ]

> +static void probe_sample_types(struct perf_pmu *pmu,
> +			       const struct perf_event_attr *base_attr,
> +			       pid_t pid, int cpu, unsigned long flags)
> +{

[ ... ]

> +	for (unsigned int shift =3D 0; (1ULL << shift) < PERF_SAMPLE_MAX; shift=
++) {
> +		u64 bit =3D 1ULL << shift;
> +		struct perf_event_attr attr;
> +		int fd;
> +
> +		if ((pmu->probed.sample_types | skip_mask) & bit)
> +			continue;
> +
> +		init_sample_type_attr(&attr, base_attr, bit, user_reg_bit, intr_reg_bi=
t);
> +
> +		fd =3D sys_perf_event_open(&attr, pid, cpu, -1, flags);

[Severity: Medium]
Will this miss branch stack support on AMD Zen 3 BRS systems?

For core PMUs, __perf_pmu__probe() selects cycles as base_attr, and
probe_sample_types() only tests PERF_SAMPLE_BRANCH_STACK against that
event.  On AMD Family 19h CPUs with BRS, amd_brs_hw_config() in
arch/x86/events/amd/brs.c rejects every event except the dedicated
branch-brs event with -EINVAL, leaving PERF_SAMPLE_BRANCH_STACK unset
and pmu->probed.can_branch_stack false.

Retrying with the PMU's branch-brs event when PERF_SAMPLE_BRANCH_STACK
fails on base_attr would avoid this false negative.

> +		if (fd < 0 && bit =3D=3D PERF_SAMPLE_BRANCH_STACK && attr.exclude_kern=
el) {
> +			struct perf_event_attr no_user_attr =3D attr;
> +
> +			no_user_attr.branch_sample_type =3D PERF_SAMPLE_BRANCH_ANY;
> +			fd =3D sys_perf_event_open(&no_user_attr, pid, cpu, -1, flags);
> +		}
> +		if (fd < 0 && bit !=3D PERF_SAMPLE_IP) {
> +			attr.sample_type =3D PERF_SAMPLE_IP | bit;
> +			fd =3D sys_perf_event_open(&attr, pid, cpu, -1, flags);
> +			if (fd < 0 && bit =3D=3D PERF_SAMPLE_BRANCH_STACK && attr.exclude_ker=
nel) {
> +				attr.branch_sample_type =3D PERF_SAMPLE_BRANCH_ANY;
> +				fd =3D sys_perf_event_open(&attr, pid, cpu, -1, flags);
> +			}
> +		}

[Severity: Low]
Can either of these PERF_SAMPLE_BRANCH_ANY retries ever succeed?

try_open_attr_variants() leaves exclude_user unset, and
kernel/events/core.c:perf_copy_attr() fills in missing
PERF_SAMPLE_BRANCH_PLM_ALL bits from the event attributes.  With
exclude_kernel set and exclude_user clear, clearing
PERF_SAMPLE_BRANCH_USER causes the kernel to add PERF_SAMPLE_BRANCH_USER
back (and PERF_SAMPLE_BRANCH_HV too if exclude_hv is clear, which also
requires perf_allow_kernel()).

Both duplicated fallback blocks therefore retry the same failing mask or
a stricter one and can be dropped.

[ ... ]

> @@ -3486,6 +3642,10 @@ static void __perf_pmu__probe(struct perf_pmu *pmu=
, int pmu_cpu)
>  		pmu->probed.can_sample =3D true;
>  	}
> =20
> +	/* 2. All enum perf_event_sample_format types */
> +	if (pmu->probed.can_sample)
> +		probe_sample_types(pmu, &base_attr, pid, cpu, flags);
> +
>  	if (keepalive_fd >=3D 0)
>  		close(keepalive_fd);
>  	pmu->probed.checked =3D true;

[Severity: Medium]
Should this skip AUX-only trace PMUs (pmu->auxtrace)?

AUX-trace drivers such as intel_pt (pt_event_init()) and arm_spe
(arm_spe_pmu_event_init()) accept sample_period > 0 without checking
attr.sample_type and never emit PERF_RECORD_SAMPLE records.  Probing
them falsely sets sample_types, can_branch_stack, and can_callchain.

On arm_spe_*, perf_pmu__has_mem_events() also returns true, falsely
setting can_data_src and can_weight.  On exclusive PMUs like intel_pt,
the extra probe opens also needlessly take x86_lbr_exclusive_pt.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207043534.1163=
844-1-irogers@google.com?part=3D4
