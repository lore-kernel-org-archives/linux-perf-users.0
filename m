Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455041;
	b=SSGjdrevThbH+R7JHRKXAIhCoLkx8LSvJMxy+0leNFDlOZJoIlbQlf83s4hc6myQT3Ve
	 NZKT3RXZ6gw0OQ3X+ivn/1VeL2K80uXB8FP29Xb2kqRUl4oJHZUMSxK6hAoY7oRD7BnSJ
	 dPBqDtHJ6sJzk+sEG81+GUqA60iCW9MtBs8IZCSqI4RZdzkoI4fWx5WcQoPwoMRl9PFUR
	 Zp8yIT8WFlCGe0nHNtB0U4lE4hProsbW2ydj9PXvGskqQVLb3VumcsAj1lFQSZ8ogwdWF
	 vnUcmfd3oN8W3U9IkWfmEMteFYS9uRsrvO3g4SvF+rP1GrTpty7SZPvdG+XZeto2YoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455041;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=daEOZkDtwo1zKf8SBkU6MLy1PED8Rr2ceFUKfjwZffs=;
	b=Xq5WNFHkf8uvftIbffiPK3V3PdL3NieumBAEewQCJDU6cuwZ6yUP9FYX75lUQYAHXjv0
	 nGSC8N+M1204ra/QQWmQfTLCmVM8ghLoX7/UkKJW8mR9p6Oh2P8jjcvv/l5Dj1Xya5Svp
	 Uxea1ge1tE8vcS83574tiuEzQPaYBdw2fFVirZZoKMuhUMASYTE8gsm1DqGyj+81MNGB1
	 O5jR5xS2/PB5looB+Q6ewo+miipGawjfTSllfPzvyvKTxsoYAyntJbLTSo2N/1jfgrNCo
	 vJxb0Lbk7UPG/YNDKcIAHBZJ9iDzTceMeaXphnzTUrF+kCKWu6N8uC7V98sBfXV4XaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hZeoeaxL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83416606B10B;
	Wed, 16 Dec 2026 21:04:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hZeoeaxL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C23E11F0156A;
	Wed, 16 Dec 2026 21:04:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797455041;
	bh=daEOZkDtwo1zKf8SBkU6MLy1PED8Rr2ceFUKfjwZffs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hZeoeaxL/eG2T/9JZQwWTSqVmI2VAi8ORnC5dF1pBsfWLTa4+jOBaRTZTahC6l8wN
	 zrqPBrsppRHgM7QpQiTAdPSHNV+27fbJHIwAMg620CtQ6znbqI9STQlcZlSd9PjhM+
	 33ELl7PW1zPppqKYpf1bPnz8wHQZSlxjrHGASNVbXYV/YV6WzRQPLqsxZNFVy1z3ZU
	 lwKxe/6JwMwhC8Erx/VdhMIkQnEMT/y9MBTqc1mQr3MwDTJpm2mASmuFODVnAbU1wm
	 ooJaCh5bhsrqWrhRBe+z8k+rUrMzaykQ7jPtUhvdhQzzWG7xxxgQrrsYsCBTnVaBw+
	 IRgAl1NuNlP2g==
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
Subject: [PATCH v7 03/29] perf dso: Save errno before pr_debug() in do_open()
Date: Wed, 16 Dec 2026 13:03:31 -0800
Message-ID: <20261216210357.1287996-4-namhyung@kernel.org>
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

