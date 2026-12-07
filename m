Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643981;
	b=kiK7AGbfajcfqdzRSNjJ4qAZmvWKoJUS4hHMDMv+NLyZeZwLBsQtGqk8eyewdUVyLLNl
	 uuZ71uJTHEwS4TdXtD1DfCOcxFoi1+uD25MJohMOmk7ybga5UYbF+1k2Z4C+Bbwf8fJma
	 3UOIzYs0SLaxrW5MOAig5KjDzzBYyk4f2F0kYyyhB5BdPFB/bfLY9K4JnqULbcetJ1nZY
	 ET3hxD4ywX+Kmnh6C/1j2ahwbOUzw/bhIwDiVNtiZYcbbVVxbDkm8Sqd0m7PSCYVI9Red
	 9g5q0au3KgVfPLoLswJDEv8xGiEDK5vFMbS7Hb4uq32y//2d2S62iZrQB85IM9qfN2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643981;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=0oxeTmA/q9raHtgBR1MXPj99Ed3mnDKzI7eeVlzakHM=;
	b=r5uThsRDe3GBSvq2Nw/lhrr5koef6umSdVKNWFcW3GbHgevPqfyokZnjHKra6YmiZ1hA
	 DOiiccUjyOYZkINtofWS/9aTbYj1QU8hIpbNm0aI7gWFxtkH7jtQtk0toXnHve7IJK99V
	 Zqvm4p6S+yygqGHB+mEIw8Nh19V4hICY1AqswS6JGMQmBanD7RIqttB59PUhtPAulEQP7
	 hyoB3uJbPBxDJ0XreN8dZl0TxR5fOwL6aHQvyXNBLhoUz69Nt8FqzI5EOhFq7cD84KFXy
	 YdrKSBmY7HB74Y1eMT9fSIcTscXulv8E3lSvM/G0LcH7a1w/VBIHRocdfYRd+7aicfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=CzpFTjjN;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7C4EA606A32F;
	Mon,  7 Dec 2026 11:46:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C4EA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=CzpFTjjN
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 266271477;
	Mon,  7 Dec 2026 03:46:18 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 52EE43F632;
	Mon,  7 Dec 2026 03:46:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796643980; bh=SXtzSPvGebMYdvPCSNaRBHQENTAzwT5IBiiaClIt1DU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=CzpFTjjNR9uMjHmyrjxNvU5GdW6LZn/9mfYIJWnL/P2i+iBesovTVEsGYuO2Uguia
	 M9/i3+bDOFYfIOz2YURqwprAJOj7p69+X38U8noZZ21nmdd1bjLktngUKANujJ+eNd
	 z2mUVJEkTUNu3PftxjtPfKSOvP09TQ9c76altn68=
From: Leo Yan <leo.yan@arm.com>
Date: Mon, 07 Dec 2026 11:46:10 +0000
Subject: [PATCH v3 1/8] libperf: Check for overflow when allocating
 xyarrays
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
Message-Id: <20261207-perf_fix_large_threads-v3-1-7d7f40389d0d@arm.com>
References: <20261207-perf_fix_large_threads-v3-0-7d7f40389d0d@arm.com>
In-Reply-To: <20261207-perf_fix_large_threads-v3-0-7d7f40389d0d@arm.com>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
 Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>, Suyash Mahar <smahar@meta.com>, 
 Amir Ayupov <aaupov@fb.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Leo Yan <leo.yan@arm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796643977; l=1494;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=SXtzSPvGebMYdvPCSNaRBHQENTAzwT5IBiiaClIt1DU=;
 b=Lw194c2laLsqbeEuN0+LX/lkil5akIYMf3sr1Is3RoRZovutO+z2sCbqzYTVPt3cUNTUAqzYl
 369yO42HfI6DQmf743jNV6i3r3kLcc8bIUjP2YVCsx8S96o+rWNif6q
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=

Reject negative dimensions and zero-sized entries. Check the row size,
the full payload size and the addition of the header before allocating.

Use size_t to compute entry counts that exceed INT_MAX.

Signed-off-by: Leo Yan <leo.yan@arm.com>
---
 tools/lib/perf/xyarray.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/tools/lib/perf/xyarray.c b/tools/lib/perf/xyarray.c
index dcd901d154bb68bbe5d2cb8c64f9d55860709ca2..507e44054f4c3b1db428b25c6267fe93396c06d9 100644
--- a/tools/lib/perf/xyarray.c
+++ b/tools/lib/perf/xyarray.c
@@ -1,18 +1,27 @@
 // SPDX-License-Identifier: GPL-2.0
 #include <internal/xyarray.h>
+#include <linux/overflow.h>
 #include <linux/zalloc.h>
 #include <stdlib.h>
 #include <string.h>
 
 struct xyarray *xyarray__new(int xlen, int ylen, size_t entry_size)
 {
-	size_t row_size = ylen * entry_size;
-	struct xyarray *xy = zalloc(sizeof(*xy) + xlen * row_size);
+	size_t row_size, size;
+	struct xyarray *xy;
 
+	if (xlen < 0 || ylen < 0 || !entry_size)
+		return NULL;
+
+	if (check_mul_overflow((size_t)ylen, entry_size, &row_size) ||
+	    check_add_overflow(sizeof(*xy), array_size(xlen, row_size), &size))
+		return NULL;
+
+	xy = zalloc(size);
 	if (xy != NULL) {
 		xy->entry_size = entry_size;
 		xy->row_size   = row_size;
-		xy->entries    = xlen * ylen;
+		xy->entries    = (size_t)xlen * (size_t)ylen;
 		xy->max_x      = xlen;
 		xy->max_y      = ylen;
 	}

-- 
2.34.1

