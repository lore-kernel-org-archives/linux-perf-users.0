Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797194069;
	b=rB6Bluq58TTu1DCggmM4tWExGb81XFFJ73R37ycCnKjd1eHSTWT1wtvjP9AvgZgXufdz
	 WcBxCpjs9T16GFG1I2E05LJyAoqW5KwTm19ldXJUOit+DMdfiPneFdbRg9ZyBBVVv3X6c
	 wmjyt27+nYNkdbL4sPGEzo7oWLYNAPWNO/f1JCsCePlvmTInn6S3mpYxr7KEe5895VG5V
	 c+5mEVaqzjIq5TH8EaYUz6NGV+ttDD1pEgZ4jdC1oBmXselZjosm0t6I+ry2h4F9WAc32
	 nQbx0v46zN6cTdPvzW7NmDiMeszukNAryX8F1NZiJ9RWWh75xOOyZvbFnDb/3liUrCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797194069;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=fAKfL3wWNncaebP0TaKY1wwyIeDJL1cziSrr3plUT9k=;
	b=KwCNquIgZ4+9C7y/3/BLzJI8lQTpOmdzc0UZunRQYnWV8m9LmdvL8svXWG0GIgPQD/4c
	 ew5iuQQcGF60KbpgNCdeKX678GLyEH7OX+9hiDBZ9zlmrvn97XoPU74OJg3t+ny+W1iI0
	 nJO+SYpqLhDw+pHsF0CYlEBqZsRkzE4yljdDQqlSL//Pqjes95/e7MMjdAd7CwHghuWCV
	 7j0c4M7iTAtNsAQtZ0aqmOPdbSoOfUgIuR+QtQ3oPBNw9f1skWAwIe4BN2b7lUhiU7KS8
	 YNzuPsgYnxrQOVZZvT/mr8qEH7M03HGejarL05tTFPrx0KC/85Bv+8cK48wVp3Ugtew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gOO/XvY9";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9D55606A31D;
	Sun, 13 Dec 2026 20:34:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gOO/XvY9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA1541F01562;
	Sun, 13 Dec 2026 20:34:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797194068;
	bh=fAKfL3wWNncaebP0TaKY1wwyIeDJL1cziSrr3plUT9k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gOO/XvY9cuR7poNiP9+iWdoxBB50NE1HjOq1vCoKMq+ZLX/c2MnRlp6ThALTdfDgQ
	 2zwO35L/DMNargLWovleTG7lwN7w9cBEMZo7HcII4ZIfyzLAV01c8V8o+2kgH5nRt9
	 9QQaaSCADrroIKZBDzCBxAKJlSQbg8JIpzBZm2KxrukzF8BVjRpbwkAvLOOYm3Pju3
	 MGp2hdpG7jKbtYGNre2gqlkxri+QuGG3rTZtaK7/3aJwjloRLewQXod1+QLPOdV+B/
	 aYRIspWj72zrFWNw3c4wAVQWaKN+WnPq+UAF7e8XHremGQaRNZMLE4KT706plWkwlW
	 z6xMP7KBmDqtg==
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
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Leo Yan <leo.yan@linaro.org>,
	linux-kernel@vger.kernel.org,
	Thomas Richter <tmricht@linux.ibm.com>,
	Arnaldo Carvalho de Melo <acme@redhat.com>
Subject: [PATCH v1 5/8] perf annotate-data: Include stdio.h and stdlib.h in the data type browser
Date: Sun, 13 Dec 2026 17:33:51 -0300
Message-ID: <20261213203354.18620-6-acme@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261213203354.18620-1-acme@kernel.org>
References: <20261213203354.18620-1-acme@kernel.org>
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

annotate-data.c uses snprintf(), calloc() and free(), but only
included <inttypes.h>, <string.h>, <linux/zalloc.h> and
<sys/ttydefaults.h>, getting the rest through transitive glibc
includes. Include <stdio.h> and <stdlib.h> explicitly so the file
also builds against a libc that doesn't leak them transitively.

Fixes: d001c7a7f4736743 ("perf annotate-data: Add hist_entry__annotate_data_tui()")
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
2.56.0


