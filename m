Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043367;
	b=FENK+wQxPrZzgfaQKHQ7K59Zsuuitwr09L8gJvtMC02xuPCBKwBX4M0qL8bKEsEYuolv
	 4BY9ldz/NUJhjvf2yEt71rAtvdKt51r0H2VdVAXJ5T0SuS5DNgE6mloTRQ6KMsN1kfeeg
	 CdcBCoMtUnBK/k+brqwVSKZlEtUiobFBwMEON8CBVSeAu31VfWLw2k604MK/uyZVr792i
	 WtLGG6/gmbu5uoinI/15nydM0C8cTMZExIMgRCvnYocm2Tp83Deuwo7m9oE3UacCy1Onn
	 /rgrUaeFeXlorpmr/1F2X6SxifflJezk5IYAwoHGuoFwpW+fWqD7UCz+WVCQXI6JTsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=SBB4E1cdIK6ypRojxJrVPdhDpxyA24gDAz038IMcsCE=;
	b=oX6mX4E7xrPae50dWzWNhDlsrCdVbdWsncJekhp5xF7+sNwTIHiMSANjvfqLNJzPpe/T
	 gn3NxGwD62Gh+sic9B9hYdxOWQay4z2hgzkaI3yiOb7OAwuwsyWhqi+EKsJwifAVJfR8b
	 xZFCkRwlwDi8AHNEt4pX6qLPQYz8YeSEdrbfxYPnOrjxB1QfspYyZJQwXK6KBAaZ0L5AO
	 Tqo5q8BNOXHKkEzusmC++cf+HZ8ffeZIRE/7hynJaxz4r4yiyE3uX5IccnFmZUAxXElbD
	 1rdB0u7KNG1KLI3tvIE4g2Iu+zIf7lS70aRbkU0iCbaGHaFsCVuz92g6iqPP2wJt8tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=h226QoWE;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E930606A333
	for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 12:56:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E930606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=h226QoWE
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb61185057so66105685e9.1
        for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 04:56:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043365; x=1796648165; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SBB4E1cdIK6ypRojxJrVPdhDpxyA24gDAz038IMcsCE=;
        b=h226QoWEvYfwuwVSSjoZPJkWjH2YX3JjHhKzmDn9FejalxeMLWbtFZJQczAWpW31fh
         5rxW8Pb6ovGoPUD1jpInXomLlABj7HeDqJj/YUr3BqBtsJoysT+8VWdKYdo1+txCLVIr
         gagEdqPhDbmbEUjLAD3fdmVw7oOqFK9dBwhoxgqCzCO6BJm0uvI3KNfzYQuJjlh52OV3
         Et9lJBhLVkxVMl1lbilYrReln7DYPGPghkKeM5HdrjguVQHHdlinG2wmE0+akDFo7FaE
         aUT/01ONKmm9gCDSLLvlHepUCtxhMc+MCxJBx9gTPbQwuZn6n7FMcz1qHbxB96mfIAfE
         VIyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043365; x=1796648165;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SBB4E1cdIK6ypRojxJrVPdhDpxyA24gDAz038IMcsCE=;
        b=TbapjdoM7FxBVcAnz+H1lLkvB+vBTgjo1VnzhVbMgRmFa7E1pTSzYv9ubjZQ+/HJ4L
         qko7ngavKua5LaMdvngnJcybIQ2vpx8471DbEoRyEk6NjEaKjvvUF6QF291mjde9Lzsb
         rXATV0HgmJt418s2JpOaXzjys41UiqV5PznZQ2r7GZn9CrQfiCr10QK7qLwdXTyD4ZZ+
         L6GmIb54EcYCiWioyJ6LK8v/jLmisavfHqPREHxw5BLnvTsvCtZpeopf8h/N+2gb5Hcn
         UuPUEstHh0wv3wttQeRI0A3izuFA5gF+APUegyM7aU3ssf5SZ0fj/8eU3AfGwM1QQtPV
         brrw==
X-Forwarded-Encrypted: i=1; AL+hErHIKUYVWCb3iYK68mgWuR/NOukzC/sHOQ/FKuctguhHi7MHbUqopYlmTMoLHC7It5PHswed1OZ8fqXVJsPA3duR@vger.kernel.org
X-Gm-Message-State: APuU4Z8LmaemLGpSOwcurqTvDWwt+oChhVHmt2w6+zhGVfubUzZ4BxmX
	MGN0Z+uuQpPnQa1WmsojwYTU1WI7YbmYjMsF9EQ5kPa7GD3cDP/q7YHcQyd+6/+TRdw=
