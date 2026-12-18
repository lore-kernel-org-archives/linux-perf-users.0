Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797572573;
	b=lITP3agO3+5IYgFM6KAzzzQEj4zb4BEckTN56WZR+nCEpXPgsF+HwxTlAl2E5Sng/mcN
	 EO4EvKx6z7qB+aqRRBI5uj8+SrRamw4enmruYct/CqcRYvdBfxYCj63uaQD6Cn24ZwtrB
	 udc4bR5v08pRDqoisZxoquI/iYDlVqiWYebDE4COmXpc2t51CfkpSXTwZD0cEN+0DUPiv
	 XpgGC+Y/r5YwUKXARlch3/ZxP3iQGtZb+OFrFfLRxyf9dzkkij4haSorL3Vm/P0dHPqyE
	 mEeGQ42d1t9kMdVDnX4bj/QnGmzk60stL2WoGYcdCveB9buD5ZP+TJnHE0Vzpl2G2KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797572573;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NpmIApMZkYcYWCwl1oBixJUtFoIlBJSTwUrTg2PS8Qs=;
	b=X7HeEy+Dhsxrd3uUeDdy9WDZyJgABoa4rSFZkbR5jlfkjTqCzx86NO4Y15WpHlnGw+qZ
	 VPK/t5fZiNvj/D5dJJswwI3T5C0+NxLO+nVs9hXx2qF5Mdv9t006ZC65SrW39d2HE+Vzd
	 WdG5fD3pMAzZPiFPN5SsBx/59WJYyR9ij0V2sT2RgtpKnYBxux4cxOBszjUYtV5rIeE8B
	 w6/DKqhrQSz6pvD15KsCRHwmMDoRNFXZP99qcMKI6RzBs4XBwj1NDkzZ1LBVZ52HYVjkS
	 tOHI7jpnWWX0PWEXFCS1BZYSVnGX2cYHn3QlIDfWu0TwhAsGUFxoAbI+VrwNr5kj/XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=b2chjx6L;
	arc=none smtp.remote-ip=115.124.30.112
