Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443506;
	b=e5EyTfSDPwoaqMLtHoHZ/sghTxehpJVVJS8LuIiZ5OQ9IL9KsHktECeyqoFS9OBu5/qI
	 W6j/TMbOMi2O3bV5wQYGo3i+ozsPwlMMwpToJNlRhNYPJjjwtSguEu4W1XfqVwSQSKF8S
	 JPpcgsy+IS5DRhro87hq5XaE8ERwozmcawaXF2UiAdMpPUeTbh26ib9ps+qNoMqwOZbUQ
	 bzhPw3dSiXovAlnHeNDVlXovkjJs4Dl5xBnFEXKouDC24KKkM9bWxFjE3jEtV7D5Lypbn
	 PDA/pZ5XVwTCnSE1z1OL58OrEmWi5krqzukvTeB0w2NAk8+kk3YvvoT6U48bhJx+/yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443506;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=e4GtXUZzbQDgCD6imVx++KumvVhc5XvX6jCYCVt4/qA=;
	b=0crJNxD1udYCCCBBylFWSWIaA6UsO8Yd4St/tIYfTg0yfIC9YW5gObJ+S9mYNT/UXVFu
	 26wn7vEpXMZxjsqWVmbm7LjVJkDEIbExh3AORGB2/wRs+pReUe9db9qy6ZxuNHhEKHwu5
	 9ktMZjHuFXfxdi1mwh3gqpnK1EHX3+BWEiGMRXTq+ZY0XTFE0SazgdyUcTUzd8G3Lfqxq
	 8pYhByaMbnSzt5BqKSMgC3nE/bVQ43lmBLKhC+XtHQEUEtIytZzbfZSAkLfz6w/74U46M
	 1ZnKy18ssfHydaOYE38Xdwhy9TToX+L7Nt9Qy8xPmX3TRbksgtFDkNcnD3gbr7+jg3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QNhT5iLT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DD80606A69D;
	Wed, 16 Dec 2026 17:51:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QNhT5iLT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAC981F0156D;
	Wed, 16 Dec 2026 17:51:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797443506;
	bh=e4GtXUZzbQDgCD6imVx++KumvVhc5XvX6jCYCVt4/qA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QNhT5iLTX5c41+ThtKzTzCfiSc5nMndbRWdHu63FPqztERU0cgzyupMQPr5OSydRU
	 yitdYwm7s6EJ/V93r7mLyIubicNd6QggTkJvePUfHnsydKuNACPABks43Hr84OorB6
	 CQWdOOTtwdnG49jtB7MjgPISJzZJX9j5X+Z5IYymi4wTc4Iof7INfkwvFFi5bP3ymn
	 WQAuVp1+dTIqXSWJxKHt3s/licf0AMR4m7Ohr17iOSfNg/DFBzdsVrHAEMc/nkZ1p2
	 rzy0GzItP82NTRfWTRdwDr91U1LXzeVK8fQwYHg8fcUhqOvS9hwmHUMa01yeF3fQuk
	 tKnUH6N6FzNog==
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
Subject: [PATCH v6 06/29] perf auxtrace: Use dso__data_size() in addr_filter__entire_dso()
Date: Wed, 16 Dec 2026 09:51:17 -0800
Message-ID: <20261216175141.1175133-7-namhyung@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261216175141.1175133-1-namhyung@kernel.org>
References: <20261216175141.1175133-1-namhyung@kernel.org>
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

Tested-by: Alireza Haghdoost <haghdoost@uber.com>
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
2.98.0.rc1.278.g4ba0cf19fe-goog

