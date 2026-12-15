Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797306720;
	b=zYXorH3fOz2LYmUsATZZslyQlV4Dm0ruSZkdCtMbD/hZaEZeGfbXxe0EEphQohk+Yxoc
	 KTgudnb/IuRAGuqyCP8NZbxYqps46nvsIy7dz96GeWSPrpP3MJvOJCMtddxWDoFQOdCAJ
	 5aGdafZVeF7PQCMZbdhp+H7iSsEEhu5Q8ZHUKfr/3Lpb4pDOgOw7996gYNzu8fpmLwuQQ
	 Ssx3dciFAHs8IzppS9MoWCtCU2ljxxJMmbiopMOjlXiGk0zm4o97qQaHq//+Q4wtCF97t
	 IO5hn8G/UXaF3rUjcZfJ4cwk8PI+so0hxxwsGNkcadMx7M+OQhB+SbOHavQ/jcNtz+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797306720;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=InrY1Kf3seZWHaj096jNqKOGLe3J6AER85HpDZ2kgpI=;
	b=AKt8LeOUMoXIj9WLMkL/Xy1TXgWfX3ztxemEmDG3sFTdonl/ys0sPMmdbIZ/TB2uPr2F
	 0Z0Q9jOYHGvOO33p6v0f8igr2/7s1fpnEu6yRmc5vNskrFvsvJUDIDaxTZ5rNZmtbDp/7
	 HWn9yIMpBYXJsuj03JpN3OdKqBv8vNW6PmDBeaj3HSmu4+ud/48Jhw9G6UepsqS8042xx
	 TLRvL0BHF+T9dFRD0Pab5GsnjLC51nBDgl+fMuo3APIE5qkP6hpg6wJXnnsFFvraKZSEw
	 kyUbcy3x2oatJseRHfzPhR6eP3ZHLEN+Kc+MLguJIwvOpqn+LlD0dPdXR3IjArsjCHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sifive.com;
	spf=pass smtp.mailfrom=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=C3sPZJxH;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68399606A31D
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 03:52:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68399606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sifive.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=C3sPZJxH
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38431138772so334882eec.1
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 19:52:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1797306719; x=1797911519; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=InrY1Kf3seZWHaj096jNqKOGLe3J6AER85HpDZ2kgpI=;
        b=C3sPZJxH5Xk1/1rrLuv7xJ6ri7k8rNpGrwndBXfiwds3LB7OXYe4upFdunv4IiLtWr
         tVHrJKDjckpwegtDOjqoaWdookSgVBeyaz+PSUp4yIhxq7X0Oqw3mMtFac+vULfaU6MV
         pM+5FBXcfaVcO+/SWl6mSEUedfRfjvV3F0cZNpoUYUjsCsljqRCzSxVsxZqG5q4kNAdF
         mssk3uK7Ui1hAZ1Z/UOG40z5e96pxgMyPEHH0/TOcTydcCLARi9iIETBOCuh3xhzXEu1
         WzuOwv4hChEssw/ThTIKbmLH3igDw3jInGwtAxxJh8xW4iFkHy18guV/y8kQC9j2sHxd
         xP4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797306719; x=1797911519;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=InrY1Kf3seZWHaj096jNqKOGLe3J6AER85HpDZ2kgpI=;
        b=uD95Fa3kXO8OPqbwIkH4Jq70hXzr7BPVw0XasRbZToEdeE+B/8QkgdZxHcq0jQXL7o
         qUQn8Q+1wYdYIPDdRmidv36JN7GpUSDhO4UA7vnQca2614PrqB2AJpuiRSgJ3nomfZOR
         LiyqNAw2fwitTGHD16D+YFJp61AmlI1S2j4+u9St+s1zcULzy7aZHYpWFFHByNjWGtFJ
         lnUQWJxKfPiLFf0WyHIP15HxMaegUxcWUB76EvDA3Utsq3cqITpmx6jrXRaZNrBAQMR1
         iG604TSJ4iDpn2k0SqfA07HCijjgAp6Qd0axZEhwD7BygtlexeKpIw9NOuWCuyixJDXs
         NBvw==
X-Forwarded-Encrypted: i=1; AL+hErH25s8ytyF4aV/8d7hUVmgii7Jtqn3trkDYxV8XioiA1HVqmWGs+CxalOap1wA3u+Ff+rhyXy0BJOl6Y82Cq5TC@vger.kernel.org
X-Gm-Message-State: AB4q+uFLaRYVzIDvKub5TZaQb8kmzdu1EW574IW+3kis83mUlvun3gha
	zWWGBly8od4dxwXTI9jeoAXHtcQCM0hIDO06AisLPM7F7bH8rBm5IPPtKIDEJtHYCoM=
