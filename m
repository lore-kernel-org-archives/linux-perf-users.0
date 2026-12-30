Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620154;
	b=QYZl7ChUOnp8CyVe6Myo2vTKkHZU8q+POh/mT403Pi42ovS/hKMnpAd6+ydlduANwzYs
	 nxx+I6rz9fLFvlySp6ilBrobxWWxruQ1y+l3aOzUgwV6hBE1aBoJxPmZa1Q26X4LB7Icp
	 NVRnb6eZajNTlUgeGKl784qiyEJ2FgP/fDxDub/SWChoIWRE/6+wWz6i8iYPJT9+nxPXx
	 PatRQFb5BdMdT/bDJ9fTP8LRogpcb9jN321Z1udnvC+Fx3nFhk0V8Wt6gmreUqaUtpkNV
	 rOmvS5V+X2j4kldOAvgxkZ33JvDoWfhW/hYt8TamfWslyXzUR197e0Do4wr0GgbCk6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Kqo5Mfw30UPrZLZzrTauAZIBdvhk7lRNCkNCfHCteYg=;
	b=30Ha05AAi/8NSZ3M1VPEIiHs2HYoUo4u8Spxbb06IbB1PlVfRvt7Qc2BigaVInRuo5Mz
	 hOELwliP0o7DXBSmlUHH1J+fHxEMaqddLXQLcAO2ud2kOISunhAY63j+KcKu5uDxa4eXw
	 Q046z3di4apMmlsslv+gO3eezR/Jvn3JIfZ1UmBYuCVpPGssfPGTh27tPQFQXflpV5eCN
	 zUMUff02M/bVknH1iLDEuwpof4+MTGJu96NsLOcbgIYdEVubi2aSh3ps/Yjg2gUknKxFe
	 3uPEMwzRPhsbDmJ3fFffc1+bQ/LHl4fD6Enz9Cr1rxgdMj8IsqvSIzv2V6tSUsB4hAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b="Pa/8Cvzc";
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD97D606A684
	for <linux-perf-users@vger.kernel.org>; Wed, 30 Dec 2026 08:42:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD97D606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Pa/8Cvzc
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1aefd1bf74aso6764220c88.1
        for <linux-perf-users@vger.kernel.org>; Wed, 30 Dec 2026 00:42:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798620153; x=1799224953; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kqo5Mfw30UPrZLZzrTauAZIBdvhk7lRNCkNCfHCteYg=;
        b=Pa/8Cvzcere++uBpW1bqhPr/v7hlyweTl6iV/7riYVpcugSbgFZz2qemlkDOC+tnmP
         FRPH3PyQc1wyt2tmJoZ+hNqQ7Sg46KwNeEem2RYn8hwK+cZ2Fzyt/IrQB2TOjYtQPD4q
         uipCJVXRThKt7kHouDECBB8cjLfW2JVllE2uhe785Lok198RQXxiYlFYd9z75ewTMbIw
         u6wHi2eQpzmVYpHDyDsf3i/tZotqneS/tSo42TVuJNB9DIg7F6YscQG5rzBTU2GMKZCK
         4egv1ebFCLFlYjKWt/xKp5PyWLzyigC0BM3lp08MNBAPOCxd0dfsQ87sBzMhp7nVrsjp
         gtbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798620153; x=1799224953;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kqo5Mfw30UPrZLZzrTauAZIBdvhk7lRNCkNCfHCteYg=;
        b=BRM9WQCoQsFLO+2Ftt0o/PHDzkPrOizXGQyh7Y2Ov/TcbYah722JwxoZ6NdsjdhlnF
         TBI7KCLvO4LtHs2tok9r1vyYryWIJA/Qmfio4EFVzMAr0T8+5OXB5M5f/7usuZBU9guQ
         RrLnkLmlfEqu0kJyPCivw3zOtzvHIcm2fQuIKiT68l9VIVmwOkGZOQj8Qzu5vQbOsSIS
         mPxxxtgmT9deRywjte2sgkaeUemzOBCabWx30iGdtGCEZOBLrzsiW7/Foq9AuYiRhc3m
         NunFyvffHLlpEnGxneG+lKaj4zWlWuPlJ3IWOrbUA56ksV+/qf1J4vHt71oYK9l8R0Ps
         IhVQ==