Received: from out30-112.freemail.mail.aliyun.com (out30-112.freemail.mail.aliyun.com [115.124.30.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2F80606A31D;
	Fri, 18 Dec 2026 05:42:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2F80606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=b2chjx6L
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797572568; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=NpmIApMZkYcYWCwl1oBixJUtFoIlBJSTwUrTg2PS8Qs=;
	b=b2chjx6L1tiYkbDI4fF+SFhozPniqBp7+d49fMMH4qpFE3RhbyasLFcBOO9WqcQxbEYNfSTxRvDYDMZYEqGjj/0raiCYnN2jeSVB5cazpasVTidZHM4lec0ZuPGPqAH/LNRs/jQ+8vyU9N+iTX1cRIcbgtH+N9rcFtQz/QvAwE0=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R121e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XHdZC0y_1797572559;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XHdZC0y_1797572559 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 18 Dec 2026 13:42:48 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: Besar Wicaksono <bwicaksono@nvidia.com>,
	Ilkka Koskinen <ilkka@os.amperecomputing.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] perf: nvidia: Preserve C2C counts after unstable reads
Date: Fri, 18 Dec 2026 13:42:36 +0800
Message-ID: <20261218054236.385999-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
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

read_reg64_hilohi() returns zero when the high-low-high sequence does
not stabilize. nv_c2c_pmu_event_update() treats that value as a valid
counter, stores it in prev_count and adds the unsigned delta from the
old value, which can permanently corrupt both states.

Return -EIO from the helper and pass the counter value through an output
parameter. Abort an aggregated read if any instance fails, and leave
prev_count and event->count unchanged on error. A later successful read
can then account from the last valid snapshot. The PMU disable path
still resets prev_count after the update attempt because the hardware
counters restart from zero, but it no longer adds a false delta.

Qoder, an AI coding assistant, helped analyze the state transitions,
develop this candidate, and draft the description. Build and source-model
checks are not runtime or hardware validation.

Fixes: 2f89b7f78c50 ("perf: add NVIDIA Tegra410 C2C PMU")
---
base-commit: d0d767939b4e8d581e6f4947b8b223282b99b8b1
 drivers/perf/nvidia_t410_c2c_pmu.c | 41 ++++++++++++++++--------
 1 file changed, 25 insertions(+), 16 deletions(-)

diff --git a/drivers/perf/nvidia_t410_c2c_pmu.c b/drivers/perf/nvidia_t410_c2c_pmu.c
index 1fc2adeb7195..601d65cb64ba 100644
--- a/drivers/perf/nvidia_t410_c2c_pmu.c
+++ b/drivers/perf/nvidia_t410_c2c_pmu.c
@@ -287,25 +287,25 @@ static int nv_c2c_pmu_event_init(struct perf_event *event)
 /*
  * Read 64-bit register as a pair of 32-bit registers using hi-lo-hi sequence.
  */
-static u64 read_reg64_hilohi(const void __iomem *addr, u32 max_poll_count)
+static int read_reg64_hilohi(const void __iomem *addr, u32 max_poll_count,
+			     u64 *val)
 {
 	u32 val_lo, val_hi;
-	u64 val;
 
 	/* Use high-low-high sequence to avoid tearing */
 	do {
 		if (max_poll_count-- == 0) {
 			pr_err("NV C2C PMU: timeout hi-low-high sequence\n");
-			return 0;
+			return -EIO;
 		}
 
 		val_hi = readl(addr + 4);
 		val_lo = readl(addr);
 	} while (val_hi != readl(addr + 4));
 
-	val = (((u64)val_hi << 32) | val_lo);
+	*val = (((u64)val_hi << 32) | val_lo);
 
-	return val;
+	return 0;
 }
 
 static void nv_c2c_pmu_check_status(struct nv_c2c_pmu *c2c_pmu, u32 instance)
@@ -333,13 +333,14 @@ static u32 nv_c2c_ctr_offset[C2C_NUM_EVENTS] = {
 	[C2C_EVENT_OUT_WR_REQ] = C2C_OUT_WR_REQ_CNTR,
 };
 
-static u64 nv_c2c_pmu_read_counter(struct perf_event *event)
+static int nv_c2c_pmu_read_counter(struct perf_event *event, u64 *count)
 {
 	u32 ctr_id, ctr_offset, filter_mask, filter_idx, inst_idx;
 	unsigned long *inst_mask;
 	DECLARE_BITMAP(filter_bitmap, C2C_NR_PEER_MAX);
 	struct nv_c2c_pmu *c2c_pmu = to_c2c_pmu(event->pmu);
-	u64 val = 0;
+	u64 val = 0, tmp;
+	int ret;
 
 	filter_mask = get_filter_mask(event);
 	bitmap_from_arr32(filter_bitmap, &filter_mask, c2c_pmu->nr_peer);
@@ -360,28 +361,36 @@ static u64 nv_c2c_pmu_read_counter(struct perf_event *event)
 			if (ctr_id == C2C_EVENT_CYCLES)
 				return read_reg64_hilohi(
 					c2c_pmu->base[inst_idx] + ctr_offset,
-					HILOHI_MAX_POLL);
+					HILOHI_MAX_POLL, count);
 
 			/*
 			 * For other events, sum up the counts from all instances.
 			 */
-			val += read_reg64_hilohi(
+			ret = read_reg64_hilohi(
 				c2c_pmu->base[inst_idx] + ctr_offset,
-				HILOHI_MAX_POLL);
+				HILOHI_MAX_POLL, &tmp);
+			if (ret)
+				return ret;
+
+			val += tmp;
 		}
 	}
 
-	return val;
+	*count = val;
+	return 0;
 }
 
 static void nv_c2c_pmu_event_update(struct perf_event *event)
 {
 	struct hw_perf_event *hwc = &event->hw;
 	u64 prev, now;
+	int ret;
 
 	do {
 		prev = local64_read(&hwc->prev_count);
-		now = nv_c2c_pmu_read_counter(event);
+		ret = nv_c2c_pmu_read_counter(event, &now);
+		if (ret)
+			return;
 	} while (local64_cmpxchg(&hwc->prev_count, prev, now) != prev);
 
 	local64_add(now - prev, &event->count);
