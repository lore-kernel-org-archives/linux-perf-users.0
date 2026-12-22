Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797905799;
	b=GT7powSFZGk91zEzOXuf66+2WjB4umrPYWz9ArSDyIiSNQ/5m9aSd127oXjL2KcPsxBX
	 Q7t5jfohnVK8Gyc5sKsq4dvDT9WdcSXA4maqLTXWP62ABWzoIe1EKJbp2OCwIHhWKMF1v
	 1sKx1CzaDJWjS9fdehlxxwSM24chyxml+XpEG6JiH58eFpNii3gO6jC9L40LVmf9jY2re
	 RvGKQUCzjeCLuqAKE4PaMxVHrj9LBYrWVa4WrOEXJpzALay3zNqgy8RvBdNXlYUp8EgHq
	 xmg5sEFFjsJWm8Qx4oIhPo38BvaaemXFJ0LvF9WYQCdFF+wwmNRO2RY9fjdyprrpqpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797905799;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4+R9mor/fa4tU81gZGU80L3HrzwIykn5PqAs2TCozkA=;
	b=X1/LNH1y1xCXU8uRFRRZgfTnq4Tl/5l9YYoURnq3s/m1XIl4eG9BC/qaQEueala7Ng5v
	 gbOyTpMlFYPX0DCfayHO9B4qcoC7GWJyCDdqJhFfKfoccxhPAI3VDM9hHLQVCmLTB5P1w
	 R0zsax02WNMymlnm3Q4kkaQnWWjcfH5Rph6ZMEvMAmiFAHCMC9GcxpzXrCo1MLbxuFwWD
	 2yIBt5yurJScsgCaE+8H/KBE/+gFBTNORFZ449LpI8NZDXXuIfEB2xTxl7F3FlV2AA52Q
	 LeMBeseW5F1CAM6Qx7+n1weoB/3MwHqpJBAIzWn7a0luDGQha2zYbld6TA+4UIwBXGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JDrOaNOu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E442606A31A
	for <linux-perf-users@vger.kernel.org>; Tue, 22 Dec 2026 02:16:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JDrOaNOu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D84A1F000D9;
	Tue, 22 Dec 2026 02:16:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797905798;
	bh=4+R9mor/fa4tU81gZGU80L3HrzwIykn5PqAs2TCozkA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=JDrOaNOuDQeyAFtrDE90a3CJKWNv687n/BKYAve5hN6yNR05Yii6TxQsdd16AjHOV
	 iRrNac7i8KW1U5BvzFsLwn0wXkkmSU5ETL/krtqE3AzsgTpeCO3F6dCciCULCypoEe
	 aBL4eXIqIq9IQjVHIVvkU2l/fLmSNUASSfPr7g+KuzhMePL4Z1BF+9pNigUTh9Clf7
	 r3+cMjjNUchn9+1x/Hw97aXbtoUy5DYVLItcihr5JytHfwuOCS0Mf49RvuOU9oNagR
	 xDpFtlEo4i0JjJGUrUzakFpZuxgOCYaLMmsD+pW/c4Zx7MrVVnCrauGZsL1x2YiTJh
	 vvTh6G1veXZWg==
Message-ID: <sashiko-outbox-283619@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v18 2/2] iommu/riscv: create a auxiliary device for HPM
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zong Li" <zong.li@sifive.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261222020248.80240-3-zong.li@sifive.com>
References: <20261222020248.80240-1-zong.li@sifive.com>
 <20261222020248.80240-3-zong.li@sifive.com>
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
Date: Tue, 22 Dec 2026 02:16:38 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] iommu/riscv: riscv_iommu_disable() races with active PMU
  driver on shutdown
- [Medium] iommu/riscv: riscv_iommu_init_check() skips HPM quiesce when
  DDTP is OFF/BARE
--

commit 5971d2d2a101705dc784110a7798fc520f6f2b9c
Author: Zong Li <zong.li@sifive.com>

iommu/riscv: create a auxiliary device for HPM

This patch creates an auxiliary device for the RISC-V IOMMU hardware
performance monitor when supported, and inhibits HPM counters and clears
ipsr.pmip in riscv_iommu_disable().

> diff --git a/drivers/iommu/riscv/iommu.c b/drivers/iommu/riscv/iommu.c
> index fbdca69c436e1..cab76364bdf30 100644
> --- a/drivers/iommu/riscv/iommu.c
> +++ b/drivers/iommu/riscv/iommu.c

