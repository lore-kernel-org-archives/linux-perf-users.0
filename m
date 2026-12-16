Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379853;
	b=fLc1RkmBmWgDaJMcNypHOKuNVrQz/K5ND1gxl9gey9ClhHQ8CgPCgEbZmbXVnGIUhS3o
	 qR348WfR7txPnNqo/YzsmGKm/fh6YcIjzltUG+6y0g4ORxWOSU6x8uJPPX0swR36ZjeCx
	 grotDIh/LInsvVX2EAGF1GaGI6FUjzCacWDvS529Rj5Hdx6qnKPtYa6t+aS4UaJsO3uki
	 12jGhP09i+6i1kf2FH3xxNgxi3NyaJ9pon4QDFu9uC7/NyS1IUe3YYApMznGkR5lWJ3Wu
	 OS+ovhSkV/33NPMa25qEGOlkODQDK7OTob69unAPbakyEVOQra5/uiwifohqUYEnEOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379853;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=I498Z7TB65QNv1XWC3NDkheJdtnMYgL8xi5Mxq2W6S8=;
	b=a/AECOPYS3jx5RfISypf++y4IjLY3dA44M2RdHJNvxurtuzT2pKOhbrWm1BZ+MOf/gd4
	 NlwcV8QgsyBVwVD5WSPw/IgsMvqgFwrcPphx5Gcc5U4ApeoCr7tCEG2xWkrOBFrSNQRpa
	 qIbSVnvQCjPTvm0q1SLtG6Qn3+/tzmBspMojaEhyX6jY1rHF8kiUWHBj5r2Uvs5K6Y4rN
	 dDtQBWvcJkRX/kO3Vi6bY2z8X4cmwN6rREnkSo9DtwD0kaPvMT+vhZuCqJMBkXEXkliN4
	 zvh6YgXxKLlE0yOsU9csYfRUvn061/OnJLKS3evPaEksCSfH3SnVfA/TAeKdtuv/84Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Wa/UOwbp";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F77D606A322;
	Wed, 16 Dec 2026 00:10:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wa/UOwbp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7439F1F01566;
	Wed, 16 Dec 2026 00:10:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797379853;
	bh=I498Z7TB65QNv1XWC3NDkheJdtnMYgL8xi5Mxq2W6S8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Wa/UOwbpQDi8Q8kNgGn22Vo4FtR3HTuhynHK4VvVFGb63BteQ5XOA1j16cGklVTU4
	 t2XNAfNkQiier/74RYYjuz6XO11JAXjkrabo3H9eBPFFNZbh87O1Bgv5aVZtbuNjo7
	 Wdcqt2k3qpuWPPAUupHeekbDaOBwI+l2YHpzX7mW1hMcWzdtE9eBYoQe7HlFH4eg3P
	 +FzldW7doBrLd6T4tcrkkBfqT4+l9FRO2bkf2MFUv6k6mhUcdgGmrimqPLuIJac5dK
	 ZNmUjrNtRECiCJpCd+rdIcf3kiBUMuvqqH2/jG+UsyFvYJDAW9pnocgKVc5YXY8nVP
	 792BubvMdFk+A==
From: Arnaldo Carvalho de Melo <acme@kernel.org>
To: Namhyung Kim <namhyung@kernel.org>
Cc: Ingo Molnar <mingo@kernel.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	James Clark <james.clark@linaro.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Clark Williams <williams@redhat.com>,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@redhat.com>,
	Leo Yan <leo.yan@linux.dev>,
	Thomas Richter <tmricht@linux.ibm.com>
Subject: [PATCH v3 3/6] perf annotate-data: Include stdio.h and stdlib.h in the data type browser
Date: Tue, 15 Dec 2026 21:10:32 -0300
Message-ID: <20261216001035.571700-4-acme@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216001035.571700-1-acme@kernel.org>
References: <20261216001035.571700-1-acme@kernel.org>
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


