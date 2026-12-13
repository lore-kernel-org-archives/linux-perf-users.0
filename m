Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797163737;
	b=RDqq5/nxqgErRRTppkU+aDIkhY/P6JVrJg4CH273HGv7v15sxn9JG5Ige5qqpXYTb6Ex
	 RMLkcfKUDkiTbJajN0OmvXTsHTZSUNK2k79ECLzZFeRs+nuTi4RnZLAgq1QauqayHUA/U
	 McClYyhzX5OGFQ7jA0kWwUSB3Auv+E1UCUOje85wVmrQNiwzn9yG3xgXUJJYnDX/8eQYZ
	 ud6luBPICpQGfdKZqa0ZJDw7wCUrhcZa1twT0N0Uc5d+jOum7zW30QkjndiiqZH0rHkF0
	 L4fow7euErBCTzH6qP0TBzfj2s/HVj+lfEaxLPgPY6samqgrn7Ym9uWBaJ3Uli3xHwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797163737;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=h1A1HFZuSV63mJFQuumYOI8jocox+Zz2amo6VFPyQno=;
	b=QO8wZ3OMItLVsrLa6Nc3BXy9WJXS6ygfSPeTdW+JF7i+T7TKSBiltlbNo2lyJgaUOJWo
	 ZmmNNC9s0Xt2wA5WjDbX5StAfinko4MAe+W7FLYncAdStLW/5aV/V+YQ/yWZOlsjAq114
	 CMrUZ/I1fNgoAmHL98ILQos1SkXCEh6iWqjShsOz4tI9Z69PXaGGgmW2beLJ2U4o6C9bA
	 Dkp7vzVmxs5xWla6SEnqy545+am87VPRcLeqIBaEcd44E/DJ65JYX8bqrPEx8QjkYIyb5
	 GEi+TRurVCu1/22jX3fAfDtSkaxwQ37JFswbOG7ICnAAXFj0FPiqYPD3D4lds6/A1Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=UlXhRlXF;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61259606A31D;
	Sun, 13 Dec 2026 12:08:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61259606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=UlXhRlXF
Received: from LSSP.. (unknown [IPV6:2001:da8:7001:22:fccc:93e3:ece6:15e4])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ba26736;
	Sun, 13 Dec 2026 20:08:49 +0800 (GMT+08:00)
From: Guanxin Li <202635561@mail.sdu.edu.cn>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Colin Ian King <colin.i.king@gmail.com>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Guanxin Li <202635561@mail.sdu.edu.cn>
Subject: [PATCH] perf/x86/intel/uncore: Fix use-after-free in uncore_type_exit()
Date: Sun, 13 Dec 2026 20:08:26 +0800
Message-ID: <20261213120826.2466008-1-202635561@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa26f4e42b803a1kunmb3bfed9a1564fa
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZQk0ZVhpCHk0ZQkJPSxoYT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJS0tKQR8aQ0FMS0tKQUlJQR0YGBhBQkgeSEEeGB5NQUpOHk
	9ZV1kWGg8SFR0UWUFZT0tIVUpLSUhOQ0NVSktLVUtZBg++
DKIM-Signature: a=rsa-sha256;
	b=UlXhRlXFxQcbTIT4O/SSgsjm+GdBERNGTbrnSbaXV3Lb8UcOkPv0BqiL/XpquelnLJ3e/U7aPE4wWVj5z5Kduy6a3kS7jmeE7aKXbkQCySQQq3GdAr48QnAiKyZ5jVAJg9ab7i8q3qh/H95M8RHIuIlXnEbdVewByyqeItbS+78=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=h1A1HFZuSV63mJFQuumYOI8jocox+Zz2amo6VFPyQno=;
	h=date:mime-version:subject:message-id:from;

uncore_type_init() stores the PMU array in type->pmus before allocating
the events attribute group. If that allocation fails, the error path
frees the array and its boxes. The caller then runs uncore_types_exit()
on the whole list, so uncore_type_exit() accesses the freed array through
type->pmus.

Assign type->pmus after the last allocation succeeds. This leaves the
pointer NULL on failure and makes the array available to set_mapping()
on success.

Fixes: 629eb703d3e4 ("perf/x86/intel/uncore: Fix memory leaks on allocation failures")
Signed-off-by: Guanxin Li <202635561@mail.sdu.edu.cn>
---
 arch/x86/events/intel/uncore.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/events/intel/uncore.c b/arch/x86/events/intel/uncore.c
index b2109b37ea7f..79299cb8d4d5 100644
--- a/arch/x86/events/intel/uncore.c
+++ b/arch/x86/events/intel/uncore.c
@@ -1026,7 +1026,6 @@ static int __init uncore_type_init(struct intel_uncore_type *type)
 			goto err;
 	}
 
-	type->pmus = pmus;
 	type->unconstrainted = (struct event_constraint)
 		__EVENT_CONSTRAINT(0, (1ULL << type->num_counters) - 1,
 				0, type->num_counters, 0, 0);
@@ -1051,6 +1050,7 @@ static int __init uncore_type_init(struct intel_uncore_type *type)
 		type->events_group = &attr_group->group;
 	}
 
+	type->pmus = pmus;
 	type->pmu_group = &uncore_pmu_attr_group;
 
 	if (type->set_mapping)
-- 
2.43.0

