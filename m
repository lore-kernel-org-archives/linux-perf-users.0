Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798711341;
	b=cBMEqH1Ilb1bFtaI0+UlUXMZ1NKya99DLskyOu3pPUgcNV8AME80yWN4JWxUfkWt1Z5u
	 rhkdqDP/Y3PQVYuUAhExgfRMwh/DxtvKWuJZi6YNLrTcCmJVFpswsa9Bnilmm8nEDTP/9
	 6vg6yA2tqedrxZxfGd6tjomZrbnUVE2zs5HQoayAf7CO+ADiXeiT9vwA1hJ5AEi8YfFXO
	 vnQ+yL6eUwEhteqPjYXjdaRhNSWHQY3m/Wj0iHYGlBCmZQ8n6HNimlyKMI2D5cDDg2I5N
	 H+ebIJPekbtOZWXbKvicVG0ldag+DWM2vbJOaVSVNw8Qb4vd0Z9XeIxc5I9JoTqCUng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798711341;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1+x5krW3hdrNkXHNkR2QZZP6X9INpbdjVRzCuX3eZfU=;
	b=ryHVeKNLebva/QfpF3gkj4u4RzXfjRnNTL3Zq+VIjqrPL+FEGxyE5n3gKNJXEBWkbGFm
	 vFecV9HwGscFfR5rXsVeiBK9Rfg5QbGKtjVUyz5+UAsWasfCEyjDZPHZ1DHlgh3kZGb6v
	 GMxatxWUp5b1g+zEcsClpbtOQLAx9+Qz88KhH1I5GeMj1elokoCGB/D2i8ta1ZcbMkqQA
	 gnRFI15u9/tcBYGkT/V6TYLmT3WDRpzsbpIVKjJYa+/fheR3Sn+jMeAAOIvQynpkNanLB
	 pPnRCY3mMOLrUui26OnIMBAKDwsES3vZ1/y3KGybZKL4Zcw5dJUzVSpt1lB6MX1NWig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T5uigais;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C60A606A31F
	for <linux-perf-users@vger.kernel.org>; Thu, 31 Dec 2026 10:02:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T5uigais
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAC3C1F000DA;
	Thu, 31 Dec 2026 10:02:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798711341;
	bh=1+x5krW3hdrNkXHNkR2QZZP6X9INpbdjVRzCuX3eZfU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T5uigais6blUEhW1yN2QxMY4s3OAT3h3LeYIEpBLzjXmDkT/GvApMapBNhrbJLTHr
	 tj944jO60vUuA48gl5jfj17FqPmo+i//FnEGnVodnXgmR8wCa6qGLMH0XWsZh7GoiF
	 G2MkTkruyblnHivitxw0URaWPHX0xjsbD06CzNwdOOlHnoe+IBTlvEBP64G/3Z4rYi
	 VSXKmy1AIVoehOFqCVncqLScqpGBoYgLEXIXzAcN9XLZdy8/aqQWz8YSrHZd2a1OVQ
	 f+ucaVLN3aUzZnJqMEtqMVG5IOSpbi2fUPyWCHc68XmrHkWCCQkSaOaJQQEAgfilBn
	 j2SIVuIVUq6Yw==
Message-ID: <sashiko-outbox-293845@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/7] drivers/perf: riscv: Restore event state on SBI
 START failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhanpeng Zhang" <zhangzhanpeng.jasper@bytedance.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261231094534.8784-11-zhangzhanpeng.jasper@bytedance.com>
References: <20261231094534.8784-9-zhangzhanpeng.jasper@bytedance.com>
 <20261231094534.8784-11-zhangzhanpeng.jasper@bytedance.com>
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
Date: Thu, 31 Dec 2026 10:02:20 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf: riscv: PERF_HES_ARCH bypass enables remote
  CSR_SCOUNTEREN on reload
- [Medium] perf: riscv: data race and TOCTOU in rvpmu_set_scounteren()
  hw.state check
--

commit ee80a97e353eb89ba685e6d5adb41c21745a279f
Author: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>

drivers/perf: riscv: Restore event state on SBI START failure

This commit marks a perf event as stopped and up to date when SBI
counter start fails, checks event->hw.state in rvpmu_set_scounteren()
before enabling user access, and sets PERF_HES_ARCH during overflow
handling to distinguish counters awaiting reload.

Link: https://lore.kernel.org/r/sashiko-outbox-292541@kernel.org/

> diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
> index 2a86bb4dba346..ab8f830e8db22 100644
> --- a/drivers/perf/riscv_pmu_sbi.c
> +++ b/drivers/perf/riscv_pmu_sbi.c
> @@ -1140,7 +1140,12 @@ static u64 rvpmu_ctr_read(struct perf_event *event)
> =20
>  static void rvpmu_set_scounteren(void *arg)
>  {
> -	struct perf_event *event =3D (struct perf_event *)arg;
> +	struct perf_event *event =3D arg;
> +	int state =3D READ_ONCE(event->hw.state);
> +
> +	/* A counter awaiting reload is only temporarily stopped. */
> +	if ((state & PERF_HES_STOPPED) && !(state & PERF_HES_ARCH))
> +		return;
> =20
>  	if (event->hw.idx !=3D -1)
>  		csr_write(CSR_SCOUNTEREN,

[Severity: Medium]
Can a concurrent mmap IPI on another CPU race with event->hw.state
updates and still enable CSR_SCOUNTEREN for a failed or stopped counter?

rvpmu_event_mapped() broadcasts rvpmu_set_scounteren() across
mm_cpumask(mm) without holding event->ctx->lock, while riscv_pmu_start()
clears hwc->state before the SBI start ecall:

CPU0 (event start)                CPU1 (perf_mmap IPI)
riscv_pmu_start()
  hwc->state =3D 0
  rvpmu_sbi_ctr_start()
    sbi_ecall(COUNTER_START)
                                  rvpmu_set_scounteren()
                                    READ_ONCE(event->hw.state) =3D=3D 0
                                    csr_write(CSR_SCOUNTEREN, ...)
                                      <-- enables access before result
    ret.error !=3D 0
    hwc->state |=3D PERF_HES_STOPPED

Because CSR_SCOUNTEREN is not context-switched on RISC-V and
riscv_pmu_del() only clears it on the local CPU, CPU1 keeps user access
enabled until unmap.

There are three related concurrency gaps around this check:

- All concurrent writers to event->hw.state (including
  rvpmu_sbi_ctr_start(), rvpmu_ovf_handler(), and riscv_pmu.c) use plain
  unmarked stores, causing KCSAN data races and allowing store splitting
  on hw_evt->state |=3D PERF_HES_STOPPED | PERF_HES_ARCH.
- riscv_pmu_add() writes hwc->idx before setting PERF_HES_STOPPED
  without barriers, so a remote CPU can see state =3D=3D 0 and idx !=3D -1 =
on
  a newly added stopped event.
- A remote CPU can also pass the state check right before
  riscv_pmu_stop() runs and write CSR_SCOUNTEREN after the counter stops.

[ ... ]

> @@ -1556,8 +1564,8 @@ static irqreturn_t rvpmu_ovf_handler(int irq, void =
*dev)
>  		 */
>  		overflowed_ctrs |=3D BIT_ULL(lidx);
>  		hw_evt =3D &event->hw;
> -		/* Update the event states here so that we know the state while readin=
g */
> -		hw_evt->state |=3D PERF_HES_STOPPED;
> +		/* Mark the counter for reload while accounting for the overflow. */
> +		hw_evt->state |=3D PERF_HES_STOPPED | PERF_HES_ARCH;
>  		riscv_pmu_event_update(event);
>  		hw_evt->state |=3D PERF_HES_UPTODATE;
>  		perf_sample_data_init(&data, 0, hw_evt->last_period);

[Severity: Medium]
Does setting PERF_HES_ARCH here only bypass the PERF_HES_STOPPED guard
on remote CPUs, allowing them to enable CSR_SCOUNTEREN even if reload
fails or the event is throttled?

rvpmu_ovf_handler() runs in hardirq context with local IRQs disabled, so
the local CPU cannot service an mmap IPI from rvpmu_event_mapped() until
after the handler returns and PERF_HES_ARCH is already cleared.  Only
remote CPUs in mm_cpumask(mm) observe PERF_HES_STOPPED | PERF_HES_ARCH:

CPU0 (<hardirq>)                  CPU1 (perf_mmap IPI)
rvpmu_ovf_handler()
  hw_evt->state |=3D
    PERF_HES_STOPPED |
    PERF_HES_ARCH
                                  rvpmu_set_scounteren()
                                    sees PERF_HES_ARCH
                                    csr_write(CSR_SCOUNTEREN, ...)
                                      <-- bypasses PERF_HES_STOPPED
  perf_event_overflow()
    (throttles/stops event)
  rvpmu_start_overflow_mask()
    (or SBI start fails)

Those remote CPUs then retain CSR_SCOUNTEREN access until unmap because
CSR_SCOUNTEREN is not context-switched and riscv_pmu_del() only clears
it locally.  In addition, rvpmu_ovf_handler() clears hw_evt->state =3D 0
before rvpmu_start_overflow_mask() runs, leaving the same window open
across the reload SBI ecall itself.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231094534.8784=
-9-zhangzhanpeng.jasper@bytedance.com?part=3D2
