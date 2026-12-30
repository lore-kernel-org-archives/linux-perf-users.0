Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620803;
	b=IqUNJLarlb9G8MpYWwvK7p9ssmst6mFEGYrVjzL1j8yaJr19fqF/u0KiK40TPGODYWWw
	 Y3LJ0f1bQNjrX28M6wGw+EYklMVirLuHGTeJl/Are/Zb7byGPinyyTh9WaG/ZquewDy0q
	 IcWbyNgZiZBj9f5pHsvQTzJ0hDxOr3wld8Is7fw/Q7KsGqM8yoU47dsi0Q0TNHjt+QCEw
	 ybENo+mffUW5Er1dM5i2gFPLo8AdtjF26XjrLrdNqLhQO1Lyl2KsYEHEgfbgJarSLWtWv
	 Ne5VCGvktoVkXzknxJactwBJtAf+rMT7xh0axJrY+Bil5IifZCY+2bg0XinGvlqXyfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620803;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7T44jJeqLsvwVkD14Vh/R2nNO2ypMjp2prha44b+vP4=;
	b=OvrHIg31q2YKbNDMxYVrqP3hbZbuhavytdYGP35paCT942odXt9j3a3evxtPQZjCpZF9
	 jRGnV8uy2Cx15S724nLUmbIKyrUmhxgmrg0UxLMJ6I5zvnmstjLcoSlyhPczWO6HSI6pZ
	 xBxQu5tPm5tiOew5dKVYdpL5curXev23vWEJUzITKaklMBZEDDoijFmHOvDUcpit4b8Me
	 LXS6WjHyJcFoUTqezkO8L/ZKZTUXkakvJflQnPQgPSdfRTduSBlAE4TVjgPT3qLX794xK
	 b809MIEpp0ha0r23Zmnn54vH5msRHnVCHf8av8aGYOKHF5yrwRsSmwUMOnFE2mQOdcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bdb/SKPE";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D8AF606A31F
	for <linux-perf-users@vger.kernel.org>; Wed, 30 Dec 2026 08:53:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bdb/SKPE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6AD91F000D9;
	Wed, 30 Dec 2026 08:53:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798620802;
	bh=7T44jJeqLsvwVkD14Vh/R2nNO2ypMjp2prha44b+vP4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bdb/SKPEAQDR+vbC1Ow2i7ImJNxSk4LfholMfqsARq0SsirvvAZHGyzsLL9RYxLdd
	 dFR46IgoGvL7Q7jCRTfvx8k9L3MXhenuslcrTXZDncmaoiMNCdbB6TAK40K6sEej5Q
	 tqW4jIO/twAdmCoxERIlv6dN4Ly4PtY5OlCMJq6QHWo+enc1n9lo+yXc/3drGHk5u/
	 ZFsDuOBir5KyDcZoit9u6TRjudIyhSMt0xBFq/xSPDDDBFB1sppXNHN0yGzMu/DQ3B
	 bEYFQJ+pJs1vT42JFMOpfBZgVQqNYJ5bPTZkOjBsc2DelfheCnvFFdPm/SZJspsMBh
	 +spbTObM6ylsA==
Message-ID: <sashiko-outbox-292529@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/6] drivers/perf: riscv: Resume counters on an empty
 overflow interrupt
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhanpeng Zhang" <zhangzhanpeng.jasper@bytedance.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261230084153.81032-13-zhangzhanpeng.jasper@bytedance.com>
References: <20261230084153.81032-8-zhangzhanpeng.jasper@bytedance.com>
 <20261230084153.81032-13-zhangzhanpeng.jasper@bytedance.com>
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
Date: Wed, 30 Dec 2026 08:53:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drivers/perf: riscv: stale ctr_overflow_mask in
  rvpmu_sbi_stop_hw_ctrs()
--

commit d4b70b31e3556952c8a0cc9e1177a697dcc14e3b
Author: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>

drivers/perf: riscv: Resume counters on an empty overflow interrupt