[ ... ]

> @@ -689,6 +730,18 @@ void riscv_iommu_disable(struct riscv_iommu_device *=
iommu)
>  	riscv_iommu_writel(iommu, RISCV_IOMMU_REG_CQCSR, 0);
>  	riscv_iommu_writel(iommu, RISCV_IOMMU_REG_FQCSR, 0);
>  	riscv_iommu_writel(iommu, RISCV_IOMMU_REG_PQCSR, 0);
> +
> +	/*
> +	 * Stop the performance monitor as well. Shutdown, kexec and kdump only
> +	 * go through here, and counters left running, or ipsr.pmip left
> +	 * latched, would raise performance monitoring interrupts in the next
> +	 * kernel as soon as it enables the queue interrupts, which may share
> +	 * the vector, before the PMU driver (if any) is there to handle them.
> +	 */
> +	if (iommu->caps & RISCV_IOMMU_CAPABILITIES_HPM) {
> +		riscv_iommu_writel(iommu, RISCV_IOMMU_REG_IOCOUNTINH, U32_MAX);
> +		riscv_iommu_writel(iommu, RISCV_IOMMU_REG_IPSR, RISCV_IOMMU_IPSR_PMIP);
> +	}
>  }

[Severity: Medium]
Can the active PMU driver undo these IOCOUNTINH and IPSR writes during
shutdown and kexec?

iommu_pmu_driver in drivers/perf/riscv_iommu_pmu.c has no .shutdown
callback, and riscv_iommu_pci_shutdown() / riscv_iommu_platform_shutdown()
call riscv_iommu_disable() while iommu->pmu_dev is still bound and active.
A concurrent overflow IRQ can overwrite U32_MAX:

CPU0                              CPU1
riscv_iommu_pci_shutdown()        riscv_iommu_pmu_ack_overflow()
  riscv_iommu_disable()             inhibit =3D riscv_iommu_pmu_stop_all()
    writel(IOCOUNTINH, U32_MAX)
    writel(IPSR, IPSR_PMIP)
                                    riscv_iommu_pmu_start_all(inhibit)
                                      <-- re-enables counters

Even without a concurrent IRQ, on kexec machine_shutdown() runs
smp_shutdown_nonboot_cpus() after device_shutdown(), so
riscv_iommu_pmu_offline_cpu() migrates active events and clears IOCOUNTINH
bits via riscv_iommu_pmu_enable_counter().

If those re-enabled counters overflow before handoff, ipsr.pmip stays
latched into the next kernel and can storm a shared wire-signaled queue
vector (irqs_count < 4) until the IRQ core disables it.  Adding a
.shutdown callback to iommu_pmu_driver would keep the PMU stopped.

[ ... ]

> @@ -1648,6 +1702,19 @@ int riscv_iommu_init(struct riscv_iommu_device *io=
mmu)
>  		goto err_remove_sysfs;
>  	}
> =20
> +	if (iommu->caps & RISCV_IOMMU_CAPABILITIES_HPM) {
> +		/*
> +		 * The IOMMU is fully functional without the PMU, so keep it
> +		 * operational if the HPM device cannot be created - but do not
> +		 * leave the failure unreported either.
> +		 */
> +		rc =3D riscv_iommu_hpm_enable(iommu);
> +		if (rc)
> +			dev_warn(iommu->dev,
> +				 "cannot create HPM device, PMU unavailable: %d\n",
> +				 rc);
> +	}
> +
>  	return 0;

[Severity: Medium]
Does riscv_iommu_init_check() also need to inhibit IOCOUNTINH and clear
RISCV_IOMMU_IPSR_PMIP unconditionally when RISCV_IOMMU_CAPABILITIES_HPM is
set?

riscv_iommu_init_check() only calls riscv_iommu_disable() when ddtp mode
is above BARE on a kdump boot.  If the IOMMU enters riscv_iommu_init() in
OFF or BARE mode with ipsr.pmip latched (for example, after kexec from an
older kernel), PMIV is mapped onto CIV or FIV whenever irqs_count < 4.

riscv_iommu_init() then enables cmdq and fltq interrupts before
riscv_iommu_hpm_enable() runs or any PMU driver binds.  On a wire-signaled
IOMMU sharing that vector, riscv_iommu_queue_ipsr() returns IRQ_NONE for
PMIP, causing an unhandled interrupt storm that disables the shared queue
IRQ line.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222020248.8024=
0-1-zong.li@sifive.com?part=3D2
