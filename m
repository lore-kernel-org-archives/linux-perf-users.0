Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628405;
	b=1yWt9hHOBELGTfAxdMiNElQ31/3CSXgMsfB2dkgc5Hyx53+IZslqaUHUeJe3XiDu3jLP
	 /E/ZPUIOpDQsm1nXiWwj6oAv0hyM6O/f3pJa653QQZXsHdFQBJHrVo888DQZ+ONAoiF2g
	 qAjm+XLFuzHjcWeAwae+pUG+jrVmH5JuOq7vcU79vCLmJ/R0SL6Dhg2O42c1J8KcwQ+pZ
	 Yv0cuhFUuVvIz+kkStI6eowL3kzYVDESGYrlmwZEEMLIixdXZB1YBsyTtiU4XmPIQIwVB
	 2DgGhSYpDPOvGKQ+8xy0BDO9u9mv+eAkUrdMtIqDV+KMrOq3Mb8B4Ii0tfxXLf3USiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628405;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=4ORYI5Q0vOTB3aSiZSsG9BMnbttbBAD2gUNt+C2a76U=;
	b=zMjXe1nf9l7G2NYj22ehxtkk1fabbqMJWvQz+Tri4lfmY+yrMFhhWkPFxud5tgmWNXp4
	 NqlrFcZcph13VrgrybNRv18WX6CkXu+vdFEB6WpvaYJUsoIOn0vJM1AynW4bid/pWFpRb
	 XU8PFZMEMu5bTuECiWxxgWJdxnTq6BP4CoxeoFIjjaqGV1aRvgOodOqGY+LFINL3Lm+e+
	 0ve+xbOtzxvuku7D6fyyye1prICzsCW+ptBxAzrOJxiF3qT2daQN7OCDNFQUsIbd+TpwS
	 jBt9/MUDj5TwdoOwVRjrcntveDFNxPzoaiS4MYGSyeUK5Hk0jzG0zvmNT7SniOfxzcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fi+4dtlc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D739606A31D
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 07:26:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fi+4dtlc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D9921F00A17;
	Mon,  7 Dec 2026 07:26:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796628405;
	bh=4ORYI5Q0vOTB3aSiZSsG9BMnbttbBAD2gUNt+C2a76U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Fi+4dtlcZGbOO0rJvBjAxWqmUN2M1zJC813iNH8clOzbnxi+kDl4LUN5A/enSqUtC
	 ivmTQxoHyOe0B4S0WYIP85uWfq19H2bE9lQdZdqNzuxuVY8JHxTSTENuO1PDi6L7us
	 qDxKcriLHqFjmy2AZL+88DeFoT3H0Z9n/dJTmMzNQNLyWqoxH4a3xI77n9dPjXr8T0
	 s/KNHSc+WPy40vtxX6wK3z/UokYx4EcVjsdTx4rAMaShXK4esxYxkCSFpeUIMKHBR2
	 cWH0bOnXXIT0d4vzSCWhyNu73ZMN98CfyWEFKhf9jHKqsT6EHaWVSoYDOQy9LVeiQL
	 rmYKwyVsePrDw==
Message-ID: <sashiko-outbox-253488@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 09/16] perf pmu: Probe user and interrupt sample
 register masks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261207043534.1163844-10-irogers@google.com>
References: <20261207043534.1163844-1-irogers@google.com>
 <20261207043534.1163844-10-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 07:26:44 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf pmu: probe_pmu_regs_one() triggers x86 TLB and MSR IPI
  storms
- [Medium] perf: probe_pmu_regs_one() includes extended regs in gpr_mask
  on arm64/ppc
--

commit abbd0612fbb6d24c724006d9a87d262cef909cf8
Author: Ian Rogers <irogers@google.com>

perf pmu: Probe user and interrupt sample register masks

This commit extends perf_pmu__probe() with probe_pmu_regs_one() to probe
supported PERF_SAMPLE_REGS_USER and PERF_SAMPLE_REGS_INTR register masks,
including extended GPRs and SIMD vector/predicate register classes on
hardware PMUs.

> diff --git a/tools/perf/util/pmu.c b/tools/perf/util/pmu.c
> index 872c44ebe2116..afeb8e21f41db 100644
> --- a/tools/perf/util/pmu.c
> +++ b/tools/perf/util/pmu.c

