Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797931994;
	b=boUxexMunI0Ul1yaxboN4SWA63cLf5bJAf1GocaW36C/qMNGEPZE83QAgsEmxQQopQnI
	 2RBwmE+V2kYJ9rf8tzsNvrRrqJImyoovWKZZ6Tw8fx1LMjCJGnsl0isdvM8Ca9BT/TnH5
	 2fybePJg/r3qlxKxTCpboFk4nM/WBjOMzUMVVzmbYiNZojdrapcFF4vNFCZlHK8DqXabJ
	 6f2xXqYzPY2BoBrBwq1j6ZxHPEEMMrJRUeb/kIO8z1DozeFtT8D2BehLcPnXWjIZ13Vtj
	 FoCRodxs/3kxJj0KqcdFhXOpKHX+iYPsT06s4ZzBAqWLIvUBBUd+dx9+er1XfctyPCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797931994;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=11CKX4rxn8M+1irtfgmBxArLqCntWeZt4mw0+zTJ4Qo=;
	b=Moja2SCpK7BZyLnGFC7mW7wW6mhfQfrXStS/ZPCYrIWtZ23tC74cflxdhsU/QiER9vNg
	 u1o+wuy4dRGuHfVAtw/cPHZFLqZqISWWOCaXUP0IvejPfSEDIZspldcQhzZSS4cE0aY/o
	 Sno9uZFhNw76oXgYaGdfatdgLX7ZSDDmEISMfounlhe8lEzuNLZt+1UgoYamI1PwisdW6
	 t/eFnbaP7hnPTaYnFg1dmN08fzIVAuMtZlY2lipLbIaDCaixt1ILBKSbkmCA+v7uAX//O
	 fK65yorf25ws45biPmaryqb9HUczinSoZmvx0Y1jOh96OaA0vppbeLBghEMZHdgCBOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=l8MH8UGi;
	arc=none smtp.remote-ip=95.215.58.56
Received: from mta1.migadu.com (out-56.mta1.migadu.com [95.215.58.56])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D502B606A31A
	for <linux-perf-users@vger.kernel.org>; Tue, 22 Dec 2026 09:33:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D502B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=l8MH8UGi
X-Envelope-To: linux-perf-users@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=cy7jYCEKtsUn1MvdnNcDlXsZd5FJ5dHeGYKGXGlvyUI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797931992; v=1; x=1798536792;
 b=l8MH8UGiow3aNjntzqAJO7MwJA6bo+BqOJB4MXqhWHydu0kgoWjymwrty0VBQEJFH8YlkJpI
 GFgtt7HXJzZyW6yxEiYHacPjBt6zSTJDEdycrQV0PCmPaAg+njAsyCGRo7bpAc4xoTfxia+iLKb
 iREPEY3aq2wZTeCLccDVByn0=
X-Envelope-To: linux-perf-users@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 914b7cdd06ef1733;
	Tue, 22 Dec 2026 09:33:11 +0000
X-Mizu-Trace-ID: 914b7cdd06ef1733
X-Migadu-Flow: FLOW_OUT
From: Atish Patra <atish.patra@linux.dev>
Date: Tue, 22 Dec 2026 01:32:59 -0800
Subject: [PATCH 3/7] drivers/perf: riscv: Reject raw event codes wider than
 hpmevent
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
Message-Id: <20261222-riscv-pmu-cdeleg-fixes-v1-3-180055bed085@meta.com>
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

With counter delegation, raw event code bits 56-62, and bits above 31 on
RV32 without Sscofpmf, never reach hpmevent, so the counter counts a
different event. Reject such codes with -EINVAL.

Fixes: 5d0ace07b6ab ("RISC-V: perf: Implement supervisor counter delegation support")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/r/sashiko-outbox-263201@kernel.org
Signed-off-by: Atish Patra <atish.patra@linux.dev>
---
 drivers/perf/riscv_pmu_sbi.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index ff332a6394410..4bc8329954f31 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -943,6 +943,7 @@ static int rvpmu_cdeleg_event_map(struct perf_event *event, u64 *econfig)
 {
 	u32 type = event->attr.type;
 	u64 config = event->attr.config;
+	u64 raw_mask;
 	int ret = 0;
 
 	/*
@@ -985,7 +986,13 @@ static int rvpmu_cdeleg_event_map(struct perf_event *event, u64 *econfig)
 		 */
 		if (event->attr.config2 & ~GENMASK_ULL(31, 0))
 			return -EINVAL;
-		*econfig = config & RISCV_PMU_DELEG_RAW_EVENT_MASK;
+		raw_mask = RISCV_PMU_DELEG_RAW_EVENT_MASK;
+		/* RV32 has no hpmeventh without Sscofpmf */
+		if (IS_ENABLED(CONFIG_32BIT) && !riscv_isa_extension_available(NULL, SSCOFPMF))
+			raw_mask = GENMASK_ULL(31, 0);
+		if (config & ~raw_mask)
+			return -EINVAL;
+		*econfig = config;
 		break;
 	default:
 		ret = -ENOENT;

-- 
2.53.1-Meta

