Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798490081;
	b=zUoI2sUbHjCwgVoX1VAc3XLZCpHg3oLYzdS36DiQRfP9VsxOnwPjNqmevwxW1mmICt6U
	 O3nnOgLOZYt0PkEB1CGUJ/lUpNLgrxefJ1Mo4AmuzAtRZ50NA4TAEwunq7uRK4ZCnE/EK
	 O/IgvuyMzUmavsMRbZLF7z6pjwH3Hc5HSMZz9uuRoqh3/mkUJMaqr6/9WV++l7WzkbAhB
	 Qnkgbx9nLx55hAvN7AE41McjVTRTlIlmPIAB8X5WUEptigE9PR5nP6gukFGicM04rUKEN
	 NmrCrTiaEq3mRh0jFTsuZXChAsbSpDjSFQrQv4/6F/JTHsqPhz2L2hEBOJ/rdHgDSGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798490081;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=ylT6t7aTf6jZ5msaCcVDZe0leABTqYAVakalQ2mhHV8=;
	b=A1FTWVeDYYhFXPqruwq8wa759U8Bdby3ULVZmKXyGcSwJUnixFHZpZGVdtfZaR5CmjBe
	 oF7GcGT2m4oW1gVKF3PT4khnRqYO4NA0+zH11V4tdI03C1oi4BKtLaALgn8Q8GvQ4V4sl
	 hDArnHsgHSlPxWK+29rJRbM1H7hLTRF7H9AnaHYP6wSgqHOQ1doPJbovzGNpeJSUryGQv
	 qnW11jqwGexujUpE+4IgeWj04e9HxUQHvwVVvyJ/hxTd0wsPq2zbMyeI4FpBYJDHNQR8q
	 HZFJ2Yv+dqgyf44d3DeThw3nZH5YJOAY4B3C0qYyCAW/ndOBnPTz0XmKkL8de2933pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=a+jIvtM3;
	arc=none smtp.remote-ip=95.215.58.138
Received: from out-138.mta1.migadu.com (out-138.mta1.migadu.com [95.215.58.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FA41606A31F
	for <linux-perf-users@vger.kernel.org>; Mon, 28 Dec 2026 20:34:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FA41606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=a+jIvtM3
X-Envelope-To: linux-perf-users@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=jlV8VYHOgOC1Iv6C+Rrs0ySvUcY0fQgMKY4ZpptYzUw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798490078; v=1; x=1799094878;
 b=a+jIvtM30rDfn4TKsM5cy5efL8iGgIUUPZqYqbsVsXY76ci6eUa3qVpk8Ac1Sow9+nJcvGnw
 +3l+bEY7oyUXayVIThOMeZGLmfMch82Nx6diuJrk7pEBwSU2ntv6rtdOjUHK1sgLxvA3Y6pJnQd
 Pkc3lam95YpdvybABo7b9LoE=
X-Envelope-To: linux-perf-users@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 70511fd9e27be7e6;
	Mon, 28 Dec 2026 20:34:38 +0000
X-Mizu-Trace-ID: 70511fd9e27be7e6
X-Migadu-Flow: FLOW_OUT
From: Atish Patra <atish.patra@linux.dev>
Date: Mon, 28 Dec 2026 12:34:20 -0800
Subject: [PATCH v2 5/8] drivers/perf: riscv: Fix counter state inherited
 across kexec/kdump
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
Message-Id: <20261228-riscv-pmu-cdeleg-fixes-v2-5-b89216655b07@meta.com>
References: <20261228-riscv-pmu-cdeleg-fixes-v2-0-b89216655b07@meta.com>
In-Reply-To: <20261228-riscv-pmu-cdeleg-fixes-v2-0-b89216655b07@meta.com>
To: Atish Patra <atish.patra@linux.dev>, Anup Patel <anup@brainfault.org>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Charlie Jenkins <thecharlesjenkins@gmail.com>
Cc: linux-riscv@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Atish Patra <atishp@meta.com>, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.13.0

After kexec, delegated counters may still be running and firmware
counters still mapped by the previous kernel. Since the width probe runs
after scountinhibit is restored, it may read a bogus value.

Probe the widths before restoring scountinhibit, with IRQs off so the
whole probe stays on one hart, and drop any counter from cmask whose
probed width is zero. Pass SBI_PMU_STOP_FLAG_RESET when stopping
firmware counters in rvpmu_starting_cpu() so SBI firmware clears any
stale event-to-counter mappings left by the previous kernel.

Fixes: 5d0ace07b6ab ("RISC-V: perf: Implement supervisor counter delegation support")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/r/sashiko-outbox-263201@kernel.org
Signed-off-by: Atish Patra <atish.patra@linux.dev>
---
 drivers/perf/riscv_pmu_sbi.c | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index c276653fcbc21..f66fe9af69620 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -1582,15 +1582,19 @@ static int rvpmu_deleg_find_ctrs(void)
 {
 	int i, num_hw_ctr = 0;
 	union sbi_pmu_ctr_info cinfo;
-	unsigned long scountinhibit_old = 0;
+	unsigned long scountinhibit_old, flags;
+
+	/*
+	 * Probe on this hart with all counters inhibited: a counter left
+	 * running, e.g. across kexec, would skew its width probe.
+	 */
+	local_irq_save(flags);
 
 	/* Do a WARL write/read to detect which hpmcounters have been delegated */
 	scountinhibit_old = csr_read(CSR_SCOUNTINHIBIT);
 	csr_write(CSR_SCOUNTINHIBIT, -1);
 	cmask[0] = csr_read(CSR_SCOUNTINHIBIT);
 
-	csr_write(CSR_SCOUNTINHIBIT, scountinhibit_old);
-
 	for_each_set_bit(i, cmask, RISCV_MAX_HW_COUNTERS) {
 		if (unlikely(i == 1))
 			continue; /* This should never happen as TM is read only */
@@ -1606,10 +1610,19 @@ static int rvpmu_deleg_find_ctrs(void)
 		else
 			cinfo.width = get_deleg_hw_ctr_width(i);
 
+		/* Not a usable counter if at most bit 0 reads back */
+		if (!cinfo.width) {
+			__clear_bit(i, cmask);
+			continue;
+		}
+
 		num_hw_ctr++;
 		pmu_ctr_list[i].value = cinfo.value;
 	}
 
+	csr_write(CSR_SCOUNTINHIBIT, scountinhibit_old);
+	local_irq_restore(flags);
+
 	return num_hw_ctr;
 }
 
@@ -1918,7 +1931,8 @@ static int rvpmu_starting_cpu(unsigned int cpu, struct hlist_node *node)
 				if (!firmware_cmask[i])
 					continue;
 				sbi_ecall(SBI_EXT_PMU, SBI_EXT_PMU_COUNTER_STOP,
-					  i * BITS_PER_LONG, firmware_cmask[i], 0);
+					  i * BITS_PER_LONG, firmware_cmask[i],
+					  SBI_PMU_STOP_FLAG_RESET);
 			}
 		}
 	} else {

-- 
2.53.1-Meta

