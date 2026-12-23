Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798007578;
	b=2cPTfjJLFTBHQngjw6e6GPSmbf+jVExfTy1i/WtV7X7FiNbb2R3gL0Xe8FuIB7OWiWbK
	 bmJyVu3gCHHZ/yco0SK2C9qMG7F8SKj8hm/4xNKNRI2JqNBzPYg7yciSesHtzNuwqOS4p
	 oMmjLvI4kmp5pydeVSODk814wwU0ZYDDVjalPbmrChcSQ/ye5fRT12+YbIbRrAJwSq1Vf
	 Rz6b2AsOoxDXIuuajYn5rK0f4iBFcn7qbZl36nAkOsDxeY7UGiCnd5d15BnxU9r94eNF+
	 vwMxMozZ8fJ6Y6wDeXn6YAh1W1B/S0jNkxX2IW1HCQVu3b7IZnPDKo3ii9GrS+Sh4Rw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798007578;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=h39F+vsT4jANbRX2NoqAB3eH/tuPtQg8GOLyR+fO75w=;
	b=drmRAaktOF/SOb59x6KWCvFpwsV+srectEdD0Hy8VVtru90G4QfOuczuloelUxOOEKhy
	 +77yVPEfztHgcsdsfkV/sfR412ZA5vchxkG1pSM8DXGZaqDkOSPI71o2INRIfP+9HAPi3
	 p73HRUdR/gTdh7GNX57gBxVAT/OKfjTU0NI27grrQFLOf4CWgtSayE6o3wln/eF2F9KP5
	 JgzqrjGfs0kx74DcENeMvSs36E1G7j1Cw+YPW0PcB1y6amp/AD4FzEU1doiDXit748loE
	 erPqZNiK4NmtGfnWUWGnY9KOVPAXkFjmZ7GO5+CZmweCN372u0VrvoYEotJcWfdymRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c47xF6+9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15C57606A31A;
	Wed, 23 Dec 2026 06:32:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c47xF6+9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798007577;
	b=bijjB7D96291vlrTaQNvsjyWr3pAbpDma8+EUy9+PYFoKD03bj0yQEuuQgqeJnvtO9da
	 f1DDr9zeTowCZL8kfU6VO1fzjpv6czPv/7cii7DqD+Ho+uWE5LyUOOVVVEp0c8ki5s37r
	 UZHDuf5BoEDl8VgnHpXFOkIjcVqZV68xh/1WJYmWQXp2Hvna4j5OmNQRLpKRuVeruinM6
	 HEaDT4mhAm57XnTD82lNRGRXS3XY+fq4ekre2KPGwa/fIf2EqHkSyO8k2fwcfGT3ro6x+
	 H13jAyEt0DCew44lfsD3tzlMZJughstyGTgBTgkRwVUDpp2IHhTTEbiKbapDdaLUD7A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798007577;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=h39F+vsT4jANbRX2NoqAB3eH/tuPtQg8GOLyR+fO75w=;
	b=j4S0rD63P2TzFxjcsM8rlPQzq8pUc9Zly31f3BXYBVMG8BkgDf/or5eSca28A86vz6kj
	 t9X7DJ1ZWY0XFHd4rnVpr/rzeZY9rDnkkgZwqughqGO7KlCRODrYppS3yDr/3cibOq/7g
	 IrAoO+0fzyIDF/9vB17VDj4x9UyFeIV7bYfRgvA4nu4oQ0HHsst8VgfF1KS745nbHPf9f
	 XW/pQK+t2+Y/jIlpRDNGkesm9zewKr6Ij6e53VrFrzsbwhoBWkUgmJ4zjYakvzUOEEz2k
	 OINVTAF+qaWQiPjBvjQjaJ/XrB+vYpznYUkcpbWU6Nkuely2siJk12aHIFlCJ4Rm3HA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 322171F000D9;
	Wed, 23 Dec 2026 06:32:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798007577;
	bh=h39F+vsT4jANbRX2NoqAB3eH/tuPtQg8GOLyR+fO75w=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=c47xF6+9yhjhQlLHbIOFclH5aRv2ASLjWhCQ0qmqOLpNz1KLgJm7z/Q3Lx7jdLi/o
	 rVxSfNczl1pkVwAUPdvCXm+MfgD6MlnvA42cdlv/aKJ3V4BWDu+RlLmAHfK9QI1T/J
	 UBcWBMgSb6+AGds9DnwxnlpfHzRVSbjCu6i4x2/4ARaO4/atzDcKXgxMyTTAb4ifoM
	 pwctiVBfNbvnd5xSh9CejJ+asWb+4NElG23HCFiu1l/xuW524cWx7dmEK299uAEYSY
	 nS5gZ6g5RPPlfgqbpkvEeWtB4NNzQH/bJts/t+zQwxSTLFgI8FNvOSt/A0Akzc9FLp
	 1j6q+Q+tR5J7w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 82E2356E20;
	Wed, 23 Dec 2026 06:32:56 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Wed, 23 Dec 2026 00:32:57 -0600
