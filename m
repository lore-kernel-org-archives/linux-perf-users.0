Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400836;
	b=BhXHP6DAc5n0x0dx6SBP6ZhdOmogYqegWV1pbGPz2g8hLMWiX0aHRrY83Lzj/jByQT2o
	 tk4Vj7YE+U2y/uPVxCvdJwAX0zNdI9tLfd8I1OqU6jQNxswqsvH7sBuskjQQKwZQiO+Nj
	 wv0tpMZoRPxZP0Llx2BkbMUp74BcTq2/F69pDRZ9mrN7OUm1Z1EHi6+gOQ33k7zKl+1aG
	 2mYm7TMWsXuzknU/JRrErzYBJ9Z7h7lJ8kKUtuOlG4JP0mXyUW7YkvoQ/t+k9MISYngUw
	 u3XE8WHuLfAfbBXE1H3mVwDQC/cXjtZCr/w+d9zvlA+jJTlC25y1sEBU/QCbD61mjsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400836;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=e4GtXUZzbQDgCD6imVx++KumvVhc5XvX6jCYCVt4/qA=;
	b=1/QFrktFRrf5wL4+Xr6vo1iFxSujwKQTM2+relLzVGti/mVm1Nmphd3h2Q1RYs7ET27Q
	 Z8TmjI+jtYDaha8+0MT6oEv7bFlKggbs870mzOngkyi7IziYgdCkKRZyzK0bp8H3RXgYx
	 Dvuk9zVLA6vIUmawGIouCk3g2umip9hj8zktDsJWtEYM0M0gFHDbCUXm4mwKdYD+jZ6RQ
	 Gn3WNJAy/v8g27nNtMIIBCnBf7LJi1mUYqXSH7D6nAqv/O1/+icg5Mpkg+n7JBkklPGSa
	 ry6ExkRosov3WNJUgmgmDIhCH5EGephzMe0T73Zuh2NxgMZcTtOeuWp3cQcaGUV5/pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SVyv5XTv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34E40606A6B0;
	Wed, 16 Dec 2026 06:00:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SVyv5XTv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B29891F01576;
	Wed, 16 Dec 2026 06:00:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797400836;
	bh=e4GtXUZzbQDgCD6imVx++KumvVhc5XvX6jCYCVt4/qA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SVyv5XTvURHqFbzHcmdPcEx02Ua+hgWE54hS3WBIwU5CYfVfiL0bxPF00WOJ99n3J
	 igjNHR5WubPLvdnCQ2p5m7cwgmQe0rITOL3pErH9uXeHVCi0EI4or5it8I8u0DYo7l
	 8ZTKtmBw3IV9eIILhT7sGk0H6RnKvV5HmsRArt5DEN54+FgH5YCi+vqUSwrOT7hSa3
	 m9TscX4bjuAptAVUCoPVAK/Q0vRRKaAZqi2YThyTHidNR6KfKAggp+ADGhNWbE8Q9U
	 pC7sClwzWCTrGAr6i3kcEfm1rl+7123khW60CP+i8cjjweTjFifVgtju76jptttKNW
	 qQdugxDchLLCA==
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
Subject: [PATCH v5 06/29] perf auxtrace: Use dso__data_size() in addr_filter__entire_dso()
Date: Tue, 15 Dec 2026 22:00:07 -0800
Message-ID: <20261216060030.1035826-7-namhyung@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261216060030.1035826-1-namhyung@kernel.org>
References: <20261216060030.1035826-1-namhyung@kernel.org>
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

