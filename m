Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710354;
	b=xLdxlQ8LAG6l058gPS6bPad+DYiioHMLvmyS8qi3SE88x2KAqIQmBLM5NcwlSAbdP30E
	 GNXtYN+GgRI02b8aSKv3hgiO5GH4WXweEsQp0kgv+Wulr89JJ6UesMSuFbPLWBXOLLJ9r
	 G8/hdM/SFvBYgJts+/vu3I6YSZTrQq47mQ8CzVbmWDZscxveFluO8xWtK9L0iFV5OXHbl
	 pwR4W7q4KMNg3oujnt51SYmb3MSo1E+fVHDXKb56FYNhTkTSFHuk1w8xOUa5G/tVaMjV0
	 zI/2BjFUJoq7DbmMP2GYiRC9GpwjvfuvwZSs6GxMJ288tFcyRzEMJ9w/KM1sGN9rNNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OVntVT+ZZVLhGlJdk+Aye0Cn+8GK+wLYxzSs9+ZDslM=;
	b=3aZhICmN2xQhVeeeN8FSnlwzPqPvThtr+OOdP8Ia4ZVqIFnsiL9kIRWKUmlFN+H42f9p
	 G3mJB6I7TYRGyw/8ePHXqNbY6v89KzFD4oZcPDhv37NXn/zssoEsdyajdIP/H6FKIzD5g
	 kmE2mYq8SdT844oMRq8qfpkgol0NLbNo9o3h2Xf5Wpth1fxtWI7RJDgwT1cyYH6Mctcy/
	 mCOuRjK8x8eVPqqgo5iSR60G8GZBZ1zKPRu32NEm+RHAo2uLPwyBAPOVjOMccD1hGJIpZ
	 z1/IgMAJVY1QfCmn6k6G+mtaOS8sXA2wKFeZ8dd4cJaTUowWyE4s3G4OOfYzMzkjKuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Asrn0K6P;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 709D6606A686
	for <linux-perf-users@vger.kernel.org>; Thu, 31 Dec 2026 09:45:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 709D6606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Asrn0K6P
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38abd922fc3so12583857eec.0
        for <linux-perf-users@vger.kernel.org>; Thu, 31 Dec 2026 01:45:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798710352; x=1799315152; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OVntVT+ZZVLhGlJdk+Aye0Cn+8GK+wLYxzSs9+ZDslM=;
        b=Asrn0K6P0aOJdCAkrYYBEGIrWRUKiuU0HTi8038XZipH+sLB2HKLVPSbE78eByKm9t
         Mq5D2fKvGUFS31tfSxj58zXTI6s93TOKpnFwSzdwFlFxuc0BXBiQ5CBI0gP14T445CcP
         36hfc/QJul3q7Fy225DPaXoVgeY/rtzqdXyRjAx0PpP4Dik+ROMg5ayx2kdppfufB0W4
         KGAXssbPD5jrQ+EJqSZ09kuRP2dsnQzBfaxxbNRNvhLEq5ek9fF6+CxmwcnkUIuvkE4C
         Cpi66uPWl3hZM0xMNn1DAyW67cich81bxg9566PCZMzBVKwdDbaytap0fWsh7LPdLgjy
         ZZFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798710352; x=1799315152;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OVntVT+ZZVLhGlJdk+Aye0Cn+8GK+wLYxzSs9+ZDslM=;
        b=Yh2vy9owKKMZb/f5aXzSuyD9OWSES1qGldfMRAuNaRAHn+nBTWgISmK+XpNaERhYJB
         cRWw4443LGDupV6JA/k+fSHuBDUecdEl+j0bmJeAFzXQnam5cgxlqzswnInZnqv5Sc/Q
         xTA12vHnh23ZESoyLNk1Qly/OVqJ/Ii8JzwS2OVPUsBUQ6KuFJtkLiGNxQ2PGhd3tuS7
         YNTce7ahFoayKCMMlypAbNr/o1FdJUkSv2xeJ4Ul3VFDAOkbzdYiIUtCQ5giox4hgoNL
         fUqI5C1rFRrNVN77uDCZc9i6KK7LeH+pG+a0w6ftUm1DOsKqZqwVP3TTJbBGm9Dpz4x8
         +l4A==
X-Forwarded-Encrypted: i=1; AL+hErGrRWslpxW5dRQBWJ88Nh9JiE55f4QS2umAh7QAKRg2KnGwZN7dBDpBbV+Y6QmdKSWHxOrgovcfY8fwvu6uv8nQ@vger.kernel.org
X-Gm-Message-State: AB4q+uFlMBtx655t493ObPloy0MnrMbdmMvWIRzFwJ1gw9iB8ROxGara
	CPrw2yWKbvzVhthhxqaH69VT35MEF6CfxDf4bO+3Uqgazs6NvRvhHGKFf925mccuKVk=
X-Gm-Gg: AZFdTZfEj7IzqCOd32fXUVM12Q+jqJdg8qcqW20dNlJbyWZU91eOrnA7j68PI9gQZxe
	YYHTJpRS+r6vWn9ofGbANv+otJFZrAopFQLTRULKWr71uNi6aYwfywJwxe8CHRh1QbDmIOTbwUB
	3H047F0RfX69rVBg23VVwB2PJPJi2csGVfc4KS0VEc61BjE1WMgErYF8cFurvUl4/X6uFJFnMzS
	pDyb/V6U9WqPo/ZIRugd4sFO+e2wAL4bkNJO7zNOqfFd69jHrTgDfzoL+lsMmHjwCmkO9CfbDft
	5d8rFPjyhcDnXf5JLlli6erb/qNPtZ0Szy4GyLXFM385nxjxcWMeJD4WsJVO2wF0TSOQMG1aA05
	1mcHgWaPU0zITfjAzb1u8/S9qepw7m5l/2RM68wYTnW+tdlZOIXbXxRSmUi/GusKed4AC2xB3J/
	ZttNX3Ry+xllVqtE7CuBWkRiUTglPpvi/hY1E76CZ3J37ays3axp6KI0/weoaOPTL7TsKNzn7jq
	5G6mcqHDNq7gvX4X+TshegoiJMrosJN8IhM5Hf8TNSdLZ5YWdSG9tQAxVThXjMQDAZFhyxheG2B
	qQapXIM4UUIVDiD0P55fBYWNFwgAoOEjT7kyVqn9NHCORZHJN08OoZgKKiTv5AAYKDv625EQwoe
	tZsIc42zmGtBgCbYk39LbkH7L3qklydQd+nLk/gi6PNFj5jx8QQ==
X-Received: by 2002:a05:693c:88c6:20b0:38d:3263:e359 with SMTP id 5a478bee46e88-38d3263e682mr17806694eec.29.1798710352487;
        Thu, 31 Dec 2026 01:45:52 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm68901157eec.27.2026.12.31.01.45.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 01:45:52 -0800 (PST)
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
To: Atish Patra <atish.patra@linux.dev>,
	Anup Patel <anup@brainfault.org>
Cc: liutong <liutong@iscas.ac.cn>,
	cuiyunhui@bytedance.com,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-riscv@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/7] perf: riscv: Fix counter_idx_base in PMU snapshot restart
Date: Thu, 31 Dec 2026 17:45:36 +0800
Message-ID: <20261231094534.8784-10-zhangzhanpeng.jasper@bytedance.com>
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
index 2f36ecea3a..2a86bb4dba 100644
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
