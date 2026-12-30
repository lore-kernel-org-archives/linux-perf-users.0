Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621006;
	b=qwmxajhGBoUOMGq/K1RNGB4yAWOE5H2mB8YwkXX8xfnwZQJklxNGL4khRZB3st/xHSeI
	 92QEOXb0/mevAtvng5g+gdpwNZ0yzxNJzwnNUFvdItLlF0XyQQuEpHSdA1fdLAhAf2KDl
	 sDg+oUv2BIiQ8TxeEBvTLgHRWdvSS85H+jH/7BO5cj8J4Kf/QWrXmR5Ipqst0Exw4Zq6L
	 fmysi+2b6w4uVQTrgU//dH3YErlz5Xk5TL0KRpAp1SjoKnQHQcoy4iCsUS4A0233sK8vi
	 +R6wV/48YKmn6K9fmLzJB35g0IYD2nYIRU/FupcE7dM3fhnCJsG4agsTppZ1RRu/dpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621006;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2SL2UAY6O9FppcyacT1D0rvDE7++WxuOBDS9ayjrjXE=;
	b=bCgzIhefzLCp0SFm1MfNYbyVOd61Puq9Ys0m77JvLNEJOcxhNtTqOXFDj8MyK0nnxPfq
	 6UVE1VWH982HxW/Kh7OFKTP9X3TQeMW57S9qZXNtFW1UfLXsYjhxJLUo2ckY2pZ5nVcSs
	 KYp23JY448KivsfbmU4gNZ1aF6Q3dA9aXfiYhJS6jVLgl2MSsPeZar5JBG9vZhzK2+a9O
	 rzKuLgeFDypMUtVPrnJzzPPWlBr6UOQS8myeNlIRPeIfLPrzoHbDEV1iJmmV2+ZPUdqh2
	 NjBCwM/FUrukeaRkrJm8Afpx0JVLuYNTd48a0iWUovKnJdPEqIZpmFYoaUc66GxM/KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cvpkktO3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 686F4606A31F
	for <linux-perf-users@vger.kernel.org>; Wed, 30 Dec 2026 08:56:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cvpkktO3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2109B1F000DA;
	Wed, 30 Dec 2026 08:56:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798621006;
	bh=2SL2UAY6O9FppcyacT1D0rvDE7++WxuOBDS9ayjrjXE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cvpkktO34iG/gX01LJbNRcbES6SBCHe+qDE7qWWy3Siec36HWFUp1IfkT3/CDI9nV
	 lJBjChwNGCeG0hKl8zZQmq/0or/+0jtQ6lYQ7MaDlNSE66Su0cWVKxHHoYoWqyWHDl
	 Ui91P8/fTUcv/iXD3JkD7FR0bnGlr3iVFIWLwkaf2LYWekxoszWyCrLNz+AuwF/Rw9
	 WHA8oYOiXtbe4yEahRUgpKCJmx+1/h+T7oSJF43wENfTXbHTZ+WjIH8XZO5S3+YMdC
	 HIJp5TCVcGSF0Qf+h7N31fNCmv88+hsHwoes/iF9sx7BsDyrJVbcUhlch8YfvutSXI
	 UU88xAhZuygAw==
Message-ID: <sashiko-outbox-292532@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/6] drivers/perf: riscv: Keep throttled events stopped
 after overflow
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhanpeng Zhang" <zhangzhanpeng.jasper@bytedance.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261230084153.81032-11-zhangzhanpeng.jasper@bytedance.com>
References: <20261230084153.81032-8-zhangzhanpeng.jasper@bytedance.com>
 <20261230084153.81032-11-zhangzhanpeng.jasper@bytedance.com>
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
Date: Wed, 30 Dec 2026 08:56:45 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf: riscv: stale ctr_overflow_mask in
  rvpmu_sbi_stop_hw_ctrs()
- [Medium] perf: riscv: riscv_pmu_stop() in IRQ clobbers
  sdata->ctr_values[0]
--

commit ed11001d98dd463161a82cb8d90cf2037818304a
Author: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>

drivers/perf: riscv: Keep throttled events stopped after overflow

This commit limits SBI counter stop and overflow restart operations to
counters not marked PERF_HES_STOPPED, stops throttled events that were
restarted by overflow callbacks, and keeps PERF_HES_UPTODATE set until
overflowed counters are reloaded.

Link: https://lore.kernel.org/r/20260415032017.10712-1-zhangzhanpeng.jasper=
@bytedance.com
Link: https://lore.kernel.org/r/6f07e5eb-306a-4d29-840c-c29771cff9bd@kernel=
.org

> diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
> index e106c24524d85..d41b268b47f5a 100644
> --- a/drivers/perf/riscv_pmu_sbi.c
> +++ b/drivers/perf/riscv_pmu_sbi.c

[ ... ]

