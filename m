Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400833;
	b=Izl1G4vkqfQShpZ/g1SroDZ8WzdvC5ROWfccO2z4F0EMP9S9NO2m05PHzLT8+Uapd+Af
	 ox8zTpsbAxpGs55z+54S8B+62NdL8eFZv0QUsrvXy7ZxRO7bOHygiI8179+UxLnNdL3KA
	 XikxII/9/BXBK37vQlVldlO3S0QaBOF9eenoPrG2gO3pGYBef3d5t7vII54lnSRKpfEsQ
	 6V54nIVd8jfkzeMCjUKQ1CemeiWydNdu03stJIfwHSPgk89xH6JvM2xGb9OXk/hqeVBut
	 sKhL9xRSOmyT9YnFTufUjtD0OiTfS0nn09uH6sitNtExXb1mK7+u3RCLEKqoYihJy0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400833;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=U1YCqSskus5f7ZZbCsDJR18MMMZks8D83kLPJeX5k6I=;
	b=A8ZyMqKZcxyVG9fQHAr4FGAdbTt2hHFJr6GOcBqnELLg0dXLwfS7nFJUqPArUgHugJV1
	 gzBjFT30qXd55YH/xjGEd/FDCrvmdYvS+ES6NoCT3Kxe0Q36JKlMQ56IXKWibajO7YvtF
	 N6ClYF2j++Sgz652XeG0zw1MCyT7CUWN0X/vEMf8kSfhligK2c3VuRYA+h5eCEo938xBK
	 qJhtj4JFhqFi5Ok31SuDNjuVjPoz8RfUALUfgjmdF47A2mWXGyB0Ij58GhUOaSnKvj2/b
	 XX3CNbop5vlT8O7KqbpsQB8PrSvF3QlYAq5Ipj5tadReqBDpoOQEFGRWOX8sll/+TDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Yige/nSG";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5545D606A684;
	Wed, 16 Dec 2026 06:00:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yige/nSG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D13361F0156C;
	Wed, 16 Dec 2026 06:00:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797400833;
	bh=U1YCqSskus5f7ZZbCsDJR18MMMZks8D83kLPJeX5k6I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Yige/nSGFuTjj9G+VyaTXfukVAKyiIpQt8JHs6RdCyXCjXeXk7M/nqCA5hRHKZYwQ
	 ofmGH87he0pf0m1Sj9T/uD8hS254jgLMkhToTyX2NUkeZ7mAEZYVUZ7EzzMMm8PM3K
	 PGRbQDZTMz7kkMkvEZD3oxTMbJhlRXi5AJZFXVHS2Jq+iWJYQ55fRFjcS5XeVZLDiP
	 bjwhqBcPMQYCs+qDlp8AvzrU0TzFN7qTYg0WBw+SCZOLe4Tjd4x4xD4EgIHfjaYLJe
	 VpJH4kYREPaBcFOik5tbeQ5pauIkCGlmmx8xjr8LOa4lA1HVbmq66ZMmvv7Fu0w4/I
	 YA2dErUAER8WQ==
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
Subject: [PATCH v5 03/29] perf dso: Save errno before pr_debug() in do_open()
Date: Tue, 15 Dec 2026 22:00:04 -0800
Message-ID: <20261216060030.1035826-4-namhyung@kernel.org>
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
2.98.0.rc1.278.g4ba0cf19fe-goog

