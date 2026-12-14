Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797279651;
	b=CSwoRJNslCAmdyz8gIc5bMLBXcKEjX4e+FS2TbpGDLQC3pJjdA02va82ju1VbJoWG4Cd
	 zHIp2HJ26b7JDOBqlUAdMPRQBkSfWUKTTFHcx2BsinyNtPqenwD8BzrAcCjFqbRaAJ5jx
	 3zMn4Plp4SykcZabHwfmJ9ojstdTF6FLLGFwZTFEXqD4AZZr99sZ8gkqAco2o5WIqFYhy
	 TaP5h48O7h63Odno0q/tBfMkOTIunlbr1rMetfUS3ygsNZffFwEJpE2TeT0DRbnC4I7W2
	 Jrp9cATfBRTK8TRYZ7Ec0qaDrTOZJ53CoOytgGN6HF8sPQq2oxfaL8/k9BsuYBwKmfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797279651;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tGIDUK5Abowsh4MKNmYqISWBrC6UGCKWP7q+MzHH5Dc=;
	b=Wqvg2A9gZrMqxmarzSnroRsL6GXoT9XiInSHlnMV2dzZKIYgnhuOJ2upCWMlcqRghwng
	 Xgig0Pr015UzTaNRFv1qCAOsskdHZVJ6vtNNMU+KH+HxqRBAeYaaOfLmgfRnUeZtxNW9S
	 7W8jx3InhEllLzIAGdcTX2Nqb945Q6li99382bLQalcEaeGNulN+3jqlB/2GnvXj7NRKM
	 LTEpDVjy2Q/hOkHwAlM4D7TY8gNZYVRUqvbSH9tjcfywgd9l4zAUEll/VITdjsLTnT1iD
	 lFxaJpUrjtJvj1AZ3qkJ21MA4e3FJK0/RdKTy7hVQrCvbnqDRk/K0x5BmIRlSU1AYqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E3Wo0ueH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 754CE606A31D;
	Mon, 14 Dec 2026 20:20:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E3Wo0ueH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E2E31F00936;
	Mon, 14 Dec 2026 20:20:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797279651;
	bh=tGIDUK5Abowsh4MKNmYqISWBrC6UGCKWP7q+MzHH5Dc=;
	h=From:To:Cc:Subject:Date;
	b=E3Wo0ueHOpwGTFznn10wCVC0GypPZZcycw75X4rXs0mS8QSKhKgeZTd662afv95xW
	 rnrDzExZ0uMi2pW9kMz6EQup7W6iHwMkXQhnkTSmBJNfYdqaHn8ovCMhy7cBH9nVHW
	 OqIe2mZGxySneN4tTP54pXxiOKILKqACj8W6/ahltPQuEorJsyHdl9zGok4E2wJjbA
	 FxzFT//HceNhinWxGwApm4KSKRQ6RgwRj9yIlukakYjcNp6dCOgUoWjPwa+EMk5aSD
	 Od5zx7icAG/sNM9b7m+jzfv+hGgmBTr3v/++xPp2yaoHbfQWC1I7CNL0wI/8d4d84g
	 8hIzwxgMEscpQ==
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
Subject: [PATCH bpf-next v4 0/3] Fix duplicate caller frame in arm64 stack traces
Date: Mon, 14 Dec 2026 12:20:46 -0800
Message-ID: <20261214202049.2647021-1-andrii@kernel.org>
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

v3->v4:
  - v3 marked these regs with PSR_MODE_EL1t and skipped regs->pc in
    kunwind_stack_walk(), but PSR_MODE_EL1t has architectural significance
    and can't be used as a marker; as suggested [0], filter out the
    duplicate in perf_callchain_kernel() instead, by dropping the second
    entry reported by the unwinder if it is the same as regs->pc;

  [0] https://lore.kernel.org/bpf/ax7K9P47YsNEPQaO@willie-the-truck/

v2->v3:
  - skip the duplicate leaf for PSR_MODE_EL1t regs in kunwind_stack_walk()
    by stepping to the frame record at x29, instead of dropping it in
    perf_callchain_kernel(); perf_callchain.c is not changed anymore (Alexei);

v1->v2:
  - keep __builtin_frame_address(0) in perf_arch_fetch_caller_regs(), mark
    these regs with PSR_MODE_EL1t instead, and have perf_callchain_kernel()
    skip the duplicate leaf regs->pc for them, like x86 does with
    perf_hw_regs() (Will);

v3: https://lore.kernel.org/bpf/20261201230247.73877-1-andrii@kernel.org/
v2: https://lore.kernel.org/bpf/20261119000112.2377949-1-andrii@kernel.org/
v1: https://lore.kernel.org/bpf/20261114001846.873499-1-andrii@kernel.org/

Andrii Nakryiko (3):
  arm64: perf: Don't report the caller twice in caller-regs callchains
  selftests/bpf: Add stacktrace_ips test for tracepoint
  selftests/bpf: Run stacktrace_ips raw_tp, tp and fentry tests on arm64

 arch/arm64/kernel/perf_callchain.c            | 19 +++++-
 .../selftests/bpf/prog_tests/stacktrace_ips.c | 67 ++++++++++++++++++-
 .../selftests/bpf/progs/stacktrace_ips.c      | 18 ++++-
 3 files changed, 98 insertions(+), 6 deletions(-)

-- 
2.53.1-Meta

