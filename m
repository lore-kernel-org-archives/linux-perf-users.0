Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888969;
	b=RQx49AEFw3PDict5tF4oy7O32D3KL5hubzbUKGTL8tbAb8NIMYmHFW9uVYFu+usGW8Xp
	 KBPwCM0rXyEMwJ5dXPB0u1p9pOJgu0/M5Kc9ZRPp0l0j9niMnx2B8srQnImeTNleyaAY2
	 Mhj54KCzuLw0VH0Lq8nkkQmefS3o3003q9uvC86FkiUwrb+lVb4n0ixGJNVCDQWT6dpzz
	 tl/IEHWMeSFpIhqdVNft4m1ENbSphReBmAVb61Ixd2W7GGwN9KRN2fYCzNBjJwEQIudeJ
	 NTjfX+uskDJaTEJ5z6QgdhPA9rVMbe9HBUGby2HoEitgWx5FUmhakiZWzx1YEGkFeQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888969;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=OW2MpjQoQvH/pKhOrPfnJBQ65u1WJlM8Tel8aP24GaE=;
	b=LZ0G/56agSjss1SJRNxx1AUEY943Zi46nrO1LMdx7GJSYGdMau4wYghRIWD7Pa0jjWL0
	 GpL3doQdJZDRJFnrKi8+UtuFj4OPpS1a3MXIeVyM8d4AV6g1g6lfaw3EIrhJjWuJSdgxC
	 IA4OWEq8NbFZcKjT1muwB9sjvmgpNyiZJzG9dwm58/hCrPGrCTRCdfpC7+MHh9gOCLWI6
	 XFBnRF7d7Z7NSIauq2WvsDfY+NCIWDXjaAypYHaSDuHJzwsgSYS3u7rzoLvQCurb8wuCR
	 3KNywCkOuz/qZDwirH8uROgq6jRt+YCoah3Sa9L/AE6scUvYC/7XX6ESXJZ3Kp5XeTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UgdE51Re;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81AD6606A325;
	Thu, 10 Dec 2026 07:49:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UgdE51Re
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E99B41F00A1A;
	Thu, 10 Dec 2026 07:49:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796888969;
	bh=OW2MpjQoQvH/pKhOrPfnJBQ65u1WJlM8Tel8aP24GaE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UgdE51RepSanY4Ka1ajbCdDStKMsD15MTbEzGPL7cKnEGed1lsus116fmFUC1t54M
	 a5b/xdaOKYxssHoO9zqREkuYLnrHVwYde43yfNWH+U4bQopyEIW9cEkV5NeGC/YiW2
	 IgeO5QCgqbwW8ZbinkFNSRfQojGkkEeIWPDJzvPranEi6awnbZrnsiOheHKT8ngUBl
	 RqTNvESjC6oPfUZd6G4UTnelvCSExnS/z5FMjGDWQpmNg3LkGPNHvUN7I6zfUJHucm
	 glwNWc/CdqDZUXMOwJFHg8R34B9kdTPt6vGEImqySbtKkKHui+UwRBK45rjSzPF1a/
	 HYfKpY1Lw5bhw==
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
Subject: [PATCH v2 03/26] perf dso: Save errno before pr_debug() in do_open()
Date: Wed,  9 Dec 2026 23:49:03 -0800
Message-ID: <20261210074926.84472-4-namhyung@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210074926.84472-1-namhyung@kernel.org>
References: <20261210074926.84472-1-namhyung@kernel.org>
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

Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/dso.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 3785d7e75c80e413..820bf3687bc6cabd 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -551,12 +551,14 @@ static int do_open(char *name) __must_hold(&dso__data_open_lock)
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

