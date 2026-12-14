Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797253994;
	b=XzQiJORH/WZ8+wTh0adz98OkApN/KrE3UqHvL9+GDHHHOsRJEmooX3fcFi8aLL/uK/cE
	 bo9dpnZGJYPgIrx79jyDmGpzc/WZcQodgg8zb9gdnj8oNelfOn84qQWqBgFM2dw3cjvs3
	 7BgbPR0ynOkJZElE8jQ2CJBZoK+teSrWoxmOOz8E4fLvSfZPrFl3mtS/xaUXtl7tlLNfZ
	 Kp+UiQx1BiVzofnH6oD5ohBnTSziqtDJux7GWEEMsQTWyBFqGRLI8l4Uuje18WoPmzF4P
	 uEPPDEI4KdIpEHs9Sm6q/mrzFqBlAS4EioJwJz4lzXUiqfAfWTlkVWbjdDroaEE2CCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253994;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=ASfb6B1kn5/A+OT5gCwhbxRxVLRU0T5SuXNBACVXV50=;
	b=VTqZpJPZUr2j92hMbAsJ9s0+xNdIrMVfydo3eq4h8jSQsnuR0qOnhdEjLZOFJWtqKSQ1
	 9twFNgvZyy53kzWGEIuVUJpKLDyOaIVFWry2uOALTjxfLKOd09tTecu+uvrS8P1oc7jtK
	 r69AeALWBh711mtxL+XysGmD3JuN9tVBdVx/R1+jtt0K7xt7MO2/WvmdGsvTbEHlFEPsR
	 kQ+HtmzlizX1z8Ulzrs72G6KieqQM0X61Z+fV0mFUY8qyXO6DbvRkWrOLNAYh6MWKsav9
	 mTId37RsGaKZqdWYHOE1quUaalBSYCu9LuBal36rm8FGFmfr0LKe7fP4smqRH4No+6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dhgZ1R7A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A85FE606A31D;
	Mon, 14 Dec 2026 13:13:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dhgZ1R7A
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797253994;
	b=GVVQV3rtKA9FL8B54JRnOKxgeyXoQr1mVUfS5T9dLmy7kSveFVjbNcU7y/otacZ0MzaY
	 dsJ3Fm8LzX1BMQqq2w9vWpSI906GkkYCPuMcVpfMLeKE9qFvMWhvBxT4fPLkD2KA7C1mu
	 0BSdyggPcUbviFXgKQ+OVKV/btg83NqipltwmUhosePhSLJjZXG/PQ9WJIn/9cgHsXTg9
	 t2NhDwcIAHlV3pds4tI8okYeDPAT5tx6nwAbYvOnZE6uQfMj+YzBT+Lpepb61H3s2SONW
	 I1FUNmQ0fN69QIHXB4IZk4RCWE52iuroeJFMWqGBVW6PzrwXUReZFXIote+L4ZplMew==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797253994;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=ASfb6B1kn5/A+OT5gCwhbxRxVLRU0T5SuXNBACVXV50=;
	b=IPPNj+8NjiBzGOxMZY02TjwMe0TLf7qVcaLp/+DLJ+LyeJIgY1vc56UwXB3/g/ouaOMl
	 iWcsSyZq/rUS+uKya2W7GjFyrCXusqXyQIWdp+Rw39BjIaojRLJ8NOa6E5KgGLWSRRYO7
	 fBAKwD4fyGow1ldioYhkH0XD6jYjaTQPxIyBCee0PATSDNLGkZt5q91csDnT8dIqmr6Pw
	 3mhR1CQFH0LpiOtKsoNPEbtEipp2d5fbpdBbR5S0KxCnJgdHLQuzbxvji1p2RBnR0f6NJ
	 sk1/8XwoYsywJppdCxY32vI5WAUS6orLJqjh/SXjq4Q0EiwSaSfo1xe9/sNE0ZOZNgw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BA80E1F00936;
	Mon, 14 Dec 2026 13:13:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797253994;
	bh=ASfb6B1kn5/A+OT5gCwhbxRxVLRU0T5SuXNBACVXV50=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=dhgZ1R7AqNRlxncYc2gA60GOopOc14BnEg52tgiAd3ey2hV6jT/mZEVNdG1UyOKfc
	 9QZJkBgyNOhS6gSIB5qtDxoig9lcUN4m5t7l/e66r8eWEodKYNCKb6BetZ9zx+Hbb/
	 MRx0HN9H0YHsOOiZwIRcIRhKkuCoJgXTQq+5zudi94ORo1anQQzTYcEADIeGmLZ6//
	 cFafnSMpws9uoq4WgIddwMrPgBQHUM/+WU787YOqJD041uE/3avHiqTl+FSjAv13hb
	 cYvI1bxbnuUo49HnYkXZp7LCOky5FVyF7rCUkw+m2B/dmhTqsQYwdypXN494NKmMEb
	 npKHLSrICStxA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 188C953B9C;
	Mon, 14 Dec 2026 13:13:13 +0000 (UTC)
