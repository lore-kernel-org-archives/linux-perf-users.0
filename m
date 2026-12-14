Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797206675;
	b=cGNKsqnFbOx6GpedjxYSqWKrt6ImbfXUhIn6bAKeeIExgdtclZnJ9eD3Kcja0ykva9xY
	 97wku4JCpY3iom3QZBccVs/HlYPqGd12KvpTDgzYToCvr1hTXSSHDAGCNhuRIXYpn7256
	 85fp0+5f2RvwyaPwEXrytTR7ScayXcn7aT1Zi7Swd+QEn+o+3ADl5oGvV/5o4lsqgrdnf
	 oGJGLkKpPE8ZFaKNIJ/vXTR2VSa7axU/rSIJZ+34331v0+HDnrFtDhmooEYMNNYo9EfgS
	 L5SdNlShywbzcPfPDxjONrpacsyC1B9f0Hl+QUmDZxF4qVpDcm0wwiT+wh/XF+3in1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206675;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VEyXgaNm4GDTL6SZWivS4DMSvucSgTxHRJi6is1RvFU=;
	b=JfaoFJrX2JAbzYe4a18D/EdqVs8UhyYo8YVPS0QM1WkkeVjYjbAKfGftmvzbJEGP9XII
	 vcyf6AYjcILb5Ebem6TwE3nGBNBLN4bR1oyJlO0EHrseZ89n9Cv+353WZ3vBz6eMsNChm
	 9TKdPDh5ppqFF6Dv+9dwUFh12PoagADATthsjws8y7v1xGBkccNfoUNWpPYJa7JoMGZhM
	 HAWLQjPGSiyb74ODEm/1XQ5XAEt2kg5W3yihLvr+XCJWlbX821n/IhPv4wKJcqsh+/X3W
	 ozrVQxty32AdmMIMxcObE0zHKioOaUUDazld+3NvOCzLGuYllcpDseBSZhFjaK7h5bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EkKzR5Ao;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 654B4606A338;
	Mon, 14 Dec 2026 00:04:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EkKzR5Ao
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43CCD1F01564;
	Mon, 14 Dec 2026 00:04:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797206675;
	bh=VEyXgaNm4GDTL6SZWivS4DMSvucSgTxHRJi6is1RvFU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EkKzR5AoEO6M1ccbQZ+uAdXC48wEZedwcX2D1Cvjiq/s3X8tPJDu4m9DbG7bX8hDA
	 eALf2eq3lQe4ywmo6gjkdLaKE68ocwsUcTHW6AhEPKzwnS/PY4cOA1sxq3p/w/Nroi
	 DIREi+KoTnCW9WzowFV6u8LGW8z0hledlkANxD2m7GzD1OB6h81yv75YpF9RyRwbmP
	 7kWrKzbkjOGyRLMai6LvaNOAZQa5S6P1QzMpSflOhz3gqrnDXawx2ZPUvkc+RTYdSP
	 qe2F1vRf0U4hX8ZpArr7h58dF3+/NWuitE90QtUzSrBqg528P7EGQMX0AYiOF7Jkai
	 pt0YHmUM4mxzA==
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
Subject: [PATCH v4 06/26] perf auxtrace: Use dso__data_size() in addr_filter__entire_dso()
Date: Sun, 13 Dec 2026 16:04:00 -0800
Message-ID: <20261214000421.407395-7-namhyung@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261214000421.407395-1-namhyung@kernel.org>
References: <20261214000421.407395-1-namhyung@kernel.org>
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
2.56.1.987.g2ec0ab4260-goog

