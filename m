Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919990;
	b=rjivWpvkQtCYUg8QpDJcjPMHM2kdkpRJJzdDYgF0uXEQAn0auUhPsOUZUrFzcWvXOTQ7
	 UJp9rX08TiORiIGJ8xlCpgQChmB4ip+cgoSQUbl2WXfm7l8H6OCCETFzVSiN0UyRliIZC
	 +CxUFyV70qBrQ/ldpchUzjiNgWgXfr/K0SPq3hMFJ5xFZnN2X1QJvwTKC0WI82UUPqwkv
	 j2TW8x3LwRbEas5mlMyM+9kaFkwmbNAFSZU4WTAgKyIu15sTIBRcnr5kUTaF/RXL+9yWG
	 lW/Zff62Knkrq5pLaCPUlDT+ERKaM6hH6w6SvqT5Yx4IbQiMKGHfIZ5CKCS50MvScKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=UQ4wQeB8XHYx8BNI7wd8QleA2AwneesaUdu2aDELPew=;
	b=Jvi47N5Q1if+/v2XRb12tMb3FRnc8n2CMNog6IbuSQC/UXU8tGGSBlsWcbApZb+k4VN7
	 AzcKEXNJlgn1Pk+vqXQN05Wt3hG19kwK4C9n2YOFFQlDXq+B1fK+V+lDCYbtQpvO/pmY/
	 EKdzinGSdGjU2jTKXfzntV3NWAtvOwsLL8SrmYM9OwLbTGnDL33UBXDzO2Kq0M2+TEgs1
	 eiEVXhlVLIFlrCFfII8I6yPMbg00VFSyLUjm86Ik1POeYzMzs7mxuDJsHkIL+fxvPNVTW
	 k1HxZM/IJJ1WJxkifzDDl7UmQ8zNQmI+YIverWh4nJf1/juLmjXWeTJ959MYlFwqqig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=G4NllDyd;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96481606A692
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 16:26:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96481606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=G4NllDyd
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo909022f8f.0
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 08:26:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919989; x=1797524789; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UQ4wQeB8XHYx8BNI7wd8QleA2AwneesaUdu2aDELPew=;
        b=G4NllDyd0DLlPMlRZQ7KdkYOEVPCJqUbf99hnkV/Qs6fu/HnrZFk6if+t6wiR7mza8
         QoFMpRTKgK0cs4wUPQkav2HRfbPiu+OfFsUY8KKGY4TJ8NoVAx9HsBDT+JB1AMjeqSpp
         kLDCWgFAUaoaGwl/qePslHRb13RQ/5bb9qlWNEbs/cMNDNmTuTdfmiJ0CEhja7gHUwfd
         GYY9L32NJD8G7fQ1gR3acLy4DJlRwm7aoqf1XUrc2eaW1YPufGlB6yYYc3zdQKnbScol
         z/iu1eC4oSIj9qSf5jTZE+LvVwoz/UO5ylVjL+oADMVFQnmFrOBmK7LIKVrLHIsnG9j8
         khUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919989; x=1797524789;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UQ4wQeB8XHYx8BNI7wd8QleA2AwneesaUdu2aDELPew=;
        b=mZrz0WdeUlteaMGrux9YTceIIwR1en7iv5w4P6scLDFQkGqKEZAG4IxbhX/SICjHyT
         NcVtpJKgeiQvTYK5dhGu4XVBfrMKU60CXK3Orf7b+U4lsVBTQcN0fgIkzxpdrVRUEeNk
         fxcqe86PzFgI2XG9WTNVCYEQb7CzuQf9pxFfi+13zyEwFitvCGZaWjalS7Kq05sbW8YI
         YlAsU6ZYvfwFo4YKYNwBkjnsuBuwgbfhaP8uaSF05lEGFeZcLCl7hI7aQBlwOHDDrqDo
         lY0rAA3Apjk94HEMjpi1SllVpGE0QWoVL7YoN8MS/bKt+nwS86uCg/5cHvG6mnWQWxSr
         Sd2g==
X-Gm-Message-State: AB4q+uGJZIkPbcpUF/YH4ZS8SVLPUpjOxrdcBc8uSJ7czH7GGgG1Zagp
	sakgr969wbwzlUjP1cj4cQXejV5y9F4NpKEiUNcZCFd+vQaqh0NUAuUqksDX1x5ibIw=
X-Gm-Gg: AZFdTZd6I9yx5gG0IsMqn7PaBBsFp21IAg5dP7dNjGLs9Xv0EyypxGca3LnFHFVniuv
	AAxxrR3hqWfVa9MhsFdXqdYf1YtTMwyuLwvIeUkxzsGlqWc8VEEMe6p9nnYHBNe2b94rQfqr5hK
	YCN0kgk3rLk5IVk+7jCBJmrNwWLl819nfvQpbKRz0ni5nrbmo8xOsGfM9bMYY1D764AGB3QfH5T
	NLZxG6iaa3dWYwR9jkdOPlJdeTBw1XKhSvL5R1YYLwPyKXGUWcNU8Qv4w/xARVK8WdY+0VGEXk3
	qh3aRwUvVY8cXE4Z3g4OGDeqy8RxZw8VEeAil5GhxJ+QiUYiZfAnKBposcyVJtBc4C3wh4r0LRH
	zcjHd0DCnvjf0f5qcl1uK1R0JakJDLEFQRieuvZV4fpDmN/ZEMJAgaobWg5x+fD6I6NMHVQ6gNM
	f61KCMHa8Gsha74036WLLFVGhrbJN2FCiLOqUi8MCQpgofePczHRdGDvhbWyyVmlNvlQrkzoruA
	qkpe/qoiErDdgbkOr8WRYqtsfLFWLqaSMAgkth/87yQhEirjx5yFLDRq23dHvreN1/Cke5Ool5S
	IAukHyS+bN5CT01izg==
X-Received: by 2002:a05:6000:2505:b0:4a9:6c58:1794 with SMTP id ffacd0b85a97d-4e1b8c48b1dmr6548575f8f.10.1796919988975;
        Thu, 10 Dec 2026 08:26:28 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm14402434f8f.17.2026.12.10.08.26.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:26:28 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 16:25:50 +0000
Subject: [PATCH v2 30/35] perf test cs-etm: Remove exclusive tag from
 per-thread-multi test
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
Message-Id: <20261210-james-coresight-jit-v2-30-981dc795deb0@linaro.org>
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

This test only runs on systems without shared sinks and doesn't do
systemwide recording, so it can safely run concurrently with other
coresight tests. Later we'll add some new tests that only run on TRBE
and also don't need to be exclusive, so do this now for consistency.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/tests/shell/coresight/per-thread-multi.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/perf/tests/shell/coresight/per-thread-multi.sh b/tools/perf/tests/shell/coresight/per-thread-multi.sh
index bace76cb6a51..e4e3a8d01a5e 100755
--- a/tools/perf/tests/shell/coresight/per-thread-multi.sh
+++ b/tools/perf/tests/shell/coresight/per-thread-multi.sh
@@ -1,5 +1,5 @@
 #!/bin/bash -e
-# CoreSight per-thread multiple threads (exclusive)
+# CoreSight per-thread multiple threads
 
 # SPDX-License-Identifier: GPL-2.0
 

-- 
2.43.0

