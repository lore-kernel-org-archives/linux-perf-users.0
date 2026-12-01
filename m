Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796166169;
	b=F5glyiX5EC7BNMyTZse3KEk/Sp+1gLbIN0eALHQsEeF6ZImC5UOLzwwv/I7+bhV1DDbw
	 WH8LIwA0yXSupGLpnt7Xnsss5mtVFOwpErVDaFa/zW5o2+Z95wuN3wgqQph6WC0CoMf61
	 50sptLjViJfFc9Ce3pTTDNr9V52wPq1qsSRSt5+toQD0JcaWu8uyPRDN9W1klh71LE6Dk
	 gyxknmAR3+4grvMLagb2cqvnTeqYz2/keF13hHbykVsW4/jCAIDwE2k+T/S3JaY8qQK9g
	 UryQjKVEhqkJSQuQwmAqWxIXVOOEjvI3sih/weSELQwpwGSdYRx8gUdI34yCDbIQCdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796166169;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ajQzGSjwkflIIiRw2nzsVwJbAJTO/Fz3+j0NeNtDaGw=;
	b=3Oau7KxGkxvNtIriE0xY0CFxjq1tA4i6nbXlFaTZ1HKiifIw8jccRVd+Ac+/zmH3L2sL
	 kKETD++nqWCunhlAZvAtcwGyiRHlHFdf97irnVXbz4WXB4z4AoLlAaAflMnyrXCaI1tSU
	 rOdOWm/jpN8lhRTv3jvyXOKAFS23QgfIukik3mqj9w2CWRil0hExmcYP9tKrwkbb4RsjS
	 jT4xZY4pBEVkgT/S4SaEL3KifEYt/XDOlfR31JRjKC/OFC73I7ddRkiMZiFkBUwAj1Ndu
	 t4Kf9QOei5mzZN/7sWYwql9hnWu2/LFrGJIOn3JyX/nLx++I7jBA6J2WseoX9XGTDRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NtMpqMLY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE7FB606A320;
	Tue,  1 Dec 2026 23:02:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NtMpqMLY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 472911F000C1;
	Tue,  1 Dec 2026 23:02:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796166169;
	bh=ajQzGSjwkflIIiRw2nzsVwJbAJTO/Fz3+j0NeNtDaGw=;
	h=From:To:Cc:Subject:Date;
	b=NtMpqMLYgjZjfPaNo4Bc1ZHVr3MN3IgRwQK4EonkXntc/U+w1lum3d4bgy/yOHU+l
	 M5lJtXuzmnSm6ymN/79Fi4gjiN7Xcuz2N9mmR4Op+7ipPpCSCgBL/4knlUM4rAzUny
	 HlwQsPV693OeFQMtJUMfjZuGXbj2BTH39HtE35Cf+BT8Z/ab7BpKPDtf3f85RXaetY
	 B1OozKwatGsO/R08fcLvQ5LRpvyTteYDod+jSfq2EyliRBc8hTyXGeOB1Lgssg6cP3
	 XYea1l/JcQkSnGo0ZqFDa8dy4hNoQnLE6QauFoaM6VRbLaXuRZDkJV4IflUJCBe5xH
	 dU1z56DDTagTg==
From: Andrii Nakryiko <andrii@kernel.org>
To: bpf@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	linux-perf-users@vger.kernel.org,
	peterz@infradead.org,
	jolsa@kernel.org,
	rostedt@goodmis.org,
	Andrii Nakryiko <andrii@kernel.org>
Subject: [PATCH bpf-next v3 0/3] Fix duplicate caller frame in arm64 stack traces
Date: Tue,  1 Dec 2026 15:02:44 -0800
Message-ID: <20261201230247.73877-1-andrii@kernel.org>
X-Mailer: git-send-email 2.53.1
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

On arm64 the caller is reported twice when the kernel builds a callchain for
the current task from regs filled by perf_fetch_caller_regs(), instead of regs
saved by a real exception. There was a similar problem on x86-64, but it was
since fixed. Now it's time for arm64.

Patch 1 has the fix, patches 2-3 add BPF selftests for this.

I'm targeting bpf-next because of BPF selftests and to have BPF CI test
everything. Patch 1 doesn't have to go through bpf-next, but it's simple enough,
so if arm64 folks are ok with that, please ack and then we'll land everything
in one go into bpf-next.

v2->v3:
  - skip the duplicate leaf for PSR_MODE_EL1t regs in kunwind_stack_walk()
    by stepping to the frame record at x29, instead of dropping it in
    perf_callchain_kernel(); perf_callchain.c is not changed anymore (Alexei);
  - patch 3 commit message adjusted accordingly.

v1->v2:
  - keep __builtin_frame_address(0) in perf_arch_fetch_caller_regs(), mark
    these regs with PSR_MODE_EL1t instead, and have perf_callchain_kernel()
    skip the duplicate leaf regs->pc for them, like x86 does with
    perf_hw_regs() (Will);

v2: https://lore.kernel.org/bpf/20261119000112.2377949-1-andrii@kernel.org/
v1: https://lore.kernel.org/bpf/20261114001846.873499-1-andrii@kernel.org/

Andrii Nakryiko (3):
  arm64: perf: Don't report the caller twice in caller-regs callchains
  selftests/bpf: Add stacktrace_ips test for tracepoint
  selftests/bpf: Run stacktrace_ips raw_tp, tp and fentry tests on arm64

 arch/arm64/include/asm/perf_event.h           |  3 +-
 arch/arm64/kernel/stacktrace.c                |  6 ++
 .../selftests/bpf/prog_tests/stacktrace_ips.c | 67 ++++++++++++++++++-
 .../selftests/bpf/progs/stacktrace_ips.c      | 18 ++++-
 4 files changed, 88 insertions(+), 6 deletions(-)

-- 
2.53.1-Meta

