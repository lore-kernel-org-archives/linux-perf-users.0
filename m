Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798711171;
	b=Ysi5JFWCngLNJSYS7L7NX/suGNUH6s30Q/byJ6dIvqoYdGpiS9ep8B7TDCikffB4QnFL
	 uJyJS7dUj1RD9tTA7NviU3DyFRGtXfUxqY+udFpZQ3GFYYT5cCTpXxywZOlh8NJp5A3b/
	 tUFFQlNAS0L4hTOYKWCuuoCg4SCmysl96xN6qGXl0hFNmN2xY7iAsSoU6ICGYT80xITAr
	 2Txrx3AJnTxa8aFLt15iC9+suroVo7Rzz7LvweakvSYe1Jx9X2H9TKYMGXLUL5+TCQmtC
	 y6nE272kyBRm92sV5HkMEu0ulIG3+poM3qecu4Lqd65mBbVLH1X7eG34oNJ6ADVi2jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798711171;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZdBRuCKJJxmHZHNi6JhHfgcH2Sa67ISYFJ5OLabFEgQ=;
	b=dmYblZCPibhhOGY7ubhD7H4tD3akjNJXgZgPQNGp47R4IY33ccRZgjb9bzSAvlzV/0nE
	 aP1s0abPV1Zt+T4MQbHflOXFIRydt7jePp+r7S67jUEjkjIRtrV3pxSnKdf/oPFYPjmfB
	 OMHF6ZLukNB9uTh5l+SeySCKNnTLeJkkfBkID3l4w4bLSHQXRZJ1P0qIztWq/Aqb+AXJm
	 BVN5tmtul2rKUnq+aOErN35ck3RSq9Fk+/hKde8oojx545BcCKRly0EGrHwnMcTrMqIGo
	 UkgEdhJKbQWVCCH1jqLR+pcPjaoMJBfRG/UukSb24gcUzbhHZSZmtIMf1hZC7ZSliSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gFm/Mjy/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A960D606A31F
	for <linux-perf-users@vger.kernel.org>; Thu, 31 Dec 2026 09:59:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gFm/Mjy/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BAE51F000DB;
	Thu, 31 Dec 2026 09:59:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798711171;
	bh=ZdBRuCKJJxmHZHNi6JhHfgcH2Sa67ISYFJ5OLabFEgQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gFm/Mjy/VcgXUL/5svt4NzijEuv2IhtwjrhWWxEoDPv0PqebnMSP6TRfWo9eDdKTS
	 oPK2QKkiRjnDk92VEqAvGeJlfNLMMdJD7kmzRaoZ3Nj/odgGcBgHwL32lLCx0KXnsB
	 zZH81QSkKDsMs7gQNfwHlQMDOGufC6EbZfjR30qMmQAo3oC/mXoRwkDOXc0diKfOTa
	 Xv7LC4myy7YDfxQimeKFCT5TVTGhMHE88tmIuRyvLZVMTZzD26YewIg/4MzOUvV2JN
	 rub3YC4oS5zsoYXRbzdrNvlSuSDUszLABmxgSrWogHeU2MPFM/0cZMv922rbSG5mAp
	 iarSkgQItW2cw==
Message-ID: <sashiko-outbox-293831@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 6/7] drivers/perf: riscv: Restart only counters
 stopped for CPU PM
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhanpeng Zhang" <zhangzhanpeng.jasper@bytedance.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261231094534.8784-15-zhangzhanpeng.jasper@bytedance.com>
References: <20261231094534.8784-9-zhangzhanpeng.jasper@bytedance.com>
 <20261231094534.8784-15-zhangzhanpeng.jasper@bytedance.com>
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
Date: Thu, 31 Dec 2026 09:59:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf: riscv: unmarked hw.state write races with
  rvpmu_set_scounteren()
--

commit 582c523cd6a19d042aebce9bb23ffc629adf0826
Author: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>

drivers/perf: riscv: Restart only counters stopped for CPU PM

This commit marks events stopped by riscv_pm_pmu_notify() on CPU_PM_ENTER
with PERF_HES_ARCH so that CPU_PM_EXIT and CPU_PM_ENTER_FAILED only
restart those events, leaving throttled events stopped.

> diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
> index 18127dbc1f7a6..b358424ae5a61 100644
> --- a/drivers/perf/riscv_pmu_sbi.c
> +++ b/drivers/perf/riscv_pmu_sbi.c
> @@ -2086,20 +2086,25 @@ static int riscv_pm_pmu_notify(struct notifier_bl=
ock *b, unsigned long cmd,
> =20
>  		switch (cmd) {
>  		case CPU_PM_ENTER:
> +			if (event->hw.state & PERF_HES_STOPPED)
> +				break;
> +
>  			/*
> -			 * Stop and update the counter
> +			 * Mark only events stopped by CPU PM so throttled events
> +			 * stay stopped on resume. riscv_pmu_start() clears the bit.
>  			 */
> +			event->hw.state |=3D PERF_HES_ARCH;

[Severity: Low]
Can this unmarked write to event->hw.state race with
READ_ONCE(event->hw.state) in rvpmu_set_scounteren()?

When a CPU-wide event is active on a CPU entering cpuidle, another CPU can
concurrently mmap() the event fd.  perf_mmap() holds only
event->mmap_mutex, not event->ctx->lock, so rvpmu_set_scounteren() can run
with no lock shared with riscv_pm_pmu_notify():

CPU0                              CPU1
cpu_pm_enter()                    perf_mmap()
  riscv_pm_pmu_notify()             rvpmu_event_mapped()
    event->hw.state |=3D                on_each_cpu_mask(...)
      PERF_HES_ARCH                     rvpmu_set_scounteren()
                                          READ_ONCE(event->hw.state)
                                            <-- data race

The plain read-modify-write here (and the plain writes to hwc->state in
riscv_pmu_stop() and riscv_pmu_start()) can trigger KCSAN data-race
reports.  Should these updates use WRITE_ONCE()?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231094534.8784=
-9-zhangzhanpeng.jasper@bytedance.com?part=3D6
