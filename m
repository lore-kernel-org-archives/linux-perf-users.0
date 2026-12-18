Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797573115;
	b=Kyub/2gQsEtPtciCIcJ0+nxx5rO3UIDTFl/yVZ+i4j94WlNOO4nLDO6jfJ9eX6sEri2B
	 0YMJH/vZ8LILzlbN0IS5+pLCvdDKxvTfT9zDQXpFilbsNYg3Pkgsp8OgPF6RRm+/Wem1Q
	 6PsJim+Yef1LwjdbK6ZkT1VhfLwT0H2mt3OYiCQHbPNuwARjbQ/tIvmUkpqZdGLJ6phH0
	 7LZc0dJhNxvD92RE776x1lqBuJKNcaLv6KvBuRJmakCqfBd/u1nX0eMaWhH1AcJuZX4Hc
	 GqoDvhsH1l8yHD/g4yBd2leIgfMpholMLRWlXZb2vPWaVYS/fVqXOy/shD4j4sZFROA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573115;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=p4/0CLqGLpy6MnETaA2jaL1epmxPmGcl3luecLTgwLQ=;
	b=fz7ftHk95eoA0uwsCSw/N7pWl1DvH3bfg+Mjlm+e9/P+j0YXs8au0nJoaEgt08VDQYMt
	 Tvgm10v7Hh/DuBPvd0dKkxlqVrmj8zbDbFLJ2fvmRAzrfoI/FbNoGr1VUYFKZrP5K4grr
	 FWlihTeOgOYwub3gKfvWNfASkK3dGwBgYS8ohwishuQNuwHvrao+krJ1YMzr8caFx5fVU
	 GwZ8pT56VQP4MjD4XXsNK10E+xYZt78Q8AXcTDk/A6vMY1OBKFg3jNrV+Ro3R5VE7X5oL
	 PgEq4EriqxXEt4q8uetsL2lQPsETfMUlpHfCWGaYnFsQNy3WwT0KjP3qqg0tKbXVMGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GwPro/qi";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E8BD606A31D
	for <linux-perf-users@vger.kernel.org>; Fri, 18 Dec 2026 05:51:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GwPro/qi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3DA71F000DA;
	Fri, 18 Dec 2026 05:51:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797573115;
	bh=p4/0CLqGLpy6MnETaA2jaL1epmxPmGcl3luecLTgwLQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GwPro/qiAzGxS8yV2X0nwDyT1jo/KlsHSiiGTFmsiz98fWlH20tlypFeMpFrBMigZ
	 eiqMSYmSR36rPBev+8fTVckVoLX7rS2bi7kHY/TPdrdHLwqDLJaqbINktRuH9QjGmn
	 7jA1K7KD/WDgbhJ8jyXDkl1l79gozM/t6y7/fcAXRzKg16hqGUphxjhZDH1GDWvo0t
	 ykYW6pGp06gUUKQU8cStDx2I1ep2Z7/ULSXX4aBtWuyYZg1yGnl38vjdwjDDkep6xo
	 Bb6GfPjHRmH/mssXl0zB4uoVgd/KfhvAd4HYQYvzyzlFf4dsac+poB9TEya9O6XHHR
	 VY5v72BUywBFA==
Message-ID: <sashiko-outbox-276788@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf/arm_cspmu: nvidia: Use UCF cycle filter defaults
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiangtian Feng" <jiangtianfeng@linux.alibaba.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261218054312.386643-1-jiangtianfeng@linux.alibaba.com>
References: <20261218054312.386643-1-jiangtianfeng@linux.alibaba.com>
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
Date: Fri, 18 Dec 2026 05:51:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] perf/arm_cspmu: missing Signed-off-by trailer in commit message
--

commit bc21c41331fb27a41f6b591ba1e4f57f0ffc3051
Author: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

> perf/arm_cspmu: nvidia: Use UCF cycle filter defaults
>
> Programmable UCF counters use ucf_pmu_event_filter(), which independently
> selects all sources when no source is selected and all destinations when =
no
> destination is selected. Cycle events instead use the generic filter
> helper, leaving the unspecified class at zero for source-only or
> destination-only filters.
>
> Register a UCF-specific set_cc_filter callback that reuses
> ucf_pmu_event_filter(), so cycle and programmable events apply the same
> independent defaults. Other PMU implementations and the shared callback A=
BI
> are unchanged.
>
> Qoder, an AI coding assistant, helped analyze the filter mismatch, develop
> the fix and source-derived checks, and draft this description. The model
> and build checks are not runtime or hardware validation.
>
> Fixes: f5caf26fd6c7 ("perf/arm_cspmu: nvidia: Add Tegra410 UCF PMU")

[Severity: High]
This commit is missing a Signed-off-by trailer. Every kernel patch must
carry a valid Signed-off-by line certifying the Developer Certificate of
Origin before it can be merged.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218054312.3866=
43-1-jiangtianfeng@linux.alibaba.com?part=3D1
