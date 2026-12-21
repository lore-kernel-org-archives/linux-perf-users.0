Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854886;
	b=diBBM6Q4tZVExKTWGWTxVoge7UWWrB6flT0O8VIA07hTM4iJj0IXeckL2DpPGEoZy9xh
	 Ix/yc2OYSNtMt2DwzXk8pjxrhUnv3qiMSKmYzOrt+5uZqCrkgRu6+VXOoYGQVTp8gJDik
	 xNzqYlFFjcy4wTGfplSgZjBTc29wwXD2KHDjmLuUOWI8mSTp+KdUsR+0EV00t+QxD3v/u
	 GZqUZF9tIO2v+zEVikm9KZkh8XAAaAGSiJdxq64CbXgGghxL4mhfY4Rf23Aaq9Uok6UWf
	 U5i6m8EEG2tLSM3oc/sZqxuKjEFk9i1PYCZKNmt3P9ckMi3hyvs84viUPPHse+Po+ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854886;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dpgoPqAkmRYA2cXah/Pmt+hiGEDQxYI/mYnTHyUZi7k=;
	b=cbzp43Itjh2tQfUGDzDZspEhUZdhidIyEBBKhsrcxdqe6k9ANjZvzJVdisNjnRNo/UO8
	 HNoiBdXdeE8GZ0I97kGTcAS615+NdWmn1qjnM37OR90wRNwOr572K6xFVKwKspD1cmx00
	 KIQ1kFlXg09JNAcZnGsRBF3pRLcFfTLiYYZziJzBKsQ/9vHJTN81JI7/UcVHmhVulV8oH
	 8SNKZwalmCloDTspr5HLPOkRW5i1tiCy1Oo8bMV63fhgwsoJsJcYRngPeFaNjolHUnEE/
	 aYZwObdRbL4YNiaQl9sEq/B6L+bUu2fpqGPGdmqiBTHcB5NUa5WS0RreUekm+VAJhgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BHitAytl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CC68606A336;
	Mon, 21 Dec 2026 12:08:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BHitAytl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 136961F000D9;
	Mon, 21 Dec 2026 12:08:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797854886;
	bh=dpgoPqAkmRYA2cXah/Pmt+hiGEDQxYI/mYnTHyUZi7k=;
	h=From:To:Cc:Subject:Date;
	b=BHitAytlQvUf0BHq6CihZ428jm7gIko/SioMyMkt4hsQNbzL1266kVlpDWekGjM7+
	 4WJ3P5efrbuqo0BdrlIwfgkspBDI1YrKbdjC2f2llwCwo4xqfFNicAZmVwIKx7bCf9
	 +a7SoZG0FFSbLdAQzGK771uzk8HO3vJ629n2tv+DJzFP5PuHFG/2/GuXjkJ9gwhlIg
	 BQ3xFtfcwTEahsFo00cbuJWs1Yu6wogM4jA24ThHc66i4LwoIlEvZmJMG+9Hupqf4n
	 7ai6jIb/hq2DWpAYfQklQwtLCQqgQTl4EZPa9tAAqWR20+BJKbDS0QnupolMyTAaaG
	 FBTkElGCaSFSw==
From: Puranjay Mohan <puranjay@kernel.org>
To: Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: Puranjay Mohan <puranjay@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	James Clark <james.clark@linaro.org>,
	Leo Yan <leo.yan@arm.com>,
	Kunal Pathak <kupathak@meta.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] perf: arm_brbe: Freeze on PMU overflow only when kernel branches are recorded
Date: Mon, 21 Dec 2026 04:07:55 -0800
Message-ID: <20261221120756.2634760-1-puranjay@kernel.org>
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
on the CPU, enables EL1/EL2 recording. The driver already leaves
PMCR_EL0.FZO clear, so the counters keep counting after an overflow, and
with FZP clear BRBE keeps recording too. With FZP clear, BRBE is no
longer already paused when the interrupt handler calls brbe_disable(),
but the ISB in the PMCR write that follows it still orders the pause
before the records are read, so only the comment needs updating.

On a Neoverse V3AE system, with system-wide perf record -e br_retired:u
-j any,u --call-graph fp, llvm-profgen rejects 76% of the samples as
bogus traces with the freeze, and none without it.

Fixes: 58074a0fce66 ("perf: arm_pmuv3: Add support for the Branch Record Buffer Extension (BRBE)")
Suggested-by: Kunal Pathak <kupathak@meta.com>
Signed-off-by: Puranjay Mohan <puranjay@kernel.org>
---
v1: https://lore.kernel.org/all/20261214143216.238361-1-puranjay@kernel.org/
Changes in v2:
- Expand the comment on why FZP can be left clear (Leo, James)
- Mention in the commit message that PMCR_EL0.FZO is already left clear
  (Leo)
- Add a Fixes tag (Leo, Sashiko)

 drivers/perf/arm_brbe.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/drivers/perf/arm_brbe.c b/drivers/perf/arm_brbe.c
index 2ee0d8e0c5327..8f183b5d40faa 100644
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
@@ -511,6 +511,19 @@ void brbe_enable(const struct arm_pmu *arm_pmu)
 		}
 	}
 
+	/*
+	 * Set FZP when recording kernel branches to keep the overflow
+	 * handler's branches out of the buffer.
+	 *
+	 * For userspace only recording, leave FZP clear. The kernel is
+	 * a prohibited region for BRBE, so recording stops on IRQ entry
+	 * from EL0. This keeps the branch history consistent with the
+	 * sampled IP, which is taken later when the interrupt is handled,
+	 * not when the overflow happened.
+	 */
+	if (brbcr & BRBCR_ELx_ExBRE)
+		brbcr |= BRBCR_ELx_FZP;
+
 	/*
 	 * In VHE mode with MDCR_EL2.HPMN equal to PMCR_EL0.N, BRBCR_EL1.FZP
 	 * controls freezing the branch records on counter overflow rather than
@@ -536,8 +549,7 @@ void brbe_disable(void)
 {
 	/*
 	 * No need for synchronization here as synchronization in PMCR write
-	 * ensures ordering and in the interrupt handler this is a NOP as
-	 * we're already paused.
+	 * ensures ordering.
 	 */
 	write_sysreg_s(BRBFCR_EL1_PAUSED, SYS_BRBFCR_EL1);
 	write_sysreg_s(0, SYS_BRBCR_EL1);

base-commit: 22f4ef580801f4845fd5503d1a17d15f0baf251c
-- 
2.53.1-Meta

