Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798599140;
	b=OHuGqSWQ50tvphyliRxB8arKx5MPGUQwbCIjgbKeoEhBD/bX0biqZoIdWWcg4SeyJI7M
	 9VtrAkCH0BFF8qFzO5EmJYFXZ+yYP2traROQ0n9J6DxpVcLw0Bzj9J3px6zTa3vOgu6RO
	 rJP9XoFkFjsGALi+nCk1g/D79hY5kuQB6t6SN5bPKoNnlkm17fLbH0eREcNyPgwrUDsNe
	 OiiOLkqoxoH4golC2mo3NfV5BEs0Og2/MEsYwY2ntTw9qiEkT/G8Sxhdd/TRI6kMxc94e
	 Yo2OtXN/+BRweVYTC43Mv09pAeoQPeEax6q/bmVQrTspe5kZlsyJ/XFgJ7e9qyByEuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798599140;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wsB4pGmVZ+9IpiRYmDEvybodtqGDN4Zp7L+4k9SEnj0=;
	b=EFngEiEhiVAmlcW98U25/z149hvJhTrBZrD4XDtgv5kvTvOIKbDoGsP8zvbBZXLFoRMi
	 hc0FwRaBi65/Z2KaUb6TrrzUfqYvkdc+DPrDZFxt9Fixv9P1EoqFQAPCgoO9631AcIa0L
	 9EXzmdVTXetTRr6bzCMsYnL4idsnxJvpV64PjuPrjDhgYYGYI07U9AAPqQFkYKHNi4abk
	 NQIyfhTDP8L6QOtWBD0ckGcE8zscMIDKy7TU+1PkTDP+XBpZEKeMBzmliqkwkMZdbnexO
	 DFZxCkNYz2n5x0CzqUit2pO0OIN58uAM2xT2obEB/+0wlOiG4Z1w3E5mbjBEDNmSdUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=muu5uMg8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DB4A606A31F
	for <linux-perf-users@vger.kernel.org>; Wed, 30 Dec 2026 02:52:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=muu5uMg8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48D401F000D9;
	Wed, 30 Dec 2026 02:52:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798599140;
	bh=wsB4pGmVZ+9IpiRYmDEvybodtqGDN4Zp7L+4k9SEnj0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=muu5uMg8Gb4uxVaTiBH+bzQNtWrgLRAMdpMts+sxpYtQiQRlYJaNY0kVA4KWSgaM+
	 pl4WVgX/CBt4CL0S6oGpLYXJD7jzSKbsUDzfSmQwI2gj18J7Wjx11bFs8janoYMMh/
	 MXV+99m5rc4WYai8WIuWMpKiCndsCYwI54HSEJbQVFGIa9NJemewRagzwG/oeSnoem
	 pvBUxzyvdVCdKqPmrenGDssLkFA8Ct97yLYE36LfAcbwpgx5EukyKAWkQhMbPqX5KZ
	 IV2HRZw24KwEu2afjxeJ1AA+reMohzo4XskoCm4/xQbGf5v2vCb65q4YF0yO7eXmAn
	 TAwHDhGMLLnOA==
Message-ID: <sashiko-outbox-292267@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v20 1/2] drivers/perf: riscv-iommu: add risc-v iommu pmu
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zong Li" <zong.li@sifive.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261230023959.2339566-2-zong.li@sifive.com>
References: <20261230023959.2339566-1-zong.li@sifive.com>
 <20261230023959.2339566-2-zong.li@sifive.com>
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
Date: Wed, 30 Dec 2026 02:52:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf/riscv: quadratic CPU scan and affinity loop in
  riscv_iommu_pmu_bind_cpu()
--

commit d67d7e5e45f2723a80618e55de922f989ea26450
Author: Zong Li <zong.li@sifive.com>

drivers/perf: riscv-iommu: add risc-v iommu pmu driver

This commit adds a perf PMU auxiliary driver for the RISC-V IOMMU
hardware performance monitor, moving the private PMU register
definitions out of iommu-bits.h.

Link: https://lore.kernel.org/linux-riscv/20260618143634.7f3dd6c5@pumpkin/

> diff --git a/drivers/perf/riscv_iommu_pmu.c b/drivers/perf/riscv_iommu_pm=
u.c
> new file mode 100644
> index 0000000000000..d1d8d4c587d4f
> --- /dev/null
> +++ b/drivers/perf/riscv_iommu_pmu.c

[ ... ]

> +static unsigned int riscv_iommu_pmu_bind_cpu(struct riscv_iommu_pmu *pmu,
> +					     unsigned int skip_cpu)
> +{
> +	unsigned int cpu, i, fallback =3D nr_cpu_ids;
> +
> +	for (i =3D 0; i < num_online_cpus(); i++) {
> +		cpu =3D cpumask_local_spread(i, pmu->numa_node);
> +		if (cpu =3D=3D skip_cpu)
> +			continue;
> +		if (!irq_set_affinity(pmu->irq, cpumask_of(cpu)))
> +			return cpu;
> +		if (fallback >=3D nr_cpu_ids)
> +			fallback =3D cpu;
> +	}
> +
> +	return fallback;
> +}

[Severity: Low]
Can calling cpumask_local_spread() in this loop over num_online_cpus()
turn into a quadratic CPU scan during probe and CPU offline?

Each call invokes sched_numa_find_nth_cpu(), scanning CPU bitmaps in
O(nr_cpu_ids).  When the irqchip lacks .irq_set_affinity,
irq_set_affinity() returns -EINVAL on every iteration, scanning all
online CPUs and re-acquiring desc->lock after capturing fallback.

Iterating with for_each_numa_hop_mask() (using numa_nearest_node() for
CPU-less nodes) avoids the quadratic scan, and stopping when the irqchip
rejects affinity avoids the redundant lock acquisitions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230023959.2339=
566-1-zong.li@sifive.com?part=3D1
