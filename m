Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798701696;
	b=jiACfTz7+yg9Q1i1gsvFHPivdquwY4F89mZnYSyy2034Ngug6Apw5APyibldfvWSjI9z
	 rReSVO6izcIMYq2ae8NQ74GrDC2TpzG/ISGjMOJiiossrAHZgDqOxtGCixlWFK3K45k0U
	 7WVRQmXHiSx9+Phz+jnKLDfXbzDRypx01lbwYelZmVPbRLEwKJi2DIN4ICvj10r4tdRhf
	 X/f9yJutO86zewcd+sCSJxeFOeUQVaL+pBj+2X2MTG4VdXm5Gy2SmdmexF/BF1+3NqRFY
	 tGfNJjk1AwbXh7EYAKJZxDzzqCWUqAyAAXC4583vS2L6+3i2q324MSqH99I5PzUkBiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798701696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pSX1o+zzg5TLYKpEsPZgSTD/WULuQFxheEdMnJaHetM=;
	b=zWFXd4fsES+P5KLzOFxflWfuwmEui1EoGnzMjw8SGGyG4wbXLllBuKpaoN3CYNWqcQDS
	 I8tovgwnt0V79UOuKSWvwhPoVISTUEvEbIexvXPIlI8pAHo1c4gXtg1yFm7y7C4D9aUU/
	 ty6K/fF2EWnjpYlKYDRj8qNWGu2fxagRsLy5FMO4ySK6bB6s0rg60EC7KvgE3i0f2XZGs
	 01ZKreKW7rxBK/fUt819ZOeyF88oQ70l1GpCcmmC2r9vph7TJGpYAcSLOLOTQUt1TxSIz
	 bTlEGcxv7ebKQdwlK2a5lohP+faNuBNw/OGkzvGEDvNJ98K1baOLqF5u5DNSIVsS1wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sifive.com;
	spf=pass smtp.mailfrom=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=l3mmc9rJ;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC7CC606A684
	for <linux-perf-users@vger.kernel.org>; Thu, 31 Dec 2026 07:21:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC7CC606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sifive.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=l3mmc9rJ
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38d387cb0a3so3821153eec.1
        for <linux-perf-users@vger.kernel.org>; Wed, 30 Dec 2026 23:21:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1798701695; x=1799306495; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pSX1o+zzg5TLYKpEsPZgSTD/WULuQFxheEdMnJaHetM=;
        b=l3mmc9rJCpQBZb2EY7ggJHZubB46S1M07GufWiJjx5d5XmUaieGOKCbAS/6w1cqWlg
         O+qBA7MOTZ2j3aszaP0f6qxY1ruxqMK+wtoAsruxYrlGYzv6kBPCDF5e7y6uggnVfFxz
         HFt4U+a6QIKJFF58cBSDtiHEMs8PtXYIywkT2hmUPj2qSqXBXCn1T8a8NGu1bccm1z1K
         pxwKAvQeNu2hY8zpJyoMJT2mEa3+ze69wwTiQackeKz1W/YYdHFmXFyhvAFYmSDgWYqN
         UkO8U1ByCKYkpldRLHJlguG+thELYUBbMmDNgiJ+/iqhv7bx+FHE44rucENPnaBBMhT3
         62qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798701695; x=1799306495;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pSX1o+zzg5TLYKpEsPZgSTD/WULuQFxheEdMnJaHetM=;
        b=VoAV9fRQSWlvAksxCayIVVLBKYurS6cE2Ge+c34BIxSIoTQ1CJvUoYQd9ZyeOU+l5B
         Fs17hbGx+Hdda29zoW11gtOBcVCFJDKeKlhEIBVb5jsXhizhA1BOnz05ZdM3gtGrdSDa
         KTHALuXqTclGvQHKT2hXGi0S2LZ8LpFtT1fq+TiR1vswX+t3fOxee/4bN/owdfG5cJX+
         OtCzwQykR1uyd1d5FDs8l4go95ZVrp1Kx7QaJKEW8CcQ6avs2UCJ0ryDgjK5yinWhwkd
         EnfYdP6XfWZk1i+pMU2Dj8OtRWPnGWBjTgpJyunaz5DjK5Q+v3V1w500BSoPud9OOzk2
         2Heg==
X-Forwarded-Encrypted: i=1; AL+hErGwTxNKQzU629GmHYv+kwH2SlNl7kT3IeneZT9klqS4ijSU95jrd2J60lMAd2RrMlGqL1lSjfzXpy1ZBQ2t4Rhu@vger.kernel.org
X-Gm-Message-State: AB4q+uFNgc6RY9/n56ivAP7Gi4Lk3Txe9d1zcazbo1jWvy7j+1FkaovR
	8ETVCkNxQQDY7O8vIhSmZKfQ6JLFlwNrgbLj9DwiV7Ou93XsMmDEjjuv6A204WzYa1o=
