Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043375;
	b=2wLJJJTSsp/s0X7SzJNqgQ8MnPgzYHY7j9K7LvK6C1KlOkjZKzQLykdJgBFT0b+c8Z0T
	 Otx7qI+YoKU7ZJdvoeR0gmtOuFHanpSpkqweQTbz8Xyc9sZolx19JIuCsbVj/eHHOc1X+
	 bPsTj+Hur0NHbZT4CsfMfeTWnjc7GWgg1HBLEayw3PW/JzcnBv4zppE8hdBBk7KnjmVsy
	 XHTMBoxoBugzHZKEE/RS67D9/ejlmrBHzqkzT8c2a++9f3GHY2+o8elkE6asTyKUAg2Zz
	 TIigdkogWfAHSRzRWBMoBf/uTxCGGOUh2sxGZuEd7ULeiHBctu4fN74nMs9fVb1FbJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=xOAETBgVrRDg3VFgJrXCa76VJyT69uIwrU6aIPxjWeI=;
	b=JUrzIFHa3dYHthht9SUPUIhd5pVeK1cNPxgMx8XZCMcoR3DaNDetnajN3oqLd8GWlf6W
	 iZnNH4MuW7pxoD997pJTW8k0ge3Jugyp1GfVyOg2viD9PTmRt5nMaRrhMGvmNZ8DOUcdN
	 wGSqLkAKfQXHvPkebmD40ZXISGuHgHXfh9Wd2b7o1n1m6drZcRF73ZQWfGvz7cZI91RUD
	 US6rQEDZQNI9ovJvR4czzAw+pqiRfrhpVmkgFgDgroLE6KBoZJERwM+rI9PRHEwBIoeFT
	 i3VLnb91BuKhHvrGeuSXSUNMwyxj1d5rtqXMJQ3KvM6EgfFeDbrGCQaZKKBwwVg/g0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bvB5UM7I;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DA98606A32E
	for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 12:56:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DA98606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bvB5UM7I
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4ac95761c85so80891795e9.2
        for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 04:56:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043374; x=1796648174; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xOAETBgVrRDg3VFgJrXCa76VJyT69uIwrU6aIPxjWeI=;
        b=bvB5UM7ICQ0uYIT8FzZt51WqSzBdxUqpg0QfyiNniaPYidhSz34kmJOvU7btjci3XU
         Tu9sBgNoSuqcq9wp4ruK/2hrTXZXpn8+ZcMPaNmHSBu1PJUQLclA7+YI7DVbcIMQ3RXm
         +3Pe3BQdIwNxMlnh6OfnWKJMx2ZStOdeFJmn1iIyUQiZO2Owfm6Nk/gO1uF8fe0nc7xS
         KOoBqazJtq+uZ90CwY58rFqY0IZuVGa4YTOfDAuzFPme/YR7YdZGbesjzbVp4/h0QWYD
         FWHFsyftugAXluM+xs2jc3MxuDyrpU0Y7Sd2oS0kzZog0CWg9M/Rwy3cpIiIMxzwO+we
         0RGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043374; x=1796648174;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xOAETBgVrRDg3VFgJrXCa76VJyT69uIwrU6aIPxjWeI=;
        b=lsPKMsRgWAgJTssdDJG7r+7Xg+QnvuHMK43zoS19umvMfoJz8ncklBOn/TtZcOpGni
         +PQlcdqa54VZ/I44coqpWbrj5CrBtZZz5E1LzAxuNErtfUAiuSsgvPsyJ88HlYJ/ZqpA
         xfCGoZxLv91Nd/PStTHJvklUOm5YFxlg/oLtoTVcAK+PRZ0AvUyKkrv5mAZlS+A+Do7q
         yGET0vaQk26FuHAAUt64yw2pKUIBvHVLRZX/DEQyGtl6i0oUtlfOFOyh6v6Uypiw9atR
         XVpUDOgswaOv8LUHaqhnE3evTveEkejABcDTq2Td5LShsCvE9RP423L7egzqaxzraFJ3
         xHyA==
