Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798598404;
	b=B4uCLAll5LUi5hiqDNcdORrkQraXaM6JOnaN8EAcamVjawRgazXFQxXOM+iSsmb4qQXq
	 /4yIgQV6awvHSscZHAr+iNlTdFVNrF2dIIfyinFzv9IcafBKCuKVu1nO+ff3EMzSftFgT
	 xYFfSR+4/8e9hhLDcJFPMQCLQXlQRP2rYEqvdUpdxDXB8uHvMotLkXzjJH/SkU1lreFGM
	 D5nrp7UzYGPhPvkwNjUoiY+Osk7SuY+ETiQp/K4OlS9KA748YL5QQtBnO1wC9Jm2tN7LQ
	 i7WNI3im95cd4/FpmnCnPPl9+yKMyeSZ/o32u7DgRfqmULPn/l3WvN8qrasqbcxqZKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798598404;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RJmnR7JkegW/7SBj5PB1B1uevnrponGkXTOAL2zeY6w=;
	b=2CCnuCFnmBg3+vVdbolvnHKyJsLrNoSeRVJBcX+gPsz93YJfaRk4ysojjXLKLZ2V1HH5
	 q00/LmO27txy8J3Y5+lMun8jivqPMNEkB9mmzNZn3REWFOJLSROOBnn59GU7CJA/tkw+2
	 o9oKJBX+H5hX+2vb2y/eso6GruTZ3zv390v0FoiQtXlZSpgV2dhjO1hzlNrkoptCZ+mV7
	 fG/+/P/1RV9ev+Udr94RvJED0PXXom+Vh3ruNXypAg8LD4VRJDHj8tnFMcT0MsAdHCX1n
	 /NtuAxhgVzLN9EQTND6Z7wcJLQbNFuDZKFEru+Vy0nWooVJ0sMQ5QgNY6cgFd51+02A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sifive.com;
	spf=pass smtp.mailfrom=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b="dEoyV2/Z";
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AF69606A335
	for <linux-perf-users@vger.kernel.org>; Wed, 30 Dec 2026 02:40:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AF69606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sifive.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=dEoyV2/Z
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38abd922fc3so10638590eec.0
        for <linux-perf-users@vger.kernel.org>; Tue, 29 Dec 2026 18:40:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1798598403; x=1799203203; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RJmnR7JkegW/7SBj5PB1B1uevnrponGkXTOAL2zeY6w=;
        b=dEoyV2/ZdtsibF5mnGFERkJH5YE/XmkzY+uwikKkpSsyPo+KnDqJEne7nXIKzDEzuT
         gIPSIJwXPjtxCzlCnW9//mgaFrhX6tqumLUq39RNQd9N/aLOFA3yP/t3/bd0CJH2i1wg
         vii2s8Y9FgFhjy1aPd1HZGxQVfhZ7kUwy+avs0qGAzOjpK4mb8iGaOKTUFJHXSVscxMR
         fS/LZxOVeHVtKIn+Fkr4hHLu0UgrkyCxcgEVD3KT0jCvFoItNF4HGB6QZuCjUxCOde+F
         wxSnND4naKaBu/xnVO0G/3NjxIMZzqrk398MP++EIMNy54d43QYfTgQRh1IfC/GHAofc
         iz0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798598403; x=1799203203;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RJmnR7JkegW/7SBj5PB1B1uevnrponGkXTOAL2zeY6w=;
        b=bWDBccAa2BD8Z2QBpsaRiYFsgMcZK7Nl2UqVRvm955a4hk+FgxfBlkNVl8H5tRoSdK
         6f1ZHooV3XWG+D84TWwQ+xhfodq7aUUd9nxKicaXwIhL5j2B5v78WAN+yIhoz32FuFVb
         EfkeXAjgpmWDcu5O4Hu60Z/nGJqnrYKsoPyITMWUP0+MBiBSASRX2E7Pnt9jKrL23I84
         NdivyvbyWMV9ayTNJtiYrirw/p6kivQ/qHlV6tPdVZtZ/xT+RjEFcwuaDxFQ2+pitagd
         YVpNfbQr4WnCVuHSJ2Vp2hnYQjk0zKFKbRlOe1Jp52vbFfrm28PlfXXo2Sr9QepY1hSc
         /+gw==
X-Forwarded-Encrypted: i=1; AL+hErG3Sx74tLreop+7dWQpHe2AAiHZOLSTJ6mFVlnuNNmEV2m3W5tVhGNShjCxBfKYtw//M+7iIt8oyDwUH4Dak5Gj@vger.kernel.org
X-Gm-Message-State: AB4q+uEW7nMI4bd2jzTEY7WjC55lUH4TQrMKSW7LFehLovI6YAy89Bhy
	bRv0hdAlyxLAkj+5MxQjn9VVzMlxFtdpkHuCxhWQeWhsGaJIMtKr5uVEYfgVQ65ASO8=
X-Gm-Gg: AZFdTZe5JNSh14hqgcpEpzp16Cqhtqs9CYjeU9s+YR4MvZdiLFeUscA9iu4UKrEZA/o
	H4oClvpXQBYCXrfTSlQohoraxfSBbOwWdWOx9jX4cyJOE8hGvm4VOjoUfUj8ySKFwCMM0reL682
	5ZCiJQDmnF3x9/052oRN9GFbo5rlbQOsY8pSo8hzrZ5T7er9kYNV4NPWKQqTJ+XUH6lXCDtvEzG
	6idyVZxGASt4SmFvE74BT5gb23N9j8M3yzm58eGm9ii/Rq9hEyvG/vtVYoJKiRzkfZuh1SdJQGq
	376GmN98JNfFr00p/ZmcNR+LQqq0jBHnRvvaJiHcFV1icXPNbD0PNFPtjcj3kPfbJgrGfs4KlbD
	Mih7JFReoxGMvEU+lxZGhmYQ+xkSBR8xleTfxnVj8BcOQ6fJiNtjZUpqz5zTdl5Y0URK2p/JI/a
	/BnlE6yKqT43c++ogZGMT2wSXn5xLZiwrd3c6S4DCDd3v8HL56Xf4KAqMe1Mc0CXD97aPiZkTqh
	H9y0j714Tj6h+NlK6RUjs/pLhroM884zuofaHDuL6RN/FrIInJkahlrWfcboCXT+eU+HAPSDevZ
	CeomA+rXfW3n07/S8k2QCEBM7ga2jUAGdhutlvEby/0l1EIkhmR6lPGuTjwP6LY=
X-Received: by 2002:a05:701b:4651:20b0:1c5:ee0e:cf12 with SMTP id a92af1059eb24-1c9b78e390emr24667264c88.24.1798598402541;
        Tue, 29 Dec 2026 18:40:02 -0800 (PST)
Received: from sw04.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm92239778c88.15.2026.12.29.18.40.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 18:40:02 -0800 (PST)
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
Subject: [PATCH v20 0/2] RISC-V IOMMU HPM support
Date: Tue, 29 Dec 2026 18:39:56 -0800
Message-ID: <20261230023959.2339566-1-zong.li@sifive.com>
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
 drivers/perf/riscv_iommu_pmu.c   | 1400 ++++++++++++++++++++++++++++++
 7 files changed, 1504 insertions(+), 58 deletions(-)
 create mode 100644 drivers/perf/riscv_iommu_pmu.c

-- 
2.43.7

