Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443504;
	b=4ghY017vB2BEnW40UHJSzI4DdaZ4Miv8MZOCcP1WhYdwEkxTTlo+eZVdFEbqJgVONRe3
	 sIcQSr/uW7JMdq7xIOd3AYKC6V94JllMhom5R84OL0PRaHe7SLt5/mcvF8XdO34lN0B3g
	 MdKOgWsu1VqII6aXrH/2DEjPji6xAT2b2YI3t5t4+odvPzg7u1QpXEdQgIC+9D5abGPBp
	 n82U8TMBHWKtNcHeZ2umqQlm4v0ES3AnxRfjU1sl0jd3RIL/hkN+wDem2J2sdimiUUSNr
	 kMZ+e8c6fDKq9U5wvXHSl8mAhcG318pYrmwvkC9QFB6wD9EvxHf4KSMhkyOKjZ33rRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443504;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=daEOZkDtwo1zKf8SBkU6MLy1PED8Rr2ceFUKfjwZffs=;
	b=DcepKgdHkgBaNTxphNgaHn9FiNTtt1gdn+obxbTD7HW8Rmnfb6pBdllJrRTIRCzeCtEl
	 +svmbiwFqWpFu7FrnMWpgkSCideLiEjWktkPlXXeCNUFKgqRDeGAsaiMdTL0Sd9ag7UYq
	 pt2/5k9xPVmRpR9Cm811M56N9eM/o26VCB7TXfIEJMHbaQIQOvlRDAnoGwC/WCJX9eBJT
	 /CMLzhkoDps9AzVL2g/e67v7JWkJx82YL172xJiRuKtf4r1go4K5Eac/U94wDuwzzESr0
	 6EW5bTgKH2GLosQF5PujYjDFMJQ3ScKBGBtQxYDRKCQbofpc211doJYkEuW06dTHyVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UXOOQ414;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 256F9606A683;
	Wed, 16 Dec 2026 17:51:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UXOOQ414
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D7A91F01565;
	Wed, 16 Dec 2026 17:51:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797443503;
	bh=daEOZkDtwo1zKf8SBkU6MLy1PED8Rr2ceFUKfjwZffs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UXOOQ414p1CKOz464s749/nugVybEu/qKwYiuDxltl/R8+QTOKySBZU6Z6quqsGQi
	 o9wM596xYtafeib40kZ2yeasLHGlT/4595tKEMk4Gx0tEDOBGSsnuv2Rwx0md9EsyG
	 LyumjFrXwCQG7RVkSBR7GaNmULEgMnxbAFoMYa79j8LTppBxiSbyehjgSwwiaQWj4F
	 1GTp38/EjzDn/uV0zh4uiJGY/cJrxABrn1lOvwCHGyiuUrWL2qd0xEMb6vIOh+7i/x
	 7uy81nDZ0RH7e0+0Uaveu3IkHbZaO9MbT2qI/tpBxBNXkEMqY2HO3+wxElihTgiQi7
	 9VfEEvCHgV/LA==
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
Subject: [PATCH v6 03/29] perf dso: Save errno before pr_debug() in do_open()
Date: Wed, 16 Dec 2026 09:51:14 -0800
Message-ID: <20261216175141.1175133-4-namhyung@kernel.org>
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

In do_open(), pr_debug() can call stdio, time, or UI helpers that modify
errno when verbose logging is active.  Save errno right after open()
fails before calling pr_debug(), so the EMFILE retry check is not
affected by debug logging.

Fixes: a08cae03f430 ("perf tools: Allow to close dso fd in case of open failure")
Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/dso.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 9ac93fe3ab4e1c34..74e4ba1c0b5e1e2e 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -553,12 +553,14 @@ static int do_open(char *name) __must_hold(&dso__data_open_lock)
 {
 	do {
 		int fd = open(name, O_RDONLY|O_CLOEXEC);
+		int err;
 
 		if (fd >= 0)
 			return fd;
 
+		err = errno;
 		pr_debug("dso open failed: %m\n");
-		if (!dso__data_open_cnt || errno != EMFILE)
+		if (!dso__data_open_cnt || err != EMFILE)
 			break;
 
 		close_first_dso();
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

