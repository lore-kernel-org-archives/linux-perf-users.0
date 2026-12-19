Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797699001;
	b=5nbjzScWvPm3mwi5jg/aL5geA3dYHW7dd6CQXWVMrCE73b7cFwen9hUxOd3iJg009OMN
	 buGQ714/+XrZyhAY95kC0fOwtqi/jgHIBTDnqwDHDf8ESRrd7bIlkoL6MbzMN4NajyHnU
	 MQPcfehfoEv1wkTjE6k5hQSABwk6jFmJZLih5sz/bYPNmFrZdXO7Vszx7hpPZmnlJIdN+
	 CY27H3ZsxU3mNjAOy/GTNcQMT77Zg2P7oWhl6GmqWrQJes5z1E6IpjCv9KzOyCXtoQYRy
	 cr4AEIWxYic3JudUziy6ROqHkxwd3IHMn2Na+QgH3RCr7cWiZpQRp2cFF9Bw7CcdUrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797699001;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jYPUeVA387IOE6QYV//eJ6gjb4lvgKxmYaKwcXaceNE=;
	b=L6VS58lrdKpaCebqF+DNZgnyykF1miSOYOmwy2Ys+f+p60Rarkv1YKpdxrHZbFe4bRy6
	 3nVwEWxLqNn6UgvYuDwzcvRxk488T+NgoTaAYdudy9RJhaswTKHFFBbSQGZ2yX40UJ8IO
	 PvThn7EdPyU+2nIU4sidTJiqNGeuMnxrjpZoz+5LK9vEnYMH2TjC5Favmb9lbWCgeGfbA
	 HeazgyNlLakwRsJj03uEvnzrwxr90gKrta7pyeOqO/CRxJELzDRHRzbBeNp96oKTDkyJp
	 gsByxJObclH5zxjpcsJ0wfZJ7ABK4tvqOPYinP6gM6OsvmKHBQtwGmvGFXqpVob3pEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jCX32Ux/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0B9E606A32F
	for <linux-perf-users@vger.kernel.org>; Sat, 19 Dec 2026 16:50:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jCX32Ux/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 911A71F000D9;
	Sat, 19 Dec 2026 16:50:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797699001;
	bh=jYPUeVA387IOE6QYV//eJ6gjb4lvgKxmYaKwcXaceNE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jCX32Ux/V+JX3FkpRId2NLYx7tqYKb8jzJO7Ly+DFIMsTWW5f3kCbITRQrBKQ6TQC
	 VoXJYjnyIhnU2wNshfl9X6Xz+iPFxbu7nfb8BMttYM5bdo4wq5GYuvdr0Bl6iW7SVy
	 Kd6eMkzR8CeQZULXk50Tl42g/SNJxllxO+284uFPeFt6T+DuKtth3Rd0o+rAFUMVcp
	 q8X65xbn8mJkfH6noOgXcheS/UrMXxUUcaFFvqkqBZd8JY7I44ySZslJdEsAV6RTuC
	 vryAUAxYpx3g3dIl33sDuoXFcJDHFv//tNCElfeeSBUi7YZZIbE04DzemxYdzkqfqx
	 GWP435BbC+Q/w==
Message-ID: <sashiko-outbox-279683@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf/arm_cspmu: nvidia: Preserve inherited BDF filters
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiangtian Feng" <jiangtianfeng@linux.alibaba.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261219163615.1462693-1-jiangtianfeng@linux.alibaba.com>
References: <20261219163615.1462693-1-jiangtianfeng@linux.alibaba.com>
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
Date: Sat, 19 Dec 2026 16:50:01 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] perf/arm_cspmu: hw.config1 union aliasing on software group
  leader
- [Medium] perf/arm_cspmu: lazy filter cache misses unscheduled siblings
  and diverges
--

commit d28b49a9edc6e54244ced3010e117bfd3f1ab04d
Author: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

perf/arm_cspmu: nvidia: Preserve inherited BDF filters

This patch caches the resolved filter for Tegra410 PCIe v2 PMU events in
event->hw.config1 when pcie_v2_pmu_set_ev_filter() first programs a counter,
so surviving siblings keep an inherited BDF filter after their group leader
is closed.  To allow writing event->hw.config1 there, it also drops const
from the set_ev_filter callback across arm_cspmu drivers.

