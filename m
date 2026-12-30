Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620149;
	b=Ii4dhw4epkizgEKMiN7UHl7WuUrMZLbQoQQpGQkqcJk6ym0HqBks7oox9L5f59rnAUOp
	 5jo2f6tHo/rvcJknrhEdfG1h1jy9RBn35hIgkq3wkSqjFrRDQcRAGyqIJaryn1ojmBwo7
	 FrIPSjh2C90rJmTryUIA+y4BBe6EgH7q/3F6ILIEmpxaBHPHfQP+WLOAVJ0Gc8rJgPjmX
	 TlVJ3ua45Xt7VGcltFO5PCuXQrQPnTbeFXOZuZWGjLN05zSJq9JssFFBahWrB1ig7E0/t
	 P10VdlDSIKcwyljDRrRMdySErImcXgk7mM+jvX8/Kjc2+qmk1EmEvRGLSwkKCc0MoTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3myJQMnk32Z/o08OlzSaYVQ1VJJWsqFg2XzgHL9RJNU=;
	b=4Hld0w4oRN0iD+sUD6ZzeQthIhV2bxSyh3kBtftiTVFgLKZl08gAorqVQAHCEZ8y0y61
	 CGDfmOBVz3osDIzxiWWT+6UVcV/PRgcKudgXIZIf+JgzI5eXl/9bHe1v1Apz2O9wk1aD5
	 CzOAszKSz9tb+hDwPTgMQu6oLvPZogRJCuC1/JTeNCzsdqWNlLdcuwDhFdUTs46kY4MyQ
	 2SBzi5JpnwjYAxrJviPjgYKMsXo/lM2zlijil1FhejnCwruuZqB0NsQUyojmRO4BTCeDy
	 htDwO1brnT/f/0fp3seR/kwE2TS+PVNz5IqPPUUpfE5G+YA2mxWZCrjFe05JIovzPmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=kIAPmxwm;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49C3B606A69A
	for <linux-perf-users@vger.kernel.org>; Wed, 30 Dec 2026 08:42:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49C3B606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=kIAPmxwm
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1aefd1bf74aso6764159c88.1
        for <linux-perf-users@vger.kernel.org>; Wed, 30 Dec 2026 00:42:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798620148; x=1799224948; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3myJQMnk32Z/o08OlzSaYVQ1VJJWsqFg2XzgHL9RJNU=;
        b=kIAPmxwmSzR5831csScBa6ex+cLIPDZ00hF+dxOj2/tf9XSPWwqCM+EfY5qVDwbYZQ
         xiMSf4tH+s0JgXMfUKUfjokKgSUdflPY7jtfpVyGmr3X+ek4YlQJlMOYkHgofJ2GL5xN
         mIW4dDvqpkBXoI0UsHqfWFCKJFZwvEv5ctBzNexO4QYkKyGBNzbCXsozmYdW2Jo2p2uH
         MTOUaEWKVcYC7hz0VGNSk+9icnUl62A3N9g8Mkj1GvGE5gXB8/+haxxbDtl2A14CCCWy
         5/TpCCaZRe+MH++fFjY9BsfAelQCkiGUD9syxdhCW193truXPN4C0jUjR9PhIt4DjG21
         6kRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798620148; x=1799224948;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3myJQMnk32Z/o08OlzSaYVQ1VJJWsqFg2XzgHL9RJNU=;
        b=sqPQN37hYqvO5bE+I/tsfeSA26VuresRG5nqF0b58HklyuQYuhFct3ZgS0ko63tFW9
         TnjrB5XkkIWKcNs4nXzvTAMErcakxC+NVXjhMSjcX7dM4ykp7sj2vPr/J0/imqpe/QxM
         vYC9704+u8m4Yrjh2hVLnKKO8B/NC6NNNga1IPEtHgjjEaT3llEDKyp5oUb/NE9YTLZf
         HHNTmqnJLJGAYlAQpIFXyyG+BHixKEE9Sd/sMdJ2NuAw/nWdP8KC71norybnaSOZjT8B
         gPE9YnE1f3G30+5LMiwk7WuDhnvB7BKSlec1/t+yulvCf2sVetgNmt3EEVZuowFOu4TY
         7Crg==
X-Forwarded-Encrypted: i=1; AL+hErGjvXCRLQo/F/Jl2a18erQYP5st5ubsEZ8Anj6AoobOLpPv1bIcX+Ir7UtYyOOxhWdik5QtAq5X8H2XwjGc5YHy@vger.kernel.org
X-Gm-Message-State: AB4q+uHVhbCrhnSLBvAS8ntbsphWUII3WkozIJE1l+vNVp9bYr1g6L6n
	jHlwtY4GFGO1Z4Da/gbYJkiMme9N8UosoXmbl4Qzl0NAC9eykm9FxfiAMEuo3mobMDY=