X-Gm-Gg: AZFdTZeIelE8aRil3CiBuh1T2LA5h76gVfgn9TZmkvdxfCrnTL1wqnx4xoCAOp0M0Hb
	fdPr7qM5LvmZSrf7tVxB9+gheA4hXkWKQZQkhYRNWhgIBSmxUWTC94bdhuyiYGKaaXlCC+7BgPU
	HF3KTg8jZM8XYbsGxwkG3q4ChtJ/GYdmhDjwO97myrtghQuONuljorvVGtpz9n+zPfohjxmmWbR
	XweU+PHBgkEpy4kx6uGLtWPlRW8mIaDI0Nno/Y9UEtrl7q1W1+611w1E9IRWkyUEo6nt+hE5Lz0
	v/Wi+98yg71yDgg284UrsstWiG5dS8aWO9+0odgZeqxsYvVx5e6IFqmtBvC3tQLXeNm0yZA9DQl
	Hv+uNREst1j1Lb/CshgmvmPrKwrTAxNh+6t/VU4hECfAm8R6J+Tk55DGWY5w5AXNi3Y7AaAiDJa
	vT63sUPg+lQHHq7Zwi52MVFkqSnaWrNBYeyMwQKSx4xaBA9lC2dhdhcoDcIF1A6x2ThyeQVr2Xw
	awAEMjFsEDOz5wzXxOwTGMSZh7ZruX75Iuts0iGPjopEB3fxcdUWzPKkvz6NLeQ9MOniDX9knrf
	jWhzWGl+OKzeMN32525Um2Hg6zaVxRDhFmodn8gQBPeRM4DAMpXI7lMe331hw28=
X-Received: by 2002:a05:7301:4206:b0:386:a75c:4a78 with SMTP id 5a478bee46e88-38ad4b287d2mr32444454eec.15.1798701694851;
        Wed, 30 Dec 2026 23:21:34 -0800 (PST)
Received: from sw04.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2cc2384esm58938324eec.9.2026.12.30.23.21.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:21:34 -0800 (PST)
From: Zong Li <zong.li@sifive.com>
To: tomasz.jeznach@linux.dev,
	joro@8bytes.org,
	will@kernel.org,
	robin.murphy@arm.com,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	mark.rutland@arm.com,
	andrew.jones@oss.qualcomm.com,
	guoren@kernel.org,
	david.laight.linux@gmail.com,
	zhangzhanpeng.jasper@bytedance.com,
	yang.yicong@picoheart.com,
	nutty.liu@hotmail.com,
	iommu@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org
Cc: Zong Li <zong.li@sifive.com>
Subject: [PATCH v21 0/2] RISC-V IOMMU HPM support
Date: Wed, 30 Dec 2026 23:21:28 -0800
Message-ID: <20261231072132.3408333-1-zong.li@sifive.com>
X-Mailer: git-send-email @GIT_VERSION@
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This series implements support for the RISC-V IOMMU hardware performance
monitor.

The RISC-V IOMMU PMU driver is implemented as an auxiliary device driver
created by the parent RISC-V IOMMU driver. Therefore, the child driver
can obtain resources and information from the parent device, such as
the MMIO base address and IRQ number.

Changed in v20:
- Pick one online CPU and set the interrupt affinity once, instead of
  trying every online CPU, which was quadratic. Reported by sashiko-bot

Changed in v19:
- Stop all events from the .shutdown callback and keep them stopped.
  Without CONFIG_HOTPLUG_CPU and CONFIG_KEXEC_CORE, perf core leaves
  them active and they could still access the registers
- Reject events requesting a branch stack
- Document the remaining window between perf_event_open() and CPU offline
All of the above reported by sashiko-bot.

Changed in v18:
- Update on_cpu before migrating the perf context
- Use a per-CPU irq_work, so that a work never runs on two CPUs at once
- Add a .shutdown callback to the PMU driver (hardening)
- Quiesce the HPM counters and clear ipsr.pmip on every IOMMU probe
All of the above reported by sashiko-bot.

Changed in v17:
- Rebased onto v7.4
- Request the PMU interrupt with IRQF_NO_THREAD
- Select AUXILIARY_BUS from RISCV_IOMMU_PMU
- Defer the overflow update to the CPU the event was added on rather than
  on_cpu
- Fall back to the closest online CPU when irq_set_affinity() fails
  (e.g. !CONFIG_SMP), and avoid rescanning CPUs on every online callback
- Inhibit the counter while reprogramming it on overflow
- Fix counts lost by ->stop() without PERF_EF_UPDATE
- Skip ->read() when no counter is assigned or the count is up to date
- Clear stale overflow pending bits in ->start() and ->del()
- Reset counters, OF bits and ipsr.pmip on probe and on teardown
- Reject config bit 63, and hardware without IOCOUNTINH.CY
- Initialise on_cpu before requesting the irq and read it with READ_ONCE()
- Fix IDA id leak when the HPM auxiliary device cannot be created
- Quiesce the HPM counters and clear ipsr.pmip in riscv_iommu_disable()
All of the above reported by sashiko-bot unless stated otherwise.

Changed in v16:
- Rebased onto v7.4-rc7
- Add irq_work mechanism for IRQCHIP_MOVE_DEFERRED

