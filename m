Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196551;
	b=r2U6dhNlkTRal/FmoRq19yGRqpiTAEheap3+2srkungiSkH0rAulKtZiDt9dwOYYK24i
	 Hg9O6LaqXHpCYd7z/bqUTwq1pJmzPBpG6UPsh+2WZrLQZC74zGUny4gLjGB25DgGdlZsT
	 f1tKWuKakl2A/m7s5C89Loi8lmLY5ylT1s36eTn00hGtb/36ErcaRVemREQRAsX+CWSg/
	 2YOketWROUXvIenpPYZzFZRjK5Pp9lGl6PjhkCoHIVzSFVedXASD3NyzGmI5tqu42jHwq
	 FJ+YVl3m7B8o1hfsONquZ0+F5vp92bz/t/0boNBukiHnV2FejjgiAIAvGludhDhWeSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196551;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=N5m3Jcy75BS+HQbpUuXdAahwzG+c0fosejQFCSB0ec4=;
	b=XBsvOVBkLRQkJORWrHSFR5UshDu0KXSVrmwoHDh3p9MgVrLemN2SY9DxPzJFpOzOXBdK
	 G/f5XXXRgIM+Ijz5ziWa7TG8DZwxeluzyH6ATcSdPKW02ZVUVzIiH0F2BJqAyvlJ1w6OL
	 P8FiPyoVY1N+BSndp/vC8BCJeFO6ZpoSfNJL/6kOIskbQF/AhPqvzMwXA/KEnTwPK2vXN
	 IJGJGOKdyAev+SEyjdoORLiXbFhHuAbiJeu6M8mmf9HOrnsZ3CN+r+rM9Osg+Et5QN9tz
	 1l3vyYhkl2Qmjec2tPZduN2Xo17rpkeQhypqafNq9UVqXaNgbR6pqjnNe0yhb2Mn4tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="UgE8Q/qK";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 644EB606A31A
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 07:29:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UgE8Q/qK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 877711F000C1;
	Wed,  2 Dec 2026 07:29:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796196550;
	bh=N5m3Jcy75BS+HQbpUuXdAahwzG+c0fosejQFCSB0ec4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UgE8Q/qKpx7O3hsU7tyYz7LD9bdVmP3WJoI6lnWrKjGhl8FVGvbeOjExZNeOeXVyu
	 WfXQ6KILWkgGOt9UPippyNCB+iLuKmDsnzVTczE/kbwT+ZtvgwLmowgoJNRJerMW3B
	 SEnmCwgvacyGK5Ifgtbpo4aVffRA5PUSl2LAwKrQG/SQ/M8JbjyOlM0IIywEtMXbCf
	 JI/9FlFseMs89uR34iwH+CXYeDjlUXwLXh4itt+CXHQOAvIGht5f+CLrwbn+IZ9UnT
	 QRYHsA+KpZktJ+BFXSR8sOiIvlPdg5Bq1yTyZeSh/0fi41iT6IpnWlswgxNaOiLLCg
	 EHNjEmXsedt0Q==
Message-ID: <sashiko-outbox-245064@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 03/10] riscv: sse: mask events during shutdown and
 kexec
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhanpeng Zhang" <zhangzhanpeng.jasper@bytedance.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261202070003.42491-15-zhangzhanpeng.jasper@bytedance.com>
References: <20261202070003.42491-12-zhangzhanpeng.jasper@bytedance.com>
 <20261202070003.42491-15-zhangzhanpeng.jasper@bytedance.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 07:29:10 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] riscv: sse: unreachable !CONFIG_SMP panic_smp_self_stop() in
  reset.c
--

commit 1050ac9e85d5880cbc8b2d13b7d3b8288284a504
Author: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>

riscv: sse: mask events during shutdown and kexec

This commit masks SBI Supervisor Software Events (SSE) on the local hart
during panic stop, CPU stop, restart, poweroff, and crash shutdown paths,
and rejects normal kexec from a crash kernel when SSE is supported.

Link: https://lore.kernel.org/r/as7-3PbWDxygadnJ@hu-himchau-blr.qualcomm.co=
m/
Link: https://lore.kernel.org/r/0305b6b3-8292-4a4d-a473-dc26a39beca1@linux.=
dev/

> diff --git a/arch/riscv/kernel/reset.c b/arch/riscv/kernel/reset.c
> index 14eb08a6db855..55482404f6f76 100644
> --- a/arch/riscv/kernel/reset.c
> +++ b/arch/riscv/kernel/reset.c
> @@ -6,9 +6,26 @@
>  #include <linux/efi.h>
>  #include <linux/reboot.h>
>  #include <linux/pm.h>
> +#include <linux/smp.h>
> =20
> -static void __noreturn default_power_off(void)
> +#include <asm/sse.h>
> +
> +#ifndef CONFIG_SMP
> +void __noreturn panic_smp_self_stop(void)
> +{
> +	riscv_sse_mask_current_hart();
> +	local_irq_disable();
> +
> +	for (;;)
> +		cpu_relax();
> +}
> +#endif

[Severity: Medium]
Is this !CONFIG_SMP definition of panic_smp_self_stop() ever reachable?

In kernel/panic.c, every call to panic_smp_self_stop() in vpanic() and
nmi_panic() is guarded by either panic_try_force_cpu() or
panic_on_other_cpu().  When !CONFIG_SMP, panic_try_force_cpu() is a stub
returning false, and panic_on_other_cpu() checks
panic_in_progress() && !panic_on_this_cpu(), which is always false because
raw_smp_processor_id() is 0 and panic_try_start() sets panic_cpu to 0.

Meanwhile, the panicking CPU runs panic_other_cpus_shutdown(), which calls
smp_send_stop() or the weak crash_smp_send_stop().  On !CONFIG_SMP,
arch/riscv/kernel/smp.c is not built and both functions resolve to the
empty smp_send_stop() stub in include/linux/smp.h, so
panic_other_cpus_shutdown() never masks SSE on the panicking hart.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202070003.4249=
1-12-zhangzhanpeng.jasper@bytedance.com?part=3D3
