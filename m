Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043370;
	b=izJykUoH436zCotE4XOk9fTaPCa2Q8mglk83/b3Ui30Qb7xR2IVfliw5l0D4D0NyZLi5
	 daF8R6semtzzoYG6F6xmeFi6JziD0lt+6ikaj3nX4daCM6PQ1t4knyB1gyysw4DhuEB9F
	 EHDSSv4JcX+NFEIsS8veOGnd/ZkKCisRg1x9HSrNt3DQBr0cjdT0FiJvnqDQYl1T/vVZb
	 /9XhjkT3NxbQn8DDnqAsVQWXxiK+rIZTFO8da7pASv5xQKOCFhXOF31uW/KYmht7ELCWE
	 asL9n9icmOQc6gItszhGLpoG+HVir1z1JqfZn80rDwe9dPnlFydGJRF7qft7s4iys6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=z49MEnSEMTTPulUvnX3mC1j6+RjZ98X7wWOuw2hUt64=;
	b=uChr9ZmM3FhUIdhZUp5SoQ7bi5SYY/f+o7sEAQ5fqw3T9eirCGB/rrE0ph1TgZU5WCbw
	 uGcXMyt+lowouQuLgiqhXeEXTINL61sCVmh2sXgcSUXEvunwh8Lz5P9umavqoSU5sdeRe
	 BtlN9kgNcbPdL5W5j9iHlnkuXaXeK5CdiwhnMQEKFK9qNyyjaeYHOGgGQY1foz83f6yJQ
	 HrL1+0rmQqY4dltiv60Rfh2dNKkfBb+8/vvUOxjfPfdTHqvcKrwblV26LRsOu2Lq9muTE
	 zXqIzN+sjs9KWkbTQhM1NXPx+SisXp6AaPZyQ+LpFgx3uYVqqB+TzVUd7VJM1jj3Jdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=uY2QxzZ1;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79ECA606A334
	for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 12:56:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79ECA606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=uY2QxzZ1
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so45155665e9.2
        for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 04:56:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043369; x=1796648169; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z49MEnSEMTTPulUvnX3mC1j6+RjZ98X7wWOuw2hUt64=;
        b=uY2QxzZ1L8p37ItaHH+AEhiWbU1yuAtYTOqo+hpGVlOoRg66zjoMP389gJMcKaCnM2
         xEEPR1+Nwlzpmcj05/V83zcfEkdLKSvSDnePrc9Z0eIBU3zQpRWztRGGbcuM91bIFp3H
         o+6+8MN48Ua2Uu3KVgTJ/GJd8XQ5kZRQQSuyHz0qZHku/gRybBtRQBOYNZC5sCzlx/pE
         CZ7jko3FZxayAvELDzoAz7dTUOnTGpxbXoJZQFpZBH7hFjvHLn+09aoHRD5NhvCucohW
         IzTPE17fFyLPBnxMWm1c0+sISGsXQk879+IkcIfTfUDAst3T+6A6y0Tr3ksnYRoznlfX
         Xy3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043369; x=1796648169;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z49MEnSEMTTPulUvnX3mC1j6+RjZ98X7wWOuw2hUt64=;
        b=NW4zIDV0nMu4mv0zRy0PKRl2qX8yTIHQ12MF4OnHCkyoq1YaIVsWmydYhhezgipoz4
         KRRplwaH/W1bO5mHT8GamupH93RYmF3rj9RpB0jpUfRp+LF0L+CeP+rb/X5cnytoe2av
         7ItbvWh38IBfZRZkM2IvnJlKMkkKHt4LjHOv1zaaPcNzUhxQ+/HzVLpvsLoaT0FCwucY
         YXFVdPnzir+TzMKQGI6G/y5ewPSxnVk+d0r+JN47qq5k2RZh7D3rND8ZiHcx8YGoBH73
         8oMnd7BUJkOz67aGfKwr+HKKsWhflVLE2CKSGGxenmTcwTxFMowX5g4jUP/4kIm2j4oX
         reVA==
