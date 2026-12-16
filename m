Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455043;
	b=oKWrqQr+VtefDKFlU6SZuDL5tZDdswiqQVDhI1ZrxeY0iq6DFNDh4uAPcguTpUOWlZID
	 Ft1S3zGEuOX7Se9qjswibA/07IK14oKKTcRMYcyks6oT+4yexGEh3uY6VoiOhs/UUTz1H
	 jH+mqKccRDBKtxJVEwILdcfwFiQNgyrPVTN+t2mlsCZ3WrdaZFSVJNYzDzHrejmqFlDTc
	 oOgs3wIA/hC8XlyTDakkqUacQS9uzg4R9kTZeUm9BWBdmzNtnnyviZ6pK+TYaR6NI5ujO
	 rG+e3WT4xDdypOUF3SVZIJi7DFWEcqc1V2+IF5z9e07jEROisargr2WyqgLHDb6NZLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455043;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=e4GtXUZzbQDgCD6imVx++KumvVhc5XvX6jCYCVt4/qA=;
	b=z8zA5TRm91p07iH7GqIr1j0WOm7ufMLgBI4UZIsiq5u8ww1zdguF+KfpvJRTGZKGM6+s
	 91ZXKtpOkNn7QDxogerbrRP3ABvn+Mn8StsnufPY6DIXCL3bXeD7obbSaIuQXKTCKwsXN
	 cdS/WtRXjRA5eJkowvcZbtc5W48VmOmYVYWtv2VYDSsf2nv4nI8srjxxSQ9jJnB9LrwqC
	 NrdhTaNb1lCxtkBJ4sNVw0zb0kW3864ioEUGbv2+UMhN6Qkm1J/9M7yoG4iQMMejlSHGs
	 umtacLz2ubOUp+bfTKBkJBjhXET080PZU8aSdjr5jvPtl6sEdBq3FJBwlm0UNwgjbkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fv/NHeau";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FBDD606B8A6;
	Wed, 16 Dec 2026 21:04:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fv/NHeau
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F1A91F01574;
	Wed, 16 Dec 2026 21:04:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797455043;
	bh=e4GtXUZzbQDgCD6imVx++KumvVhc5XvX6jCYCVt4/qA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fv/NHeauCkyR/NWjL+8B9qSPjh1NaUsgNPTuAPNglD8c9s3cl0xU+bnMx84xcu7+5
	 ycTJo5mNwsHEp1b8qqk/CVXFH+Cmd1R1nkwDQCER0peGmQbvpnkQnNH8R+fBkpvR4j
	 flWwJ6dbPWs+ZoXADLu9+VLY/DKPhkNIl1Y+f3HM9QGsDiI0jq7+mOFA3KK63rSReK
	 xZ69uf0N3wbYdD7w4uvc+gj7M59nChk90n4MpswX5qKtsH+Eq41KNBkaRBRgl7xB7b
	 LfNgD5Il42Bmbl4eRzTZB2u3B55B9nuHr8sWC+sZVZ4PY9Ufh8nb/rB9EK4iG0RNqd
	 2Z4ZVDihYL/jQ==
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
Subject: [PATCH v7 06/29] perf auxtrace: Use dso__data_size() in addr_filter__entire_dso()
Date: Wed, 16 Dec 2026 13:03:34 -0800
Message-ID: <20261216210357.1287996-7-namhyung@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261216210357.1287996-1-namhyung@kernel.org>
References: <20261216210357.1287996-1-namhyung@kernel.org>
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

