Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385642;
	b=2GT7H1blM3tvQTyXdhMtRU1n2EDYU0DYrHvhCc0P6vP7HT4/6+Zdg+kK6DhyzYTTJTVK
	 rgcnziVwBFl8Ab3opsuJtIzYjVmF1cihvmSmBfqCc9o3qAA+6lMg5ySTGrHDfT7E1xqIz
	 rD9dloCW0AirLMgySGx8gHjfrQcHuQUzh43YYDwQpK7uNsehAqZym9l06qvKoYULhDAu7
	 2xwAiQZPjas8LLNj6m8xTJS7NHpOuE+ItKI70/HW238JwmxzES7s3Hg9UISp+JklEJX+D
	 i8N6V4AkBYluh4J6AqJ2OkTXTeNTSLPQ/YfbuQ9pkYBk8OhAxgASkbkYjsvLsNdiLgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385642;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=I498Z7TB65QNv1XWC3NDkheJdtnMYgL8xi5Mxq2W6S8=;
	b=SPDCFl8QFKHEwOEqN+Vxlffp+SVRELu+asnQsD/xXRM/WaF/7ySXjFZr3CSLHsKFIwxZ
	 /CdSuDeEWVtk0WvYQmEGGf8BRB8buu9+4APicvWdouXj4Y/a4OcxACff8WgF6X8JVXrsm
	 j/gHNFsqM5J4kxyDGvOJqcMtHjIH6UA2sV7avwySaC9saaJJvwky0YPfryDV/8SDtAhr8
	 hJ2vLdNDG3GGyaCqZEGLtHheSJ7Pq9/34YCG8DWKDJGr4bP5WI6JKWfGVdScOIVGMxp3m
	 6eYxOkiaQ4U1Yt/da/AhJULEqio2jsc60MUi04gWOZn2oFSOdD7GWTdkdnIeC0rAJfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JojzX5ZP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C00BA606A31D
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 01:47:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JojzX5ZP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4675D1F00936;
	Wed, 16 Dec 2026 01:47:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797385642;
	bh=I498Z7TB65QNv1XWC3NDkheJdtnMYgL8xi5Mxq2W6S8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JojzX5ZPgSkCxYkYlJvGUkOe8awQcax8/iH9Y1gb1K1sUuZR/LYkAZ5onLhpUm64Q
	 j4psZ25cozThp3hZWMdp4UHgPYF0Hq3GcvXnKPUPD0gYd/r7mptG/mLctqsnSrS6Gx
	 t4/uu+xRGRO+jVyqAh8n9PAmkzEQqYEhyxM4/S4Xw6o3U1Ee5OwufzV0ElNAItfYnE
	 2qf98qd7aKbC8ObJKMGvRZqlXPkmvSoEYQmyRFB72zHTiLBu0GK8k87P+Vg1MPMRIw
	 cdNYCJd55oiZPqkvfkk3eEtS0M0MlIAHkPRVEn02YeRXdwOt6mj4iC4kb52IgYkxqn
	 2ufmbIU7B0uCw==
From: Arnaldo Carvalho de Melo <acme@kernel.org>
To: Namhyung Kim <namhyung@kernel.org>,
	linux-perf-users@vger.kernel.org
Cc: Ingo Molnar <mingo@kernel.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	James Clark <james.clark@linaro.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Clark Williams <williams@redhat.com>,
	Arnaldo Carvalho de Melo <acme@redhat.com>,
	Leo Yan <leo.yan@linux.dev>,
	Thomas Richter <tmricht@linux.ibm.com>
Subject: [PATCH v4 3/6] perf annotate-data: Include stdio.h and stdlib.h in the data type browser
Date: Tue, 15 Dec 2026 22:46:52 -0300
Message-ID: <20261216014655.26066-4-acme@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216014655.26066-1-acme@kernel.org>
References: <20261216014655.26066-1-acme@kernel.org>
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

From: Arnaldo Carvalho de Melo <acme@redhat.com>

annotate-data.c uses snprintf(), calloc() and free(), getting the
declarations through unrelated headers: fix it.

Cc: Ian Rogers <irogers@google.com>
Cc: Namhyung Kim <namhyung@kernel.org>
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tools/perf/ui/browsers/annotate-data.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/tools/perf/ui/browsers/annotate-data.c b/tools/perf/ui/browsers/annotate-data.c
index e4047e97e8a943a4..fe4eb8c9b3734bbc 100644
--- a/tools/perf/ui/browsers/annotate-data.c
+++ b/tools/perf/ui/browsers/annotate-data.c
@@ -1,5 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0
 #include <inttypes.h>
+#include <stdio.h>
+#include <stdlib.h>
 #include <string.h>
 #include <linux/zalloc.h>
 #include <sys/ttydefaults.h>
-- 
2.56.1


