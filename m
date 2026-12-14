Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797206669;
	b=ZOmp/U7SEyFU/BG6x9eRHhCZ+NSiQmPkPv5UX/8QquOpgZocx+rJD4OtorLvgH4f+vow
	 xAqXfzbR1a1OLcS8rc86t/mJsTBFuCoBWlfuD3WAGFFLGkOCDZDMAt4/+HY7iHOHamtZt
	 IjIdCs0vjxwyoib1Au11Nj4QFYqcRgz9iM12QjWFvmlrHzBd+tinyosyRBkypIW65XR5q
	 GbbT6H54WzDbyzFkBlJwVHqJs1slSwk2Mw753fmuz85hKhW6hIbTQGQTaZx7+MnbMDQMv
	 s024MqRthBwf8TX2iXvyJ8kexEOjGHXbOhG/TxkgSu9DhyBviY0rQ+5Nv+0mo4w0iaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206669;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=162Stc/T/khupMnIU8DVz/98fdaF+lG8AcRiq+iT24E=;
	b=aprX3g+Ng4WXiLKKtSgwZa/tCBVpL9eT7fAbLuFED4p7yHPGFGFopwjJLz9fyTpgdRsx
	 ZnE5Y2Feg+Lc3SjUQcmSlTHPQnYp8u6nYJYWoJoOv/DjXTcW1j8MXPs9T1uEjyG5P6xDl
	 f71gkcRPQRdqb2ORqpkcoxn4YozRPw8l6aiLyrdbc2DyW6HKfXtmzlxlg1KbyVdpK9rVr
	 Dunmg+L++OgCnaoN55fBxZB0vJj3xbASA4CKsqqpRuJ9fvj3xbgzMAlx55IK7w77cNf+z
	 bC3G4Vpvx5sH6RMERP1P6xmeMs4VeYukKJEoVlJRGJLQFljJVz/M3eay0Y5ugOvPGZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TvVd2APv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F0B3606A33A;
	Mon, 14 Dec 2026 00:04:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TvVd2APv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11AEE1F01563;
	Mon, 14 Dec 2026 00:04:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797206669;
	bh=162Stc/T/khupMnIU8DVz/98fdaF+lG8AcRiq+iT24E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TvVd2APvlNjhKFoGwxQ/c+BQNSjq9ehWb+iC46hCuuvm0Cqwknt1xP18lGZsHBdMM
	 526Bmr0n8p2e146FDnTKfW+ezt06CdV82a6Rn5ZzZR3ef16F4vqz0jI9pijKH6dygZ
	 KNyTPbfWtFV9w9dJM/WKLS4M7a6a+/7AMPHWeOenPQ7HZIkCwif+s2Of+3Lav83hY8
	 71CXrTKvfRqVECecciIZ3j4OKp1Jt0TlabiamHMDGlcuaDylJ2is0CG0VhpWDML2pI
	 u2PYclfIAaPCp2CIr9BkyMznrEzQ1nXpHPKcyFTHtoMEgrmX99T5ijCdashD0bGTuP
	 7rXl28Zt9aKbg==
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
Subject: [PATCH v4 03/26] perf dso: Save errno before pr_debug() in do_open()
Date: Sun, 13 Dec 2026 16:03:57 -0800
Message-ID: <20261214000421.407395-4-namhyung@kernel.org>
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
index c9e946d0061f8466..1c96aee0dbdf8ea7 100644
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
2.56.1.987.g2ec0ab4260-goog

