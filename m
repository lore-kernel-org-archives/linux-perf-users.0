Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797289929;
	b=waQJzaTHhv+ft2Z4tbV9knLOFMlt6Iv4TNnkIHytGHKxQ3WPCY2k2X4H81dDoRbuWhqm
	 5uw95pUX1fK9llL16DhCA9hBLvGksZ/F9mt/rEPa9XShVVnCkeyGzK3Rlau+Dc1/lbwOw
	 yNiPPvfs6qnuHyaDe95jJIMb5KQd4UcVfuX1HHCwp3Jcdw8URR0Hjf/Kq/dn5l8IhINiz
	 clkO97K1eaM0IBr+5VGuHfsERGO6Zjt4d3yB+8JwAKHWrAWiwUVQ2OC8SPVZQAxasPk0Q
	 e4j/aHo8m1E5UPFzqI/g3BcEAC85N4+QaekLmGuiOXBwGrjn3HvGh8kM1X3VdmpdURw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289929;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=G90h6qhenI8lPZM0QRX+5Tmlj1e370yHfc+Y6LayLbU=;
	b=4BtknBwh/rbK9gdg+l37CE+oUySPcP7+DlVRqhjnIiMgYigXQRmaIuGthdK69xLdBGZu
	 2j3M69VYTHsvw1klivJ8zEUTgC81mKHIeP6dLbfS8gEQ4PZiYAlVOHmtqJABDv9bC+X98
	 xLM/qUjNKFo8Zc8gx/K9R+KluoI839xaGtlQb1yOQa6u32+H0JVONSkXqsGoamCIgkz65
	 v3ZsiMqQ8IiU0BoUKuK9Lh8I2NeJqLPZsKqZ193LrdsvAI21rSl2MztIsd+D2ObKoa8d7
	 StRBT+cqrJSefqOB0qfO+fkLOCXAF2vKezyPH4h7+KnynErYVpVebG0omQcN/KRz0Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E9YN10nZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B032606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 23:12:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E9YN10nZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0AAC1F00936;
	Mon, 14 Dec 2026 23:12:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797289928;
	bh=G90h6qhenI8lPZM0QRX+5Tmlj1e370yHfc+Y6LayLbU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E9YN10nZagdwLHMDhR1RjnlYu4lw+Ol4XVZLL0mpO8iapPYYWvLl/oaj966IYSmP3
	 hYKMFq999AiO1UwfLShePRAwFMyuuPLEyoTqRBte2dKeBeTNwWux4aU1MpQ2Gsnx0B
	 glMoVjxZjAjKtsDKg+gi8QxsfoyMe9FuH6b1x8FExZ/NUpo2FHdLLyZOujMMcJKs/d
	 AWyhZCrBRocFmZfRa29vWeCo4uAAKfujKuC2Nv0VmTxF+cmbGkirvh7hIHUCympHWB
	 RQbbCyKH65xjnmm6iyxoV0mny/V3FqlZshPLBQSLhZVS0+4tAY0BWawy8x4Xb5epoT
	 Bx3+aeH+XmIEQ==
Message-ID: <sashiko-outbox-269606@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] perf vendor events arm64: Add Tegra410 UCF SLC read
 hit/miss metrics
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chun-Tse Shao" <ctshao@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214230214.1487114-1-ctshao@google.com>
References: <20261208003233.2129953-1-ctshao@google.com>
 <20261214230214.1487114-1-ctshao@google.com>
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
Date: Mon, 14 Dec 2026 23:12:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf vendor events: max() swallows NAN in Tegra410 UCF SLC
  hit/miss metrics
--

commit a0070355dd633cb096957583542cd95ee4826c26
Author: Chun-Tse Shao <ctshao@google.com>

perf vendor events arm64: Add Tegra410 UCF SLC read hit/miss metrics

This commit adds inbound SLC read access rate, hit ratio, and miss ratio
metrics for NVIDIA Tegra410 to uncore-ucf.json, clamping the hit/miss
denominator with max(UCF_SLC_ACCESS_RD, UCF_SLC_HIT_RD).

> diff --git a/tools/perf/pmu-events/arch/arm64/nvidia/t410/uncore-ucf.json=
 b/tools/perf/pmu-events/arch/arm64/nvidia/t410/uncore-ucf.json
> index 9cb964f7c53d6..6e81834c14f79 100644
> --- a/tools/perf/pmu-events/arch/arm64/nvidia/t410/uncore-ucf.json
> +++ b/tools/perf/pmu-events/arch/arm64/nvidia/t410/uncore-ucf.json
> @@ -760,5 +760,32 @@

[ ... ]

> +    {
> +        "MetricName": "ucf_slc_rd_hit_ratio",
> +        "MetricGroup": "UCF_SLC;l3",
> +        "MetricExpr": "d_ratio(UCF_SLC_HIT_RD, max(UCF_SLC_ACCESS_RD, UC=
F_SLC_HIT_RD))",

[ ... ]

> +    {
> +        "MetricName": "ucf_slc_rd_miss_ratio",
> +        "MetricGroup": "UCF_SLC;l3",
> +        "MetricExpr": "d_ratio(max(UCF_SLC_ACCESS_RD, UCF_SLC_HIT_RD) - =
UCF_SLC_HIT_RD, max(UCF_SLC_ACCESS_RD, UCF_SLC_HIT_RD))",

[Severity: Low]
Can max(UCF_SLC_ACCESS_RD, UCF_SLC_HIT_RD) silently discard a NaN from
UCF_SLC_ACCESS_RD?

When UCF_SLC_ACCESS_RD is uncounted (aggr->counts.run =3D=3D 0, e.g. under
--metric-no-group or multiplexing), prepare_metric() passes it as NaN.
In tools/perf/util/expr.y, max() evaluates $3.val > $5.val ? $3.val : $5.val
without checking isnan(), so a NaN first operand returns UCF_SLC_HIT_RD.

Since UCF_SLC_ACCESS_RD only appears as the first argument to max(),
ucf_slc_rd_hit_ratio then prints 100.0 % and ucf_slc_rd_miss_ratio prints
0.0 % instead of nan whenever UCF_SLC_HIT_RD is positive.

Swapping the operands to max(UCF_SLC_HIT_RD, UCF_SLC_ACCESS_RD) prevents
dropping NaN from UCF_SLC_ACCESS_RD, though propagating NaN in
tools/perf/util/expr.y would cover both operands.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214230214.1487=
114-1-ctshao@google.com?part=3D1
