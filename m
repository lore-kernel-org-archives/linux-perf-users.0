Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710367;
	b=lriQSKwyiLBm7NddCB7G2wGYrgG8uxbkC+/wQoj30zq9p484l73xIjgX+mizWszzUD1l
	 rYa4ncA709veVUa/WPluTCvBA7HcUohyOTwfqhgJj8I08WvptsGB/EZPSUqTcxEuIDPB8
	 IqRgu7gckk5Fub1iYQyUd+TKCrnZj+G0ze4t4ii9UNWdS0dJsOX8I45wlADP+EXXuNKaD
	 zWUTJ+tnATxUXNZTAmmbOZyq8uj1pZKHIewBrshpxj1Pd4+yXQzyoKXRkw2HtyPB9XaRe
	 50ZltsKYRZ4D4fe6TWNNZzd1pFO9l+A7zy1UZadIYis2Jm9SqjkOQGDpwfwXEGiSe/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Z5U+ZtRXRRMKgyO6Dm2Y4L9vkEWnpgUTayvNxRSIOLI=;
	b=iEjCLYz5dC+IS4LOkmNr6q36FugMZEz7ftuWSHp7B3Rdd3230g43K6cncDeX7G22KfAD
	 /izOcPV+YebIRdDGuqJ+tvz76XukdXeYsjF/4BwpznL1JzYjekxFAUBXEsM4CBYR25QOK
	 PLyyveE2C+Qc0G+JWg7oaExV0zzi5imYfC+dD5EjzfbGA1G00W8QNJGSXce/NhAvAjKPq
	 xIGPgU/i9xxeErxn2kSxAq3/gzT3Mwqxv1Kd9STNzL4sL9pEouYP1R1P2R5Su52Uhsa3l
	 QYU+QZl06Xx07LXr/5KAic35wLIHgE7VJPN4wpI26J485alHSk25skMWyOktD+zTZsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=L6b2ybPo;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6236606A683
	for <linux-perf-users@vger.kernel.org>; Thu, 31 Dec 2026 09:46:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6236606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=L6b2ybPo
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38abd922fc3so12584018eec.0
        for <linux-perf-users@vger.kernel.org>; Thu, 31 Dec 2026 01:46:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798710366; x=1799315166; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z5U+ZtRXRRMKgyO6Dm2Y4L9vkEWnpgUTayvNxRSIOLI=;
        b=L6b2ybPo1U0LLu7P+hIVjZlMP3c6J2D+JdkzfFg5VGxXmp46fT5xOjlNtauATr9mtT
         SdhL30HZaZ6V7Swz7WCEu/et3SZZtfcvj00Rr5+fjElUHFSBxlUONZGJeBNV6Nu475nw
         IfwNOAryHnT+fSW/XAi3WVuCL836inGYCdroZAWvJmMjWun5RgAaMhb5gfGMAkEjjH/L
         E0CgxJIy+q8HYJVY+3CfCjJR/bUcjBUmM2uS/hw/AzAw+CmhV2ppFSF6ez8f33tUDWOW
         J7YYqWKhCj4/QvMgMa8uA5JipLfcuY6LG19SdSaoblkKh4akqg1gfXWZlbRMGk4p0eg+
         CL6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798710366; x=1799315166;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z5U+ZtRXRRMKgyO6Dm2Y4L9vkEWnpgUTayvNxRSIOLI=;
        b=Fhvo0Wf0j+T9rBRb0qGCd+A9h9JN1qMI4z81Whmm0pq2inHg0cFHvnilZRmGUOseiM
         fauRMFJtC4+S24wxO69e4s/FavZP/ORZCIR+0UzcnpvSzskII5OJCj7Q4715pWLeSQ+V
         V9j0K6d+4kXnXGZ7wGvsjkVQDirOp1CbkwU/3zrA1R/arHNDGF4hW5bsCCX+UZTm4NwJ
         0Nt5Bxa4/NMjk1eJbMf275RT7JSW31e2V1ZvAT5Y+vJpYoQ70JohYnuxBjc4SUsAeXYf
         91Lh9W5JWohr2h7XrqmeyPC5jlPLM4UZ9TT2X6odJt+jZ4yGyFFGSSCj1ha2JLV9MEw2
         3kTQ==
X-Forwarded-Encrypted: i=1; AL+hErGnKElXxrB44UfFIq13BMBLjhSVCeEgjF/Fy5BvF05Gx7iTy6VEYBDLwQLfxUib8FwQFTlw2trakMeQxUZkkS4O@vger.kernel.org
X-Gm-Message-State: AB4q+uEuZmJWiI4O16FDDv0gZW7Gz0wbcVa0lCBp4lBAsKy77n9lQ3cq
	ByfyrpiKij9/ERofDb1rDac9+4eK8Q/qhpcYBnkwHZ296nguKbDXKgKdNwHhYsxS0bk=