[ ... ]

> +static void probe_pmu_regs_one(const struct perf_pmu *pmu,
> +			       const struct perf_event_attr *base_attr,
> +			       pid_t pid, int cpu, unsigned long flags,
> +			       int max_precise, bool intr,
> +			       u64 *out_mask, int *out_abi,
> +			       u64 *out_simd_mask, u64 *out_pred_mask,
> +			       u8 out_simd_nr_regs[64], u8 out_pred_nr_regs[64])
> +{
> +	int dummy_abi =3D -1;
> +	u64 gpr_mask =3D intr ? perf_intr_reg_mask(EM_HOST, &dummy_abi) :
> +			      perf_user_reg_mask(EM_HOST, &dummy_abi);
> +	u64 sample_type =3D intr ? PERF_SAMPLE_REGS_INTR : PERF_SAMPLE_REGS_USE=
R;
> +	u64 mask =3D 0;
> +	int abi =3D 0;
> +	struct perf_event_attr attr =3D *base_attr;
> +	int fd;
> +
> +	attr.disabled =3D 1;
> +	attr.sample_period =3D base_attr->sample_period ?: 10000;
> +	attr.sample_type =3D sample_type;
> +
> +	if (gpr_mask) {
> +		if (intr)
> +			attr.sample_regs_intr =3D gpr_mask;
> +		else
> +			attr.sample_regs_user =3D gpr_mask;
> +
> +		fd =3D sys_perf_event_open(&attr, pid, cpu, -1, flags);
> +		if (fd >=3D 0) {
> +			close(fd);
> +			mask |=3D gpr_mask;
> +		} else {
> +			for (int b =3D 0; b < 64; b++) {
> +				if (!(gpr_mask & BIT_ULL(b)))
> +					continue;
> +				if (intr)
> +					attr.sample_regs_intr =3D BIT_ULL(b);
> +				else
> +					attr.sample_regs_user =3D BIT_ULL(b);
> +				fd =3D sys_perf_event_open(&attr, pid, cpu, -1, flags);
> +				if (fd >=3D 0) {
> +					close(fd);
> +					mask |=3D BIT_ULL(b);
> +				}
> +			}
> +		}
> +	}
> +
> +	if (perf_pmu__is_software(pmu)) {
> +		*out_mask =3D mask;
> +		*out_abi =3D abi;
> +		return;
> +	}

[Severity: Medium]
Can gpr_mask still include extended register bits on arm64 and powerpc
here?

perf_intr_reg_mask() and perf_user_reg_mask() ignore the abi argument for
arm64 and powerpc, so dummy_abi =3D -1 does not strip PERF_REG_EXTENDED_MASK
bits such as PERF_REG_ARM64_VG on arm64 SVE or the extended PMU registers
on POWER9/10/11.

On kprobe and uprobe PMUs, perf_try_init_event() registers the local
probe in pmu->event_init() before rejecting event_has_extended_regs()
with -EOPNOTSUPP because those PMUs lack PERF_PMU_CAP_EXTENDED_REGS.

That forces the linear per-bit fallback loop before the
perf_pmu__is_software() return, running 34 to 59 sequential opens per
PMU where each teardown in perf_kprobe_destroy() or perf_uprobe_destroy()
runs synchronous RCU/SRCU grace periods and probe unregistration.

Honoring *abi < 0 on arm64 and powerpc (or masking out extended registers
from gpr_mask) would keep this to a single batch open.

> +			fd =3D sys_perf_event_open(&e_attr, pid, cpu, -1, flags);
> +			if (fd < 0 && errno !=3D E2BIG && intr && max_precise > 0) {
> +				e_attr.size =3D sizeof(e_attr);
> +				e_attr.precise_ip =3D 1;
> +				fd =3D sys_perf_event_open(&e_attr, pid, cpu, -1, flags);
> +			}
> +			if (fd >=3D 0) {
> +				close(fd);
> +				mask |=3D ext_gpr_mask;
> +				abi |=3D PERF_SAMPLE_REGS_ABI_SIMD;
> +				ext_batch_ok =3D true;
> +			}
> +
> +			if (!ext_batch_ok && errno !=3D E2BIG) {
> +				for (int b =3D 0; b < 64; b++) {
> +					if (!(ext_gpr_mask & BIT_ULL(b)))
> +						continue;
> +					e_attr.size =3D sizeof(e_attr);
> +					e_attr.precise_ip =3D base_attr->precise_ip;
> +					if (intr)
> +						e_attr.sample_regs_intr =3D BIT_ULL(b);
> +					else
> +						e_attr.sample_regs_user =3D BIT_ULL(b);
> +					fd =3D sys_perf_event_open(&e_attr, pid, cpu, -1, flags);
> +					if (fd < 0 && errno !=3D E2BIG && intr && max_precise > 0) {
> +						e_attr.size =3D sizeof(e_attr);
> +						e_attr.precise_ip =3D 1;
> +						fd =3D sys_perf_event_open(&e_attr, pid, cpu, -1,
> +									 flags);
> +					}
> +					if (fd >=3D 0) {
> +						close(fd);
> +						mask |=3D BIT_ULL(b);
> +						abi |=3D PERF_SAMPLE_REGS_ABI_SIMD;
> +					}
> +				}
> +			}
> +		}
> +	}

