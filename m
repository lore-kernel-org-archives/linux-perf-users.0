Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043384;
	b=t+91pg76mS51YHsjPUoYpEYrQdgPxc6v/KZXu7RHe2PtLxWaZNirI84alFeuSJGNb7UU
	 ZS4tgdd3++ePhd1bAZLSas+2D6UNw459316/gYad0Q5mDD/7iyBrAlhUv6zsluMAPkQaH
	 eZd+OBDYKkZxN4uWAIwng5b6fKq8YxchciJoFc4jhwEbWagGH3CjkKcq2xyhAp0dccV0K
	 t4z9tFFBqquhsasBTFIVKCCRo8xJvw1g4uo4V/bQ3l/WvbBdJyT2QgsygWU+tPOpAQP10
	 JuYsD3pvdpWN6Nynb8y9KmZMj9bEuvQqsw6bwnwmctweJRZjgfXZg65fHG0E+l/NXQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043384;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=k1QSb31p/Oi0Ol4yCEQ0wSUGjt3sXDxBet8NmwbGEgY=;
	b=acYs4JJISpsnaSHo1zNe/e3RooJg7LFd5gJ0jSbU+dxjtRlGSNQF4MMV3P+yXhkW0JMP
	 37lHwnmGlecn6yZiJS14+rW9vwweYyxhPHid0afQFUNMKhgBd2tm85M43YHii8sTmSsIE
	 ixl/bF74KSniB+3S6dt/TxYuVnVC1Dhu0o5j/Oi4dRcCHXHVZaIXIeXcI5UVqgD97nfKc
	 mnLkMgmU5Q9SuejLaD8mYY2Z4Tdsn++iRbvIH8p5yY8yEFmz79Up7lOdHSLhKg5ECRAgG
	 3YekQHVVcCAXCjgX3CR/H5FuTyTpobQXNSFtcOqjbAJmehzRCF+abKlnoIU+nlwE0ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=boPkTMsW;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 377CB606A69D
	for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 12:56:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 377CB606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=boPkTMsW
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so107032445e9.3
        for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 04:56:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043383; x=1796648183; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k1QSb31p/Oi0Ol4yCEQ0wSUGjt3sXDxBet8NmwbGEgY=;
        b=boPkTMsWy0Co6eEltUHJqJxrVf0e7TJungvLHlG5XnzyGrFzb5zKfg+4ZEl+VuBq2a
         j4A4jPFBKuzO0fCxMiFCtzLUC3V/cj7SWwUfOOHjcdYEW6+zvk9adWNRdl5a4OaaYSqv
         0ozHEw1/NswBm3ryRSO6hJ/Ti+bsWaRbkexTGBe243Khjwf0y+I9sWg24EaEqSPUJ1Ab
         ma8cckbxOv9Q/TQs0w6/v8G9YvoL/WZqVAsKAD7n1lJWx8eK1bzG9MbI0cjwN49DRfQd
         VM/WAnpUTmV3B/LcmpPfYXYr5OyQyKnbnH+EcSTUu9fVAA++1BudGbUcmRiD2+/hMOhW
         093Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043383; x=1796648183;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k1QSb31p/Oi0Ol4yCEQ0wSUGjt3sXDxBet8NmwbGEgY=;
        b=D/mu25xuhR161ZvClcKpO1pUj3Qyl14XLt1wkq8S5ix6J/XYOxQOX5f7oeHGMn/BZa
         GWwj9AwKj6Qv3n3twp4q/MWN4sb3rmCy0PUot7R0b+4afV0ieHOkdm9g1ZsiJfK2iQKa
         8oZxS4rEyNx2E07OITqhD0u9S6h7FmKur72NS7uxV9GNRGjSOIGyMa7MrelaqeHfPufB
         0hvNtuTa9qMmVkJ/7eaE2fPGs7DnZT4X9yBMTPv+8OfTBmJ9ywjBewgOyo1UEP/Lbu64
         m+PMgesPMxUG9/B6P6vcUbbWnc4GDy5mxSyROxXWPZUfq/ctq6zKlx/TmtMSl4+vzbPB
         ox1w==
