Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043362;
	b=s9M56D2mtmtG9cxN36iyTvhsKUPJlhFupA3PpEfgrnXUsoKj+qzYGwvVbZqYT4BTpPqt
	 7yNq03glHdNY2dBCxE+cBAeo/bHlNR/KsFI/WJtqxhYU863G93Ye2HO5cp5EcE2N6ItFR
	 sd//NBQnJoY8DCakTAsBfL/L2jPKk2vBUUPzjyM1TAgxu+2uuvjiVt0U7+HNM3F6FFuO6
	 ZbaLNgH4C9RnM890uD9rv8ozkmI3T6FWAUVZcb06CcxnAwzeQZ6Q20CyBRn/pIrADt5o5
	 A9zh0jVnOX/K0ellmN9Czm91jWSpnU/N7TyAflgUEHGMJPxDqMWSJkvif4/AKTqLIOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=W6GeqvCDvQ3QbN1jcZxC8ady49yeVHXTODTPfPeIuGY=;
	b=nkPnVVfpfeWaXA38ZE266KXlE10hmN5XzV9BVMgDnahJBvU4F5Q8y+TYWAz06lJ9BzXu
	 paHD+OPDSxviT0G86Oe8nXMXRrlukU98Bqn08aMjIbZbBss1iMMp7rstzH/tVq7UDGUSs
	 xPVmI5FVqWL3s4Q8eXT8BgIduIE+61x6scnR82oPepds12ksbFBAh5s0WwiiRLNpzj8no
	 SPDP2NUJeszJoDfTlKWAMz0ugJAT0rh9HxQASbvkSPmtd8bWbQ7GkVDmoNWMEZI1lcR0e
	 acUlG3P3feJCPNOgnprsSlSe3BtsThEOdMhdl3RMI4CeNzgaHoqiaMJ4cme7lXt87rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Gy11ywmb;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCCDB606A329
	for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 12:56:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCCDB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Gy11ywmb
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so45897705e9.2
        for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 04:56:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043360; x=1796648160; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W6GeqvCDvQ3QbN1jcZxC8ady49yeVHXTODTPfPeIuGY=;
        b=Gy11ywmb6DfqqWC8XR2qvfDqgiYoeiv+LdzDXdnTFFh57WzJ0A/mkq1O42hNeMPwF9
         d6dnTm+Ww23LkpBdA0GVbzV6E80JdZ87S7y3N4AzPNFvKaKtp5pplBOV98mRbSptSCyr
         tzD3mDhNyJ7eDm3tFumF4KssCrXv/SELr1bNk0KijH0TtaYbbUcwDYxGHKqy0wBxWa6R
         egWxXySChOZJbY4s2jk26RltwTcv6S+D78NSwipBOHyWSIgvdeI1tD/UY9GcXvmovo0e
         wAFA9D7qvPflwyukbyC4qJRHt0WcQcR6ZxvKXJ9TuTsQBass37NCqKB56jIT7NdAfAn2
         FnnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043360; x=1796648160;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W6GeqvCDvQ3QbN1jcZxC8ady49yeVHXTODTPfPeIuGY=;
        b=J42VBZPPdpqHWoMXRzl0u2wYLuihWYMSKxmPketwQHYzbOsWvWhEJpmKfoJCyqt74D
         ndaY5iKzbUQFPAo4sGRW4UUX393aZWUPtuGCFFML/oMwNanAQNPI8R5Zh0b6p8nNh5hP
         gEBcy8u/AbsOOcgN95GM8pkpY364FhaTIbhzl5pLWFqKdP2nYoS/XHt9G8Yp21lh+VMR
         /+huqEZ3W3Jlx3VvtbOeOFyFWNjHBK3IQJrhcjHJTFLG94Exk7TFBSw9X+Wubz4vD7c9
         zLdq8vsjEsP79yW+SnFFUW3/fJdhf9IJjrkgD8N0EYq77b+6heyaQqah6NaUzqMEmvpM
         FfJA==