[ ... ]

> +				init_simd_reg_attr(&s_attr, base_attr, intr, pred,
> +						   bitmaps[b_idx], qwords);
> +				fd =3D sys_perf_event_open(&s_attr, pid, cpu, -1, flags);
> +				if (fd < 0 && errno !=3D E2BIG && intr && max_precise > 0) {
> +					s_attr.size =3D sizeof(s_attr);
> +					s_attr.precise_ip =3D 1;
> +					fd =3D sys_perf_event_open(&s_attr, pid, cpu, -1, flags);
> +				}

[ ... ]

> +		if (!batch_ok) {
> +			for (int b =3D 0; b < 64; b++) {
> +				if (!(ext_mask & BIT_ULL(b)))
> +					continue;
> +				if (intr)
> +					x_attr.sample_regs_intr =3D BIT_ULL(b);
> +				else
> +					x_attr.sample_regs_user =3D BIT_ULL(b);
> +				fd =3D sys_perf_event_open(&x_attr, pid, cpu, -1, flags);
> +				if (fd >=3D 0) {
> +					close(fd);
> +					mask |=3D BIT_ULL(b);
> +				}
> +			}
> +		}

[Severity: Medium]
Can the linear per-bit fallbacks and precise_ip retries here trigger a
system-wide TLB shootdown and MSR IPI storm on x86?

__perf_pmu__probe() holds no keepalive fd for core PMUs.  When no other
hardware PMU events are active (for example with nmi_watchdog=3D0), each
failed open reaches __x86_pmu_event_init() -> x86_reserve_hardware()
before x86_pmu.hw_config() rejects it and releases hardware again.

On Intel CPUs, each 0 -> 1 -> 0 pmc_refcount transition runs
reserve_ds_buffers() and release_ds_buffers() over every possible CPU,
broadcasting flush_tlb_kernel_range() TLB shootdowns and wrmsrq_on_cpu()
MSR IPIs.  This function triggers 60 to 135 such cycles per probe:

- ext_gpr_mask combines APX R16-R31 with CET SSP, so any x86_64 CPU
  lacking APX fails the batch and scans all 17 bits linearly.
- For intr probes with max_precise > 0, failed SIMD ABI opens are retried
  with precise_ip =3D 1; in x86_pmu_hw_config(), precise_ip > 0 adds
  pebs_simd_regs_validate() on top of event_simd_regs_validate(), so the
  retry can never succeed and doubles failed intr opens.
- An E2BIG error on ext_gpr_mask is not propagated to skip the SIMD
  register class loop on kernels without SIMD ABI support.
- Without PERF_SAMPLE_REGS_ABI_SIMD, a failed ext_mask batch linearly
  probes all 32 bits of PERF_REG_EXTENDED_MASK even though
  x86_pmu_hw_config() validates that mask all-or-nothing.

Holding a keepalive fd across core PMU probing, dropping the
precise_ip =3D 1 retry for SIMD ABI opens, skipping the SIMD class loop on
E2BIG, and probing feature groups instead of linear scans would eliminate
the IPI storm.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207043534.1163=
844-1-irogers@google.com?part=3D9
