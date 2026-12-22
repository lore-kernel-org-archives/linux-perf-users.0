Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.61
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797931997;
	b=QP9bcsrQGq3TkHzXZjd1h5hqMpmpRkU4jiYIFSkiWZ5/4msvZkl/EwLP27GZdq5Vs6kX
	 Gr8GEG5Ty9Vu2653mTSjfn0Rn4gGwMXRm1LleMafvu/H22+0eqrpx0qrWQ1jhtXVcpB7f
	 hnYcbCF0wN1u6VTYnezIJ/xM2ma7cdMcxM6CRmkzjvWcc3rAM0TJNUKuCcbUzf6z1T4Ab
	 c65CEDcC1vdlMK/zoGlFtxDqQqgCyWrgLiaHI/0P0TZO2quCqKFO6PafFeMFzC7Mh+vOc
	 bi90V0KhPlaib503+zHtB7r5zDyI/NMYhS2qPOq6GP2IUcrUadD7ULpbawNOlqIX93Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797931997;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=uh/tvRp7QXMtFh6+DFyX+1UnwJdYnAALCrldzbcG+EY=;
	b=RkSnX58HqnzrjlNua6RDsbQ4130Fc6pmhYbBZXFmrVDizyh1PE+yl8YfLFX4ggMPYz6I
	 NY/Ispsa96Eye4jeEZycu1M/z64b3B7aHPSEl3qX8k7blRd8GPkUmaHKfzCB340PDROzv
	 wtGrS8M3/7kGXgd6bHUe6lKxH9wEUsSusPbntDKV+1/03civfLFYuquvEx6/PaZOd+RcS
	 C2UV1k11jHUnvUtsj8Y90lx97J+VClwwxetFLxGhm9fs3evMnnM6+pq729pnUXk/IpfPI
	 eAqW49nr4IYW+1npNsWFHwLFqgn9fW4KyS0703KZo0LOFwxo6CgLxg48eRfjFB1TBLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=f4+kYFI0;
	arc=none smtp.remote-ip=95.215.58.61
Received: from mta1.migadu.com (out-61.mta1.migadu.com [95.215.58.61])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03470606A33B
	for <linux-perf-users@vger.kernel.org>; Tue, 22 Dec 2026 09:33:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03470606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=f4+kYFI0
X-Envelope-To: linux-perf-users@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=60yCNOV8Tehqq0+1k+AzcIdCbqHL0gbzU+hknzT7idM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797931995; v=1; x=1798536795;
 b=f4+kYFI0RK01F/ygMpc0j9/vwUGD1MQPtxNdHoVzn5ZEg2ewM4yqotUsRSs1IMtP0f0Y9T4Z
 1nnK5ztIILyzgGZNU3ID5RiPN2mbm7H75O0u791YSV73+BFl3LZ117CvEVegXwj3gF5AIcHRGVE
 L5Xp4whHIZur2MqoXnYlz5p4=
X-Envelope-To: linux-perf-users@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 45125891c32691a2;
	Tue, 22 Dec 2026 09:33:13 +0000
X-Mizu-Trace-ID: 45125891c32691a2
X-Migadu-Flow: FLOW_OUT
From: Atish Patra <atish.patra@linux.dev>
Date: Tue, 22 Dec 2026 01:33:00 -0800
Subject: [PATCH 4/7] drivers/perf: riscv: Fix counter state inherited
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
Message-Id: <20261222-riscv-pmu-cdeleg-fixes-v1-4-180055bed085@meta.com>
References: <20261222-riscv-pmu-cdeleg-fixes-v1-0-180055bed085@meta.com>
In-Reply-To: <20261222-riscv-pmu-cdeleg-fixes-v1-0-180055bed085@meta.com>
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
counters still mapped by the previous kernel. Since the
width probe runs after the scountinhibit is restored, it may get
a bogus value.

Probe the widths before restoring scountinhibit, with IRQs off so the
whole probe stays on one hart eliminating the reason for bogus value.
SBI_PMU_STOP_FLAG_RESET is needed at start for firmware so that it doesn't
use the mhpmevent value programmed by the older kernel.

Fixes: 5d0ace07b6ab ("RISC-V: perf: Implement supervisor counter delegation support")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/r/sashiko-outbox-263201@kernel.org
Signed-off-by: Atish Patra <atish.patra@linux.dev>
---
 drivers/perf/riscv_pmu_sbi.c | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index 4bc8329954f31..e97877b5c585d 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -1604,15 +1604,19 @@ static int rvpmu_deleg_find_ctrs(void)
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
@@ -1628,10 +1632,19 @@ static int rvpmu_deleg_find_ctrs(void)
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
 
@@ -1915,7 +1928,8 @@ static int rvpmu_starting_cpu(unsigned int cpu, struct hlist_node *node)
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