Link: https://lore.kernel.org/all/20261216101117.3227408-1-jiangtianfeng@li=
nux.alibaba.com/

> diff --git a/drivers/perf/arm_cspmu/nvidia_cspmu.c b/drivers/perf/arm_csp=
mu/nvidia_cspmu.c
> index af256f6627310..a17c62d21766c 100644
> --- a/drivers/perf/arm_cspmu/nvidia_cspmu.c
> +++ b/drivers/perf/arm_cspmu/nvidia_cspmu.c

[ ... ]

> @@ -439,6 +439,11 @@ static u32 pcie_v2_pmu_event_filter(const struct per=
f_event *event)
>  	const struct nv_cspmu_ctx *ctx =3D
>  		to_nv_cspmu_ctx(to_arm_cspmu(event->pmu));
> =20
> +	/* A resolved filter is always nonzero; zero means not programmed yet. =
*/
> +	filter =3D READ_ONCE(event->hw.config1);
> +	if (filter)
> +		return filter;
> +
>  	filter =3D event->attr.config1 & ctx->filter_mask;
>  	if (filter !=3D 0)
>  		return filter;

[Severity: High]
Can reading event->hw.config1 here alias an unrelated field when called on
a software group leader?

arm_cspmu_validate_event() allows software group leaders, and
pcie_v2_pmu_event_filter(leader) is called without checking
leader->pmu =3D=3D event->pmu.  For a sampling PERF_COUNT_SW_TASK_CLOCK lea=
der,
hw.config1 aliases hw.hrtimer.node.node.node.rb_right in hw_perf_event.

When the lower 32 bits of that pointer are non-zero, this returns those
bits directly (bypassing ctx->filter_mask), so pcie_v2_pmu_set_ev_filter()
caches and programs them into PMEVFILTR.  An unprivileged user can also
probe pointer bits [24:8] through pcie_v2_pmu_validate_event() errors.

Checking leader->pmu =3D=3D event->pmu before reading hw.config1 or inherit=
ing
from the leader would avoid this.

> @@ -457,6 +462,17 @@ static u32 pcie_v2_pmu_event_filter(const struct per=
f_event *event)
>  	return ctx->filter_default_val;
>  }
> =20
> +static_assert(NV_PCIE_V2_FILTER_DEFAULT !=3D 0);
> +
> +static void pcie_v2_pmu_set_ev_filter(struct arm_cspmu *cspmu,
> +				      struct perf_event *event)
> +{
> +	if (!READ_ONCE(event->hw.config1))
> +		WRITE_ONCE(event->hw.config1, pcie_v2_pmu_event_filter(event));
> +
> +	nv_cspmu_set_ev_filter(cspmu, event);
> +}
> +
>  static int pcie_v2_pmu_validate_event(struct arm_cspmu *cspmu,
>  				   struct perf_event *new_ev)
>  {

[Severity: Medium]
Does lazily caching event->hw.config1 in set_ev_filter() leave siblings
broken on leader close and diverge them across group_sched_in() rollback?

Because arm_cspmu has no start_txn/cancel_txn, group_sched_in() runs
pcie_v2_pmu_set_ev_filter() per event in order.  With only two counters
free for {Leader (BDF X), S1, S2}, Leader and S1 latch BDF X before S2
fails with -EAGAIN; rollback does not clear S1's cached hw.config1.

If Leader is then closed, S1 retains BDF X while S2 falls back to
NV_PCIE_V2_FILTER_DEFAULT (BDF 0), and pcie_v2_pmu_validate_event()
rejects co-scheduling them with -EINVAL.  The same fallback happens to any
sibling whose leader closes before it is first scheduled (e.g. disabled).

Resolving the effective filter once in arm_cspmu_event_init() (where
event->group_leader is already set and attr.config1 is immutable) would
preserve it for all siblings and avoid dropping const from set_ev_filter
across all arm_cspmu backends.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219163615.1462=
693-1-jiangtianfeng@linux.alibaba.com?part=3D1
