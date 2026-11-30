Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043368;
	b=3zmeW4P3zxdCWq8LCueZg5iW+xrl9KqEmi0p2VcDmEM8izCYcS5LqfZtdmHXCNuVg3zN
	 hJi3b5LSSPkgHQN2LvGMBRhx3r8oiiRgklFicpnMDCeu1fwWJ0gKm43luJpCFCL4P9Lf5
	 IlqUH0VMcPlX2r8KfWUH7jFEAi+NakgcEBAlvaBDFdjPtqpcDziesSgTxVj1o4X6OnXNe
	 m1AhyGQaDzf1HnmmCzsIM3walm0lPfSe29D5EOM/UE/tzeH6w6j/VL4X6lvlx1Ms/4R7M
	 ZjJI/lhHj/i/NNEmQA0ON9ESoOCKz2Z2vBYfHqrPeea80mfYcn6e1BwYl08gi4Ld1XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=8nO8m5nI3CkRV1ykmT+uymlgm9DyQtIp8KkHOyYs+CM=;
	b=lWXxNKlnk2P5Qx3J/z8A7IQFXlrOI9kkr/kU5+qlXGOY+kLpiPa+5um85Cq/RkzJnUPu
	 ERNs2laGLMvAq0WoEH9WLQjgmHwi5IXjXYvdfcXMt1CFg21YAnLpsdPhkPu5rMWaHYLvN
	 0MvJihk+16lTKy1whPDVmxai6PMH3tmqph8nmvE5UwSvRgMh4yjDv1U7cT1beM8vB6jVW
	 vvMbdF7xJIsImf8bV/Wr+Fb0+HyfH6s9cfeDS0/+qS+ZnB6PjWNjL5fbRLZ2+QDv9ByDf
	 tuRvgbz95PGhdMfVsV6GR2HykZne38osb19WFEiGqbihSR3yM9fRinT2rWfhRJew1JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="s/NKW+dv";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C58E3606A681
	for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 12:56:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C58E3606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=s/NKW+dv
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso74549775e9.1
        for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 04:56:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043366; x=1796648166; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8nO8m5nI3CkRV1ykmT+uymlgm9DyQtIp8KkHOyYs+CM=;
        b=s/NKW+dvbjnR3d3j6+HbwhKT7D3u8074kgX1IVUNNlhzoIfyAYuGHOFogZFaa4hARX
         Belz/dORQGej3XbkwMpOzKzL+I/nKX2QnGRnECqDCoKuE+JrCcvwUgWsftHUIu8z4IYG
         0o/gzkZanWSVy+73KKx/VyROvMGhPjOaurjs+gEj6cpjpGGMf/0hLatykGPGF9td1jOr
         7XGJP9x54as/gTXUjd34HKZH25ROvhKCl+YetoAXl3FcNrPgtMkrp1oVTNXaHFu6i5ty
         xw9kTrqUeth4prE7NNtq3d5+vcHtfmKLiy3vUY2FhMopIhW5pRLicziiLruU9Avyg97x
         lsog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043366; x=1796648166;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8nO8m5nI3CkRV1ykmT+uymlgm9DyQtIp8KkHOyYs+CM=;
        b=g04jaKJw8xePGl+PRzVggoVRKOwhTy5H5rg2ta2T1yPLmlmDxWJoYbzb42xIunbZun
         ERl+m1UYq0iWvR62w4Vhb3dzV+4bxldCZCrK/Ze+BUM7FCeKbkFrIfIc56dpyX3v/MY+
         NHM+qhWUvfWR+vLM8UQ6Ebhfp/DC8VxFebLX0RIq+IIfJwbl5/dG3jFW/UaoEQECGMUj
         Gbc13Vc6FEeWoy4875Qqk9IQWdJH6pcVquUIRxvxIAUYMLrUJLOgv+jgvWlEwGMqe2Kr
         cLd8CXdGGuHMM9xIwo+ycWSzuwjnUnpB2YUJnsN5O/74xc9xnTzCsFod00iexQwT4230
         5n2w==
X-Forwarded-Encrypted: i=1; AL+hErH9yunBiu9FOt3ky7+ZvVjbWEKW7AIQSW2o4WUp0a/B09C00+w5l4IT4HI7h1vpVqwnd5P1reEv7uyjWOc+YKX6@vger.kernel.org
X-Gm-Message-State: APuU4Z+/aXO4cobR3vnTQxKgrpbJaMW/qNsKtAl/M2rdp2Qzp9rKKj4r
	uWV74IwUcwF62Kv3p5W2BlQg2N6QnbdRSt1423t5zO8VVCVtO86qzjmOhm9du8VZdaA=