Changed in v15:
- Rebasd onto v7.3-rc6
- Use devm_add_action() instead of devm_add_action_or_reset() for pmu
  unregister. Reported by sashiko-bot
- Move local64_set() before riscv_iommu_pmu_set_counter() in
  set_period(). Reported by sashiko-bot

Changed in v14:
- Rebased onto v7.3-rc5
- Support sparse counters and the different width of each counter
- Accecpt custom event ranges
- Verify IDT supported in event
- Add warning message if riscv_iommu_hpm_enable is failure
- Remove raw_spin_lock for ->read() flow

Changed in v13:
- Reorder the registration of cpuhp action

Changed in v12:
- Rebased onto v7.3-rc4
- Add raw_spin_trylock_irqsave for ->read() flow

Changed in v11:
- Rebased onto v7.3-rc3
- Add riscv_iommu_hpm_disaable to destroy aux dev before MSI is freed
- Fix CPU hotplug race risks reported by sashiko-bot as follows
- Re-validate pre_count after reading hw counter
- Move hwc-state into atomic critical section (pmu->lock)

Changed in v10:
- Optimize hi-lo-hi by do while for hypervisor case
- Add raw spinlock for cpu hotplug race and IRQCHIP_MOVE_DEFERRED
- Remove irq work mechanism for IRQCHIP_MOVE_DEFERRED

Changed in v9:
- Clear PMIP in irq handler on wrong CPU for re-triggering IRQ
- Add a lock in offline_cpu to avoid cpu hotplug race condition

Changed in v8:
- Rebased onto v7.3-rc2
- Add irq work mechanism for IRQCHIP_MOVE_DEFERRED case
- Filter multiple cycle event case

Changed in v7:
- Rebased onto the v7.3-rc1
- Remove raw spinlock
- Check CPU matching at the beginning of irq handler
- Add PERF_HES_STOPPED check before overflow handling

Changed in v6:
- Rebased onto the latest v7.3-rc
- Use sysfs_emit instead of cpumap_print_to_pagebuf
- Set up on_cpu and irq affinity by cpuhp callbacks
- Change type of on_cpu from unsigned int to int
- Reject filter operands of cycle event in event_init
- Check return value of counter number and  masks in probe
- Add raw spinlock for race condition (third commit)

Changed in v5:
- Pick up suggestions from sashiko-bot as follows
- Fix event group validation for sw event
- Bind IRQ to aux PMU dev instead of parent IOMMU dev
- Clear OF bit when event is NULL
- Improve hi-lo-hi patten
- Add back IRQF_SHARED flag due to mismatch
- Manage cpuhp and pmu register by devre

Changed in v4:
- Rebased onto v7.3-rc
- Use is_sampling_event() instead of accessing vairable directly
- Rename the matching name from "iommu.pmu" to "riscv-iommu.pmu"
- Change the naming of PMU device for avoid ":" in PCIe case
- Add suppress_bind_attrs attribute
- Remove IRQF_SHARED flag
- Set irq affinity to local CPU of IOMMU
- Allocate ID by IDA for auxiliary device
- Pick up suggestions from sashiko-bot

Changed in v3:
- Rebased onto v7.2-rc3
- Use hi_lo_writeq/readq to access register
- Pick comments from sashiko-bot as follows
- Set IRQ CPU affinity
- Remove IRQF_ONESHOT flag when request irq
- Adjust cycle event check by checking event_id field only
- Fix bug for group events verificaiton
- Fix KASAN issue about casting 32-bit variable to unsigned long pointer
- Clear IPSR pending bit before starting counter
- Clear OF bit in event selector register in irq handler
- Release irq by devm instead of explicit free_irq

Changed in v2:
- Rebased onto v7.2-rc1
- Use hi-lo-hi mechanism to read counter.
  Suggested by Guo Ren and David Laight

Changed in v1:
- Rebased onto v6.19-rc8
- Pick all suggestions and feedbacks from v1 series
- Add cpu hotplug implementation to avoid race enablement
- Move PMU-related definition from header to c file
- Change PMU driver to auxiliary device driver

Changed in RFC:
- Rebase onto v6.13-rc7
- Clear interrupt pending before handling interrupt
- Fix the counter value issue caused by OF bit in the cycle counter.
- Invoke riscv_iommu_hpm_disable() instead of riscv_iommu_pmu_uninit()
  in riscv_iommu_remove()

Zong Li (2):
  drivers/perf: riscv-iommu: add risc-v iommu pmu driver
  iommu/riscv: create a auxiliary device for HPM

 drivers/iommu/riscv/Kconfig      |    1 +
 drivers/iommu/riscv/iommu-bits.h |   63 +-
 drivers/iommu/riscv/iommu.c      |   80 ++
 drivers/iommu/riscv/iommu.h      |    4 +
 drivers/perf/Kconfig             |   13 +
 drivers/perf/Makefile            |    1 +
 drivers/perf/riscv_iommu_pmu.c   | 1402 ++++++++++++++++++++++++++++++
 7 files changed, 1506 insertions(+), 58 deletions(-)
 create mode 100644 drivers/perf/riscv_iommu_pmu.c

-- 
2.43.7