X-Gm-Gg: AZFdTZd3S1+uToofiKlzo96NRK8Q2y3HHj6rjCzQH7tkH9DZ7SlwxArG4y/CzJkqibq
	vklqmsrU/qwCV/7DuvXZLzu3Qd6OAbdcPisP0IusIG/ssp2IcPj+R1sgCKQ3WJQ0Je5D6cWGbL/
	IcGU3a19jj1IdPhVjxoJApu+QmqIqssE3lfE+MV6gVu3qgU8TvVeA1qEwRx9yRnQuZVEZ1WsB28
	sG7+UpZQmL9TmTysLJcFFwy5GN40IRWRv7hc/tuT74/QdjOjTaRphYdVPMDDLQMn+oNJh1frETh
	hF6F6qoNa9EEQbvKGIdL8sKkrPRgR5awq7ywN4cXclbQx+i3XIkUFBjKYC+u+xFYbK2wzr7R4Mw
	xzAmAVTiAHr913O7MV2rwv8WZFEAj7jxL0OcdR/VKeBn4DuGxoazluSek8tmHS0CbCxRz/J7wjL
	1/QsaESqiLJYhrq7UXdv6TfzAV74iG7OdOfIwOgzfGTucSKVqmtX2HQFXTrwHm2XZiKQl9NLrD5
	I7t5uSG+/UvEly0Xogpfd1zu3fI4whBjtsTiTKitwoQJ1gLYYFp70wUpT/9SP1IeyrU4KWmNDJA
	y6yS+Zalxx3RH6F3Eg9N3NGP+pOmEo7nSKgIeCYnneexnnyAQAawnHTmGY/Ay5Apf73VhIGphQc
	FJoCbFStbcRsJuByQkzdaKDnbYKY5TQ==
X-Received: by 2002:a05:7300:6c20:b0:38d:19f9:e12b with SMTP id 5a478bee46e88-38d19f9e2bbmr32980566eec.21.1798710365889;
        Thu, 31 Dec 2026 01:46:05 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm68901157eec.27.2026.12.31.01.46.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 01:46:05 -0800 (PST)
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
To: Atish Patra <atish.patra@linux.dev>,
	Anup Patel <anup@brainfault.org>
Cc: cuiyunhui@bytedance.com,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-riscv@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 4/7] drivers/perf: riscv: Track counters rearmed by overflow callbacks
Date: Thu, 31 Dec 2026 17:45:39 +0800
Message-ID: <20261231094534.8784-13-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261231094534.8784-9-zhangzhanpeng.jasper@bytedance.com>
References: <20261231094534.8784-9-zhangzhanpeng.jasper@bytedance.com>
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

kvm_riscv_pmu_overflow() calls ->start() before returning to the
overflow handler. With counter delegation, a second reload discards
counts accumulated since the callback. On the SBI path it issues
a redundant START, even if the first attempt failed.

riscv_pmu_start() clears PERF_HES_ARCH before attempting a restart.
Only clear PERF_HES_STOPPED for counters that still have the reload
marker. Exclude counters restarted by a callback from the final
reload. A stop request from perf still takes precedence.

Fixes: 16b0bde9a37c ("RISC-V: KVM: Add perf sampling support for guests")
Fixes: 5d0ace07b6ab ("RISC-V: perf: Implement supervisor counter delegation support")
Link: https://lore.kernel.org/r/sashiko-outbox-292538@kernel.org/
Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 drivers/perf/riscv_pmu_sbi.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index f377389b5a..d572f81a4e 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -1447,7 +1447,8 @@ static inline void rvpmu_sbi_start_ovf_ctrs_snapshot(struct cpu_hw_events *cpu_h
 	}
 }
 
-static void rvpmu_start_overflow_mask(struct riscv_pmu *pmu, u64 ctr_ovf_mask)
+static void rvpmu_start_overflow_mask(struct riscv_pmu *pmu, u64 ctr_ovf_mask,
+				      u64 restarted_ctrs)
 {
 	int idx = 0, i;
 	struct perf_event *event;
@@ -1457,7 +1458,7 @@ static void rvpmu_start_overflow_mask(struct riscv_pmu *pmu, u64 ctr_ovf_mask)
 	u64 ctrs_to_restart;
 
 	/* A later overflow can throttle a group member we already handled. */
-	ctrs_to_restart = rvpmu_get_running_ctr_mask(cpu_hw_evt);
+	ctrs_to_restart = rvpmu_get_running_ctr_mask(cpu_hw_evt) & ~restarted_ctrs;
 	ctr_ovf_mask &= ctrs_to_restart;
 
 	/* Delegated counters must not be re-armed from stale snapshot memory */
@@ -1510,6 +1511,7 @@ static irqreturn_t rvpmu_ovf_handler(int irq, void *dev)
 	struct perf_event *event;
 	u64 overflow;
 	u64 overflowed_ctrs = 0;
+	u64 restarted_ctrs = 0;
 	struct cpu_hw_events *cpu_hw_evt = dev;
 	u64 start_clock = sched_clock();
 	struct riscv_pmu_snapshot_data *sdata;
@@ -1602,15 +1604,22 @@ static irqreturn_t rvpmu_ovf_handler(int irq, void *dev)
 			continue;
 		}
 
+		/* KVM can call ->start() from its overflow callback. */
+		if (!(hw_evt->state & PERF_HES_STOPPED)) {
+			restarted_ctrs |= BIT_ULL(lidx);
+			continue;
+		}
+
 		/*
 		 * A sibling's overflow can trigger a group read or stop.
 		 * Keep UPTODATE set until we reload the counter from prev_count
 		 * so the old period is not counted twice.
 		 */
-		hw_evt->state &= ~(PERF_HES_STOPPED | PERF_HES_ARCH);
+		if (hw_evt->state & PERF_HES_ARCH)
+			hw_evt->state &= ~(PERF_HES_STOPPED | PERF_HES_ARCH);
 	}
 
-	rvpmu_start_overflow_mask(pmu, overflowed_ctrs);
+	rvpmu_start_overflow_mask(pmu, overflowed_ctrs, restarted_ctrs);
 	perf_sample_event_took(sched_clock() - start_clock);
 
 	return IRQ_HANDLED;