X-Gm-Gg: AZFdTZfGo0BqcBRUyIL4KKzIm8pcG7jxOxmISovUoHjxagY3EQTn1IMpiiwsrTe8xkD
	gY5Ic5KCzgzsBywCtBd82vXMwtceHphLqG0GMX6XGBLzG3bO4lWejBitpM6vrMmcTxtbxO/ixQC
	tmkAKJV3OFkKST2QKUHSZrC8NWX/p/TkfMQNMqQXeIyGKrpkcR1STg1YUPfhCaGGn3i+h9q9jTH
	VbEotqSMiG/TkMl41mCHH6RMNoGb/PC+U7z8u2QBEQ5gKbOOzoQ4jqCngFBTA+JCHHSmIYJlBw+
	o7u1l+FPtQNN2uClknt9s9uGSFsGlOf7N5TXzWQ6wAgyQcHWfK9lzzGcJu/9Z+vUJJe/U242HT+
	iiKRlzjt/Zq2En8E4Ps/Iw8B/JOQZVAiZLGrQV+GVCl6tGi5qr/BgChlMI03LaFABKKQMImKriV
	IV6GFBRtrksY8Q14RiEg5Pz2yIcKdwsYX8mG9Glge3EAtzZG7+Fh60VsZhs2DqVyHI48GBd0kWF
	PrT/sCcQBpenbEkWOpxgAAuIKuOGzk/8jDU5s+iuB4jBIahYuNjl26ar/SurlzbZzWE7GuUAhO8
	UNS23Uu5U80UR3SSEGhGIpSpOMnZabPCYg==
X-Received: by 2002:a05:600c:3b91:b0:4bb:7e4e:de53 with SMTP id 5b1f17b1804b1-4bb8881059bmr811833265e9.12.1796043366311;
        Mon, 30 Nov 2026 04:56:06 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.56.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:05 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:18 +0000
Subject: [PATCH v5 06/19] perf cs-etm: Don't drop previous target for
 kernel samples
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
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-6-f1bcc4d18c9b@linaro.org>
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

The branch target of the previous sample is used as the start of the
range to disassemble, but if that sample's DSO is "[unknown]" then we'll
drop it even though it's useful information. This happens when recording
userspace only. Save the address earlier for "Trace On" samples, before
we get to the early exit condition for unknown DSOs.

In a later commit to change the default timestamp interval, trace will
be collected that triggers this issue, so fix it now.

Reviewed-by: Leo Yan <leo.yan@arm.com>
Tested-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/python/arm-cs-trace-disasm.py | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/tools/perf/python/arm-cs-trace-disasm.py b/tools/perf/python/arm-cs-trace-disasm.py
index 1812ccaf4b20..5a7daf927bea 100755
--- a/tools/perf/python/arm-cs-trace-disasm.py
+++ b/tools/perf/python/arm-cs-trace-disasm.py
@@ -52,6 +52,7 @@ DISASM_CACHE: Dict[str, List[str]] = {}
 DISASM_RE = re.compile(r"^\s*([0-9a-fA-F]+):")
 DISASM_FUNC_RE = re.compile(r"^\s*([0-9a-fA-F]+)\s.*:")
 CACHE_SIZE = 1024
+PERF_IP_FLAG_TRACE_BEGIN = 1 << 8
 class _State:
     sample_idx: int = -1
     source_file_name: Optional[str] = None
@@ -252,12 +253,12 @@ class TraceDisasm:
             print(f"Event type: {ev_name}")
             print_sample(sample)
 
-        # Initialize CPU data if it's empty, and directly return back
-        # if this is the first tracing event for this CPU. This must happen
-        # before the dso == '[unknown]' check because the initial
-        # CS_ETM_TRACE_ON sample has ip == 0 (dso == '[unknown]') and
-        # carries the starting target address in sample.sample_addr.
-        if self.cpu_data.get(f"{sample.sample_cpu}addr") is None:
+        # Initialize CPU data on the first event and whenever tracing resumes.
+        # Trace-start samples may have no source DSO map, but carry the next
+        # range's starting address in sample.sample_addr. Instruction samples
+        # in the first range also have TRACE_BEGIN set, so only check branches.
+        if (self.cpu_data.get(f"{sample.sample_cpu}addr") is None or
+                ("branches" in ev_name and sample.flags & PERF_IP_FLAG_TRACE_BEGIN)):
             self.cpu_data[f"{sample.sample_cpu}addr"] = sample.sample_addr
             return
 

-- 
2.43.0