Subject: [PATCH] perf regs: Skip x86 SDT register names that fill new_reg[]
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
Message-Id: <20261223-kbug-l2415-v1-1-44eb93b3345c@illinois.edu>
X-B4-Tracking: v=1; b=H4sIABhrK2sC/yXMQQ5AMBBA0avIrDXRoRKuIhZtDQZBWkQi7q5Yv
 sX/F3hyTB7K6AJHB3te5gAZR2B7PXckuAkGTDCXiKkYzd6JCTOphExzZVutDOkCQrA6avn8ZlX
 92+9mILu9B7jvB3q3PeduAAAA
X-Change-ID: 20261223-kbug-l2415-1365cfa5bea9
To: Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, linux-perf-users@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798007576; l=1800;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=rmj2HMt4SGDQZfNnoPU+I0whZvf3ii9KxlM/elZAEt8=;
 b=SH5arU9E16jOK/PJE1gDhimeZaevkBF5ZWLzAG0FmwLcjLn7tuZv0FNYl7AqBPASzwCaEEN0S
 WnbGvry+NUWCf72DcCNuNZQkJwCcdpU8+pEAPV4fKD9GP1+D45JIsP6
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

__perf_sdt_arg_parse_op_x86() only skips register names longer than
SDT_REG_NAME_SIZE, so a 6-character name such as %xmm10 fills
new_reg[] without a terminating NUL and strlen(new_reg) reads past
the array. Skip names of SDT_REG_NAME_SIZE characters as well.

Found by a static analysis tool.

Fixes: d451a205da29 ("perf/sdt/x86: Move OP parser to tools/perf/arch/x86/")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested: util/perf-regs-arch/perf_regs_x86.o (make -C tools/perf).
- The parser built stand-alone with -fsanitize=address reports a stack
  over-read for "%xmm10" before the change and skips it after.
- checkpatch.pl --strict: no errors or warnings.
---
 tools/perf/util/perf-regs-arch/perf_regs_x86.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/perf/util/perf-regs-arch/perf_regs_x86.c b/tools/perf/util/perf-regs-arch/perf_regs_x86.c
index ef68db9d03d9..31d721e4642c 100644
--- a/tools/perf/util/perf-regs-arch/perf_regs_x86.c
+++ b/tools/perf/util/perf-regs-arch/perf_regs_x86.c
@@ -185,7 +185,7 @@ int __perf_sdt_arg_parse_op_x86(char *old_op, char **new_op)
 	 */
 	if (strchr(old_op, ',') || strchr(old_op, '$') ||
 	    regexec(&sdt_op_regex, old_op, 6, rm, 0)   ||
-	    rm[4].rm_eo - rm[4].rm_so > SDT_REG_NAME_SIZE) {
+	    rm[4].rm_eo - rm[4].rm_so >= SDT_REG_NAME_SIZE) {
 		pr_debug4("Skipping unsupported SDT argument: %s\n", old_op);
 		return SDT_ARG_SKIP;
 	}

---
base-commit: 58208ad9ac223d528fb595e3136d9ad65a128569
change-id: 20261223-kbug-l2415-1365cfa5bea9

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


