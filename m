Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.243.244.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796007183;
	b=rorZZXeHJYEskPEI5Xn+9jX/9lFvQdhWMeHKwfXN8zwzC4qhQsZH61SfOIMIsAnspLYQ
	 ZPvB6xBpqKB21wqBJHS6Pt8n1Tls16Wfs2TxHQFdFbDvoygojepgc7rqlYW8iYiZmFuLU
	 qYYMGluXQPn71Voidz8vVsXkIV26fDeBCbQVchdwg6h3HYWgmGE+iFnXQWjB7Y/uYnhKM
	 m+QBnY2Te0XidfetRfCUoKm64oHXRUwrSOQ/qFIWO62pVSLOqwj/wNh4tCvI130YN/EiQ
	 ulIHN7aiTvZ0PcboV6CfUWnFX+zs5Ef25tHaT5XtEfvw37OS+4NIXKP4O7bup/+4vbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796007183;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=Ut6hL5nuEoTyRT0XpAVQy5g8zQbmNK13aS+5H49uzRs=;
	b=K1D+91cpmnKkCM8rH4SEZvwvveFsCehxEYm103unEwVADZxnaCGl/JDn9xFklDX8+MK0
	 T3JzkDmbqyQZjKkF641MfamOQ6G04MULdsQf53L7HY+8uwKT4OqxXn+FLfI+TXH6K+Xap
	 ZxAN9GlODD+8N9tZUpBGFPb295i/XfxCmnNHt2WTy9nTYxM0ky1exHBV+Ftv0q2z3UF1Y
	 cUxzpxu5HD/1vMwqZ510Ty6A1lVyBajLUscO4L9d1hVX6v7tazo7ECLy7Ff/agQWUV4G5
	 I3CcNg3D/d19ZvwawbsvDiMI7OvN/+xjdpHKDm/339OGScm8Bwv8+BsZ3YbhNGAcCjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinsec.com.cn;
	spf=pass smtp.mailfrom=kylinsec.com.cn;
	arc=none smtp.remote-ip=54.243.244.52
Received: from smtpbguseast3.qq.com (smtpbguseast3.qq.com [54.243.244.52])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B253606A31C;
	Mon, 30 Nov 2026 02:52:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B253606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinsec.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinsec.com.cn
X-QQ-mid: esmtpgz15t1796007163t6922b31d
X-QQ-Originating-IP: MjVfQU8j18S87NpgdtNnHUoVGq+bZJ/AqyJYXCMXAq8=
Received: from kylinsec-189.localdomain ( [175.0.188.152])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Mon, 30 Nov 2026 10:52:41 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 7170389541724438144
From: Hu Xinyao <huxinyao@kylinsec.com.cn>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] perf/core: Drop css reference on error in
 perf_cgroup_connect()
Date: Mon, 30 Nov 2026 11:52:38 +0900
Message-ID: <AE58C99DB2691EBB+1796007158.199052-1-huxinyao@kylinsec.com.cn>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailer: git-send-email-compatible/1.0
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:kylinsec.com.cn:qybglogicsvrgz:qybglogicsvrgz5b-2
X-QQ-XMAILINFO: MhOKvsv6t0fk/AeSzEQhGER4k9WVj+FB0fX85wi75gRvtNvzwAbj/7QK
	ia8E6VOIHZikEH64JZhEgxeO1a1DYREuOW3Td2L0Hxgrh/GuR/kakiy6L85Hr+cIDs0uuct
	Fev7o9dO8/w+y+btcMnepBBPLGsc4RHq3M1DMdhMxUOyUrPqwVuxbo9+YXb7IufWLCM4GHN
	xsmMESb0muWmyXpVJ2yxUeS7/UALYiyRlKlUgQlASsjcSoJ5ocN8q6CeDydBLIlQgF6wdM/
	E8uVElwhXs78lzAIju8SLyE170NLvY8q8dZ8WNEFlOfUttLBEPJE6uVNLuKvYK1lxnNMLv1
	KzMZQfnGFO46ZKQlJMVvD/O1Zjd92/0RNnYaIC1PPTwKkCfDugFrk60UDeTQ7vOg7NshpUc
	FtwUOf4sbhXqpXAytewQi0Dz2qLS4F/3ZyVXhipyRvZOuOJIltEF9RGL6NalM8PCI942Vhs
	QVB6QtAHCImV657FBXrnPniWHcNRkutLaoLxrORCq1E1Am4Ik4OXlcKNMD1CxYTpLbiDZZb
	TfF+7goVOH7Bvjf3In6pzga+dnH0nytFHwhdoXlonCDbnN+f90gEESS61zlUohAn/AMopkE
	GwpenWl++ddrO8Dl8CKxw6z9desia2kfK/cfP2DQnvfG+GGTShzRjVb0FybDxwFteZqc3Hr
	91TDSHQAkKDs3zIFlokD8Y4jpACHiF6MVE23U4sEMZlNKwvYrZxwDfqAn0wM+5mYTp4tjNM
	q9lQHTfNmT8l/78Zk6K4wjaojFR5n+QK1l5VQGaOoVn4yPxJao43pChnkL2v1QfJG3RIiCF
	QxTaBsrDNaFGbFNVhzxyV7t9OHthJz/7OJHc9TVKDO/zs/hqHY9bswErSE3W1ZU6ch1hAs+
	TjsSTiTn9qtqx6kXGaFJMfdrlcvfQH03nvfp1IJo76xZmKbAYehhB5s5V2d4y3in4pVjV5u
	zW30BFnU6ydkFeBXnBzGzSsksg6zsV6vBTsOyEPpE2MfA3YIRaTyJx3YapDm/+Kp9KMDpGA
	ZT42tuaORZJQBgyg+WQsmiSe1N/SMyprUHVzOUPnk1m0hRdlxKmYvaqfu7wJmeRDj5mG3dG
	DQFitQ+mCaK
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
X-QQ-RECHKSPAM: 0

perf_cgroup_connect() acquires a reference to css via
css_tryget_online_from_dir(), then calls perf_cgroup_ensure_storage().
If storage allocation fails, it returns early without dropping the
reference before event->cgrp is assigned, leaking the css refcount.

Call css_put(css) on the error path.

Fixes: c2283c9368d4 ("perf/cgroup: Grow per perf_cpu_context heap storage")
Cc: stable@vger.kernel.org
Signed-off-by: Hu Xinyao <huxinyao@kylinsec.com.cn>
---
 kernel/events/core.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 4ab3919..f8bf014 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -1148,8 +1148,10 @@ static inline int perf_cgroup_connect(int fd, struct perf_event *event,
 		return PTR_ERR(css);
 
 	ret = perf_cgroup_ensure_storage(event, css);
-	if (ret)
+	if (ret) {
+		css_put(css);
 		return ret;
+	}
 
 	cgrp = container_of(css, struct perf_cgroup, css);
 	event->cgrp = cgrp;
-- 
2.43.0

