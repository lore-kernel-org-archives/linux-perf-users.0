Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620130;
	b=GodTupnoxRC2qA/koQYAaxeprCKkwxDy1ngb1kkygQJ20WUwaUqC77TSwNAEH96rm04T
	 oKL+3KGSwQM+3ffWq3Z1E45e00JHNgpm5/eloum8H0LWV3hc0UAVH1DfsBuqbISFipVUk
	 Padpjo8hNI1oEDnnkNLqV7Z+GtV3Y2m+x4C2313B9iFF0AOvWVrd2hgrBcao6hY6KHLQ+
	 0IbiCfUwWNPypARxFewC57r5YH3tUUk3J07dADtcL8khG1bUNcUIjUaMLWY7S2pTlGsLt
	 TB1mRuqPFHnQGyumiwrf7Qs/FBqRa/My9lEwftL6yB5hra6ck2SbYouf4QUJtzXXtCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=m+VRHdPq0JwMEEJvNv7+pNgLxGY1j2Hp4l3wlCSow/8=;
	b=fxqqvRapvpCk6YXHwH9OTgZ79pvX6ejNYV4B01NhnunHYFPsk7Ix1Vllz4uMo/Y/Ue9H
	 pHWzvOYtH5IhTWH9VhZne9Nl3WU/0aLxyCbTjUMDFtcNyywWkkCGVW2uBFB5J8ZEwEhWI
	 3MZNVZjAEfF2MCWsACqHxe9mMWUcfibyEKGSekEUr68D3aWmCa30eUqs2coz7V81t6FEx
	 N0ehZTJbMInck5aHvqOhSFi9zcvNtZxpB18a5SRtfo885PLWd3gOIFKE1k/7fBUMuFH4P
	 yomwuOIngf2flOmw3BsbqNa2UhjXgTm3w3whNb90SpzeToCS+AQr/fkAZ8jnmFXibdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=hzU154j9;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22626606A335
	for <linux-perf-users@vger.kernel.org>; Wed, 30 Dec 2026 08:42:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22626606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=hzU154j9
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38a456f1491so2338270eec.1
        for <linux-perf-users@vger.kernel.org>; Wed, 30 Dec 2026 00:42:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798620129; x=1799224929; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m+VRHdPq0JwMEEJvNv7+pNgLxGY1j2Hp4l3wlCSow/8=;
        b=hzU154j9p0k+h9NwTsmDRPWc+kKeNyGpQhD8NGUJYfqY2yRqfBSGjeKLP6xdrpizR8
         zo77m+xB2a/ywLMqRz+PCjJkunJV3Y/lMO0XJIFny7Nzckb2UDt5MDobXzmSH5V7hr14
         XGhhJum5K4cqvqOAri6fsoLs2D5sACDdhLRTYGqdUujNsoNpItFdqC6AJJUh+QO1GDCQ
         n4t3qhKqqSZNIS5PNg5SVjP+++k3KcF1p76WvH2e6T+kumBW6IYZXSDt6+AywwpLxZMA
         scJT5zSuyCQTv53dvyEedz2trufe8u3NzPsh1v66MwoqTXLFjVwwkbB+vGFKmgPPZeVA
         BD/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798620129; x=1799224929;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m+VRHdPq0JwMEEJvNv7+pNgLxGY1j2Hp4l3wlCSow/8=;
        b=Y1RtvMS0kopzeVEOai7MGgb+1GaHGTPOjyrjv/dYjw6mCrxpeVOwViovor4OR/MLKD
         dNYJP/HqdkvqQbbAuR4/thDd1vXhTZHO7jQgaUyyK6CDKMaBGZprDIkOswN+ezzG88QY
         38outlTwRvhU+hLHIO/PacHC8gUAUv1L5i3PfzuIyCvHnQob9WtLIcuACep1yKlLVxh7
         prVuX6siwjxP2t8MFXBJaz8BfegOkv2SwPeWOtjBb/tjNvTmVqq8cMBq5a77Y3xf+94p
         25oZWwZ4Wi05EjxMYOZi8oL8ILkOB7HvQ8MOQ2L4oow4jAX9JlI2VaIS/vsT7HuqCVwB
         d6jA==
X-Forwarded-Encrypted: i=1; AL+hErGguW2LEiSpJqwZSyKbNoD9iXkRm84gc63CWm3c2PYC2oBoyIWLifgRa8s/KRqBADVkA/9SYzKZNv8JGDlvic47@vger.kernel.org
X-Gm-Message-State: AB4q+uEQCke7PVoPG7OXqt+dMV1QYqqNcCCoXpmLTUUpFOsNE5r3xjD8
	SWerNkzOUfSdPbENdTC9ePh2QeA48q5zAzYl0ygRUDdoLisMbNRZ5bT3gXTB1dc+dyk=
