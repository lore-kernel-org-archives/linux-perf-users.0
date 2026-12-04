Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369539;
	b=MJ7YtmNW6XeUX1DF9n7kbFQ3qWltSzLgY1NFM1judYzKhWS5MRhOFfNUWVhnaEMa1w3K
	 TTmGly0BRs+MPqRj2RrClbiWt+XtdqZgrV8ZWf6DmRRMafaWFKEOkYnnmrXR0pqZsUGuZ
	 DLB6824ZAurn9XC+fM0gch20Syg6vnIfV47RKTLmlTTleh8/0KNOYxb2A7VhcRBNMJ/EU
	 ALSIYI8KGCARO4ndvUSjwgaProLpGYfGMoUpz9sDG9zGQr7/eVKJSWg3FMDnc50faHgU0
	 etr0lRRU96+odcSqKvQSxH893EralK1UmeuqgRKkKWh4y/HyLiLy30QKe34AGC+JVgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vSSXetiA/k3HTaDnGmvXSkfjQhvxU2DZfvx1goE13Do=;
	b=PKHOml4NrzmvX2W5nmVuClSFEJcBTTpZVuOSsIgBogdkoRcbwnELgbJZFVS15r6JLVgL
	 IKkeX43hMYckCslwKSX7nl6rVc1fxqWPdG1IEBRtlaxlDMu38aEj8IhMlWoCThN++QDsK
	 597ecz6w8cIov/UoO56d50tFn4UMzkGvuYveiMnnFt+VtwXM2HIE3cmy9a8KFXLxlZsIC
	 ZMoBncr+5WP1REQcIPE1f2XJruu/PyOH07Snk/CS1E2TxnbNQxbCM90s6n/SJz77dL1wl
	 DGIabbmjMTehRZCcxTjH50RkeuQIHpbNlgdwUmR1fSoPkFHuqMEppzwS9ZWm8trMP3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="O/S3yJZn";
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 666C8606A682
	for <linux-perf-users@vger.kernel.org>; Fri,  4 Dec 2026 07:32:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 666C8606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O/S3yJZn
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2f19728fa01so4129955ad.0
        for <linux-perf-users@vger.kernel.org>; Thu, 03 Dec 2026 23:32:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796369539; x=1796974339; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vSSXetiA/k3HTaDnGmvXSkfjQhvxU2DZfvx1goE13Do=;
        b=O/S3yJZnVM2FUSrOnzPffnOPvTZsAigACsX/Y13M8tXocZSLX6qBjCGNrFCvH/LHnz
         +O2G/au8/wV+qa8EdDU3THV7HvxtZ469vJw2Z/tkWcmzQwojZLG5fUDfMMRtYwGTwDrD
         FzmR75amD7kQ3hg5Nsbmq9Ls6+LI1dmdDBm3RfhI+usauOx/QpSbb79jxzHiLK5Rvjgq
         ryM+fZ9HBPEBf44T+iwbrcR1GI9hBVHPT1p4IuyohuVOHrhtnsFVx8Xx+ClSxXdQ0uoY
         BfZbNKC+GN51u1/1OnRwTV0kB8OTLCbqkug2C1MEMQ0FYkiRjP8eliRAALjMbwtGsLhY
         R1qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796369539; x=1796974339;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vSSXetiA/k3HTaDnGmvXSkfjQhvxU2DZfvx1goE13Do=;
        b=dffl/Rp6UKJzufPTNG4JFB6I/CIczt1ssWFLnaFvLMSLVx5ZywYvR6vXavNFTsPJK1
         GgburEghd1wpxiKtJz2c6YVc8t+RX7sJ4YQr9B1AcRtKjISsBJPEq20P47o0Z42CZ0us
         G+wJcSWO2CLnrDxH+o/zCNDIaKFGgoKQl5kbRsDwwX/otbZbhz/AEfqkhovLwDARp6WG
         UPd6sGvlC/pLcxSjvvvDiiu2SMVNuIS/O2q730X2SiZphVxYKOy0EN7CFDb+Mm6PcZXS
         mfo1CkV5SDjFW1T71DhWN3UlkgRwvUxLkBOAVOXaHvyTPYqXiKhwv7X5dTohmw3JxOhe
         RBrA==