X-Forwarded-Encrypted: i=1; AL+hErEsholkUSzsLTMHnCXV5Lbt2Xnh+GTO5+7a86vC1geWvuwJ4NNQsc3wRbyXGkRgCLRV8QbYq/aMYovLEQ/fODMQ@vger.kernel.org
X-Gm-Message-State: APuU4Z/T/1QHD1eQ95YOuPjIkUm5SRWwfC5dmb1LH+ii8rURp2LVBd55
	gUgAY+WQY/qShzqVpdekXigLtcMpUIj2nc1KvrgO+WAxRlWZhiI4FI5PZ1xlj26X30Q=
X-Gm-Gg: AZFdTZelcdIoufi7Jy68aMMu4r8aSEXcA691gd6TTIuieGywuf/kJntkpb/7X84JpLS
	3RNvJZ4ZjwO1Usbhihz6/vXMQpArKP5akt0uHhi7/HDLJAPU9vmHSoPTlAkM5lAif9QWqecYlUI
	DSnkG4mQevV9IuoJQ0Nev6OBCwjcHK26q2rzc+mt6Q7dM/SJraijxua1GEyR6hk0WvFh38bDFh8
	n+ENQDGgSJd8vea7W3mMOqJFsRpC5UyEKuHNwa5kYKIT3X4ndBfAv4y6+esS+LK7DiYggKqqjUR
	gonCpfUpKgk2khKJHT5miKPXNVbYtCVtp0MfdF0MGZPxMg3jANxR1rCtDwJFYXyJdkiQB95zC+I
	Qh1c+AtA5/fShRBK0fHNSmX9EFGueEAAhCZZtJfR4Vm60FcT+R1PF1ou6gqt60r4uzwQc+gtbm8
	ylkeF3P7GiItI4rpFO5T/QA4iEhSGyQZeFX6W9mMfqutwqR0vtW30/FZOw3vyrN2lpnrR0Xr8pd
	/sVot9A9LRG+nywVHSa8bKjzCd3ifBxPUE29eE79uCVH2gW80hkFivZyMfwFrYUIrrLEdinydpy
	BnbHW04PhLfS3FhyO5HH4MSNoZ1nB56C
X-Received: by 2002:a05:600c:c4a2:b0:4a3:59c9:a744 with SMTP id 5b1f17b1804b1-4bb88807d87mr681423275e9.7.1796043373836;
        Mon, 30 Nov 2026 04:56:13 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.56.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:13 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:24 +0000
Subject: [PATCH v5 12/19] perf auxtrace: intel-pt: Use common snapshot
 pointer fixup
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
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-12-f1bcc4d18c9b@linaro.org>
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

Intel PT has its own wrap search but the same pointer fixup logic as the
generic auxtrace_record__default_find_snapshot(). Replace the duplicate
code with auxtrace_record__snapshot_fixup().

No functional changes intended.

Tested-by: Leo Yan <leo.yan@arm.com>
Reviewed-by: Adrian Hunter <adrian.hunter@intel.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/arch/x86/util/intel-pt.c | 21 +--------------------
 1 file changed, 1 insertion(+), 20 deletions(-)

diff --git a/tools/perf/arch/x86/util/intel-pt.c b/tools/perf/arch/x86/util/intel-pt.c
index 4c183ccf4e5b..654da508993e 100644
--- a/tools/perf/arch/x86/util/intel-pt.c
+++ b/tools/perf/arch/x86/util/intel-pt.c
@@ -1151,26 +1151,7 @@ static int intel_pt_find_snapshot(struct auxtrace_record *itr, int idx,
 		}
 	}
 
-	/*
-	 * In full trace mode 'head' continually increases.  However in snapshot
-	 * mode 'head' is an offset within the buffer.  Here 'old' and 'head'
-	 * are adjusted to match the full trace case which expects that 'old' is
-	 * always less than 'head'.
-	 */
-	if (wrapped) {
-		*old = *head;
-		*head += mm->len;
-	} else {
-		if (mm->mask)
-			*old &= mm->mask;
-		else
-			*old %= mm->len;
-		if (*old > *head)
-			*head += mm->len;
-	}
-
-	pr_debug3("%s: wrap-around %sdetected, adjusted old head %zu adjusted new head %zu\n",
-		  __func__, wrapped ? "" : "not ", (size_t)*old, (size_t)*head);
+	auxtrace_record__snapshot_fixup(mm, wrapped, head, old);
 
 	return 0;
 

-- 
2.43.0