X-Gm-Gg: AZFdTZcu++CYpuJOhR6HznsAknmPR7MtCveq2VaMLW9ZflI9SOp7sTCHW7Ve3ZsPEZL
	6/ETxZjkqqMSG0jINrhnMKv7k96vV64oiY7puP1f0/xtuaQ2vxEpJU9XVx3OAlmft3vutawveju
	+hZ0UC+tk0/+tjVZvAvi1TMvz4qDuEk+bbUkJIpeZfzfujWBIvKUmaYDEWVXsom+o83UUi/8o3I
	ubxiO0Vfczq8+hkXw/F/squHhhIL/PgUgKvlWh5QIeD0CNvpjgDivTDViq5DyTb4UQA2jzzUFm/
	rNyJUCAE3U78s3aZgDElrighB+KZ5cwFzQKUyC2uD0B8b+dKopuLpHuP3PZ92npwhQKuwhwBN7C
	/SbKYPahTCVht/XzZAWNVCOpDwfMBepv4x3h5jet4l9BHzWil509LEd/E4RCuSjge2UmTuDYbIw
	ntw9vPT2qTaI2ZWlqtQ67r2SXvFg0pxgLTlEAhhV4PtcbUXihjtjEq3tiTLHC6SOjqFAo8zIk4v
	NwL2vwYqgeqWTLb7+1anJwr+YHw8oktHBN2N8GPjOIZj2n+OFYvlrseJ6bjOWunjaNzHKgCmbdU
	u/1jHb8PUx7Hg2QKEYu1wP6093a4DNhvasNutyDZmp2xzx8qsZbQ1TWz0re5uMDMu2r9BM0y1il
	HIj0mTaqWkIvHpuMYbOyFYLZ6PjJfcZ90PUMzNMIFLA1hNTHKMQ==
X-Received: by 2002:a05:7300:546:b0:389:c26b:7cd2 with SMTP id 5a478bee46e88-38b27827efemr38114721eec.28.1798620129096;
        Wed, 30 Dec 2026 00:42:09 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm97647824c88.1.2026.12.30.00.42.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 00:42:08 -0800 (PST)
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
To: Atish Patra <atish.patra@linux.dev>,
	Anup Patel <anup@brainfault.org>
Cc: cuiyunhui@bytedance.com,
	liutong <liutong@iscas.ac.cn>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-riscv@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/6] perf: riscv: Fix counter_idx_base in PMU snapshot restart
Date: Wed, 30 Dec 2026 16:41:55 +0800
Message-ID: <20261230084153.81032-9-zhangzhanpeng.jasper@bytedance.com>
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

From: liutong <liutong@iscas.ac.cn>

In rvpmu_sbi_start_ovf_ctrs_snapshot(), after for_each_set_bit() finishes
iterating used_hw_ctrs[i], idx is left at BITS_PER_LONG. The subsequent
sbi_ecall() uses idx * BITS_PER_LONG as counter_idx_base, passing an
out-of-range value (4096 on 64-bit) to SBI_EXT_PMU_COUNTER_START.

This causes the firmware to reject the call and overflowed counters are
never restarted.

Use the outer loop index 'i' instead of the exhausted iterator 'idx'.

Fixes: a8625217a054 ("drivers/perf: riscv: Implement SBI PMU snapshot function")
Signed-off-by: liutong <liutong@iscas.ac.cn>
Reviewed-by: Anup Patel <anup@brainfault.org>
Link: https://lore.kernel.org/r/20260823044337.517125-1-liutong@iscas.ac.cn
Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 drivers/perf/riscv_pmu_sbi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index 2f36ecea3aa1..2a86bb4dba34 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -1408,7 +1408,7 @@ static inline void rvpmu_sbi_start_ovf_ctrs_snapshot(struct cpu_hw_events *cpu_h
 					cpu_hw_evt->snapshot_cval_shcopy[idx + i * BITS_PER_LONG];
 		/* Start all the counters in a single shot */
 		sbi_ecall(SBI_EXT_PMU, SBI_EXT_PMU_COUNTER_START,
-			  idx * BITS_PER_LONG,
+			  i * BITS_PER_LONG,
 			  cpu_hw_evt->used_hw_ctrs[i], flag);
 	}
 }