X-Forwarded-Encrypted: i=1; AL+hErEHcobSyY5WP2bo9SU4fwVYXFx5R7lg+ZZSL/1jEslNfQA8YKwyIC0pGdXrX3F9g9nx9z/hW1bassGpFEDYYSI+@vger.kernel.org
X-Gm-Message-State: APuU4Z9vml1rQa9O8MM9eUqhTttt9mZBNPOFWOAfSIH/V76uQvN3+wKQ
	0YGWeylOc43MKSeji1ZwXrh7N3+WYgwJyXuNgc7kiX1WnnmqigSDwsdL
X-Gm-Gg: AZFdTZcjFqEtH+6Vqmmo3vIoJVHr4+lvz5DqZqQo0bJzvQylacXhibweZUV4DyWvID8
	JfGBxq6S94Wv2NeruspkipNt7uQ2wL6t3NiEloC5TWeK6TVRbwDmq2L5grPXHHPPQZm4iiuqrhJ
	mhj7sh9L6KeUviGsug1C0l4raA40HewQYObBAvdXgVwin9SFxZ5qssQmR8YIgmG3fXIqm/WwquF
	XVXNp9dvInfuRGERQtoAh9SNQN4rj0NuQkIMI7DO9ct715Mjynr2kvmunqR3XCbiXQYHnFmj8NE
	CBxBpFrKHCCHIW+mwz5bgv7v/NB02YVGoTplneNpsvIg7fmw/n+S5mWLc9zyKGDy3i5QJhRfflU
	jBn3jq3MO1A+gUlv6UOwqJhKxmwHj7jjL09giG2jkqrawhEDgTxFhN341Hp7dZL421Hk27BpIbL
	kULlBVvavSaC1jcjbrtI/KYDMyUcZ6zwIDJBFjy8Zk/T1sfeiu1P3WTPcyixbWMZ9pAOTff/RIf
	01OnJLi+wOqiLwue6xhEFzbgtE8/DqZuqfrBp81xht+fRoHtkqdC06iRPTAFECGg329eV3Hx8cE
	kbFyrO5LKvbn6OxIsZiJHd5meG4y6V4D59Xmf/NjH5v6wNw2oRZ45yiD
X-Received: by 2002:a17:90b:4485:b0:3b0:b556:ba9b with SMTP id 98e67ed59e1d1-3b5e0653e51mr940107a91.23.1796369538506;
        Thu, 03 Dec 2026 23:32:18 -0800 (PST)
Received: from lima-ubuntu.hz.ali.com ([47.246.98.212])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddabfda4sm2606200a91.0.2026.12.03.23.32.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:32:17 -0800 (PST)
From: Qing Wang <wangqing7171@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>
Cc: Sean Christopherson <seanjc@google.com>,
	Kan Liang <kan.liang@linux.intel.com>,
	Mingwei Zhang <mizhang@google.com>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	wangqing <wangqing7171@gmail.com>
Subject: [PATCH] perf/core: Subtract accumulated guest time after guest exit
Date: Fri,  4 Dec 2026 15:32:06 +0800
Message-Id: <20261204073206.3395313-1-wangqing7171@gmail.com>
X-Mailer: git-send-email 2.34.1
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

From: wangqing <wangqing7171@gmail.com>

After perf_put_guest_context(), is_guest_mediated_pmu_loaded() returns
false. As a result, __perf_event_time_ctx_now() does not subtract
accumulated guest time even when exclude_guest is set.

Fix this by subtracting accumulated guest time from the total context
time when exclude_guest is set.

Fixes: 4593b4b6e218 ("perf: Add a EVENT_GUEST flag")
Signed-off-by: wangqing <wangqing7171@gmail.com>
---
 kernel/events/core.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index e870f12c3ad8..0b5127b10786 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -887,6 +887,8 @@ static inline u64 __perf_event_time_ctx_now(struct perf_event *event,
 					    struct perf_time_ctx *times,
 					    u64 now)
 {
+	u64 time;
+
 	if (is_guest_mediated_pmu_loaded() && event->attr.exclude_guest) {
 		/*
 		 * (now + times[total].offset) - (now + times[guest].offset) :=
@@ -895,7 +897,11 @@ static inline u64 __perf_event_time_ctx_now(struct perf_event *event,
 		return READ_ONCE(times[T_TOTAL].offset) - READ_ONCE(times[T_GUEST].offset);
 	}
 
-	return now + READ_ONCE(times[T_TOTAL].offset);
+	time = now + READ_ONCE(times[T_TOTAL].offset);
+	if (event->attr.exclude_guest)
+		time -= READ_ONCE(times[T_GUEST].time);
+
+	return time;
 }
 
 #ifdef CONFIG_CGROUP_PERF
-- 
2.34.1

