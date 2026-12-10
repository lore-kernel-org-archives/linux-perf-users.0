Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919987;
	b=LWobYaKV6U5O6aGWcLhGe1dWYlJaDbp0DnNFaSXz6ZyWVPO5R55CF13Rf702WmAz69iL
	 hsaKjL0aJnYO5AmVuw6szZNLfWDrvfxcSI0jJ1+3lL8XuVzUXLEdjPpmbEO0gSHmFPtcD
	 MvRrt56A5BWKJ/0Va4ePZ84RbaJW8qCw6+ywlyWgKiRzyo/IMSkKVgTtAP8+jHg6jG4Zo
	 +Um2zZ0mpyIbQ2KWJqtRY49BLELpHr/n8uxoMfb6/UJN/ZjK6364rsiUr2A2SjYN8ckQH
	 FVfbBzHhLCtFJOzIr59oinFEQgUJubWYMRoDqUADSMjk7Vo/qhIHHMQ5ZnaKvY5r+WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919987;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=Zl5SwP51vv6AOEtStHFe/Jp4nF7FDn7R4O0DX+49ZcA=;
	b=UtVPkxW087W1Wn86uB1hIixN5z7ImbHW2Y8Xk6Yfb30SxkuAHdgJ2C1O9v1WurjRsft3
	 KZ1H7dJex37zclYd+ylYCN38GKsf9MI+B3vsgag4aEMP1SFknxBq9icc1BPT8lOKvLsdL
	 lX1iHzeILfnTAJ7ZKw5dn4RbUSX/dyNMIF9s+FD7QOESYUOzXj0ZKPn3BpThBRnhb3wq2
	 9K4DB1TZdv1P0cT8Cj2oPjWr6sRfnH9yWQy7QTEt1nWHfvDE6QO5GBnZtWptXlGw703ie
	 Y/W4WD1+x658ykxZl+d+GBEP3M5BoxdzemhJzYh4jaRDmnHRhoqaj4RB6b+vSPga0Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mUD89lNL;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7836660A2638
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 16:26:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7836660A2638
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mUD89lNL
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-48e09aa5264so498577f8f.2
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 08:26:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919986; x=1797524786; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zl5SwP51vv6AOEtStHFe/Jp4nF7FDn7R4O0DX+49ZcA=;
        b=mUD89lNLC5hTFuRgN79/De98AQC7cq8cxzaj5Jsu3sHnFBmgWsf/VQSSXvvS5Msh4A
         /UQyMMt9mmgbuxroqs9Hk2SVsLviBczMIwpPvtsRZX2nSSIdTAtV479BbVDdmg6Cu94O
         LToQ1lXs1N2cdXQjpZZoR+D3DLW3R91sybMXF9FU8ZHymmbg6tXMS5oPebKlp8jNjaLR
         YRhL8XfWtp8+d3uo6PhXs+2w5eACYbQnqO1HJ4smdxBOKuypr3kW3GKNE8kXUtymI2/N
         tsWOh68GB7j5TAqO/roW1LZLLE1XISrfOBe18nL9x/2zw3eh79080t81OQmN9kJ45joG
         c2+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919986; x=1797524786;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zl5SwP51vv6AOEtStHFe/Jp4nF7FDn7R4O0DX+49ZcA=;
        b=VLRFpF0L1AXQmO9FFU7UgX4gKpiDekHOYLXh5luQCfzkYX0ZlZLrBlIAwAlJNMsGKl
         OQvFx76JeyhX9KPc0IoTknbC2VWi4Oz6bTptmJDzHq8vJrRigSY4zsaJk2c2Eh62m865
         3czKwP3MvtwEqnjAJR8SUZ9FQtgsgydAbCR/hBxFh18p6Uv6Sw9ECbYUrU6Mr4fTzYvV
         1PcDMBPwZAnm7vxruTLfEESM/APzf/z2dvCPg49aO+AVTpEMGYUXysWu2HbrGmkNhvEk
         WdnTzX2vqumavQ1QBsW+2W3VlMeZQKnW74tUMVhixAEyhbvSB2s54TAcxenSfdouFALd
         5fAA==
X-Gm-Message-State: AB4q+uGr0z44hxsCEWIQ/pr/4zdeBCFS+uJXuQPO5suZFQ0ktvAr4QKy
	SFHPJtB9c3dkdflCNuztOp/cgnxIb5nww+NdhU0b4PNYRqYKr5rVk6yu+2Ih6pRzmE8=