X-Forwarded-Encrypted: i=1; AL+hErHzO5/MKCsDw0MLge1MkibzksqecscHPAMbcrnYdYmBIEhAUhHRFJWmwIzQkKV+lTu8PPiwGlL/zovpIWeg5jul@vger.kernel.org
X-Gm-Message-State: APuU4Z99AUbYrAee1g8/b1r1hgNRlrkReuvsoYgNlDj6Stff73i/MNLb
	SX+uiGdc8ov9PovSA4pCGCnqTDx8F0EwdzpYjE5yKQsauwT1+d8twEos4yJAeogDv9U=
X-Gm-Gg: AZFdTZd7Dr0UhELC77tzMGVSMX6SYna0dOrRgM58TqqiBXrt1GD9Ergd04bcAxs0Nti
	In63/4QyY8Dzv+pAZHkZV6SI5wz1ilur+hRrBUWia3kB/Q1Olim87bBh05onQkP8CB21WmSKj4E
	dJgxAVWQDzETGOsIUTea9POOgEypPPniWFyZsRAzvaeE1zX4iwYX/eypzodb0jJe+dpite9CzEX
	9HBtoeXQm15WunrglqKMHwaV9kfPXU4WhR8GrYt61BAVwg9WgFamwWbtDu+QxDcVKUYlWUFcEfa
	6WXKX8fJlGZt30CdNgLLBjAhZ+Bb+FPQ72kUrPvfhf72U/UxOGt9VjH7viEnU3YEZ4pA4XLxCBo
	LdOy5lV17C0gdGalkT/wL2x/PGF6t39ujZ6CnG0CkEso2dEj1t5Jz6kJc8I33GCyQZKASuTuVPi
	CqrGNoNUNgJUh/crVutTxFjF+ALipnm40EO79IQ1rl9R/2c3GxhiodMMXPAwO4zMUb/c8iwy6UX
	k0maB3kL8maTrfOnzZMPTKZjUSYC5iYtT9+lwRiZLw4W7T5fFFtZKkTXmLqLueR1ZC2LzhSW8JD
	LE0S5l59kdpqIzOxqILY4znU5MFXDoySlaSg1LfrU/EB9FmKCwo8EA==
X-Received: by 2002:a05:600c:638f:b0:4aa:2339:a375 with SMTP id 5b1f17b1804b1-4bb8880607cmr639734905e9.13.1796043360237;
        Mon, 30 Nov 2026 04:56:00 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.55.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:55:59 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:14 +0000
Subject: [PATCH v5 02/19] perf cs-etm: Warn for invalid timestamp option
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-2-f1bcc4d18c9b@linaro.org>
References: <20261130-james-cs-unformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org>
In-Reply-To: <20261130-james-cs-unformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org>
To: Leo Yan <leo.yan@linux.dev>, Adrian Hunter <adrian.hunter@intel.com>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Mike Leach <mike.leach@arm.com>, Leo Yan <leo.yan@arm.com>, 
 Will Deacon <will@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>, 
 linux-arm-kernel@lists.infradead.org, coresight@lists.linaro.org, 
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Arnaldo Carvalho de Melo <acme@redhat.com>, linux-doc@vger.kernel.org, 
 James Clark <james.clark@linaro.org>, John Garry <john.garry@linux.dev>
X-Mailer: b4 0.16.0

Instead of silently returning an error, print a useful warning.

Reviewed-by: Leo Yan <leo.yan@arm.com>
Tested-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/arch/arm/util/cs-etm.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/tools/perf/arch/arm/util/cs-etm.c b/tools/perf/arch/arm/util/cs-etm.c
index d2861d66a661..acfdb3f53821 100644
--- a/tools/perf/arch/arm/util/cs-etm.c
+++ b/tools/perf/arch/arm/util/cs-etm.c
@@ -176,8 +176,11 @@ static int cs_etm_validate_timestamp(struct perf_pmu *cs_etm_pmu, struct evsel *
 	 *  0b01000 Implementation supports a maximum timestamp of 64bits.
 	 */
 	trcidr0 &= GENMASK(28, 24);
-	if (!trcidr0)
+	if (!trcidr0) {
+		pr_err("%s: timestamp not supported by HW, disable with %s/timestamp=0/\n",
+		       CORESIGHT_ETM_PMU_NAME, CORESIGHT_ETM_PMU_NAME);
 		return -EINVAL;
+	}
 
 	return 0;
 }

-- 
2.43.0

