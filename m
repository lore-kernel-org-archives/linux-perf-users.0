Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710358;
	b=BLhDTXE/kp07kd4HcJ8jnv8YDhO2MjAQln7Yk/K3P8eOBNov3zEingtf5oJAooanCSch
	 lirXfJRiwrP+SgJUTMzp6Po6CyloX58DoW6jQHIfGAbnVRpb+22pUyA4+XG8Vx3nOceJO
	 QksTtytEkjE2mzdRO15FpyD/7IX67pQZByQ+gCRbL213YUU0hZTvFhyXEg6mmFP3YVSvi
	 Tj0i3tNdPg2AMBSep9CLJ6kG934pJ3yb6RR/jHmotsZFa5dm1NBqyaL8xUFbSa1efxT0e
	 y2+X/6fKd2rgUy/wuD0pMTsb0F+CE+mRIIt6x9lBG8RvZCP3vTawDeSNXNNLAQwsvzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710358;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bTPjSir4r92ys4FNLeIm5lno+B6oCJQNikmswreIqOQ=;
	b=b1UDPZnK2P/ge+wkpmLRvZ9WDbHwb/VFr4LyBs4jhmcQWHk5s3hVatuJG0qlwMasKkSc
	 l9W51xTjPtA2GnTggCK5zp2ERReTxDkZiN9qv8Z2CyK8d3RwI0MnM5ShG+a97HP2gmMNd
	 DN9zAqHbLddZmsH8npzDyqv045KLnSPefx9ZDdgtsBIuY8Bj1/toYcCosad7TG3cY1oG2
	 vVDjGQC/BEJbRtYUV04lctBZJ1laBDpzuQ0QH7wsmSOp8u50ChCs+NZ6kmi9w4XHmuUb+
	 NDI97nfVOcvVwt7ZDjfUNioCsuutYCaArFTUoEqwNZrCmKqgBNAZiVagXXm1qGGPwnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=L9KMvX9K;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D689D606A685
	for <linux-perf-users@vger.kernel.org>; Thu, 31 Dec 2026 09:45:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D689D606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=L9KMvX9K
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38d387cb0a3so3876883eec.1
        for <linux-perf-users@vger.kernel.org>; Thu, 31 Dec 2026 01:45:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798710357; x=1799315157; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bTPjSir4r92ys4FNLeIm5lno+B6oCJQNikmswreIqOQ=;
        b=L9KMvX9KGZbdeA+etrJnOWogiY96yXosI1k2amFMiFw6H7EP7qKCs/EH+xXlmGyoAE
         raFRwPVVnnLMCLFKqn9ZRVTLMwrziJHrV4hov9jKpE9Eq2koic8cfskVoRD4ud6Kiy6w
         RcBlISaFgt57AosROf+yjDRHeDF8mCQQVWq+OkHeKIL9xvfYaLhbRfvi6tHPAYbg+aAH
         H6tlTT/dUUHwxnPIjpCLle4Sb7t7SiCto1BwyQM7eN4g0gjbmZQyV6tpf0qdbN+tnoxf
         7vDvniPD1jXGlUUZoZFPBGE+pv988Ay7KMr1EotGowZCuarpuG3kwahoy36Xug8NSC2U
         4wnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798710357; x=1799315157;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bTPjSir4r92ys4FNLeIm5lno+B6oCJQNikmswreIqOQ=;
        b=rFY+bB9tp+ziXt7Y2wl1T0quEeglUHEELyoYsX20RFuMz8zxab2XWCNrt1tUlJOtWz
         Se01vpS8KZEFcH0UKt1RFEATdpHn/ZTYo9jrca9fNBqUR2VQi/05sh+MrPBq/GLBldqV
         Fe9t8n1+ISQXb5/gzSQBFokAGN2KZNMGEr9Kcr8ccnpCYaeZNjoZgSQqiVtyGbiXnqsb
         9PH0sp0x30A1to+gNR7kjqq2HUMe1T8AwWVZeQvuRdWkgpbacUnbiVA4vyCdciTaZevB
         Q73Z+09QDe3/cMJwEnbvVQa66Mmbjvr0CklWQ24/YClfVEsH7OCpewmfvlMpRc3S8wjc
         IHKA==
X-Forwarded-Encrypted: i=1; AL+hErHV5UhfZNlSNg6k8INYElRABqzCKP45JNKWrEd0MJyqcfVWm5Z18juJuDVf00uLjMkWoVUkvTnJ35Sa8VP6MUFz@vger.kernel.org
X-Gm-Message-State: AB4q+uFTVMX5kIR94LoOd5ne352N1N4n8WNhmA1Dl7snrscr6Z3/E1cw
	4/I3JgytYCz6AZ72MAMT6i00KvPOVoHUtQJdG0mTaZh7lilAIHvBqNifoIyZJYqX844=