X-Gm-Gg: AZFdTZfWAegKDr3UjrKaQk7MgFyvM/f63nicgh0l5duiXzsMt+0cDZM6w/5A5YWFmsR
	Gdef7WQwMKTB74tXssheLew68/V77GC3tq2UDPHv8oVAzZAnfC4A1YLaI179uiKakhsLoVZMrnV
	6JfLRx/ksXSSmgdUEqa6uwPcDhB0Kwx/lkdtbH1sittuPljzOZESelLeUnkueKz1TNKPaeu3Ow4
	UzS4iPhHxm28x/XJCEOFvOk1weX28nZqliZy6Tam9J+2z/lSw/QDU0ygIL/mlnesWD10Y6GxR6z
	ufaqgSjYKEaCtdCSNHhaYjYOvdbTCQA3O28KKFcufyr58eLfRNp0EnvYL+8f2jzER0eVaor1QGc
	6qolktDrlH6nxVa94ZTJ/L1cfDjf3l9e8j/8wIFfC7+RO8I6RoU+Bszu8K1YkHi6yO+YZDUVTtR
	yekPxaH53lLzVQQL2d6aEFN1S4kk22bq7icD+8MKiptE4DzbypuOCdIa4pmiyiiepRLl8Tn66lh
	20noVX76ESUT+k0aOtk5J4gqClp6nwloo0BuuVtBcGgFKcUomMPna2E+AjmCc1qkO/9W4f8bJ79
	rX3FSRn7VMTWS/3ykQd35LhOR/NPwJU0
X-Received: by 2002:a05:600c:848a:b0:4bb:6626:5a25 with SMTP id 5b1f17b1804b1-4bb88813462mr564769215e9.20.1796043365044;
        Mon, 30 Nov 2026 04:56:05 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.56.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:04 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:17 +0000
Subject: [PATCH v5 05/19] perf test: cs-etm: Increase window size in
 disassembly test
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
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-5-f1bcc4d18c9b@linaro.org>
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

When we increase the default timestamp interval in a later commit, less
trace will be recorded. At the moment the amount of trace overflows the
64K buffer, so the exit snapshot trace is what happened at the end of
the process rather than the beginning. With the new default interval,
the entire execution will be contained in one buffer and the first few
samples are always various instruction and data faults. These go to the
kernel so don't result in ranges that can be disassembled.

Increase the window to 6 samples to ensure something with a branch can
be disassembled even with the fault samples.

Reviewed-by: Leo Yan <leo.yan@arm.com>
Tested-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/tests/shell/coresight/test_arm_coresight_disasm.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/tools/perf/tests/shell/coresight/test_arm_coresight_disasm.sh b/tools/perf/tests/shell/coresight/test_arm_coresight_disasm.sh
index d298b18154b2..236c4160e480 100755
--- a/tools/perf/tests/shell/coresight/test_arm_coresight_disasm.sh
+++ b/tools/perf/tests/shell/coresight/test_arm_coresight_disasm.sh
@@ -50,7 +50,7 @@ if [ "$(id -u)" == 0 ] && [ -e /proc/kcore ]; then
 	echo "Testing kernel disassembly"
 	perf record -o ${perfdata} -e cs_etm//k --kcore -Se -m,64K -- touch $file > /dev/null 2>&1
 	perf script -i ${perfdata} arm-cs-trace-disasm -- \
-		-d --stop-sample=2 -k ${perfdata}/kcore_dir/kcore 2> /dev/null > ${file}
+		-d --stop-sample=6 -k ${perfdata}/kcore_dir/kcore 2> /dev/null > ${file}
 	grep -q -E ${branch_search} ${file}
 	echo "Found kernel branches"
 else
@@ -62,7 +62,7 @@ fi
 echo "Testing userspace disassembly"
 perf record -o ${perfdata} -e cs_etm//u -Se -m,64K -- touch $file > /dev/null 2>&1
 perf script -i ${perfdata} arm-cs-trace-disasm -- \
-	-d --stop-sample=2 2> /dev/null > ${file}
+	-d --stop-sample=6 2> /dev/null > ${file}
 grep -q -E ${branch_search} ${file}
 echo "Found userspace branches"
 

-- 
2.43.0