This commit resumes active hardware counters before returning IRQ_NONE on
an empty overflow interrupt, and skips the snapshot-based restart path
when no counter needs reloading.

> diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
> index b5c8b4f6ed6fe..1cb0dc12133f4 100644
> --- a/drivers/perf/riscv_pmu_sbi.c
> +++ b/drivers/perf/riscv_pmu_sbi.c
> @@ -1457,7 +1457,7 @@ static void rvpmu_start_overflow_mask(struct riscv_=
pmu *pmu, u64 ctr_ovf_mask,
>  	ctr_ovf_mask &=3D ctrs_to_restart;
> =20
>  	/* Delegated counters must not be re-armed from stale snapshot memory */
> -	if (sbi_pmu_snapshot_available() && !riscv_pmu_cdeleg_available())
> +	if (ctr_ovf_mask && sbi_pmu_snapshot_available() && !riscv_pmu_cdeleg_a=
vailable())
>  		return rvpmu_sbi_start_ovf_ctrs_snapshot(cpu_hw_evt, ctr_ovf_mask, ctr=
s_to_restart);
> =20
>  	/* Counters that did not overflow can resume without a reload. */
> @@ -1552,9 +1552,11 @@ static irqreturn_t rvpmu_ovf_handler(int irq, void=
 *dev)
>  	 */
>  	ALT_SBI_PMU_OVF_CLEAR_PENDING(riscv_pmu_irq_mask);
> =20
> -	/* No overflow bit is set */
> -	if (!overflow)
> +	/* The event that triggered the IRQ may have been scheduled out. */
> +	if (!overflow) {
> +		rvpmu_start_overflow_mask(pmu, 0, 0);
>  		return IRQ_NONE;
> +	}
> =20
>  	regs =3D get_irq_regs();

[Severity: Medium]
Can a stale sdata->ctr_overflow_mask defeat both the empty-overflow check
and the KVM snapshot-failure protection?

Nothing clears sdata->ctr_overflow_mask after an overflow is handled, and
rvpmu_sbi_stop_hw_ctrs() skips updating it when temp_ctr_overflow_mask is
zero:

drivers/perf/riscv_pmu_sbi.c:rvpmu_sbi_stop_hw_ctrs() {
	...
	if (sbi_pmu_snapshot_available()) {
		for_each_set_bit(idx, cpu_hw_evt->used_hw_ctrs, RISCV_MAX_COUNTERS)
			sdata->ctr_values[idx] =3D cpu_hw_evt->snapshot_cval_shcopy[idx];
		if (temp_ctr_overflow_mask)
			sdata->ctr_overflow_mask =3D temp_ctr_overflow_mask;
	}
}

If KVM pauses the counters but fails to write the snapshot to guest
memory, SBI_EXT_PMU_COUNTER_STOP returns an error.  rvpmu_sbi_stop_hw_ctrs()
then zeroes sdata->ctr_values while leaving any previous bit set in
sdata->ctr_overflow_mask.

rvpmu_ovf_handler() then skips the !overflow branch, reads zero for that
counter in riscv_pmu_event_update(), and passes a non-zero ctr_ovf_mask to
rvpmu_start_overflow_mask().  That still enters
rvpmu_sbi_start_ovf_ctrs_snapshot() and overwrites KVM's counts with zeros.

The same stale mask is also left behind when all allocated counters are
already stopped (ctrs_to_stop is 0), causing rvpmu_ovf_handler() to return
IRQ_HANDLED instead of IRQ_NONE.

On 32-bit kernels, if one counter batch overflows while the other fails its
snapshot write, ctr_ovf_mask is still non-zero and
rvpmu_sbi_start_ovf_ctrs_snapshot() overwrites the failed batch's counters
with zeros.

Should rvpmu_sbi_stop_hw_ctrs() assign sdata->ctr_overflow_mask
unconditionally and avoid snapshot-based restarts when a stop call fails?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230084153.8103=
2-8-zhangzhanpeng.jasper@bytedance.com?part=3D5