X-Gm-Gg: AZFdTZfKTrEoIlP8G0MuPEHFXeiM9bl96pEo9fZb5YmK1+HBKPybQwZ7Ql5vg9LXwiw
	SImu4wgId7jifMIugO5/qKx8NIQE9InMpgRJO5UyFkv2G1bzFodEBwYzgu/IID4WYt6Z0Vw69oV
	8vNsZe7vKdV3vA95VQrKxUtpN7dhX3x9vuSjPdgawdN7kYk6M3ggbs/rCEgBZ04tWG6bYv/nMpx
	ItTYLG6qS3U6WJJ536BDZIt5XxYDWUNsQtiypQ+1zy9/DscdO0a8hwNWwcclv+KDtNTw8SKXfMd
	ZbHE66+NYxxNcXjjekWvKW7m1bTFUyx/fTlBjfW0Djpw2nMyUf1+wpXiHp0XHe10GTXpVJzuvOF
	5bilhO8lI7lYvvDBEqSt8AaipsTGkD2C/nU33HJZ/NnS/89IBQM86PuJGAT6f1CSqH3bMk3IvIK
	aC4KtI4ao2pexicgXxBkXCJGZbpTyh9KyoAvT3OfaMbLk+ZHsIpy7U98OC3fCJ4ItxzDCAzqj5Y
	WiVTtS3hNrq084fRkktrkbi0cXdPVVkIcaQzndqOfNYmzlBcS5Bmb53mcAD4yYkwQ3FHRRsgiA7
	BfmTonTwATbA1rBlYKPKBtLQiyVV8AvxHIakkDwD3A==
X-Received: by 2002:a05:7300:8c14:b0:38a:654:a30d with SMTP id 5a478bee46e88-38a40a8cd38mr994108eec.6.1797306719480;
        Mon, 14 Dec 2026 19:51:59 -0800 (PST)
Received: from sw04.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a60b81sm1726943eec.22.2026.12.14.19.51.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 19:51:59 -0800 (PST)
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
Subject: [PATCH v17 0/2] RISC-V IOMMU HPM support
Date: Mon, 14 Dec 2026 19:51:52 -0800
Message-ID: <20261215035156.3008945-1-zong.li@sifive.com>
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

It seems sashiko-bot is giving conflicting advice about whether to add
a lock to ->read(). No matter if we add it or not, the sashiko-bot always
suggests the opposite:

  - Taking pmu->lock in ->read() (which is literally the diff suggested
    here) was in v7-resend. It was rejected: a BPF program reading an
    IOMMU PMU event from NMI context via bpf_perf_event_read() invokes
    pmu->read(), and if that NMI lands on a CPU already holding
    pmu->lock in the IRQ handler or in ->add(), the read callback spins
    forever.
  - raw_spin_trylock_irqsave() in ->read() was the v13 answer to that.
    It was rejected in v14: on cross-CPU contention the trylock fails,
    ->read() returns without updating, and userspace silently gets a
    stale count.
  - The lockless form is what v15 and v16 are objecting to.

So the three obvious shapes for ->read() have each been rejected, in
each case for a valid reason. That is a strong hint that ->read() is
the wrong place to fix this: the actual root cause is that the
overflow handler may run off the bound CPU at all. PCI MSI/MSI-X on
IMSIC sets IRQCHIP_MOVE_DEFERRED, so the affinity change is only
recorded and takes effect on a later interrupt. Until then, the overflow
handler can run on a CPU other than on_cpu, which is what actually
breaks the prev_count/hardware-counter pairing that ->read() depends on.

Fix the actual race instead: split overflow handling into a hardware ack
that can run on any CPU (clear the OF bits and PMIP, record which
counters overflowed) and a software update that only ever runs on
on_cpu (update prev_count and reprogram the counter), bounced there with
irq_work when the interrupt lands elsewhere. prev_count is then only
ever touched on the same CPU, and with interrupts disabled, that ->read()
runs on, so the two cannot interleave and ->read() goes back to being
lockless like the rest of drivers/perf/.

v10 (75c5173ad403) already tried an irq_work bounce and was reverted in
v11 for CPU hotplug races. This version differs from it in three ways:

  - pmu->lock is kept. The hotplug race v10 hit is ->add()/->del()/
    ->start()/->stop() running on a different CPU while on_cpu is
    changing, not the overflow path - bouncing the IRQ handler does
    nothing for that, so it still needs the lock.
  - disable_irq() is not brought back. That line is IRQF_SHARED with the
    IOMMU's command and fault queues, and masking it stalls command
    completion and page faults. irq_work_sync() in the CPU offline path
    replaces it.
  - Both the overflow bit and PMIP are cleared in the ack stage, not
    deferred with the rest. ipsr.pmip only latches on a 0->1 edge of a
    counter's own overflow bit, so leaving it set would stop that
    counter from ever interrupting again until the deferred work
    happens to run.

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
 drivers/iommu/riscv/iommu-bits.h |   61 --
 drivers/iommu/riscv/iommu.c      |   58 ++
 drivers/iommu/riscv/iommu.h      |    4 +
 drivers/perf/Kconfig             |   12 +
 drivers/perf/Makefile            |    1 +
 drivers/perf/riscv_iommu_pmu.c   | 1200 ++++++++++++++++++++++++++++++
 7 files changed, 1276 insertions(+), 61 deletions(-)
 create mode 100644 drivers/perf/riscv_iommu_pmu.c

-- 
2.43.7

