Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797307558;
	b=3kHXu+5tIrCa+e3U3PjtlhXogcbxXHqGpp2Fs47t1Bmgte0Ze/A+FGVbVauELgx0txov
	 6hL30Nyt0KHYVeT5WLhUF1C5zu3jgyQGfGX9zkTWGdKjat+SxDtOCyLrZekoobUyE+d81
	 o9HXCoKmQmY6Y3sYgpIveA0QyZeyl+kfSfdcLPAJYWscNtIRGcJkgSM5/hxlqL307cAyA
	 t/6FyQ2hQlLUhNPiExVnjcf9SzvLwDJL23LuA6rXyL7SmWPXrSdg9jb9CeZUQukP52h71
	 rL23fbEk/ik0XaQs3ZrzYcy+MhbglOBecaOraMkm2jKGHUdARtvYsISDxWt0U8nBJjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797307558;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XAGa1FiboD+SZLL+fM7UQGrdmtM4ccrazx9QLMH1VFI=;
	b=VEXsPpQNYHSmWrrE0wN+SZWl27bb286h9dz7DEvsDf2oaP4WE2XQm70cVXwZvrVUnZTG
	 AEdDnFaZiMB0qF6AU39y4glgZd7OU22u3rSBPZgdDXwB09TIP+MpfZqp3lFy0TgZARpRr
	 IKO/exVchhPlzeJb8aEVPWY77PMwpAucbEq8aDMowvd0AxpOrikigW3UoHkAqK3Nkk/RR
	 HtBjiJT7iC76v4foAiX6IhcQ9NonHEUF2nuXLsOy/H/FkX/uX1lJ6nH/YZKAcO3BNNgBE
	 DY/f+5wc3xieNYBm3pmKx/Ibmtmw978sdeYcwsRo4J4mJ3RR/UAv1xejyRGX7iX0lHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NBcQmQHc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 175D7606A324
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 04:05:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NBcQmQHc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 904361F01564;
	Tue, 15 Dec 2026 04:05:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797307557;
	bh=XAGa1FiboD+SZLL+fM7UQGrdmtM4ccrazx9QLMH1VFI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=NBcQmQHcryVd0OpUJUIVCD2qT3pq0a75a5M/tAiW7M7cpWIzttSGQLllANaGmYGO9
	 FzPrHGePBdVTiq5SjewFXm1+UPZDyIxAAKQiZDMVGrLwSMJSPe9MgHq7Be2WIshlGD
	 qMnrfVodGTEgk2Wlz35nnxIVNhXHmcuBDr9e5C1uAw896fLE10Z+sPVPZtY/cFvaq8
	 gEOcxW0Iz+Jiocl698l4YISgHQNCbUeixGZZzJLoLEsFqWGbRuMPSDG1db9Wv0LY2b
	 ky2UEToiCRskIJveJMRrYcb6mGKHD41XyOZ9srTpMObLK8dRqn48p+pyG8hD1V98cZ
	 dpeIJPkEEdSRQ==
Message-ID: <sashiko-outbox-269966@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v17 2/2] iommu/riscv: create a auxiliary device for HPM
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zong Li" <zong.li@sifive.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261215035156.3008945-3-zong.li@sifive.com>
References: <20261215035156.3008945-1-zong.li@sifive.com>
 <20261215035156.3008945-3-zong.li@sifive.com>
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
Date: Tue, 15 Dec 2026 04:05:57 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] iommu/riscv: leak of IDA ID and devres action on HPM auxdev
  creation failure
- [Medium] iommu/riscv: riscv_iommu_disable() fails to quiesce HPM
  counters and PMIP
- [Medium] perf/riscv_iommu: CPU hotplug race and missing IRQF_NO_THREAD
  in PMU IRQ path
- [Low] iommu/riscv: selecting AUXILIARY_BUS only in RISCV_IOMMU breaks
  bisectability
--

commit 27f8f66f65abed4cf6825c3831ddea65e4647bc7
Author: Zong Li <zong.li@sifive.com>

iommu/riscv: create a auxiliary device for HPM

This commit selects AUXILIARY_BUS for RISCV_IOMMU and creates a
riscv-iommu.pmu auxiliary device during riscv_iommu_init() when the
hardware advertises HPM support, tearing it down in riscv_iommu_remove().

> diff --git a/drivers/iommu/riscv/Kconfig b/drivers/iommu/riscv/Kconfig
> index b86e5ab941839..8025bf0fb67f9 100644
> --- a/drivers/iommu/riscv/Kconfig
> +++ b/drivers/iommu/riscv/Kconfig
> @@ -10,6 +10,7 @@ config RISCV_IOMMU
>  	select GENERIC_PT
>  	select IOMMU_PT
>  	select IOMMU_PT_RISCV64
> +	select AUXILIARY_BUS
>  	help
>  	  Support for implementations of the RISC-V IOMMU architecture that
>  	  complements the RISC-V MMU capabilities, providing similar address

[Severity: Low]
Does adding select AUXILIARY_BUS only in this patch break git bisect at
the preceding commit "drivers/perf: riscv-iommu: add risc-v iommu pmu
driver"?

That commit adds config RISCV_IOMMU_PMU and an unconditional call to
auxiliary_driver_register() in riscv_iommu_pmu_init(), without selecting
AUXILIARY_BUS.  If no other enabled driver selects CONFIG_AUXILIARY_BUS,
building at that commit fails to link with an undefined reference to
__auxiliary_driver_register.  Selecting AUXILIARY_BUS under
RISCV_IOMMU_PMU in that earlier patch would keep the series bisectable.

