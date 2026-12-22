Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972135;
	b=SedJWjTei2gGSdmJh7YTZLbgLkaKieXUQy3sEoyyrfrAfuvlO7ttVg9ggZYTz8Db07Hb
	 hfPZ6psMcfQZbq2pQIxkAb2f6l8hloQovHvsLyCMAm96mmbS/xhnJJk33RZhTfmRlwepW
	 M5Hza4GO9i8K2dmg//wbI3AQzqkL2SkTMUrae9v2LSS81CahxqxVsRFk9yycb1YfuImwn
	 NtxQHlqH/S5gmz9gemiG36N2HNQX1YC5UQj7UTnKJavytfFm3AG5hTe6QN5SxtaBgTrgz
	 VrriOUnhDSW8XbzcQX1pDOOcF0sNcLOTKAYcdHV0FdU/yiV/c3wI7WyyCD9tol3WpYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972135;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=XC39EoQxqXZBxV5yVfh4X90y2EZvdADwsRguMqO/shs=;
	b=2OFs3dN4HQaC+cjY92j9M6s4bqp7onJGaD3I/j12YPc09Xum5x9SJ7lbt2sgdnpCJJ7K
	 eo5ItC/2biWZ0Qd2SBJoT7Ctj4HibSx35J2jaele7JHvyn0aCzxUmT/QqfrWVcuioF2pX
	 G4o3Pf9OGqCK8S5N/nhDAzYT34pUSbTJX96XOrOzxJKHh2YINuhxwiGLUocC/CnQuofHE
	 UgqvJ+StWAYF+Ip4Genn1r9pkybERhCpXPtBhN9puEwsgw++oXj+QR653yskz4cyIxuo/
	 yS5hbIW3YrJti5EX3I+I5J8/4VvQ4xjLCjV0zxRKYy7p9wSzC99AqbGRNm73rae3Brg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vl2qOCXI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C292F606A333;
	Tue, 22 Dec 2026 20:42:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vl2qOCXI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FFE61F008B5;
	Tue, 22 Dec 2026 20:42:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797972135;
	bh=XC39EoQxqXZBxV5yVfh4X90y2EZvdADwsRguMqO/shs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Vl2qOCXIsMiIpWHSPy7+2mWWzvSSaxq3H/SRD2OJa29t2F3ojOlbNW/j56QR4nl7k
	 yX4WNFWw6mSJTACnZADEWWLeQ2wpiYe48bwVJUQ+HUwIPeK/zSDjCszVvFR5fqhudP
	 e93L3d0VNGB0alR9erMX14k7muCT77lLo1b7m+dnYK6s4RUdOgjgJs99OVOp7XkAWL
	 njljsDlrllvhRRIaYFBxA1Lwmijpsombw+l8PD9iJyOix2aFJwVDhNZ1y4dQTvc2oK
	 3Y7rey58r3maUHAL4Jw1SAoIyaNmyQLl5vVtWyfO/XVKTMOYxIv6VXyNRupIk49VK4
	 9yR/Hlx1Gbq0A==
From: Andrii Nakryiko <andrii@kernel.org>
To: bpf@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	linux-perf-users@vger.kernel.org,
	peterz@infradead.org,
	jolsa@kernel.orrg,
	rostedt@goodmis.org,
	mingo@redhat.com,
	acme@kernel.org,
	namhyung@kernel.org,
	linux-kernel@vger.kernel.org,
	leo.yan@arm.com,
	Andrii Nakryiko <andrii@kernel.org>
Subject: [PATCH bpf-next v5 2/4] arm64: perf: Don't report the caller twice in caller-regs callchains
Date: Tue, 22 Dec 2026 12:42:04 -0800
Message-ID: <20261222204206.847953-3-andrii@kernel.org>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261222204206.847953-1-andrii@kernel.org>
References: <20261222204206.847953-1-andrii@kernel.org>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

perf_arch_fetch_caller_regs() sets regs->pc to the return address of
the function it is used in (CALLER_ADDR0) and points regs->regs[29] at
that function's own frame record, whose saved LR is that same return
address. The arm64 unwinder reports regs->pc and then unwinds from the
frame record at x29, so the caller shows up twice at the top of every
kernel callchain built from perf_fetch_caller_regs(): tracepoint
events, software events emitted by __perf_sw_event_sched()
(context-switches, cgroup-switches, cpu-migrations), and
bpf_get_stack() and bpf_get_stackid() in tracepoint, raw tracepoint,
tp_btf and fentry/fexit programs. E.g., for a tracepoint program
attached to sched_process_fork:

  __traceiter_sched_process_fork+0x44
  __traceiter_sched_process_fork+0x44
  kernel_clone+0x250
  ...

Use __builtin_frame_address(1), the frame record of the function that
regs->pc points into, so that pc and x29 describe the same frame.
kunwind_init_from_caller() does the same, and commit c607ab4f916d
("arm64: stacktrace: don't trace arch_stack_walk()") notes that
__builtin_frame_address(1) is safe on arm64.

x86 had the same duplicate entry, fixed by commit 6d08340d1e35
("Revert "perf/x86: Always store regs->ip in perf_callchain_kernel()"").

Fixes: 5b09a094f2fb ("arm64: perf: Fix callchain parse error with kernel tracepoint events")
Signed-off-by: Andrii Nakryiko <andrii@kernel.org>
---
 arch/arm64/include/asm/perf_event.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/include/asm/perf_event.h b/arch/arm64/include/asm/perf_event.h
index ee45b4e77347..13efb46f0fe8 100644
--- a/arch/arm64/include/asm/perf_event.h
+++ b/arch/arm64/include/asm/perf_event.h
@@ -15,7 +15,7 @@
 
 #define perf_arch_fetch_caller_regs(regs, __ip) { \
 	(regs)->pc = (__ip);    \
-	(regs)->regs[29] = (unsigned long) __builtin_frame_address(0); \
+	(regs)->regs[29] = (unsigned long) __builtin_frame_address(1); \
 	(regs)->sp = current_stack_pointer; \
 	(regs)->pstate = PSR_MODE_EL1h;	\
 }
-- 
2.53.1-Meta

