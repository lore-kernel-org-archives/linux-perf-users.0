Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932001;
	b=2TRXwl0s39YhmWloAsgDeGdp+wqnF0hssekWEn7D/a19MaI1rkPp4csNhKzWjvU4Jqoi
	 nPafB4yiJNs4PsT5OUtVFKwsFVvqxvDwV+pXKofQPV8zoeGIyvgoriCtAfroIcqnHmqpW
	 zjbsLRp8C4VEb9BeZCKlzBEPDQhMWBD+RbXWDpdCjx/jytR66NIwWGDCxR5uHc+u468To
	 4bcmH9VCkGfvxoS99+Ps5rXsEV+Qna8xhixIbcMXFe3LujBksIwgF3C+l7ZLkneYTyq1X
	 uGXE70COe6NEFNEMBviKw5xPMvfg4WiJBtQmOIDv62YkbcC0cL2+YWP5K0zLSGdb5LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932001;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=5SrbzHCiZgL7WvIAx9xfr3X9DN1dc9CQ6tfijydDxtw=;
	b=ywrICzMlP97smoKSYG3nuH1TNk4RvjnhEqt16Ukc6TT5aJXcmLNlMJ1bJxgWnSy1efyB
	 kfpzfTT4xPKJCkbsCuHtu/GIiGSIl+bhdzGje6MQG5iGfrnfwHiIpM6CSFGrvFoEZ/Ig3
	 wRZmdOAKVwQ1grgsI/uSb5D4VjpcAHCfVmjUD3WyfbisRqg2S24R4CU31VWst3cyOLrSr
	 zQ991ByR+pdufyXEX7kGTe1e/TqZHTtDu8td0t4ADNjGOxBn3f3IL/3gE4xjcpBNiF8YF
	 yeyuojWw2GIQcPj+owlrS2NAAInRKP9hAqizyfIFHo0xCkDsKD43VbzAlrzuDsQeqSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bMIxeILa;
	arc=none smtp.remote-ip=91.218.175.75
Received: from mta0.migadu.com (out-75.mta0.migadu.com [91.218.175.75])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36991606A31A
	for <linux-perf-users@vger.kernel.org>; Tue, 22 Dec 2026 09:33:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36991606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bMIxeILa
X-Envelope-To: linux-perf-users@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=PKunENHnfVi4s20wv9els77ZY/c06+csnuTa8QnEJv0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797931999; v=1; x=1798536799;
 b=bMIxeILaG7/BB2SYDsE+vzZ0qQnRQEZ2f17f0ct64Lfp+sxsMJMc4NGm70ou8OYraEDO0Bib
 e9RLQz4nlmF1PdOy5i2C0bF4LiaZyaYiz75pNzEJf2w5WtinoRhYmALwFqVQmLUVzsMbsXm6b8m
 qxEnb9qt7dfQqDVw9t+mVvbo=
X-Envelope-To: linux-perf-users@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 768b48d09619901d;
	Tue, 22 Dec 2026 09:33:19 +0000
X-Mizu-Trace-ID: 768b48d09619901d
X-Migadu-Flow: FLOW_OUT
From: Atish Patra <atish.patra@linux.dev>
Date: Tue, 22 Dec 2026 01:33:01 -0800
Subject: [PATCH 5/7] drivers/perf: riscv: Reprogram delegated counters
 after suspend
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
Message-Id: <20261222-riscv-pmu-cdeleg-fixes-v1-5-180055bed085@meta.com>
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

On resume from non-retentive suspend, firmware clears delegated
mhpmevent selectors and filters, which may leave unused
counters running.

On CPU_PM_EXIT and CPU_PM_ENTER_FAILED, re-inhibit all delegated
counters and reprogram each active delegated event before restarting it.

Fixes: 5d0ace07b6ab ("RISC-V: perf: Implement supervisor counter delegation support")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/r/sashiko-outbox-263201@kernel.org
Signed-off-by: Atish Patra <atish.patra@linux.dev>
---
 drivers/perf/riscv_pmu_sbi.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index e97877b5c585d..7bde7190e8565 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -2029,6 +2029,14 @@ static int riscv_pm_pmu_notify(struct notifier_block *b, unsigned long cmd,
 	struct perf_event *event;
 	int idx;
 
+	/*
+	 * A non-retentive suspend loses the delegated counters' event selectors
+	 * and filters. So inhibit them all together at once here.
+	 */
+	if (riscv_pmu_cdeleg_available() &&
+	    (cmd == CPU_PM_EXIT || cmd == CPU_PM_ENTER_FAILED))
+		rvpmu_deleg_ctr_stop_mask(cmask[0]);
+
 	if (!enabled)
 		return NOTIFY_OK;
 
@@ -2049,6 +2057,9 @@ static int riscv_pm_pmu_notify(struct notifier_block *b, unsigned long cmd,
 			/*
 			 * Restore and enable the counter.
 			 */
+			if (rvpmu_is_deleg_event(event))
+				write_deleg_hpmevent(idx, event->hw.config,
+						     get_deleg_priv_filter_bits(event));
 			riscv_pmu_start(event, PERF_EF_RELOAD);
 			break;
 		default:

-- 
2.53.1-Meta

