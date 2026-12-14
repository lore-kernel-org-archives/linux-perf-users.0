Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797210458;
	b=DfldScQEBZzPu4UvWyDtvuKPzx0xCkOR26SQvBDqjJxJEVd8bhygXn+g7gIvPwVwY45+
	 0BUyVtuwQA4wz/e5WKIP9jCaRDJRDJth5NeD32qIzYMlF2TSfgXJ0sQRCWNf+hL3/X47t
	 yRjBFyifaI5fxlWaPvKQ5bKtiw6fPrq/LkR9mDywmFt2unZzOvAeAVtNTmgYC1RejGqzh
	 1B/hXlLsr4Q13G3SXpKLjmBZZL/au6y/+RD7GZHbfrXQEZvo/MecDm/QQiKAM2fJTJZMW
	 QsKAdMMEnhrImCCsHfdCOIZZtAb3MxnsOKYttkUeaOIF/4K7hzoxSt4unFiWCBrYmeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797210458;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Content-Type;
	bh=Ner1nScAe9FUAu1cL5ZNVqXSkq0TQ5yY4M9lAiA9yNw=;
	b=MVQZf6frNbkmI2GJy9KZF2tY4Kghsobw9gPwoxqXoObXGT7IcYjJE1UDX6LqHbmJN7Ez
	 O+5oTj4r0tSe9wrxdF+CIvD4lcjUImX70+d4NRYRnQsozYCoFJXqgcXQq+Tin+nGAwkRv
	 gltItCYRiMNFc3ylmHNOqHuZQqbMMNVC7oxmJDCk1wZ3Q6w/qjhvDrtAZHTuJOsv7WZD0
	 JSJyDhrTz983P8hPbFqyxVUcUGYzApyKR8I+dtCUqjnxMQSeb6gIbP1hg5yZBMRE78nVB
	 J/sqa8gznM9tpQBSRxqMWchEIsk5e8/m4NGq4K73vvISiFlzASQ/eNohl/3OBWpsVPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aCf5afUv;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5C77606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 01:07:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5C77606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aCf5afUv
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-383ec96a7deso5252776eec.1
        for <linux-perf-users@vger.kernel.org>; Sun, 13 Dec 2026 17:07:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797210457; x=1797815257; darn=vger.kernel.org;
        h=content-type:to:from:subject:message-id:mime-version:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Ner1nScAe9FUAu1cL5ZNVqXSkq0TQ5yY4M9lAiA9yNw=;
        b=aCf5afUvHXdN448NPsuF5pech32F2Mq1VvpoyEP3pHGZcP5IAis/Dq6sXhFkVv/Om8
         sOgVhSHATXG8jb5vVIQwWBE4sy34MzsK2Y8zTPpeGlyRrm7Vjr44Sqdpp5yaomrkAwOx
         MPNMOmvOs5UIjacTJKSLpVaEvqwmGkZB54qOb+naYtVCmfuoNLBhnAxxFlXllY4T08Iy
         w92gTVf71iKqsckrlhCBf7zIBDwrnSvOsHv2Wfec+AOTSG/Qaymydl7HPrFKdOPzjU2M
         ImtOMBMvep44RWfboCIsqIcgQk8Obk9on4W+StH94yoJHBySa7yUmMUVq2sgphkoKxVu
         EeRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797210457; x=1797815257;
        h=content-type:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ner1nScAe9FUAu1cL5ZNVqXSkq0TQ5yY4M9lAiA9yNw=;
        b=O3tbYPqwVnZ8vB3zl2QRejanwGPw4ASt2ongQamzcOrcIv0GpKvvzM4FYT8hhYduIb
         doUDzgUFKVkpi/A+NOmdR6UPqtspEaqK16aJeBXq+MlyxMywOk1Vrlho/8X1QmVDvOlS
         jreV3NUq+fuBtvM3zXir5OfpJOMBKLuYw2Dw5V74PBzJLVV1f7dez1AD3dRXhVnlJEds
         /ZB8Nxz4H48Rk1UONWt0Afp1zKoefuzdURrS7qAqR3R0NVszrGVHDa7vbxYEL2n/UjJM
         NyoBts6EcMNK6TKhoAtnb+SngprDKatHYhNIWb/MaOnNS6b18/2+W9R//cpu7IUE6YPj
         l9YA==
X-Forwarded-Encrypted: i=1; AL+hErHk0bjY0ftlYn0sCQI7DQh2MpRdIlLtoYFbXib3OMQzZXYxFMbowSwP7/UvRTT+3JxO3HrEX0XO5cHb5geoealW@vger.kernel.org
X-Gm-Message-State: AB4q+uEOx1mZBcuYLvs3m8h+qRh5pEKFWUwiq5edb+XyKKa7xvc7G4eU
	VE0fMv1Qvw9rYd8/dDlwcJP2gTkiaWsLLA4EHTAUr7E5mut2Yh1dDzJiQPHHJtVno6fFdwsOiWf
	CVJxoF7thJg==
X-Received: from dybgv17.prod.google.com ([2002:a05:7301:2311:b0:387:69ff:6e29])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:1922:b0:385:cbc5:7eeb
 with SMTP id 5a478bee46e88-389f634056dmr6804389eec.15.1797210456637; Sun, 13
 Dec 2026 17:07:36 -0800 (PST)
Date: Sun, 13 Dec 2026 17:07:33 -0800
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214010733.183032-1-irogers@google.com>
Subject: [PATCH v1] perf python: Route libperf logging through perf's veprintf
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

libperf initializes its print callback to __base_pr(), which prints all
messages (including LIBPERF_DEBUG) unconditionally to stderr. While
tools/perf/perf.c overrides this via libperf_init(), the Python extension
module only called perf_debug_setup(), causing noisy "libperf:
mmap_per_cpu" and "libperf: idx N: mmapping fd ..." debug output
whenever a Python script calls evlist.mmap().

Register pyrf_libperf_print() with libperf_init() in PyInit_perf() so
libperf messages respect perf's verbosity setting via veprintf().

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/python.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/tools/perf/util/python.c b/tools/perf/util/python.c
index 7adf914da646..c43d97590519 100644
--- a/tools/perf/util/python.c
+++ b/tools/perf/util/python.c
@@ -13,10 +13,12 @@
 
 #include <linux/err.h>
 #include <poll.h>
+#include <stdarg.h>
 #include <sys/stat.h>
 #include <unistd.h>
 
 #include <internal/lib.h>
+#include <perf/core.h>
 #include <perf/cpumap.h>
 #include <perf/mmap.h>
 #include <structmember.h>
@@ -5500,6 +5502,12 @@ static PyMethodDef perf__methods[] = {
 	{ .ml_name = NULL, }
 };
 
+static int pyrf_libperf_print(enum libperf_print_level level,
+			      const char *fmt, va_list ap)
+{
+	return veprintf(level, verbose, fmt, ap);
+}
+
 PyMODINIT_FUNC PyInit_perf(void)
 {
 	PyObject *obj;
@@ -5540,6 +5548,7 @@ PyMODINIT_FUNC PyInit_perf(void)
 	/* The page_size is placed in util object. */
 	page_size = sysconf(_SC_PAGE_SIZE);
 	perf_debug_setup();
+	libperf_init(pyrf_libperf_print);
 
 	Py_INCREF(&pyrf_evlist__type);
 	PyModule_AddObject(module, "evlist", (PyObject *)&pyrf_evlist__type);
-- 
2.56.1.987.g2ec0ab4260-goog

