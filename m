Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258751;
	b=ZltFIIGl95K257fBRk6Z/+g5MIafy2OIKTZcUPeD5g5zlaaeM4iPdPqu4zqxyi3J6jPx
	 Gn2lCoA9aPlvZH+O4ktj3IsjtLaUQW3r0xLo05OmcQ5RtKs/Q29tvWHJuo65sfC1msR+6
	 2OG+7zgWb5SR+OrTsi2iL/GT84YJ+qgSKSF4G1bx5+f3b/h/G14uLUVPMW6OJtQVpQLmK
	 tDIsssJhzEHC3h+hcvZbVbKhhStTeYUHXqF7ZNfmrYJKIiErCvwM37k7mdIhcsDDI/Hem
	 E2aijhIHX/xOaljJt4+wDysEezcqX8URG8LX/o5UNwyxlyeMWgQbaDJV2XN7cXFwHfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258751;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LQkd60TQRmAJkmk5Uu86k561oPiq7BnwesoNhBkcdKA=;
	b=U9d+B86UO3RkbL0S7GMlVXzsBJdzo3bpAFYCKmyavPV5YqnLyG1ocUwPwh79v/hVxBV2
	 agydGpL87tkh+E33MDZ9/dH5QBrbg7hdtmCs7blAa/8qaEKbkPBKCohqIbHJjdRK/i76w
	 obs5YG3N+FDN7uE4l6Uaq/4upmmj70Wkhw5Puj56elCA4OhToHTRTirEYQBaI18/tRj2n
	 2msc6bx5rkXCA16FJs14eqGK53HuJAz13CMfdUx/F+qyeITaUiLhb6SFOsNBCmmoQyTeL
	 I+wfZ6TBRhkuIzFYeR0RuJgERO6Dz+roP07l6QrQ99mhRKnfk207jT8jzDn3/BTx/Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H65JX3HA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3867606A32E;
	Mon, 14 Dec 2026 14:32:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H65JX3HA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4ABF01F00936;
	Mon, 14 Dec 2026 14:32:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797258751;
	bh=LQkd60TQRmAJkmk5Uu86k561oPiq7BnwesoNhBkcdKA=;
	h=From:To:Cc:Subject:Date;
	b=H65JX3HAaPyWG3e6C535FWvlq1OX1eRbILuTk2Ip7HB7Z5xTdpDQHb9ykhAzyOOms
	 KyN7iRVz5VTXjVx0H4q5MT9s1Jo9/eFEcJLEvK7VPJ7sYL4ByZ51Z29eu2vur0lCVi
	 jXUHV+iajiABHTyMdJikk4wAzmzdhfBy5K/zp9s/alLe7DDb8c8BCpQTdvuPPzuFQi
	 idiwKn8i3AY+wDse+K6iCV/u0Zvw7/TwbMihWTTi++CflaIt0jwD7wDSvjZlPRBnGA
	 ws2bnWD7rYRm6zELB5oVn1R8rfLguaxgYoB6ggoBqPrmI3iOjf0KvGTvEK1oFHkP7Y
	 ALzHqH9t6c2dg==
From: Puranjay Mohan <puranjay@kernel.org>
To: Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: Puranjay Mohan <puranjay@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	James Clark <james.clark@linaro.org>,
	Kunal Pathak <kupathak@meta.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] perf: arm_brbe: Freeze on PMU overflow only when kernel branches are recorded
Date: Mon, 14 Dec 2026 06:32:14 -0800
Message-ID: <20261214143216.238361-1-puranjay@kernel.org>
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

BRBCR_ELx.FZP is set for every branch stack event, so the branch records
stop at the counter overflow, while the sampled IP and callchain are
taken when the interrupt is taken. Branches in between make the newest
branch record disagree with the callchain leaf.

The freeze keeps the overflow handler's branches out of the records,
which only matters when EL1/EL2 branches are recorded. With only EL0
recording enabled, neither the handler's branches nor the exception into
it and the return from it are recorded, since exception and exception
return records are only enabled together with kernel branches.

Set FZP only when the merged BRBCR value, which is shared by all events
on the CPU, enables EL1/EL2 recording. With FZP clear, BRBE is no longer
already paused when the interrupt handler calls brbe_disable(), but the
ISB in the PMCR write that follows it still orders the pause before the
records are read, so only the comment needs updating.

On a Neoverse V3AE system, with system-wide perf record -e br_retired:u
-j any,u --call-graph fp, llvm-profgen rejects 76% of the samples as
bogus traces with the freeze, and none without it.

Suggested-by: Kunal Pathak <kupathak@meta.com>
Signed-off-by: Puranjay Mohan <puranjay@kernel.org>
---
 drivers/perf/arm_brbe.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/perf/arm_brbe.c b/drivers/perf/arm_brbe.c
index 2ee0d8e0c5327..974707f05283c 100644
--- a/drivers/perf/arm_brbe.c
+++ b/drivers/perf/arm_brbe.c
@@ -376,7 +376,7 @@ static u64 branch_type_to_brbfcr(int branch_type)
  */
 static u64 branch_type_to_brbcr(int branch_type)
 {
-	u64 brbcr = BRBCR_ELx_FZP | BRBCR_ELx_DEFAULT_TS;
+	u64 brbcr = BRBCR_ELx_DEFAULT_TS;
 
 	if (branch_type & PERF_SAMPLE_BRANCH_USER)
 		brbcr |= BRBCR_ELx_E0BRE;
@@ -511,6 +511,10 @@ void brbe_enable(const struct arm_pmu *arm_pmu)
 		}
 	}
 
+	/* Freeze only if the overflow handler's branches can be recorded */
+	if (brbcr & BRBCR_ELx_ExBRE)
+		brbcr |= BRBCR_ELx_FZP;
+
 	/*
 	 * In VHE mode with MDCR_EL2.HPMN equal to PMCR_EL0.N, BRBCR_EL1.FZP
 	 * controls freezing the branch records on counter overflow rather than
@@ -536,8 +540,7 @@ void brbe_disable(void)
 {
 	/*
 	 * No need for synchronization here as synchronization in PMCR write
-	 * ensures ordering and in the interrupt handler this is a NOP as
-	 * we're already paused.
+	 * ensures ordering.
 	 */
 	write_sysreg_s(BRBFCR_EL1_PAUSED, SYS_BRBFCR_EL1);
 	write_sysreg_s(0, SYS_BRBCR_EL1);

base-commit: 1fb5bfd9ccd2b50ce6476f1a6a663342b9f36ce3
-- 
2.53.1-Meta