> @@ -1291,12 +1308,16 @@ static inline void rvpmu_sbi_stop_hw_ctrs(struct =
riscv_pmu *pmu)
>  	memset(cpu_hw_evt->snapshot_cval_shcopy, 0, sizeof(u64) * RISCV_MAX_COU=
NTERS);
> =20
>  	for (i =3D 0; i < BITS_TO_LONGS(RISCV_MAX_COUNTERS); i++) {
> -		/* No need to check the error here as we can't do anything about the e=
rror */
> -		ret =3D sbi_ecall(SBI_EXT_PMU, SBI_EXT_PMU_COUNTER_STOP, i * BITS_PER_=
LONG,
> -				cpu_hw_evt->used_hw_ctrs[i], flag);
> +		unsigned long ctr_stop_mask =3D ctrs_to_stop >> (i * BITS_PER_LONG);
> +
> +		if (!ctr_stop_mask)
> +			continue;
> +
> +		ret =3D sbi_ecall(SBI_EXT_PMU, SBI_EXT_PMU_COUNTER_STOP,
> +				i * BITS_PER_LONG, ctr_stop_mask, flag);
>  		if (!ret.error && sbi_pmu_snapshot_available()) {
>  			/* Save the counter values to avoid clobbering */
> -			for_each_set_bit(idx, &cpu_hw_evt->used_hw_ctrs[i], BITS_PER_LONG)
> +			for_each_set_bit(idx, &ctr_stop_mask, BITS_PER_LONG)
>  				cpu_hw_evt->snapshot_cval_shcopy[i * BITS_PER_LONG + idx] =3D
>  							sdata->ctr_values[idx];
>  			/* Save the overflow mask to avoid clobbering */

[Severity: Medium]
Can this leave a stale sdata->ctr_overflow_mask in shared memory?

In SBI PMU snapshot mode without counter delegation, when all allocated
counters are already stopped or throttled, ctrs_to_stop is 0 and every
iteration is skipped.  The restore block at the end of
rvpmu_sbi_stop_hw_ctrs() only updates sdata->ctr_overflow_mask when
temp_ctr_overflow_mask is non-zero:

drivers/perf/riscv_pmu_sbi.c:rvpmu_sbi_stop_hw_ctrs() {
	...
	if (sbi_pmu_snapshot_available()) {
		for_each_set_bit(idx, cpu_hw_evt->used_hw_ctrs, RISCV_MAX_COUNTERS)
			sdata->ctr_values[idx] =3D cpu_hw_evt->snapshot_cval_shcopy[idx];
		if (temp_ctr_overflow_mask)
			sdata->ctr_overflow_mask =3D temp_ctr_overflow_mask;
	}
}

A delayed or spurious PMU IRQ then reads the previous interrupt's overflow
bitmap in rvpmu_ovf_handler(), bypasses the empty-overflow check, and
reports IRQ_HANDLED instead of IRQ_NONE.

If running counters exist and SBI_EXT_PMU_COUNTER_STOP returns an error,
the same guard keeps the stale sdata->ctr_overflow_mask while the loop
above overwrites sdata->ctr_values[] with zeros from snapshot_cval_shcopy,
corrupting event->count and period_left and reloading non-overflowed
running counters with zero.

Unconditionally assigning sdata->ctr_overflow_mask =3D temp_ctr_overflow_ma=
sk
and only copying snapshot_cval_shcopy back to sdata->ctr_values[] for
counters snapshotted on success avoids both issues.

[ ... ]

> @@ -1564,19 +1589,19 @@ static irqreturn_t rvpmu_ovf_handler(int irq, voi=
d *dev)
>  		riscv_pmu_event_update(event);
>  		hw_evt->state |=3D PERF_HES_UPTODATE;
>  		perf_sample_data_init(&data, 0, hw_evt->last_period);
> -		if (riscv_pmu_event_set_period(event)) {
> -			/*
> -			 * Unlike other ISAs, RISC-V don't have to disable interrupts
> -			 * to avoid throttling here. As per the specification, the
> -			 * interrupt remains disabled until the OF bit is set.
> -			 * Interrupts are enabled again only during the start.
> -			 * TODO: We will need to stop the guest counters once
> -			 * virtualization support is added.
> -			 */
> -			perf_event_overflow(event, &data, regs);
> +		if (riscv_pmu_event_set_period(event) &&
> +		    perf_event_overflow(event, &data, regs)) {
> +			/* A callback may have restarted a throttled event. */
> +			riscv_pmu_stop(event, PERF_EF_UPDATE);
> +			continue;
>  		}

[Severity: Medium]
Can this riscv_pmu_stop() call clobber counter 0's snapshot in
sdata->ctr_values[0]?

In SBI PMU snapshot mode without counter delegation,
rvpmu_sbi_stop_hw_ctrs() stops all running counters on handler entry and
saves counter 0's value in sdata->ctr_values[0].  If a throttled event at
hwc->idx > 0 is restarted during perf_event_overflow() (for example by
perf_adjust_period() or kvm_riscv_pmu_overflow()), riscv_pmu_stop() calls
rvpmu_sbi_ctr_stop(), which overwrites and zeroes sdata->ctr_values[0]:

drivers/perf/riscv_pmu_sbi.c:rvpmu_sbi_ctr_stop() {
	...
		if (hwc->idx > 0) {
			sdata->ctr_values[hwc->idx] =3D sdata->ctr_values[0];
			sdata->ctr_values[0] =3D 0;
		}
}

If a later overflowing event in the same interrupt throttles counter 0's
group, stopping counter 0 gets SBI_ERR_ALREADY_STOPPED without refreshing
sdata->ctr_values[0].  riscv_pmu_event_update() -> rvpmu_ctr_read() then
reads 0 from sdata->ctr_values[0], corrupting event->count and period_left
for counter 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230084153.8103=
2-8-zhangzhanpeng.jasper@bytedance.com?part=3D3
