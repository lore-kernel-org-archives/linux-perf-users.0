Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620144;
	b=3SFTo2oyWW6mfZ07cx23xJ5H98CLgnyRTuRLyZhCByej18lE0aDxw45ulCzgC2fMFzMb
	 zurBCw2QELYdrPvzGm+/FT/KGy9IAsEmfeZF24Dl9DJsi7LjVagOI0i8impBk+X+yzlkB
	 JCBEqZmqcHBzcskDO2VYv3PMQVAJ3SSfccWzfbWxH9FCIeTM6RezYbgcBAEAepOE9ZFNY
	 yIHsI/LhzAgfzy2EdBuZid65FETq6ZaXgDApFt/EFPqHiEn0VzOW4qc8khHI9u+uEjMBj
	 xy3cjaflzBP5MVYtHHrKFZWinv173rpln6mUWMv8wNTAs81bz9MFlMjAEodRfI52B9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620144;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9jjgHVT5CauSHQHlIE9jYlbUrM/GWnsayMO16Bb47lQ=;
	b=ZuJe6rd9CybP6WRdxQskRToz2GQ6NpduARP0m9mQV0OgxkqexjFccOJOmpKvNwJVJxh4
	 Dlusb9/VsjIn0dcsFqekdxbbjC0QXghRUqYBfDaUQ6vZE3/3Ul4LCJdL8cJ2tPK37TPaX
	 S9KfRK5f7/DKD+LEGEUixNa+46V/ddcbbA0ZXJD/o3eBVzjtquiKgpp5W+xnNZKfvkJ6P
	 uJmut6oo7qUAFJSpklCZf9FWnGs60wAUwa5e37DHHO2pM3Qy4UHqgbpkx31VAueFGPrI6
	 O4aeq6Fl1BQ7Orn03Ik0Z1YJWVLZBBrTMKNppp80FADK0RScVnOfYxyHvEpSwFCuGBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=JRMgwLcf;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 562AD606A682
	for <linux-perf-users@vger.kernel.org>; Wed, 30 Dec 2026 08:42:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 562AD606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=JRMgwLcf
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1d46385cc5aso1781537c88.0
        for <linux-perf-users@vger.kernel.org>; Wed, 30 Dec 2026 00:42:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798620143; x=1799224943; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9jjgHVT5CauSHQHlIE9jYlbUrM/GWnsayMO16Bb47lQ=;
        b=JRMgwLcfhZzERVl8CHb2oiILAsdKz+NMF6G9BiMQmJPwi29JsBreRRBsLKhRKj4Yqe
         hZ4wRHHqzl5cwaENrPc5RcdcjF19EICaaVNAqm9YsE1/DyYzwvc5XJfYEqLCgMUWzdEH
         7NIdw2LFChobtP/eCxbBery3k208yBJAlpRW3I4UxY0ZW6O7kAJfNsVsYyqMkqtWL9Jb
         Fwhm1yf8iU02NoINg0A0JDrFkeMHvQbhemeq1JKtQvKb65rf54zLFZ9KkO1rfAePxvbV
         +VzirohIN+BcCkT+YziT1nSc/2eSt7GpQw2ajKIzEbNHFGzYmXit0YnsmTg0ADOi50WK
         C0XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798620143; x=1799224943;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9jjgHVT5CauSHQHlIE9jYlbUrM/GWnsayMO16Bb47lQ=;
        b=VooDmCxM+RfqSz/YlqzcI78FS3IxWmK4HoJhfzjW/NAf8P1peRF8+6terKb7kCdWei
         +WTLEtLaRY9+S4YsrVj9YzVpEIedPN0CN8Lk3DE7mObp3+Q4DRjNj6YLlmNS3O/X3R5L
         JB4y4/V4p2OWIt551Ku+eMpRhGP/5ShgDGz0X8+Wuo7wadOE5w1dIMSLta9mtegATaLj
         v+O+XzrG37S2JPfsABNl/PD4eGWE0PQcYHn6YQBuMcdahrym2kLtBWXqFbl+JPbdzXf0
         65fX+oNgZ0f+rAbrDPapKgLcf2CziisWOLNTksKRblMSe7E5OlVusCXxXmEydJ0Mv3Ba
         JVBw==
X-Forwarded-Encrypted: i=1; AL+hErEFfTgvNJvGxHmF1JYu++KJZ5jOJWkepA+FWf+tplit6HC3qEKaYmcfZlnY4vfYSxtNqv7USP5fYyapRxSvvaOz@vger.kernel.org
X-Gm-Message-State: AB4q+uHZO7CN49+GIcu18O1kRdPu/LQLE6JsNve+qWz3J2FsQOcoSLQD
	TeO236AxQZesJeSBol0NzVUW0mSL6dVAROQ+UCIguPr+ZtYQKAla1MW0XkSFurKH5/Q=
