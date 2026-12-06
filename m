Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597254;
	b=bAnuKoV5ZnZ0mH/VD7oc7LWMJuL5PcyOfkEH9k8LAaoC9h7YXwbiD99DPZF4Rrj1RtKN
	 qrUaFFOtrHFKYUe8pPmVcq2xzpyauFVgLTeiMnGLJZ+2PFBu9Hs71v6GUvps/bzTDBYBX
	 omsF8Q4dU+/vDDyVHjuf78NeyOZ8xXkD9/bXSujvVR/pVI2SjFVrz+lR1t8l+hG/ZJQAv
	 iIElH6EKag2E4zg/GpboGqiVDKbj4G0sW91OPK2fozVjxZLrml0a6IPFEyRLRHWVh9qLf
	 QHX9jVcpySKOnIWDoEbVi9CTVseDyXnaRdwTxQrD66YFHj57LlIA715/4tX+PzBUgIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597254;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=dwVjhWpVydXg/WbbwLm4hr0J365FH93Q9ac61TVSl/Q=;
	b=DZXLQ3sCloZRnPldVw/yn1kJC0Q3EBQu4VpxSmytA9dbBadzb3PhPGSGRpLiAPMJ2QzR
	 wCauECV0Xc5KyaE7JayWZIwNIfLfFZO8X99x6d7N6vKDOY217pb6x6DRHOeXjZcYRreR4
	 CuBGn7boerVcB1AGldBZ8UbVVHQNw34oE05T91vQ4L1pmXYyhtcaU5M3uLuNcT3BSO1uU
	 kgdBibnxB7LatDcq2ebqDER1/zki+cULIu6IrcNmqlc07/KG9/YmConGxRQlvrqK74dFH
	 d67YKmWzBcExhrTw69RWV2liEbMs3/Y5CM078qBtujGHCRcOkjgNx0r88hyArngImfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WdjdkRKt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77E89606A686;
	Sun,  6 Dec 2026 22:47:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WdjdkRKt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F04F61F00A12;
	Sun,  6 Dec 2026 22:47:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796597254;
	bh=dwVjhWpVydXg/WbbwLm4hr0J365FH93Q9ac61TVSl/Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WdjdkRKtQv4l//tSh/OFUQKttUfRhvAHy8/3xYVzNfjrooN13QTVA8pzvVRpDAMuK
	 48GOg6Tex0L8d8nmS6VBFWC45tumbKEq2FvI1yPmT7Ywo6dKrCTSWbcw2biOtl81+m
	 iAliYLeRFi/2nn4B+p2DCqmiIcq/bjrYdOVFXgIELSq7UCOPegDFWw2frof/8Dqz1q
	 fsRPm0JwChPLL2ZeKb4fy7xrnDCTi15jn0AXQqEE1aLYu4eqgEdLq/E3J+odDcjdKY
	 Ih3x+C3VWxhN/bFp5dQRr4tDcvG0erCU/8bZjVufZ6pfCQpnt96jpftAfUZlHQl+qN
	 z0rdMJgF3dTUw==
From: Namhyung Kim <namhyung@kernel.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>
Cc: Ian Rogers <irogers@google.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>,
	LKML <linux-kernel@vger.kernel.org>,
	linux-perf-users@vger.kernel.org,
	Alireza Haghdoost <haghdoost@uber.com>
Subject: [PATCH v1 03/21] perf auxtrace: Use dso__data_size() in addr_filter__entire_dso()
Date: Sun,  6 Dec 2026 14:47:13 -0800
Message-ID: <20261206224731.3306351-4-namhyung@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261206224731.3306351-1-namhyung@kernel.org>
References: <20261206224731.3306351-1-namhyung@kernel.org>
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

Use dso__data_size() instead of calling dso__data_file_size() and
reading dso__data(dso)->file_size directly.

Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/auxtrace.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/tools/perf/util/auxtrace.c b/tools/perf/util/auxtrace.c
index 1a69a102db6cb4c5..a5d87ff05c065db7 100644
--- a/tools/perf/util/auxtrace.c
+++ b/tools/perf/util/auxtrace.c
@@ -2962,14 +2962,16 @@ static int find_dso_sym(struct dso *dso, const char *sym_name, u64 *start,
 
 static int addr_filter__entire_dso(struct addr_filter *filt, struct dso *dso)
 {
-	if (dso__data_file_size(dso, NULL)) {
+	off_t size = dso__data_size(dso, NULL);
+
+	if (size < 0) {
 		pr_err("Failed to determine filter for %s\nCannot determine file size.\n",
 		       filt->filename);
 		return -EINVAL;
 	}
 
 	filt->addr = 0;
-	filt->size = dso__data(dso)->file_size;
+	filt->size = size;
 
 	return 0;
 }
-- 
2.56.1.987.g2ec0ab4260-goog

