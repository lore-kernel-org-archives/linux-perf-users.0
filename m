Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621142;
	b=2NMAGVPx89lMQTLdWUG1qMNTIKznwdKbyLhhCUPa+lVacjT2prLXZNIGjU8qnutYCcwP
	 vt/6bbi7l9weJXiMwwLwEEptKSvcy8nrTaj5KZq1B5P4a4CoD4lBmZKZsh/wHRqIqEKQ7
	 yIki9Wkdgaj8YhhUy+QVsMlCXyPcVj2UZyNPLRwEe4tCTnv+0vFJ8/gb68vk+dTxM0Ifm
	 ziNTWaUkBzcPXLHoUPRXkJq4uQn5vrY1GVQIJuwxmlPE/4dGOl+k/zaEDE7TYPz/PXJJP
	 TaI6wAjYxB3xDuXuyEzS06fI1bmMhq9I0mfTmOqV2aB/0pOBCkGx6cmH/KlwRfA1QPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621142;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xQPyaUIVUDwrUkUT98uLzslHvSNjC/DXS887l5jFBB8=;
	b=1ngUILlMfbzS9jbGCcWJCgyAH3J+BNVOpnH1fDfFNt+F5r4FkxG2+itlpoXj/lSNeWd3
	 NBjJI0uJcvkdwrdV5czgPKqhdi0tQdcqkuyu/vWUyPRt141H7F6LNiYnUOHEOXbDNdhLx
	 VFyAMVfskIdFtWfVyqrBfT5Mr/ZYSxtZsHagDXrUczdFxthML6FHZ0e7rH6TpjPyPEnv6
	 4mtkczlWBSHNsagb+vWYvyKHSL2KSF6DAChLqbE4G6BZNQXn0yZYxt8b7KNGPzCAsQYSA
	 lDtHt9OkMqKm2JVfjeMqghbDT+rrwSKsejGQ3rLqQBDx3Et6NErFTCb4qKtFU6OuSJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DKaMFDfW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7D14606A31F
	for <linux-perf-users@vger.kernel.org>; Wed, 30 Dec 2026 08:59:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DKaMFDfW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D5B71F000D9;
	Wed, 30 Dec 2026 08:59:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798621142;
	bh=xQPyaUIVUDwrUkUT98uLzslHvSNjC/DXS887l5jFBB8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DKaMFDfWeElovEBDUWx+StWG1HFb8U0tB4aGt0k08KirPzsWE0++0gTdzu4d+QzUL
	 XolTgmjMzUqJ8uNOZihLbAAxMObpvzwMfXuLIitijH6mT55Iw9LiXAtC7q/AMtbTVS
	 bwqSTnhgLsRZpmxZQ1pi7EPrGeHEHbCFFoTWlnsc/RiVtX17TMkmMcbSH9jKI8LlbI
	 qBhLc2XfBnx6k8YkIJstBv1pqBCMw1xvPCZKqH2b613mj/IAeny0EAkmh17Y4z+X44
	 zS7vBWy13awYa8rBv+M6rDc1UV2VTS+S+TaDwuW6fYoCdEkXlqmfRJTgI7uau44O9e
	 Nx3MXwW6rrPCg==
Message-ID: <sashiko-outbox-292538@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/6] drivers/perf: riscv: Track counters rearmed by
 overflow callbacks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhanpeng Zhang" <zhangzhanpeng.jasper@bytedance.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261230084153.81032-12-zhangzhanpeng.jasper@bytedance.com>
References: <20261230084153.81032-8-zhangzhanpeng.jasper@bytedance.com>
 <20261230084153.81032-12-zhangzhanpeng.jasper@bytedance.com>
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
Date: Wed, 30 Dec 2026 08:59:01 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf/riscv: rvpmu_ovf_handler() misclassifies failed callback
  SBI START
- [Low] drivers/perf: riscv: commit message missing Fixes trailer
--

commit fda53481854763bb5f57a9615afc8ee52e9653b3
Author: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>

> drivers/perf: riscv: Track counters rearmed by overflow callbacks
>
> kvm_riscv_pmu_overflow() restarts the counter before returning to
> the overflow handler. With counter delegation, a second reload
> discards counts accumulated since the callback. On the SBI path,
> the handler issues a redundant START.
>
> The handler sets PERF_HES_STOPPED before calling perf_event_overflow().
> If the callback clears it, record the counter as restarted and exclude
> it from both batch restarts and individual reloads. A stop request
> from perf still takes precedence.
>
> Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>

[Severity: Low]
This fixes count loss under counter delegation and redundant SBI START
calls when an overflow callback rearms a counter.  Should this include
Fixes trailers?

  Fixes: 5d0ace07b6ab ("RISC-V: perf: Implement supervisor counter delegati=
on support")
  Fixes: 4905ec2fb7e6 ("RISC-V: Add sscofpmf extension support")

> diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
> index d41b268b47f5a..b5c8b4f6ed6fe 100644
> --- a/drivers/perf/riscv_pmu_sbi.c
> +++ b/drivers/perf/riscv_pmu_sbi.c

[ ... ]

> @@ -1596,6 +1598,12 @@ static irqreturn_t rvpmu_ovf_handler(int irq, void=
 *dev)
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
> @@ -1604,7 +1612,7 @@ static irqreturn_t rvpmu_ovf_handler(int irq, void =
*dev)
>  		hw_evt->state &=3D ~PERF_HES_STOPPED;
>  	}
> =20
> -	rvpmu_start_overflow_mask(pmu, overflowed_ctrs);
> +	rvpmu_start_overflow_mask(pmu, overflowed_ctrs, restarted_ctrs);

[Severity: Medium]
Can this misclassify a counter whose ->start() call failed inside the
overflow callback?

If kvm_riscv_pmu_overflow() calls ->start() and rvpmu_sbi_ctr_start()
fails, it restores PERF_HES_STOPPED | PERF_HES_UPTODATE.  Back in
rvpmu_ovf_handler(), !(hw_evt->state & PERF_HES_STOPPED) is false, so
PERF_HES_STOPPED is cleared and the counter is omitted from restarted_ctrs.

rvpmu_start_overflow_mask() then re-queues the failed counter.  On the
snapshot path, rvpmu_sbi_start_ovf_ctrs_snapshot() clears PERF_HES_UPTODATE
and includes the failing counter in the unchecked batch start, corrupting
its state and risking failure for other counters in the batch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230084153.8103=
2-8-zhangzhanpeng.jasper@bytedance.com?part=3D4
