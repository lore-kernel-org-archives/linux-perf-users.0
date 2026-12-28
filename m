Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798429265;
	b=CE7xHw9yv1asLbsRo6iBq6iOOt+LHIeKJNZZduAihoJarjVA9RkJj7zix4G15ift4IFF
	 kGGL/AgDYFqMNvClniI7xmqyzmC2XAy00Go7eB/IV/eILj1dn4Ew3unspYq015yD2uakY
	 DpCinWcGxSbtAzZxAskxDJ/ouLAESW84NlOWTvVHQ4hlIWizmjOWY7gqtIk6+X7aERq9l
	 d1qKrbKz0SiBPmxcgip8uBCIqoLuPkUbT8nza9QhuqLdiBxThmjLcBLqHhg92X08bD78L
	 naJot8IcWFusHbU0u3fo4iFB20+HtEwKDBs9rbVL52DKIXI8hAAG95mytTQOt/2giyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798429265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ldwT9aesmQZJ/VyjU6pZxxU9cAz24FsxhS76isiyB/o=;
	b=BXh2C7ehJ8b5ExaOoEIAH9/Uy9RdQJvDr6MF0BNmnflLn1Tde4lJ186I7E2IKi1IYYI+
	 rIUkqu5ZfWMnFEnuFqslHIl7kXXnoOR6GrKlY4vFxYOJPgzXpp2MpAPAKQwHQWrA98w17
	 AffEEPlKMVQt3Stua41twPoVD5ek7Iz8Ecr6YqQaqBValJb51SSp3oxAji6mon4eu0zir
	 DtQyI28o0L/K8/n+kqvnXnLmmPcMNQGDqcwTMsNpisT+lSA4kXAU2j6xKUaASlVP4d9pe
	 /MF0DmT1m1tYl7DyS3FbLPYAiurUG2KTiyv+W31nWaxT9LnKWFY1Vweyuuilrc7KIFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sifive.com;
	spf=pass smtp.mailfrom=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=FIrMxy0A;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C921A606A685
	for <linux-perf-users@vger.kernel.org>; Mon, 28 Dec 2026 03:41:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C921A606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sifive.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=FIrMxy0A
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1a3c08d6928so5187359c88.0
        for <linux-perf-users@vger.kernel.org>; Sun, 27 Dec 2026 19:41:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1798429264; x=1799034064; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ldwT9aesmQZJ/VyjU6pZxxU9cAz24FsxhS76isiyB/o=;
        b=FIrMxy0A/HZHKx05X5hZ/Np1MQbxHUl7g4k6nIYHwKhy2OA+jpBpd70iNhffOSnKsG
         YF3obzLzAH55rZpiKbAEOJAKrP0HCn3Xyxr29Twioh/7Hx3c6tlzSz9N+YL+BwVsseyn
         xgPKz5F/gd9KsnVkwlRMbZ4WZS6tl3rnIW5Pq/m4Ty00hOk8Z4gJAD85woFpiamKVhbB
         tGl2GugTLhBQNEwNRqLAH+h7UG1t5dP2dqvp23We4GpzN3oQIJHlfEs6nqDrJXifWZxH
         PM5IpIesXrb9Y3vhGrnYaQYwQislFl8NZHb1RPrbiueuv8DQ5Aa36dVgoZaZlScE+Zou
         wKlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798429264; x=1799034064;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ldwT9aesmQZJ/VyjU6pZxxU9cAz24FsxhS76isiyB/o=;
        b=guDvl8NufJi0OBjMKax03pUNXthQwG1fzTIR9ZfGW2g8Sn6lh2Di19Ipy6b/BnlY5L
         VLRwlbQqTRU0iqy4L9H8WW+sPtJr7mn2M31nsBgOcnLGV/g4EtT7FqUW8D4z9MmpibZb
         NEl+n4ilaOxDskMX0H03WbP9Z1D16AqtAou72u5MMDmwK7SnpisSy9qtHX4f+6IVmnAN
         ifH3l91VYoKKT+AXq6jgd5Hfp8PVz1rQumh8t2FW7BYCDhOYqEpMpYFThNr42ovhzNzW
         OitDpmvwsOqmF8LLh6E1STholYf1AzBGsJcQxMS68jPmzIQjwjwJL/ziCPK8HINi0bpF
         obXQ==
X-Forwarded-Encrypted: i=1; AL+hErEz4nTWcDB+16+r3jJ/c20OhDleSMgxfkbGRav4n6eXJGIhseT7EMOnO6wUa0X4Atc7FA1GyRAeMDSAQgCmoA7z@vger.kernel.org
X-Gm-Message-State: AB4q+uEk/9Nu99YzjqBDwyHjiGDPGjKDpnT1fkh79FePFAY5XFornPWn
	6hamZV0BtJmInMp9UJYZOzQ3bIZ/krx4JqEIE//0y0JIsli58sKExjiRUkobVL6W2W4=
X-Gm-Gg: AZFdTZd8wgYkIeWWGp8tgpGwPhhq37fqKTggwSgafBQSoHxMjqfynD2sALact+R9wLY
	DxJvW1v1pYGTVtCTT/q5eZviu9cUlYqVLIkgAD1n2S6qGaSfxGN4XSd3QQ9alnOL7md+kkb0qbF
	xpnmZqRs6AEptyV1kJoBAhjqXYl8VPD6JEQpscV8WN8+QnEPK5mHrd6F27kClHPonqMFlfoW83H
	KZwA7D4RQ87btfJX4jU2s+MbJbfZaljiDZmQJCkTIE5UoxFGMD4GW9C4ieLKfBAxaFcQx4QMG7g
	w/E30MVOLpIKwJd+53BF+54ZTyLSb2KsiUhxUeeTb+Wilq+zivQ1RMvFe+cz5RSn0Q/6OIVAAge
	N/Tyi6+33l/EOSyDK2OQwHeShaS2nyf9LMbN+RI9GUU5Z+GUBemaYVDHcQABANFsTEnNv35i5sp
	NYRI1Lie7uwLU1K7W/NIjnuxQFiePxiX23qqnkm9E2UAE+v86i/3nTe5DX0xvMCd1Br6sDd+0S/
	Yf++Z1RL0t5UkX3HnUcusBr786bP9T0f3/Z6nZ81LSbihYv6yKIdqiDQopSPDlhg58j7DprM+Lj
	6Grnji1aPc2NKJ8mTyf/8Yx2MbD9T5MIbcBeYCtbz2ddVytVdpCNeCBlbVetHrY=
X-Received: by 2002:a05:701b:4186:10b0:1bc:64fe:a247 with SMTP id a92af1059eb24-1c9b731bd69mr18361121c88.25.1798429263782;
        Sun, 27 Dec 2026 19:41:03 -0800 (PST)
Received: from sw04.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm68811164c88.2.2026.12.27.19.41.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 19:41:03 -0800 (PST)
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
Subject: [PATCH v19 0/2] RISC-V IOMMU HPM support
Date: Sun, 27 Dec 2026 19:40:57 -0800
Message-ID: <20261228034100.3734698-1-zong.li@sifive.com>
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
 drivers/perf/riscv_iommu_pmu.c   | 1344 ++++++++++++++++++++++++++++++
 7 files changed, 1448 insertions(+), 58 deletions(-)
 create mode 100644 drivers/perf/riscv_iommu_pmu.c

-- 
2.43.7

