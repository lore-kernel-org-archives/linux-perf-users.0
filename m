Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621412;
	b=39zQzu+ykWXML+p7ErykWgEAq0XhBoq5hnwtugBGsqqQVrYVURn7FHpKT7E/4AYwRSle
	 AX9k+bsQx2uGefUogMhpYAFpMnSeav9puIFm208pNCaObvkEZAoloicy37KxbPVYxNslK
	 xi3CqNEi7Cc04wV3xIVZrkwbUeAMbmi4NVCNdvlpJVl7X4GnRpbt6hX537vVrRDSXFWp1
	 A2FLWBwy/81wW4WcdbHHZDZJvc/yk9bNVJG2hFP4lLruPv8sJWi1m47TuI5R8V3AE3yof
	 xZSiqrJy1qt6HhkAMYS3GlpKTUiXeuFD2tdnwZ1ZXNX5BgvqlbK/B0QXCryeeC/f3sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621412;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zPU46UtpPIA01OLNN57BP90C1FP6d4dABrBf/JKmd5c=;
	b=yuY/2VmWg635Qooavwmt3w84w6uLKFHu/4m5nAiEbsRNw9H58KKhBMK5KxOt+EcFP4XQ
	 sb5FR9r+uCQbH+ArvPv09OY6SiV5n0ZorkqMYqpN57LR6vBC1Oa4dY7HRs/rk2qh2m7/E
	 QlfrXBfxsqX+9TcYxc6I1cDFQvppAeDa2OhQBIlzfZT127H7pAGN2JupiZMeX+dDOvWe4
	 zEUiseNVNOJ++TYHLP+byL51BmrnJHFah5RDUdNQfN4NJLzQYLC4kIBljdbJgA3qivA0e
	 in6u2+XbjhDTZqLG0bTvuzI/CDr3VYUOgFXMFlloJch5ztObPShWNkvIxyk1gw/5iEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G9bs8Qa4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA18B606A31F
	for <linux-perf-users@vger.kernel.org>; Wed, 30 Dec 2026 09:03:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G9bs8Qa4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5B8A1F000D9;
	Wed, 30 Dec 2026 09:03:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798621411;
	bh=zPU46UtpPIA01OLNN57BP90C1FP6d4dABrBf/JKmd5c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=G9bs8Qa474hAgqDvRXYnAh4eHU2oAZSRqDttnz5xytuDleyaXsOrSw7ZPpgVqJYvK
	 Me+JCiOzZOQvj8dhqYviiJ3R8kpkizgacCwFKHMiPyvaET0r9WBuV1IKvIwiAfx0Y+
	 5a5xWxBx08pvyFAp3EnRoQsEewPK5KpFtyzsCZzFnH9b8mJ6YE8IpYBFwbdpofNu5o
	 1CjHW7syb1oNh7TCqCAUiG9PrcVl3wZIX12U6b9wdP2tSIWDGTn6TGyPg+l0Ua5DbM
	 W7TY4ms87ZTSC0qIHX+BQRelYdgnB5dz2M2wekC4EP35J0f4di5FcuWLeBOyUWOSUN
	 nbJLeYPhGM7KA==
Message-ID: <sashiko-outbox-292541@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/6] drivers/perf: riscv: Restore event state on SBI
 START failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhanpeng Zhang" <zhangzhanpeng.jasper@bytedance.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261230084153.81032-10-zhangzhanpeng.jasper@bytedance.com>
References: <20261230084153.81032-8-zhangzhanpeng.jasper@bytedance.com>
 <20261230084153.81032-10-zhangzhanpeng.jasper@bytedance.com>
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
Date: Wed, 30 Dec 2026 09:03:31 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf: riscv: CSR_SCOUNTEREN left enabled on overflow SBI
  start failure
- [Medium] perf: riscv: rvpmu_event_mapped() enables CSR_SCOUNTEREN when
  stopped
--