X-Gm-Gg: AZFdTZdxPZJmZeTGRwicBqquC1dKKwb5HgPeJgWalcKDL9KSlxJuIekzdOiBXpFo94K
	86VdOHDe9lFfiGj+TIFCaGWqtkyGDnNwwZGekuhjQDS2iBS+U1kwPAAOGs8tK4qotJdIpXXzZDI
	oe/4RjbWf9Xhk8FCDP9xYbwSdXroPKLt0YiA1wXneBMiucDMknLfPBnceTVXEj2SLJEMDmm8OSb
	MH3Kxuf8iWzH18xQuC3JLikl4jt3wG17O7fleTVqTlQMeDTYrjbF+jn+D8BshS1FV20uI9bHh/M
	wQtUar9l4bAFKjJ7NSiWJXw27DgYBdPEZ3vY32t0NLjKhMfpCE9U/UP/y7O86g4UtqqX+TgBIzl
	6yYTYEW9Vvhp1/S/Llsz7neA9XbR651MGe1/AtZTohPqkJDeG7WiJGwdXOYfo9D3+jMB6vtB06W
	tiL3FcQwGFihgeevAKII3t03TJypdnYG/TMjNzpCpLD8AvGW3idrTkYN8pSkRwzT+WPiVJhtCKR
	Y+1nrHtoSMu5Sb7TM4XlRimq0fc4zsmdRf6cwjuY3Xn0UA5hvwbhSt9r3rodS/u0/VTqODhGxEX
	yR4/gNuH0Q1lSMXrT+2YyZI1yZ9p6ubW0XlkdgMSX0fZwsYnw9lYPNq4jpPf/8PwyGZEK2Hq2xd
	7OTrTlIoYZjiCbcfbV2XODTR4HdIm
X-Received: by 2002:a05:7023:a5c:10b0:1b5:1a15:5d18 with SMTP id a92af1059eb24-1c8b7cd377amr25775237c88.14.1798620148103;
        Wed, 30 Dec 2026 00:42:28 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm97647824c88.1.2026.12.30.00.42.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 00:42:27 -0800 (PST)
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
Subject: [PATCH 5/6] drivers/perf: riscv: Resume counters on an empty overflow interrupt
Date: Wed, 30 Dec 2026 16:41:59 +0800
Message-ID: <20261230084153.81032-13-zhangzhanpeng.jasper@bytedance.com>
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

An event can overflow while interrupts are disabled and be scheduled
out before the IRQ arrives. Resetting its counter can clear the
overflow bit while the interrupt remains pending.

The handler pauses the remaining counters before reading the overflow
status. If the mask is empty, it returns IRQ_NONE and leaves those
counters frozen even though perf still considers them running.

Resume the active counters before returning IRQ_NONE. When no counter
needs a reload, use SBI START with both initialization flags clear so
each counter continues from its current value.

This also preserves the counts if KVM stops the counters but fails to
write the snapshot to guest memory. In that case the driver's shadow
copy contains zeros, which would overwrite the counts saved by KVM.

Fixes: 4905ec2fb7e6 ("RISC-V: Add sscofpmf extension support")
Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 drivers/perf/riscv_pmu_sbi.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index b5c8b4f6ed6f..1cb0dc12133f 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -1457,7 +1457,7 @@ static void rvpmu_start_overflow_mask(struct riscv_pmu *pmu, u64 ctr_ovf_mask,
 	ctr_ovf_mask &= ctrs_to_restart;
 
 	/* Delegated counters must not be re-armed from stale snapshot memory */
-	if (sbi_pmu_snapshot_available() && !riscv_pmu_cdeleg_available())
+	if (ctr_ovf_mask && sbi_pmu_snapshot_available() && !riscv_pmu_cdeleg_available())
 		return rvpmu_sbi_start_ovf_ctrs_snapshot(cpu_hw_evt, ctr_ovf_mask, ctrs_to_restart);
 
 	/* Counters that did not overflow can resume without a reload. */
@@ -1552,9 +1552,11 @@ static irqreturn_t rvpmu_ovf_handler(int irq, void *dev)
 	 */
 	ALT_SBI_PMU_OVF_CLEAR_PENDING(riscv_pmu_irq_mask);
 
-	/* No overflow bit is set */
-	if (!overflow)
+	/* The event that triggered the IRQ may have been scheduled out. */
+	if (!overflow) {
+		rvpmu_start_overflow_mask(pmu, 0, 0);
 		return IRQ_NONE;
+	}
 
 	regs = get_irq_regs();
 
