Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797052661;
	b=Fc0RhcfeaEYnfPXQlR209eus5BQtwdUdVwv6Vv3hwIvRBYmg/266ndEvhRIJ1bJHIsRD
	 4PVCSSBUUa96qanI4Xy6s2d3gCKYereVpsRV80eSwf4yzl3OJDufUIZNcoZ/z9rWd2tQ3
	 zU0G47pAj8Ei67/KiVPbu0VdH0k1NCI9XCzpt8cTD7g/usGSXV3a7x9YNmhxpqQ3MLJ07
	 GBt/wC12QNOtgPWd4I3H03mNOBb78tObUm0wSDhg3XfgQNP2QSZmoU2s2ERfle0kE+RRF
	 s6Ay6jGacLunYcAkMSPvSxn8FnuBUpKjUGMX+CgAYOySL/V7VFNDItm3bAsN7g4gTVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797052661;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VEyXgaNm4GDTL6SZWivS4DMSvucSgTxHRJi6is1RvFU=;
	b=vCKAVhwIzriRDdcOTXvajitRB5E5k4ErxRBCrUyLBwG8E9L9IK4ZQQ5SP9jsHLYa33Rv
	 bupY3cvYHG4MlTQl6og1r/6UCpAFgIOwjhTQPw+010LvwoPHXggHCpT/q6qMUPPkux/ZF
	 L+EV8Td1rKZkBPMRJ1UdKtTWXawkgwC4BSjZ/kveYJAHjnQqQu+1xxyMJS5ITHnOH6E38
	 kB0GlOBb6oRnazs3zrUGGI7qUHjT37JHUDtsR+JYt3HK4CdgydiWWLyLDZ69KABtHOJ8X
	 6ILVwLtASJEwgEKCrmq3HE2yFGeStB5x+OIcC4ebfvu+ENdggW2Hqwo7YWJ17b98YBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a6pzdduZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A569060A2604;
	Sat, 12 Dec 2026 05:17:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a6pzdduZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1B711F01564;
	Sat, 12 Dec 2026 05:17:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797052661;
	bh=VEyXgaNm4GDTL6SZWivS4DMSvucSgTxHRJi6is1RvFU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a6pzdduZOou4YVhRW+XwHR8jLtMAvkCtYrCiczX5RrfTONz2NWQQmFpW6haRUxd+L
	 9txiWgbX8E1GiYc6RuLdg301KjxA9WJ1icsRvBZhu4z4Acjnhsy4xKB5raZZbN75+p
	 h53nmV8jw35s7K2+5v7d06zdU3eFUdfPFjuPwjfEryF0GWbITGF+nGS09ER9o+F8XO
	 jAz5wfWQDRD+RjwUV+PddtPQtYkgC4NCbm2UNTadpI43HGu40ddPMNXQEZCRTFYptK
	 RnxQB/V4ULaS0+9lI9lDrTdK8LGqvsuWnT5AIZQzK4iXexZq/1GTk0Csi4gQq1byGJ
	 ifKaRJPRQ7ulw==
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
Subject: [PATCH v3 06/26] perf auxtrace: Use dso__data_size() in addr_filter__entire_dso()
Date: Fri, 11 Dec 2026 21:17:15 -0800
Message-ID: <20261212051736.195902-7-namhyung@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261212051736.195902-1-namhyung@kernel.org>
References: <20261212051736.195902-1-namhyung@kernel.org>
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

