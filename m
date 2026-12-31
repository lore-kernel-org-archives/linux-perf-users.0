Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798711381;
	b=BscsYXsAtjvdWAgE8Fi1RG7AV5DUuHVY4T+Q3gPTjpkojCAHPVu7Ge3WDwtDl6Uc0Fuz
	 q0CNE49cBmkvZ7g/7bTjIC9B7pOjzzPc9YOd4DpXMQAtOjJgKCSFGqKYmxSBTRuFUBUqW
	 CRjJERCAGH6lkb7MEgu0JSEEhyi2/JMpqpzaU6QmYUP6hBooOTZwAYrEdgbPko6lU8fdk
	 /CCcAMeuoP21f+blKDynWaKIl2JOrWj7Vy2gt7fFU6rXNarH87+XJou/IaTaGvBxIPZXk
	 MjpOCnAaZW9DrfKlcIbUtL3UTz+t4DRb2/mvORCTl7zLNO4yjmSc6j+bkAeDVVFPw6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798711381;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=h1dqo1xMH52LRCjsi7xcTBpJRVzU2qxBP7mPjSN0jy4=;
	b=nNBWjCs14/Q1PvYrsrgzdP5fwmykJFoOxkgbe2vGHi5gz4bblxtuwva+EG7VzLpWjepi
	 zfJA+ML7A7TL9w+P8HZNyQTB9H469efGktWvrN8ApxPnThdfb29xsBPFwa47Zay9gyrWG
	 N4mmyp6hjD+YSesH8o5gqIwFvxPBOVBLmJ9w7h+9P5qxe1VUhFfVbMPEjp7jUo3v1Fyoc
	 +8Vd7fhaLYB38abGMb+lMEK21fhwO95RikXYnOYEw4PKFmnrM2YmjyESaAAcmxBhA/L6o
	 tuj3KEW0hMmLAqsMBXCE7FsQO1buWeL+QF+fSE/1vOXa1CkuH69x8uTJhzZQ3lojARQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G7pgJ3oO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C160A606A31F
	for <linux-perf-users@vger.kernel.org>; Thu, 31 Dec 2026 10:03:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G7pgJ3oO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89FC01F000DB;
	Thu, 31 Dec 2026 10:03:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798711381;
	bh=h1dqo1xMH52LRCjsi7xcTBpJRVzU2qxBP7mPjSN0jy4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=G7pgJ3oOlTG+h8XAKsu6XpY4YwbcsAyKqL8qO/P+LWhMkcgY352bBPu7xvAfqO/NG
	 nXSiSTkiOzFz8xe9vYLzT2/rk28lrtOOARS1KxrbUKxjK7tQrLqH4QyILqJgNmLhsf
	 Y5xxufYNXxOB4w0zx/qLAbw3XKkEqpGlAiZSPm4liSP7lqMZY+P1zixNGsSd+qp1CJ
	 q5eueq3SjhvxxvFKPk5dV6iG7f1yzK7Jxy79nj9lsLAdfte5mW6PJpF/s2l62zAT4Z
	 byYxu46mepaFTkc6ey7hEOGDSaTbc6fpVrT5YnZK4fVQT65oo4m0iCkyYs+shyrSf5
	 oJu/jcdK9aRzQ==
Message-ID: <sashiko-outbox-293846@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/7] drivers/perf: riscv: Keep throttled events
 stopped after overflow
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhanpeng Zhang" <zhangzhanpeng.jasper@bytedance.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261231094534.8784-12-zhangzhanpeng.jasper@bytedance.com>
References: <20261231094534.8784-9-zhangzhanpeng.jasper@bytedance.com>
 <20261231094534.8784-12-zhangzhanpeng.jasper@bytedance.com>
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
Date: Thu, 31 Dec 2026 10:03:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drivers/perf: riscv: data race on event->hw.state in overflow
  paths
--

commit a9dd8640e833db5ffb54d0a3aa607293a90331cf
Author: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>

drivers/perf: riscv: Keep throttled events stopped after overflow

This commit limits SBI PMU stop and restart operations in the overflow path
to running counters so throttled events remain stopped, and keeps
PERF_HES_UPTODATE set until overflowed counters are reloaded.

Link: https://lore.kernel.org/r/20260415032017.10712-1-zhangzhanpeng.jasper=
@bytedance.com
Link: https://lore.kernel.org/r/6f07e5eb-306a-4d29-840c-c29771cff9bd@kernel=
.org

[Severity: Low]
Can the unmarked updates to event->hw.state in drivers/perf/riscv_pmu_sbi.c
race with rvpmu_set_scounteren()?

When one thread maps an active sampling event via perf_mmap(),
rvpmu_event_mapped() (lines 2156-2158) invokes rvpmu_set_scounteren() on
remote CPUs in mm_cpumask(mm) without holding ctx->lock.  At line 1144,
rvpmu_set_scounteren() reads event->hw.state with READ_ONCE() and checks
both PERF_HES_STOPPED and PERF_HES_ARCH before enabling CSR_SCOUNTEREN.

Concurrently, in hardirq context on the CPU running the event, this patch
adds or modifies plain unmarked read-modify-write updates to event->hw.state
in rvpmu_sbi_start_ovf_ctrs_snapshot() (line 1423),
rvpmu_start_overflow_mask() (line 1488), and rvpmu_ovf_handler() (lines
1600 and 1610):

CPU0 (hardirq)                    CPU1 (IPI from perf_mmap)
rvpmu_ovf_handler()               rvpmu_set_scounteren()
  clear PERF_HES_STOPPED and        READ_ONCE(event->hw.state)  <-- data ra=
ce
    PERF_HES_ARCH (plain RMW)

This is a KCSAN data race, and if the compiler splits the two-bit clear in
rvpmu_ovf_handler() at line 1610 so PERF_HES_ARCH is cleared before
PERF_HES_STOPPED, rvpmu_set_scounteren() will skip enabling CSR_SCOUNTEREN
for an active counter and userspace counter reads on that CPU will trap
with SIGILL.

Since the owning CPU with interrupts disabled is the sole writer, should
all updates to event->hw.state use WRITE_ONCE()?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231094534.8784=
-9-zhangzhanpeng.jasper@bytedance.com?part=3D3