From: Keno Fischer via B4 Relay <devnull+keno.chroniton.ai@kernel.org>
Subject: [PATCH 0/5] arm64: hw_breakpoint: Fix stepping over perf
 breakpoints
Date: Mon, 14 Dec 2026 14:12:49 +0100
Message-Id: <20261214-arm64-hwbp-stepover-v1-0-2f2edb5d42d7@chroniton.ai>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0MT3cSiXDMT3YzypALd4pLUgvyy1CLdZCNDY5NUg1SL1GQzJaDOgqL
 UtMwKsKnRsbW1AHdA8/hlAAAA
X-Change-ID: 20261214-arm64-hwbp-stepover-c2134e0e8ec6
To: Oleg Nesterov <oleg@redhat.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Ada Couprie Diaz <ada.coupriediaz@arm.com>, 
 Robert O'Callahan <robert@ocallahan.org>, Yichao Yu <yyc1992@gmail.com>, 
 =?utf-8?q?=E6=AF=9B=E5=87=A1?= <tybb1992@gmail.com>, 
 Keno Fischer <keno@chroniton.ai>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797253992; l=2921;
 i=keno@chroniton.ai; s=20261214; h=from:subject:message-id;
 bh=7reu1jzkfD8c6bsUKbCHGg+scs0B6DjmvbSCHFNQpao=;
 b=tOyAD3oFiAFT4ADnBtbTfvglvvp5aUWey6i+PAbjGXFYx3EdFRs5zQ2EU8GGnT9sIR9kCNMIk
 0MyZj1zJNXCD2a9fItH9ppXpp0ynAZfWd6vWmXw83kNaK/P0TChOtft
X-Developer-Key: i=keno@chroniton.ai; a=ed25519;
 pk=KjEiwaNJgeWLS1gEXqQYLmnszRyj3qni2eUBY9tlSNo=
X-Endpoint-Received: by B4 Relay for keno@chroniton.ai/20261214 with
 auth_id=1871
X-Original-From: Keno Fischer <keno@chroniton.ai>
Reply-To: keno@chroniton.ai

On arm64, when breakpoints and watchpoints are used for perf (as opposed
to ptrace), the kernel, after handling the relevant perf action, steps
over the triggering instructions using the hardware single step support.

However, several places in the kernel assume that stepping is only used
by ptrace or do not handle the interaction well. In particular:

- If the instruction on which the (perf) breakpoint triggers is an
  SVC, the syscall exit path assumes this was a ptrace singlestep
  and generates a pseudo-step with a forced sigtrap. This either
  generates a spurious ptrace stop (for traced processes) or kills
  the process (for untraced ones). This is fixed in patch 2.

- If a ptrace (or a uprobe) stop happens after a watch/breakpoint, the
  state machine gets confused and all breakpoints (or watchpoints,
  depending on which triggered) remain disabled (including ptrace ones)
  until the next single step. This is fixed in patch 5.

- Even with that fixed, we would miss a second watch/breakpoint on the
  next instruction following such a ptrace stop if the ptracer modified
  registers, because `valid_user_regs` would reset PSTATE.SS=1. This
  is fixed in patch 4.

The rr userspace debugger routinely runs into all three cases in the
ordinary course of its execution (even without the user explicitly
setting a breakpoint on a problematic instruction).
The patch 5 case was reported there multiple times independently (likely
assisted by AI-driven root cause analysis, since this is a bit subtle).
One of those reports was also previously forwarded to lkml [1].

The patches were written and tested on hardware (Graviton3) by AI (Claude Opus 5.5)
with minor human edits. Commit messages and cover-letter are an artisanal human creation.

[1] https://lore.kernel.org/all/CACVv+F25oZ3J6-NTT+MVGxrtj=3h=zruOP0onB6Nafq7SdC6Ag@mail.gmail.com/

Signed-off-by: Keno Fischer <keno@chroniton.ai>
---
Keno Fischer (5):
      arm64: ptrace: Split the pseudo-step out of report_syscall_exit()
      arm64: hw_breakpoint: Don't report the breakpoint step-over as a single-step
      arm64: hw_breakpoint: Factor out finish_user_step_over()
      arm64: hw_breakpoint: End the step-over when its instruction completes
      arm64: hw_breakpoint: Fix ptrace/perf single-step sharing state machine

 arch/arm64/include/asm/debug-monitors.h |  19 ++++++
 arch/arm64/include/asm/processor.h      |   4 +-
 arch/arm64/kernel/debug-monitors.c      |  16 ++++-
 arch/arm64/kernel/hw_breakpoint.c       | 116 +++++++++++++++++++++++++-------
 arch/arm64/kernel/ptrace.c              |  27 ++++----
 arch/arm64/kernel/signal.c              |  11 ++-
 6 files changed, 152 insertions(+), 41 deletions(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261214-arm64-hwbp-stepover-c2134e0e8ec6

Best regards,
-- 
Keno Fischer <keno@chroniton.ai>