X-Gm-Gg: AZFdTZceiUg+/1lKS7LaDOpqFNfn8P6HE4edU9TJP29mEwklopkdKEchP6hOOqveL9Z
	VGT8/MjZKPpztIlDOtCVWtKGXaEXnuwhQ6+ZVBOaXm8zkQ+uMjbNWRGnWgfLjWlFbqYf/+L934u
	zf+pwjowjBioyLOFKwiex5/rk00NPc0C5WVq4ZrV0XmsBi4zji4ceKdfOCvOVQirueWMAC0MPsx
	DhRfgfy2U+lvIyhEEWOm2+tgFcBY2Jp+n20vxPkTBg8pH35RnmGRwdCTtCpKjS77ozi9ScTF15m
	uA5wK9brkIHTkVYfFZ6cOoirbZ7iqXFTN8dQAT7g5RwzeMQL2vI5vjK9Tm+cf8MBO0JQUTLU+f0
	FMOa/5TOCCAocXLNYd0lw3RwwJV5gLlkxaHWz6B1YJVMk9STuSzE76Zva69FGktMw8TiRxB3+ku
	XZDcQe90BU17BdyecXtJkRFmuuLW6MUX1XNy3BqovaEmHVBToFOpDMWOeagJbcY4zFmkjeyH1lW
	/ClmC1mYRW3n8oM9lFEobbkibfoNgjRTuw6Pah4pQ8prWBvOGlRQpW7o1qRt1cS4EaPNki6Py0R
	x+RTqw1OZGm6Z46FplQBzA/2trPc3VFhDIrZKJiJAF0BInR2WVTjEOtns3/mf8AV69Ei2ccxB5h
	GLnA18iHJBctldM2x6Z3SZW8AUkjH4oXPtClFTHALf2PatxOkSA==
X-Received: by 2002:a05:693c:8604:b0:38d:289d:b304 with SMTP id 5a478bee46e88-38d289dba0dmr25503188eec.1.1798710356892;
        Thu, 31 Dec 2026 01:45:56 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm68901157eec.27.2026.12.31.01.45.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 01:45:56 -0800 (PST)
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
Subject: [PATCH v2 2/7] drivers/perf: riscv: Restore event state on SBI START failure
Date: Thu, 31 Dec 2026 17:45:37 +0800
Message-ID: <20261231094534.8784-11-zhangzhanpeng.jasper@bytedance.com>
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

riscv_pmu_start() sets prev_count for the next period before asking
SBI to start the counter. If START fails, the counter still holds
its old value. A subsequent read can charge the difference to the
new period.

Mark the event stopped and up to date on failure so reads use the
saved count. Treat SBI_ERR_ALREADY_STARTED as success.

Check the event state before enabling user access on start or mmap.
The overflow handler temporarily sets PERF_HES_STOPPED to read the
snapshot. Mark the counter for reload with PERF_HES_ARCH at the same
time so a concurrent mmap can still enable access on each CPU.

A failed reload leaves the user page index at zero. Keep existing
access until unmap or counter release since the interrupt may have
preempted a reader that already fetched the old index.

Fixes: e9991434596f ("RISC-V: Add perf platform driver based on SBI PMU extension")
Fixes: cc4c07c89aad ("drivers: perf: Implement perf event mmap support in the SBI backend")
Link: https://lore.kernel.org/r/sashiko-outbox-292541@kernel.org/
Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 drivers/perf/riscv_pmu_sbi.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index 2a86bb4dba..ab8f830e8d 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -1140,7 +1140,12 @@ static u64 rvpmu_ctr_read(struct perf_event *event)
 
 static void rvpmu_set_scounteren(void *arg)
 {
-	struct perf_event *event = (struct perf_event *)arg;
+	struct perf_event *event = arg;
+	int state = READ_ONCE(event->hw.state);
+
+	/* A counter awaiting reload is only temporarily stopped. */
+	if ((state & PERF_HES_STOPPED) && !(state & PERF_HES_ARCH))
+		return;
 
 	if (event->hw.idx != -1)
 		csr_write(CSR_SCOUNTEREN,
@@ -1170,9 +1175,12 @@ static void rvpmu_sbi_ctr_start(struct perf_event *event, u64 ival)
 	ret = sbi_ecall(SBI_EXT_PMU, SBI_EXT_PMU_COUNTER_START, hwc->idx,
 			1, flag, ival);
 #endif
-	if (ret.error && (ret.error != SBI_ERR_ALREADY_STARTED))
+	if (ret.error && ret.error != SBI_ERR_ALREADY_STARTED) {
+		/* The counter still holds the old period's value. */
+		hwc->state |= PERF_HES_STOPPED | PERF_HES_UPTODATE;
 		pr_err("Starting counter idx %d failed with error %d\n",
 			hwc->idx, sbi_err_map_linux_errno(ret.error));
+	}
 }
 
 static void rvpmu_sbi_ctr_stop(struct perf_event *event, unsigned long flag)
@@ -1556,8 +1564,8 @@ static irqreturn_t rvpmu_ovf_handler(int irq, void *dev)
 		 */
 		overflowed_ctrs |= BIT_ULL(lidx);
 		hw_evt = &event->hw;
-		/* Update the event states here so that we know the state while reading */
-		hw_evt->state |= PERF_HES_STOPPED;
+		/* Mark the counter for reload while accounting for the overflow. */
+		hw_evt->state |= PERF_HES_STOPPED | PERF_HES_ARCH;
 		riscv_pmu_event_update(event);
 		hw_evt->state |= PERF_HES_UPTODATE;
 		perf_sample_data_init(&data, 0, hw_evt->last_period);