commit 7eb45ce26b404e1a1573b0fae17feb3996bfbd5b
Author: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>

drivers/perf: riscv: Restore event state on SBI START failure

This commit sets PERF_HES_STOPPED and PERF_HES_UPTODATE in
rvpmu_sbi_ctr_start() when the SBI counter start call fails, and skips
enabling CSR_SCOUNTEREN in rvpmu_ctr_start() when the counter is stopped.

> diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
> index 2a86bb4dba346..e106c24524d85 100644
> --- a/drivers/perf/riscv_pmu_sbi.c
> +++ b/drivers/perf/riscv_pmu_sbi.c
> @@ -1170,9 +1170,12 @@ static void rvpmu_sbi_ctr_start(struct perf_event =
*event, u64 ival)
>  	ret =3D sbi_ecall(SBI_EXT_PMU, SBI_EXT_PMU_COUNTER_START, hwc->idx,
>  			1, flag, ival);
>  #endif
> -	if (ret.error && (ret.error !=3D SBI_ERR_ALREADY_STARTED))
> +	if (ret.error && ret.error !=3D SBI_ERR_ALREADY_STARTED) {
> +		/* The counter still holds the old period's value. */
> +		hwc->state |=3D PERF_HES_STOPPED | PERF_HES_UPTODATE;
>  		pr_err("Starting counter idx %d failed with error %d\n",
>  			hwc->idx, sbi_err_map_linux_errno(ret.error));
> +	}
>  }

[Severity: Medium]
Can this leave CSR_SCOUNTEREN enabled for a stopped counter when
restarting after an overflow?

On overflow, rvpmu_ovf_handler() stops counters without clearing
CSR_SCOUNTEREN, and rvpmu_start_overflow_mask() calls
rvpmu_sbi_ctr_start() directly.  If SBI_EXT_PMU_COUNTER_START fails,
hwc->state gets PERF_HES_STOPPED without calling rvpmu_reset_scounteren().

Because PERF_HES_STOPPED is now set, later riscv_pmu_stop() calls skip
rvpmu->ctr_stop() and rvpmu_reset_scounteren(), leaving user access
enabled until riscv_pmu_del() or unmap runs.  Clearing CSR_SCOUNTEREN on
start failure would keep it consistent with the stopped state.

[ ... ]

> @@ -1786,7 +1789,8 @@ static void rvpmu_ctr_start(struct perf_event *even=
t, u64 ival)
>  		rvpmu_sbi_ctr_start(event, ival);
> =20
>  	if ((hwc->flags & PERF_EVENT_FLAG_USER_ACCESS) &&
> -	    (hwc->flags & PERF_EVENT_FLAG_USER_READ_CNT))
> +	    (hwc->flags & PERF_EVENT_FLAG_USER_READ_CNT) &&
> +	    !(hwc->state & PERF_HES_STOPPED))
>  		rvpmu_set_scounteren((void *)event);
>  }

[Severity: Medium]
Does guarding only rvpmu_ctr_start() allow rvpmu_event_mapped() to enable
CSR_SCOUNTEREN for a counter that failed to start?

rvpmu_set_scounteren() only checks event->hw.idx !=3D -1, which remains
assigned after rvpmu_sbi_ctr_start() fails and sets PERF_HES_STOPPED.  If
userspace then calls mmap() on the event, rvpmu_event_mapped() runs
rvpmu_set_scounteren() across mm_cpumask(mm) without ctx->lock.

Userspace can then read the stopped counter directly via csrr and see a
stale value from a previous owner.  Because PERF_HES_STOPPED is set, later
riscv_pmu_stop() calls skip rvpmu_reset_scounteren(), and riscv_pmu_del()
only clears CSR_SCOUNTEREN on the local CPU.

Checking !(event->hw.state & PERF_HES_STOPPED) in rvpmu_set_scounteren()
would cover this path as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230084153.8103=
2-8-zhangzhanpeng.jasper@bytedance.com?part=3D2
