Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798711207;
	b=PjggJIauaegP7npPdbobT7rLNVpbbaWQUW4nFXrUFGzPLTW+c9/1k3jli+mzAR66ZLDU
	 l7esyy5CQjatSVrLr+xxSBki09ROAG5WxPO7ACA6EYYAfjKA3Lj6grAf77XnajM5MTRgv
	 2if2ju5h4zq8zqk/uP9Q/hF+fghjwWDcT8b5IqXDnjfzGgFAZ7kubrFIhnPr6hoJVD4mo
	 e5etnsyuGNKFtKK7KHvyRNo6zyUZ7iA+oVvbZFEvVNC+wLAb8D+F2Li79GARTBsTxSbyA
	 iZsBrhX2CMhl73KTqs91zpesCyeC7C4axLOJ1yc36D5MhdThWyc/wwIoeKDXNknHJIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798711207;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EE1k8gdGaAGjWovLY2IDSxwY8/lvdB1oSWEBIg/OUZ8=;
	b=SXxv93Ivss6iE17JrrIzgnIFpFatN6yRch7yrJbW3barTLYdsTPaGQEAz91Fm8BZW80O
	 Jcbn+g2D5tvVaLupRtGV+mN0q2uaEH0w9mAZvA0FETMSeiktmIxOtC7+YSRiBJBjUYqCE
	 RBRwZJW/x0B4E1OHZd6cm0Lv61kouYaliApbEJ+Htv9TCzzafL3opuq+fi3fd3s2veAGu
	 CUgWkrEnrYdQ3O27R+P+b8BlLw9LltwbNDFUDnNM5bOu3YI1Yb9AOeoOKg4FyxCOTka3y
	 L2MXfgJ4FLfX/N3+8sSAu9VKawqyvPMg+jmw+iPfbzSWHLJwrozpRsWdPIZ7httctbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="C/n6M7Oz";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64FDD606A31F
	for <linux-perf-users@vger.kernel.org>; Thu, 31 Dec 2026 10:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C/n6M7Oz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04EF41F000DA;
	Thu, 31 Dec 2026 10:00:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798711207;
	bh=EE1k8gdGaAGjWovLY2IDSxwY8/lvdB1oSWEBIg/OUZ8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C/n6M7OzcvYh18+4Bcwx8QG9BRPtAitRNd46PXerreGnpyVIGuQwaiKbk16P+Y8Ey
	 VoafTq+SPdKnDx+VQcwQC8lFym5nT+9W3L0AvrxCvZKaJhiYbXzHtUrSnviM6avy6l
	 yMPHkHbTvh/+9ChFc4ND3ZRPZKUHmJyFqu8M830KlE0zICAa4UJvrCdGZCJyMYlgYD
	 XvI31if6e5jGfCp7Ybswb8ccGnekmu88OTO4tVfnNxy8L0ikuF7L/6ylb99AhDtcWa
	 Pvb1hlflBYW0x1vpseQs0wM9hsKw5YUn/Tz1KeFOr0ss7CKMaUKov/JnKy9dO/gkAN
	 LagpoDP9dd2PQ==
Message-ID: <sashiko-outbox-293837@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/7] drivers/perf: riscv: Resume counters on an empty
 overflow interrupt
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhanpeng Zhang" <zhangzhanpeng.jasper@bytedance.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261231094534.8784-14-zhangzhanpeng.jasper@bytedance.com>
References: <20261231094534.8784-9-zhangzhanpeng.jasper@bytedance.com>
 <20261231094534.8784-14-zhangzhanpeng.jasper@bytedance.com>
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
Date: Thu, 31 Dec 2026 10:00:06 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf: riscv: rvpmu_sbi_stop_hw_ctrs() assumes counters
  stopped on failure
- [Medium] perf: riscv: rvpmu_sbi_stop_hw_ctrs() drops overflows on
  non-FAILURE errors
--

commit f26b0a6bc00e5f360d4ea950d1fb64dde7a88f1b
Author: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>

drivers/perf: riscv: Resume counters on an empty overflow interrupt

This commit publishes the overflow mask from the current STOP requests,
resumes running counters before returning IRQ_NONE on an empty overflow
mask, and falls back to direct CSR reads when snapshot STOP returns
SBI_ERR_FAILURE.

Link: https://lore.kernel.org/r/sashiko-outbox-292529@kernel.org/

> diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
> index d572f81a4e701..18127dbc1f7a6 100644
> --- a/drivers/perf/riscv_pmu_sbi.c
> +++ b/drivers/perf/riscv_pmu_sbi.c

[ ... ]

> @@ -1326,7 +1327,17 @@ static inline void rvpmu_sbi_stop_hw_ctrs(struct r=
iscv_pmu *pmu)
>  				cpu_hw_evt->snapshot_cval_shcopy[i * BITS_PER_LONG + idx] =3D
>  							sdata->ctr_values[idx];
>  			/* Save the overflow mask to avoid clobbering */
> -			temp_ctr_overflow_mask |=3D sdata->ctr_overflow_mask << (i * BITS_PER=
_LONG);
> +			temp_ctr_overflow_mask |=3D (sdata->ctr_overflow_mask & ctr_stop_mask)
> +						  << (i * BITS_PER_LONG);
> +		} else if (flag && ret.error =3D=3D SBI_ERR_FAILURE) {
> +			/* KVM stops the counters before writing the snapshot. */
> +			for_each_set_bit(idx, &ctr_stop_mask, BITS_PER_LONG) {
> +				int lidx =3D i * BITS_PER_LONG + idx;
> +
> +				cpu_hw_evt->snapshot_cval_shcopy[lidx] =3D
> +					rvpmu_ctr_read(cpu_hw_evt->events[lidx]);
> +				fallback_ctrs |=3D BIT_ULL(lidx);
> +			}
>  		}
>  	}

[Severity: Medium]
Can this fallback leave the hardware counters running on SBI
implementations other than KVM?

The SBI PMU spec does not guarantee that sbi_pmu_counter_stop() stops
counters before returning SBI_ERR_FAILURE.  If a provider fails snapshot
validation first, rvpmu_ovf_handler() updates prev_count and calls
rvpmu_sbi_ctr_start() on a still-running counter.

SBI_EXT_PMU_COUNTER_START then returns SBI_ERR_ALREADY_STARTED without
loading init_val, which rvpmu_sbi_ctr_start() ignores.  The counter keeps
running from its wrapped value while prev_count holds the reload value,
corrupting deltas and delaying the next sample by up to a full wrap.

On RV32, rvpmu_ctr_read() also reads the low and high CSRs without a
rollover retry loop, so reading a still-running counter can return a torn
64-bit value.

Retrying SBI_EXT_PMU_COUNTER_STOP with flags =3D 0 before reading the CSRs
would stop the counters across all SBI implementations while harmlessly
returning SBI_ERR_ALREADY_STOPPED under KVM.

> @@ -1334,9 +1345,10 @@ static inline void rvpmu_sbi_stop_hw_ctrs(struct r=
iscv_pmu *pmu)
>  	if (sbi_pmu_snapshot_available()) {
>  		for_each_set_bit(idx, cpu_hw_evt->used_hw_ctrs, RISCV_MAX_COUNTERS)
>  			sdata->ctr_values[idx] =3D cpu_hw_evt->snapshot_cval_shcopy[idx];
> -		if (temp_ctr_overflow_mask)
> -			sdata->ctr_overflow_mask =3D temp_ctr_overflow_mask;
> +		sdata->ctr_overflow_mask =3D temp_ctr_overflow_mask;
>  	}

[Severity: Medium]
Does unconditionally overwriting sdata->ctr_overflow_mask drop real
overflows when SBI_EXT_PMU_COUNTER_STOP returns an error other than
SBI_ERR_FAILURE?

In KVM, if any counter in the batch is already stopped,
kvm_riscv_vcpu_pmu_ctr_stop() still stops the remaining counters, skips
snapshot updates for later ones, and returns SBI_ERR_ALREADY_STOPPED even
if earlier counters wrote overflow bits to sdata.

Because neither !ret.error nor the SBI_ERR_FAILURE fallback matches,
temp_ctr_overflow_mask and fallback_ctrs stay zero and this assignment
wipes sdata->ctr_overflow_mask.  rvpmu_ovf_handler() then sees an empty
overflow mask and calls rvpmu_start_overflow_mask(pmu, 0, 0, false).

That restarts the wrapped counters with flags =3D 0 (clearing KVM's
pmc_overflown without reloading the period) and returns IRQ_NONE,
silently dropping overflow samples and delaying the next sample by nearly
a full counter wrap.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231094534.8784=
-9-zhangzhanpeng.jasper@bytedance.com?part=3D5