X-Gm-Gg: AZFdTZfiShPQMh4aRWk3PjiZAuIz/dDErvyHLP7AFTvwaA/7OMo3rD+Le0yAfZjFcDc
	Ve5ro0yseStSN2xAnHsMWDl8dAN+dRDdXZ9aL+RgXKVvZIkoMfmfQOE5oMoI3gcUV83S9vnUPCZ
	wshvDF8sBUR5WveFYwdQDcrtXHkrRDfQEjEhiyz3rk0X8pQp9J1IxXP+6tXRATlaxBXKc439P1L
	yOYNByBo93zDY55mjfTQDLenabX5hX1ID87Gz/049xJM+VwKFVqiWPfrAuxPQ2/NuzmjaZrhNfJ
	EWH5ExGTAidn/eM7aQmHYRcCYY6m5ukORSOfnH3HJ22zJzjt2kmXyqhr5zGBLndSJmiKery9AND
	LfqPWvVyj7KZppITgJ06EKFKJVBJxL8Ym88gpDkQrei+wIMWAAZ+2k7cPmHJTpH0g7YAxsCJ8TH
	WSu4MoINmnRfllsxkGvEuWr0c8ils04mJktcPcDfBePRXdgqR91tusP+5DFlsgrYDqXJQcNoQOh
	d2SA4beXsNdJti3scSHCThuwCfIlwYrTI7VvddhKdhtR0MXlOougGnXfWFZD5vKHTYhWoLug3GT
	j1SK3q6Jwvfn1RU1PJrC5nJj5BOxRW+2etBwMxSsGCU8i5mwJywi07Hi7p9JwfIOVjEs9e3508m
	jh/JZBvDk7l6cdWNGVKyH1LlkclmY
X-Received: by 2002:a05:701a:698b:10b0:1b6:2693:9d1d with SMTP id a92af1059eb24-1c9b96c9121mr22242468c88.29.1798620143438;
        Wed, 30 Dec 2026 00:42:23 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm97647824c88.1.2026.12.30.00.42.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 00:42:23 -0800 (PST)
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
Subject: [PATCH 4/6] drivers/perf: riscv: Track counters rearmed by overflow callbacks
Date: Wed, 30 Dec 2026 16:41:58 +0800
Message-ID: <20261230084153.81032-12-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261230084153.81032-8-zhangzhanpeng.jasper@bytedance.com>
References: <20261230084153.81032-8-zhangzhanpeng.jasper@bytedance.com>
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

kvm_riscv_pmu_overflow() restarts the counter before returning to
the overflow handler. With counter delegation, a second reload
discards counts accumulated since the callback. On the SBI path,
the handler issues a redundant START.

The handler sets PERF_HES_STOPPED before calling perf_event_overflow().
If the callback clears it, record the counter as restarted and exclude
it from both batch restarts and individual reloads. A stop request
from perf still takes precedence.

Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 drivers/perf/riscv_pmu_sbi.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index d41b268b47f5..b5c8b4f6ed6f 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -1442,7 +1442,8 @@ static inline void rvpmu_sbi_start_ovf_ctrs_snapshot(struct cpu_hw_events *cpu_h
 	}
 }
 
-static void rvpmu_start_overflow_mask(struct riscv_pmu *pmu, u64 ctr_ovf_mask)
+static void rvpmu_start_overflow_mask(struct riscv_pmu *pmu, u64 ctr_ovf_mask,
+				      u64 restarted_ctrs)
 {
 	int idx = 0, i;
 	struct perf_event *event;
@@ -1452,7 +1453,7 @@ static void rvpmu_start_overflow_mask(struct riscv_pmu *pmu, u64 ctr_ovf_mask)
 	u64 ctrs_to_restart;
 
 	/* A later overflow can throttle a group member we already handled. */
-	ctrs_to_restart = rvpmu_get_running_ctr_mask(cpu_hw_evt);
+	ctrs_to_restart = rvpmu_get_running_ctr_mask(cpu_hw_evt) & ~restarted_ctrs;
 	ctr_ovf_mask &= ctrs_to_restart;
 
 	/* Delegated counters must not be re-armed from stale snapshot memory */
@@ -1505,6 +1506,7 @@ static irqreturn_t rvpmu_ovf_handler(int irq, void *dev)
 	struct perf_event *event;
 	u64 overflow;
 	u64 overflowed_ctrs = 0;
+	u64 restarted_ctrs = 0;
 	struct cpu_hw_events *cpu_hw_evt = dev;
 	u64 start_clock = sched_clock();
 	struct riscv_pmu_snapshot_data *sdata;
@@ -1596,6 +1598,12 @@ static irqreturn_t rvpmu_ovf_handler(int irq, void *dev)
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
@@ -1604,7 +1612,7 @@ static irqreturn_t rvpmu_ovf_handler(int irq, void *dev)
 		hw_evt->state &= ~PERF_HES_STOPPED;
 	}
 
-	rvpmu_start_overflow_mask(pmu, overflowed_ctrs);
+	rvpmu_start_overflow_mask(pmu, overflowed_ctrs, restarted_ctrs);
 	perf_sample_event_took(sched_clock() - start_clock);
 
 	return IRQ_HANDLED;
