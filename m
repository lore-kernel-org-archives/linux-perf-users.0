Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621096;
	b=yqPJxlx8dCfYaOX0u+LEnWnuzIxU6EfIHH4FfxBfW13ARmks/JdEySps9jKSGLhd5fIX
	 Z3LzTvZaz032YL3x26/ALAgS59uVEysKUOc7zLBcn5518pHjxAwTHERMCn80whRj+LlZe
	 23+yxsvp/Ufd29LCaSAMRnyp3KFcns5QHdh8SuOOf8umC0z4yAeQ0H2fyhyS7+M7nXEu8
	 DkjKzXdeuZFVSY2IYRvxaOIp8ge8hU5/Li37uVIy8G6aUz47DBF0XbyfqS1lpg3jjCkel
	 gHt+i0DiOlTUR51gC8ZUsU5TPmz9tI6Ab8anH49Yf1FbyTtBaO51Z+w3PS+MUNsgOKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621096;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bIs0+VZXWabivB9HgsLEZMp53xrtaP0F0KRuz3NmQIM=;
	b=xP9qunihX52uEb5ARZoB25M5G8I9EexayQyzoP2j+BFWwDkF1txW6sDisN8Iy9eRmAHm
	 gzg2QNhPSzrWLMiUmLcYNGgWqgf6i23KlLzASFvugQenlQ/sfK02dDMfTuAXF4XiZBndC
	 1RE5ctOe+XrD2kH10LMSFt3fC74lUeJIYfDtPDJ9FqI6GWzdyf+17Nc/D9DCEl6B6UyDU
	 r+WMac/bTbabYq/Nqn1L4lYv5xs8sM4aSTm+VOL2EoR79ZEFg6zmU9dl1x7Z1a8z0B5E3
	 xoJnWa4Hb3F0GLlRJk4Lm+r6YXUfcW3/62BCGpNnTGUtY4lpjui9R1uHfPeUeQa5Ezw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AdLXLPNs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89FD4606A31F
	for <linux-perf-users@vger.kernel.org>; Wed, 30 Dec 2026 08:58:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AdLXLPNs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7FA61F000D9;
	Wed, 30 Dec 2026 08:58:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798621096;
	bh=bIs0+VZXWabivB9HgsLEZMp53xrtaP0F0KRuz3NmQIM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AdLXLPNs4dkbbooSjHmaJplWD4TJZEUgNuFh0iW96zMiJzBGJgtjhuGpmDOCJOiRQ
	 BEtqf5V86H1xP3b7+cP7I9MQtW/M4JU4oKs/S67yOpL9tISqWE4L/6UwjXjNcCoj7y
	 poFCYwSboEQX4gNstNz7zRNHQ5goErCdhrhNxxUwcwRXjWIZzNVHoKq2tXQYsdSOjc
	 wFBMWUENW2zwB6p4MfUFOZsNV/zIx2wMiRL7xPdxjYramPq5AxgA3KQCEpNG8sakVu
	 obwbYbxwi0IIueOtI0mg+1dGWp+kUFSyvpSOSvq+yjZV5eodu43byizmBCnmyBPY93
	 0vPW2V/5+xfXQ==
Message-ID: <sashiko-outbox-292534@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/6] drivers/perf: riscv: Restart only counters stopped
 for CPU PM
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhanpeng Zhang" <zhangzhanpeng.jasper@bytedance.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261230084153.81032-14-zhangzhanpeng.jasper@bytedance.com>
References: <20261230084153.81032-8-zhangzhanpeng.jasper@bytedance.com>
 <20261230084153.81032-14-zhangzhanpeng.jasper@bytedance.com>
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
Date: Wed, 30 Dec 2026 08:58:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf/riscv: missing Fixes trailer for riscv_pm_pmu_notify()
  restart bug
--

commit f1d7f2597c782a8f96d7af199b060a215b16f2ee
Author: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>

> drivers/perf: riscv: Restart only counters stopped for CPU PM
>
> A throttled event retains its counter. The CPU PM notifier restarts
> all allocated events on exit or failed entry, so either path can
> resume an event while perf is still throttling it.
>
> Set PERF_HES_ARCH on the events that the notifier stops on entry.
> Resume only marked events on CPU_PM_EXIT or CPU_PM_ENTER_FAILED.
> riscv_pmu_start() clears the bit when it resets the hardware state.
>
> Restore the configuration of all delegated events, including those
> that perf will restart later when it lifts the throttle.
>
> Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>

[Severity: Low]
This fixes the unconditional counter restart in riscv_pm_pmu_notify() on
CPU_PM_EXIT and CPU_PM_ENTER_FAILED.  Should this include:

  Fixes: e9a023f2b73a ("drivers/perf: riscv_pmu: Add riscv pmu pm notifier")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230084153.8103=
2-8-zhangzhanpeng.jasper@bytedance.com?part=3D6