X-Forwarded-Encrypted: i=1; AL+hErFudZ/kQqTYqKYFQm6EpdsPC9+XGD2wfnaWsu4WT+Y42lh4wQodrqK0QKdNuBvLNKYiJbYQXp/Ly2Tn18g+pj3e@vger.kernel.org
X-Gm-Message-State: APuU4Z+Zawq8sPfhIBqHkfZ3FUIJSQjtk/i+06oFo8b/UymEAvvmCvJe
	X3oo27ujXlm/y2TB6YorKvZnTAzis+t4vBxEZrTPtnYWJlIHr9LtnfNQSah630Xmod8=
X-Gm-Gg: AZFdTZcflGrBkweDCwVDK7nan9+Z3OM9ow1W2HRC7IHc8o0r9WSFlXVnMwUwCdPjow0
	NdbPaL/JJXTEskSWP1s34dBBiEXbwQ4YDtc8ubb+0KXqDVhf3e/IMv8Q4jbEZfhCb+SOgq67MyW
	JeX3NyHtgVfyywuD9YnNhLwePFJGD4WufSIgM9vNflJxpuyBB9zjqQsh2Z8h4I8id+FvF+bVjeG
	mAkwZWJxMaKXkIehrQgRIzyip1wAPtWQFXc7PIvoGLFhGHL11q53cyuPe+qUkuzGAq/QcHuNFqx
	xzw9+H7XMegm2Y5E5uGvz4IEnYUTbRwfoQcgIojmPZtloTaJhngk/ZFe/SrQF2E1Pj6U/8d+Oec
	wjodXioAcW3IMkYDRgqfj3JDuLdzjBpUZvYkuASfaOfx3zwP3Mvmym258F+hehfgu+hD7RjZlS9
	xH8G3nJ6Siks+rSC4prB4GDxxq5MmZkpjE2nvHv8trX5P01aOFqYUi8D0TSDmCyfA3k8Ftfy0yE
	yV/s5RGfhT0GvI0Oq/VYNiD5nB9F/P03WLpLmk0XJFAiWeXoCJAJ4xbiGAfmjEKmCiS2t56EbF1
	nKhOMcBuzKf/yOpkhGHIVynHPAhNNIom
X-Received: by 2002:a05:600c:4e48:b0:4bb:c507:3d74 with SMTP id 5b1f17b1804b1-4bbc5073e19mr55964535e9.30.1796043368828;
        Mon, 30 Nov 2026 04:56:08 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.56.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:08 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:20 +0000
Subject: [PATCH v5 08/19] perf cs-etm: Use instruction length in
 disassembly script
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
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-8-f1bcc4d18c9b@linaro.org>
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

The disassembly script adds four bytes to each branch sample's IP to
include the final instruction in the range. For an exception sample
whose IP identifies a faulting or interrupted instruction, this
incorrectly includes an instruction that did not execute.

Use the decoder-supplied insn_len to calculate the exclusive end
address. This preserves zero-length exception entries, includes executed
syscall instructions and also uses the decoded size for Thumb
instructions.

Reviewed-by: Leo Yan <leo.yan@arm.com>
Tested-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/python/arm-cs-trace-disasm.py | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/tools/perf/python/arm-cs-trace-disasm.py b/tools/perf/python/arm-cs-trace-disasm.py
index 5a7daf927bea..7cf0af5d2780 100755
--- a/tools/perf/python/arm-cs-trace-disasm.py
+++ b/tools/perf/python/arm-cs-trace-disasm.py
@@ -315,11 +315,12 @@ class TraceDisasm:
         #     [ sample_prev::addr .. sample_next::ip ]
         #
         # sample_prev::addr is stored into cpu_data and read back as
-        # 'start_addr' when the new packet arrives, and sample_next::ip + 4 is
-        # used for 'stop_addr' so objdump includes the branch instruction at
-        # sample_next::ip.
+        # 'start_addr' when the new packet arrives. Add sample_next::insn_len
+        # to sample_next::ip so objdump includes the last executed instruction.
+        # The decoder supplies a zero length for an unexecuted instruction at
+        # an exception entry, excluding it from the range.
         start_addr = self.cpu_data[str(cpu) + 'addr']
-        stop_addr  = ip + 4
+        stop_addr = ip + sample.insn_len
 
         # Record for previous sample packet
         self.cpu_data[str(cpu) + 'addr'] = addr

-- 
2.43.0