X-Gm-Gg: AZFdTZetrd1TkgLTV5JBXbvmdSEe5SRXJn4EE2z8BKWOk2BqfyXEEiMtnDyAxkfAl1u
	DBGXsfN/H6V6qkF6talOrgNHE1JkdI4NQYLCWj2gJQb/h3tCYX2EAfo6mxR1BQxy20SAeMzL42u
	ZzCm8ElEpBofW9vZ/7bmR4yZ0nzJZFOhKczjplmBr3Pwb+WPHCDUmde0+Ql9FbnhiW2iK1ga4mp
	7WuMYzaWgCe9MuXi/Sj85rH73iMq3lsw5YKFQz5875VQJJ/ppOdwYT1HOgokiwB+CXzc92jUXLB
	cqYT6lXCUNt4V3CK+OhzndUuawQyXpsUZU8yLl7UUZb2GLUcdgOzx39vEXAEPEJpt1+HRVjpuAz
	OQDcMW/KqYqqwltQlJ4FCUotNDRtINAhgyiUQk6b4bavy+JQOyIKf1JPO5bVkjpq4SD6d8vYZUQ
	bCOvx/w5BWw09TRxYsaaDzPFS34uw0ONioybl8CuKhFtWeBmiXZSStOE2wZtg+i7FYtUxnwtQ26
	5jA3oEkzHZ+hlyEbGZZ64fYdoHwtexeJ51rpwHru5MwsINSxIbKH0zHj5CkZLwcsNKmiQc39e5O
	IlGePB4TdAwii0uS2D/I8vs1J90IXKgVa1mJ8ZH/nC24viwKjyJ4MQ==
X-Received: by 2002:a5d:6e12:0:b0:4a7:45a2:ec26 with SMTP id ffacd0b85a97d-4e045d5d726mr9959562f8f.16.1796919985880;
        Thu, 10 Dec 2026 08:26:25 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm14402434f8f.17.2026.12.10.08.26.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:26:25 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 16:25:47 +0000
Subject: [PATCH v2 27/35] perf cs-etm: Require OpenCSD 1.9.0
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
Message-Id: <20261210-james-coresight-jit-v2-27-981dc795deb0@linaro.org>
References: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
In-Reply-To: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
 Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
 Leo Yan <leo.yan@arm.com>, Amir Ayupov <aaupov@fb.com>, 
 Suyash Mahar <smahar@meta.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 coresight@lists.linaro.org, James Clark <james.clark@linaro.org>
X-Mailer: b4 0.16.0

The new version has the ETM4_OPFLG_PKTDEC_CONTEXT_TS option which
re-orders timestamps to come before context packets. This is needed in
Perf because the context must be processed after the Perf events for
that process.

There is also the new API to clear the program image cache which we will
use in a later commit.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/build/feature/test-libopencsd.c | 4 ++--
 tools/perf/Makefile.config            | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/tools/build/feature/test-libopencsd.c b/tools/build/feature/test-libopencsd.c
index 4cfcef9da3e4..cf4f086960f3 100644
--- a/tools/build/feature/test-libopencsd.c
+++ b/tools/build/feature/test-libopencsd.c
@@ -4,9 +4,9 @@
 /*
  * Check OpenCSD library version is sufficient to provide required features
  */
-#define OCSD_MIN_VER ((1 << 16) | (2 << 8) | (1))
+#define OCSD_MIN_VER ((1 << 16) | (9 << 8) | (0))
 #if !defined(OCSD_VER_NUM) || (OCSD_VER_NUM < OCSD_MIN_VER)
-#error "OpenCSD >= 1.2.1 is required"
+#error "OpenCSD >= 1.9.0 is required"
 #endif
 
 int main(void)
diff --git a/tools/perf/Makefile.config b/tools/perf/Makefile.config
index 576afb8ebfb6..a8e71d4230bd 100644
--- a/tools/perf/Makefile.config
+++ b/tools/perf/Makefile.config
@@ -534,7 +534,7 @@ ifdef CORESIGHT
       endif
     endif
   else
-    $(error Error: No libopencsd library found or the version is not up-to-date. Please install recent libopencsd to build with CORESIGHT=1)
+    $(error Error: No libopencsd library found or the version is not up-to-date. Please install libopencsd > 1.9.0 to build with CORESIGHT=1)
   endif
 endif
 

-- 
2.43.0