X-Forwarded-Encrypted: i=1; AL+hErEWUZgsapOL8wSQQ54QuZfl6uevcsKaBs0TANh2Pg7JnosOdIIthekj6wbvF0N4evsY+z9Ps8hdpprKynRSNj7H@vger.kernel.org
X-Gm-Message-State: APuU4Z9tK/4I0PwYc7EfK+inQSuugiIENE2eADpeHQjvUVm3VB+M31lH
	VllLeOOmJFmMvPz0rxlI6RL5MzMTmAYT6hbCpDB91IvBqKZ0qEKY8oQ2RT95rUyw2/0=
X-Gm-Gg: AZFdTZdR6oN1kbf7IoZcW33Baxv9t9nuCOy6xsV4zSUvb+RRePwNfNAx+v7/XGX8KcO
	tz0JzAx3dCgUp6ETpKQDNpHRKcmsKWfYw+zTxLnBDHY/XkXGAYMqb11ibPjZ33RshHdovML7y3k
	ilOh+ZnTO0YG7ovRQMfotUpvvnyM8pQcpd7VlCGeJalAmnTApxA6psEMmaep40syIWakY8d3i1j
	rstKJIcE+bTbBz5pjug4p6lf5UJU6/4gTZuNXenJ5YNmpwixB8E6SxrFxCJZmZcYLlw2nFStwbn
	Tk6lgo2SK7JWhiosIoCYeExDSqgb/vSpGqEOs+E+arcqtpq/S0lkMrOmJpMcyYnSWD0X8+T1nRJ
	d3//AD2YbsWMawSZRleF8mo/vidtfGvoJra6tbdPvTeKt+SLyWHNE8JweuC8oSn1etvImKkdAI6
	amqglKULivc20QTQAOI5hvrnSys34g4JbhT3nq9X6AOAAnB2nLw4H5ThN/WSnoOGJbsffnKwowW
	D7Fk/ytHBVIn+TZuFfZ0DKGKNrfcuSoxe3W7x6xNFAPF8e6B6ANfsvDGpqj3je+fBCzLLpNQ691
	Ip/ZU3K+H4kEIBhnPiGSi/aRv83RqTfSDJXb7oSDTk5r/v67LVuPrw==
X-Received: by 2002:a05:600c:3547:b0:4a2:a6e:80f5 with SMTP id 5b1f17b1804b1-4bb888098bfmr680328275e9.11.1796043382750;
        Mon, 30 Nov 2026 04:56:22 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.56.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:22 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:31 +0000
Subject: [PATCH v5 19/19] perf test: cs-etm: Increase snapshot size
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
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-19-f1bcc4d18c9b@linaro.org>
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

AUX maps require at least two pages, so for machines with 64K pages,
128K is the minimum.

Reviewed-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/tests/shell/coresight/test_arm_coresight_disasm.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/tools/perf/tests/shell/coresight/test_arm_coresight_disasm.sh b/tools/perf/tests/shell/coresight/test_arm_coresight_disasm.sh
index 236c4160e480..404317c2b96f 100755
--- a/tools/perf/tests/shell/coresight/test_arm_coresight_disasm.sh
+++ b/tools/perf/tests/shell/coresight/test_arm_coresight_disasm.sh
@@ -48,7 +48,7 @@ branch_search='[[:space:]](bl|b(\.(eq|ne|cs|cc|mi|pl|vs|vc|hi|ls|ge|lt|gt|le|al)
 ## Test kernel ##
 if [ "$(id -u)" == 0 ] && [ -e /proc/kcore ]; then
 	echo "Testing kernel disassembly"
-	perf record -o ${perfdata} -e cs_etm//k --kcore -Se -m,64K -- touch $file > /dev/null 2>&1
+	perf record -o ${perfdata} -e cs_etm//k --kcore -Se -m,128K -- touch $file > /dev/null 2>&1
 	perf script -i ${perfdata} arm-cs-trace-disasm -- \
 		-d --stop-sample=6 -k ${perfdata}/kcore_dir/kcore 2> /dev/null > ${file}
 	grep -q -E ${branch_search} ${file}
@@ -60,7 +60,7 @@ fi
 
 ## Test user ##
 echo "Testing userspace disassembly"
-perf record -o ${perfdata} -e cs_etm//u -Se -m,64K -- touch $file > /dev/null 2>&1
+perf record -o ${perfdata} -e cs_etm//u -Se -m,128K -- touch $file > /dev/null 2>&1
 perf script -i ${perfdata} arm-cs-trace-disasm -- \
 	-d --stop-sample=6 2> /dev/null > ${file}
 grep -q -E ${branch_search} ${file}

-- 
2.43.0