X-Forwarded-Encrypted: i=1; AL+hErGUc5sGKsl3YsS/BPscqxSfFEtkD7lGyYN3hugXjY9xjWiXJUoE8U1eD1jjxX4fZDlcqtf94by4xm9+4qizL/jS@vger.kernel.org
X-Gm-Message-State: AB4q+uFOLvlp23SlORWZKDIYSbw2w51NdRk6E+KZE6Mvl5XiQshdyF95
	c839/VvpK7DzuuNaH0Tb20QOr4kFWw3U2Q8umSLY83Hg7TI1b3rQdxbxkLYoAHqEWM4=
X-Gm-Gg: AZFdTZe22ONm/dTCDIaPOUITFFRa9sc6Fh+crynpEiBgGzI4l8KsJKVZbxi1GC0x6qL
	bYEspe/T72EyvaPRf7UxOFxUMDFW5DZkYvWUzDvRmgobuL+1PpCi/oIzFpRZYK85ykXb7bw7qla
	PI+JpUcO3jXKzK8QKm49H73HheUIc5Z3TS6JaRtSF3jjKssZiI1/iu+4zK4yQEclZ+WphaDId/H
	Czlf9iF99oFOIWpe0bKnZFSPMUQ+uDBlHGdQGjUOOECEFL+ZTqecZ6UBfsJJh7Ff/FbrxFNa2jo
	OtQbirC8noYiecGV58QEx/Lm1KykxdjnGNpJfu5G1w0frT2FZ+Y5HbDVxK7ToHJCdiOWlHO6WXy
	feYtU8vW7FG1rnClU2YsKslhAbgWQIGO/Lf7kQDH+vg8AGgjXRNj14e2jMFdiGZSubYt4ylYxEn
	SvF3HJeOvVryMqjKicBAgYrGBNjcvqRrXmXfIAwN4VItG6IWVDHdDOKje4hL75+Ou2i/zLCr00O
	Z3OhPPOyM4eDBNwfYMvbRuBnn1PGllnSvjs87NbGkjUBuhEpaeVm0UAYhUKNGVKBXpimjgcsLfq
	npv1dr1ABw7EAGy77mhGCT0rvf0PSms6EYeKNFQ29Mega8K3IJF6r9UvK+HzT2/D9KmiMW5hxw8
	3gBCy9GOE64Qv6xeVCLsoHPu7tpQv3Ed+ZuZDVLyT9Iz9b7Q9bw==
X-Received: by 2002:a05:7023:c9e2:20b0:1c5:f60c:f87d with SMTP id a92af1059eb24-1c8b6996d15mr27713551c88.11.1798620152615;
        Wed, 30 Dec 2026 00:42:32 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm97647824c88.1.2026.12.30.00.42.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 00:42:32 -0800 (PST)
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
Subject: [PATCH 6/6] drivers/perf: riscv: Restart only counters stopped for CPU PM
Date: Wed, 30 Dec 2026 16:42:00 +0800
Message-ID: <20261230084153.81032-14-zhangzhanpeng.jasper@bytedance.com>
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

A throttled event retains its counter. The CPU PM notifier restarts
all allocated events on exit or failed entry, so either path can
resume an event while perf is still throttling it.

Set PERF_HES_ARCH on the events that the notifier stops on entry.
Resume only marked events on CPU_PM_EXIT or CPU_PM_ENTER_FAILED.
riscv_pmu_start() clears the bit when it resets the hardware state.

Restore the configuration of all delegated events, including those
that perf will restart later when it lifts the throttle.

Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 drivers/perf/riscv_pmu_sbi.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index 1cb0dc12133f..3a039bc6969f 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -2066,20 +2066,25 @@ static int riscv_pm_pmu_notify(struct notifier_block *b, unsigned long cmd,
 
 		switch (cmd) {
 		case CPU_PM_ENTER:
+			if (event->hw.state & PERF_HES_STOPPED)
+				break;
+
 			/*
-			 * Stop and update the counter
+			 * Mark only events stopped by CPU PM so throttled events
+			 * stay stopped on resume. riscv_pmu_start() clears the bit.
 			 */
 			riscv_pmu_stop(event, PERF_EF_UPDATE);
+			event->hw.state |= PERF_HES_ARCH;
 			break;
 		case CPU_PM_EXIT:
 		case CPU_PM_ENTER_FAILED:
-			/*
-			 * Restore and enable the counter.
-			 */
+			/* Restore the configuration even for throttled events. */
 			if (rvpmu_is_deleg_event(event))
 				write_deleg_hpmevent(idx, event->hw.config,
 						     get_deleg_priv_filter_bits(event));
-			riscv_pmu_start(event, PERF_EF_RELOAD);
+
+			if (event->hw.state & PERF_HES_ARCH)
+				riscv_pmu_start(event, PERF_EF_RELOAD);
 			break;
 		default:
 			break;
