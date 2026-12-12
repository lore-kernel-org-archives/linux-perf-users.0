Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797052661;
	b=XyfPZzzOy1JY5fz+2bKY1UVI8xxwd4ZKvJN2joGM3qyGioYcr6PmGLSZrl0l+m9IGFJD
	 8qFQkrs77tmrj+iQkNJoYrpfA+2UxpxxhFM9uiKho/OQ1Fpbar7wGECy5lNZYJ3MkLHqj
	 gUmy5iZ5EHzt3B/6dduDjQ+OMUtY6sPBGk7tb7cJPuoMo2o88OXR9ZPhhKtgoRRiPjXmY
	 TJKEFSc0HWzBH2VXh5ju4Ssn7NW3PRlHXrGQ8KDVyW0J6ljTkQtFEDvM5E9SevxgKfeRr
	 El0yV7zYS7Y/8eIJuzQQZVM0jHhQ9aDdE2f8oq5LWPWcmXVjKx2s3ApOvbbQ+KYA8Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797052661;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wApLpJ2xPPh8lkvIhceKa4wE9Al4go3YSHYaS4QPTOc=;
	b=Xbh9ZacuvVrOPbgB07gMzTlt50h8n8qrrMZScdVHW5Z2k5XibgK6J3eYp5zyAWGeCPmq
	 QwvIyntQ+XW1QmTx6z++Md3vdqxK+A1oPBshO2pj6ESLImDBmAixWL/rMPROnF8BqWvzh
	 rl79jzxsXDCGBq0f8N85S8QBikdOfr5afJIzMFCN+utLn0k93DRnvlpKtE72xoi1g0vd6
	 26zsCZyb8JpdspgrTw9KyysKlsNHkiJJzLG6f5TaMACFyZO+Wuq2VA5DQx8zkrRGlcsNK
	 6mkCW8iIm25tt1d9It0OxMWZXE5/p2zB/t77FRACkb8YL2ZQBzQZ+d/S1kpBtFglzFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EEXGoVxj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4C36606A31D;
	Sat, 12 Dec 2026 05:17:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EEXGoVxj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BEBE1F0157D;
	Sat, 12 Dec 2026 05:17:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797052661;
	bh=wApLpJ2xPPh8lkvIhceKa4wE9Al4go3YSHYaS4QPTOc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EEXGoVxjyxN869ycvlUlc8wDxZib9sNmWhSbW4T5xW7kxqbEmLr9EfmKAEGCVI98L
	 wxtHfDLWifqqbOR/FcDb+xyB/QUuD8/Q3yYWYzxXS7h4AeO/MsxZmC8MwxmUSsR6WQ
	 w+9XK9jLjOohNPqD5VoU99PamzFrqMe5VT2pzUqkFY78HzeOf5pVuT73WXE23zwweT
	 ElICrCPg06MXARz7Os2gGORIIhhop54I108r5s4TLbsEOkTktvXuhgsH8AsdkZXBLo
	 g6JiszWdu5iCGEX8ael4UCc+J+q0v1hljFiGGbBcuE7DVvrOY32pYkQq2N21O9gEx+
	 t2F+pKaF3TO3Q==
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
Subject: [PATCH v3 07/26] perf dso: Make dso__data_file_size() static
Date: Fri, 11 Dec 2026 21:17:16 -0800
Message-ID: <20261212051736.195902-8-namhyung@kernel.org>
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

dso__data_file_size() has no callers outside dso.c, so remove its
declaration from dso.h and make it static.

Tested-by: Alireza Haghdoost <haghdoost@uber.com>
Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/dso.c | 2 +-
 tools/perf/util/dso.h | 1 -
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index f09b86f8d0480426..11049a607830e35d 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1371,7 +1371,7 @@ static int file_size(struct dso *dso, struct machine *machine)
 	return ret;
 }
 
-int dso__data_file_size(struct dso *dso, struct machine *machine)
+static int dso__data_file_size(struct dso *dso, struct machine *machine)
 {
 	if (dso__data(dso)->file_size)
 		return 0;
diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
index 99b44b298da58fd2..82bc2955b42288ef 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -944,7 +944,6 @@ bool dso__data_get_fd(struct dso *dso, struct machine *machine, int *fd)
 void dso__data_put_fd(struct dso *dso) __releases(&dso__data_open_lock);
 void dso__data_close(struct dso *dso) __must_not_hold(&dso__data_open_lock);
 
-int dso__data_file_size(struct dso *dso, struct machine *machine);
 off_t dso__data_size(struct dso *dso, struct machine *machine);
 ssize_t dso__data_read_offset(struct dso *dso, struct machine *machine,
 			      u64 offset, u8 *data, ssize_t size);
-- 
2.56.1.987.g2ec0ab4260-goog