> diff --git a/drivers/iommu/riscv/iommu.c b/drivers/iommu/riscv/iommu.c
> index fbdca69c436e1..882c676ed2809 100644
> --- a/drivers/iommu/riscv/iommu.c
> +++ b/drivers/iommu/riscv/iommu.c

[ ... ]

> @@ -588,6 +592,46 @@ static irqreturn_t riscv_iommu_fltq_process(int irq,=
 void *data)
>  	return IRQ_HANDLED;
>  }
> =20
> +/*
> + * IOMMU Hardware performance monitor
> + */
> +static void riscv_iommu_pmu_id_free(void *data)
> +{
> +	ida_free(&riscv_iommu_pmu_ida, (unsigned long)data);
> +}
> +
> +static int riscv_iommu_hpm_enable(struct riscv_iommu_device *iommu)
> +{
> +	struct auxiliary_device *auxdev;
> +	int id, ret;
> +
> +	id =3D ida_alloc(&riscv_iommu_pmu_ida, GFP_KERNEL);
> +	if (id < 0)
> +		return id;
> +
> +	ret =3D devm_add_action_or_reset(iommu->dev, riscv_iommu_pmu_id_free,
> +				       (void *)(unsigned long)id);
> +	if (ret)
> +		return ret;
> +
> +	auxdev =3D auxiliary_device_create(iommu->dev, "riscv-iommu",
> +					 "pmu", iommu, id);
> +	if (!auxdev)
> +		return -ENODEV;

[Severity: Medium]
Does this leak the allocated IDA ID and devres action when
auxiliary_device_create() returns NULL?

Because riscv_iommu_init() treats a failure from riscv_iommu_hpm_enable()
as non-fatal and returns 0, driver probe succeeds and devres never runs
riscv_iommu_pmu_id_free().  Registering the devm action only after
auxiliary_device_create() succeeds (and calling ida_free() directly on
failure) would avoid pinning both resources on iommu->dev.

> +
> +	iommu->pmu_dev =3D auxdev;
> +	return 0;
> +}

[Severity: Medium]
Creating this auxiliary device activates the PMU driver from commit
"drivers/perf: riscv-iommu: add risc-v iommu pmu driver".  Can
riscv_iommu_pmu_offline_cpu() race with riscv_iommu_pmu_irq_handler()
during CPU hotplug?

riscv_iommu_pmu_offline_cpu() calls irq_work_sync(&iommu_pmu->work) before
updating iommu_pmu->on_cpu and without synchronizing against the IRQ
handler.  A concurrent overflow interrupt on another CPU can still read
the outgoing CPU from pmu->on_cpu and queue irq_work onto it:

CPU0                                 CPU1
riscv_iommu_pmu_offline_cpu()
  irq_work_sync(&pmu->work)
                                     riscv_iommu_pmu_irq_handler()
                                       target_cpu =3D READ_ONCE(pmu->on_cpu)
                                       irq_work_queue_on(&pmu->work, 0)
  WRITE_ONCE(pmu->on_cpu, target)
  perf_pmu_migrate_context(..., 0, target)
<irq_work>
  riscv_iommu_pmu_process_pending()  <-- races with lockless pmu_read()

Once events are migrated, riscv_iommu_pmu_process_pending() updates the
hardware counter and hwc->prev_count on CPU0 concurrently with lockless
riscv_iommu_pmu_read() on the new target CPU, corrupting event counts.  If
CPU0 clears cpu_online_mask before irq_work_queue_on() runs, it also hits
WARN_ON_ONCE(cpu_is_offline(cpu)) in irq_work_queue_on() and leaves
pmu->work stuck pending on the offline CPU.

Additionally, riscv_iommu_pmu_request_irq() omits IRQF_NO_THREAD, so on
CONFIG_PREEMPT_RT or threadirqs the handler is force-threaded and runs
preemptibly with interrupts enabled, violating the IRQ_WORK_INIT_HARD
assumption and allowing preemption between target_cpu =3D=3D smp_processor_=
id()
and riscv_iommu_pmu_process_pending().

[ ... ]

> @@ -1648,6 +1693,19 @@ int riscv_iommu_init(struct riscv_iommu_device *io=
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

[Severity: Medium]
Should riscv_iommu_disable() also inhibit HPM counters and clear
RISCV_IOMMU_IPSR_PMIP now that HPM counters and overflow interrupts can be
active?

iommu_pmu_driver defines no .shutdown callback, so shutdown, kexec, and
kdump recovery (via riscv_iommu_init_check()) rely solely on
riscv_iommu_disable(), which only resets DDTP and the queue CSRs.  Active
counters can keep running and leave RISCV_IOMMU_IPSR_PMIP latched across
kexec or kdump; when the next kernel enables queue IRQs in
riscv_iommu_queue_enable() before HPM setup (or without
CONFIG_RISCV_IOMMU_PMU), riscv_iommu_queue_ipsr() ignores PMIP and returns
IRQ_NONE, causing an unhandled interrupt storm on shared WSI lines until
genirq disables the line (or stray overflow MSIs on MSI systems).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215035156.3008=
945-1-zong.li@sifive.com?part=3D2
