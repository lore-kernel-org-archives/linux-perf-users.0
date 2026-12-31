Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798711288;
	b=28qE9nskXMf/WiT2Ri3rVJqXnBenYWkAFbcDNOrgEEmGH5HcjjNJQ9lKWeQVnPemj7+S
	 ca0XjLMY5n0BOz/7/Rer5hQKeuoEqhF4N+/3j168fp2a3KwLwKcNrRQ+gABDZGB3WHI1A
	 PyTqz12AlbnnWkvHWIpobVNKiL2YNjCfwqYssc7TX3WhEgvo63GkfZU+MQsLXgyacPQdp
	 Xq/l6hHJPzrmLXYoJvm5ZNIfuFK/9hTMNNcn3wl9G6BHmMm3X+BpJ/ad5qVUEQsu85v8J
	 mhSCTWm773KnDTWZA9ThKN6VyotJbc1n55G2oaE5nKt/i/BAXZY2s/pY7xKbM3neJsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798711288;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=S8NaDfc/j01DXRNinhvCP89sphw7rkAHUpqWRHRVqgQ=;
	b=zCDHFnen5XlEA8/S1+c5DBDp8K3nkgbEtojYAQGR3WEJtFJXYW043+hD+dQYoya9jZ6a
	 4YxXVfImXmyt3qVqftYhfY4Yk/psCRKKZA/isCs/wPwANS23WB19gXDPVb4UPRT8mpIbx
	 pp2oU0lakA3t2CWSviAhH+mieCWSCKfsj4ATZLUCMW+iCQ1o1BQiH0gIjJg//ZrUZp6rn
	 l2fs/O4TaIimj+LiSBJ/0zKxlF+5Jq5wdwNaohpQSeMIvA1JlCEqs1iP0wtrv28w8mvVX
	 xD92RGTdkwjQd1xkUvxb/Y2YZETuPrxS9U4PVNc/AqzZ6LG4k0wxNNvQYksnxJOlP9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JoXBgwlL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDA1F606A683
	for <linux-perf-users@vger.kernel.org>; Thu, 31 Dec 2026 10:01:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JoXBgwlL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7BA71F000DA;
	Thu, 31 Dec 2026 10:01:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798711288;
	bh=S8NaDfc/j01DXRNinhvCP89sphw7rkAHUpqWRHRVqgQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JoXBgwlL/CyEvempuRJQqMY1F+ZVIw3ItZTk7rixFo/622JP+tuWWbZl/mY+YrYeL
	 TgZah/9yXAqxQqiVKlqiviauowskUXTXzvoduXtRFSdBdSld25t+FPx+W2AdmkxV7H
	 Acyv2Gq/FbQi5QBM4Pgc80IfbZknsYSUhYhR8yCaz3DigDVcIcqTb84oQ3m2IS8p8z
	 yhKGDgwXDYo52sWQRYEtABrXWxY2J4qmN7PjSxIVN3JiotZyb8XOyjRfLlef4rD3DD
	 zqGFEuoWIY8DCjrvY/w/yZEKvMdXYn3Oc6JYKpzpyRgnlea9LzaLeq+HCfMCXCcSAo
	 fcq0FzOSCMMxw==
Message-ID: <sashiko-outbox-293841@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/7] drivers/perf: riscv: Track counters rearmed by
 overflow callbacks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhanpeng Zhang" <zhangzhanpeng.jasper@bytedance.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261231094534.8784-13-zhangzhanpeng.jasper@bytedance.com>
References: <20261231094534.8784-9-zhangzhanpeng.jasper@bytedance.com>
 <20261231094534.8784-13-zhangzhanpeng.jasper@bytedance.com>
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
Date: Thu, 31 Dec 2026 10:01:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf/riscv: cross-CPU data race and TOCTOU on event->hw.state
--

commit 3fbf2ce9f9a7651fe44c530454893b114fde2f4a
Author: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>

drivers/perf: riscv: Track counters rearmed by overflow callbacks

This commit tracks counters that an overflow callback already restarted
via ->start(), so rvpmu_ovf_handler() only clears PERF_HES_STOPPED for
counters that still carry PERF_HES_ARCH and excludes callback-restarted
counters from rvpmu_start_overflow_mask().

Link: https://lore.kernel.org/r/sashiko-outbox-292538@kernel.org/

> diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
> index f377389b5a389..d572f81a4e701 100644
> --- a/drivers/perf/riscv_pmu_sbi.c
> +++ b/drivers/perf/riscv_pmu_sbi.c

[ ... ]

> @@ -1602,15 +1604,22 @@ static irqreturn_t rvpmu_ovf_handler(int irq, voi=
d *dev)
>  			continue;
>  		}
> =20
> +		/* KVM can call ->start() from its overflow callback. */
> +		if (!(hw_evt->state & PERF_HES_STOPPED)) {
> +			restarted_ctrs |=3D BIT_ULL(lidx);
> +			continue;
> +		}
> +
>  		/*
>  		 * A sibling's overflow can trigger a group read or stop.
>  		 * Keep UPTODATE set until we reload the counter from prev_count
>  		 * so the old period is not counted twice.
>  		 */
> -		hw_evt->state &=3D ~(PERF_HES_STOPPED | PERF_HES_ARCH);
> +		if (hw_evt->state & PERF_HES_ARCH)
> +			hw_evt->state &=3D ~(PERF_HES_STOPPED | PERF_HES_ARCH);
>  	}

[Severity: Medium]
Can this plain read-modify-write to hw_evt->state race with
rvpmu_set_scounteren() on another CPU?

perf_mmap() calls rvpmu_event_mapped() without holding event->ctx->lock,
broadcasting rvpmu_set_scounteren() across mm_cpumask(mm).  While
rvpmu_set_scounteren() uses READ_ONCE(event->hw.state), the writers in
rvpmu_ovf_handler() and rvpmu_sbi_ctr_start() do not use WRITE_ONCE().

Without synchronization, a remote CPU can also enable CSR_SCOUNTEREN for a
counter that is stopped or fails to start:

CPU0 (hardirq)                  CPU1 (perf_mmap)
rvpmu_ovf_handler()
  hw_evt->state &=3D ~(...);
                                rvpmu_event_mapped()
                                  on_each_cpu_mask(mm_cpumask(mm), ...)
                                    rvpmu_set_scounteren()
                                      READ_ONCE(event->hw.state)  <-- race
                                      csr_write(CSR_SCOUNTEREN, ...)
  rvpmu_start_overflow_mask()
    rvpmu_sbi_ctr_start()
      /* SBI start fails */
      hwc->state |=3D PERF_HES_STOPPED | PERF_HES_UPTODATE;

The same window exists between setting PERF_HES_STOPPED | PERF_HES_ARCH and
clearing PERF_HES_ARCH on throttle, because rvpmu_set_scounteren() treats a
counter with PERF_HES_ARCH set as running.  Since rvpmu_ctr_stop() only
clears CSR_SCOUNTEREN locally, the remote CPU keeps userspace access on.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231094534.8784=
-9-zhangzhanpeng.jasper@bytedance.com?part=3D4
