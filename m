Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597262;
	b=fA1yTqxhxLm+35HQeMKqW6xbHg+RvMKxOVwI4w0c8NgkFuXdGBpjtmt+M1uNIJRhIlkb
	 xOxmfI+dmAbvoRduQwuGRHIH/QgDyGuirTxbC+q5y8N7/NzalP2NIVfuNTKur97kdf0RT
	 eb6o1xYUZ0xsLRUgwOI4kw+dAdLF4BMq6TuvRxfTcjAU4T4DmSBMY3qrQ/23h0it/2dKz
	 Rgdk4sUbGyNdGtY7UyGRwMWaD3kl6lPdWOSXR4zCyFSXrwEHcf1Kmmdp5HPUkq/SwbRZ8
	 u/5JV+LbSIDUjDWXd4PcZsq4urzUcxAOdn9/bPyepxLD+KmVZRPmMKP3lGl6LBD4EWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597262;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Iy2PcI1dD/Lo4UFlYMYnfZcCrsNJhnoP59ml1ZC5iDk=;
	b=x59pWV2F6GcTtThS/e/7ZCMPJTS/erSYuPNnOy/2ht1q9cCxaGo9g8yAX3JuklU0uAwI
	 bqmCHN3QX6HEEZe+rUklwKi5uiMnQerUwlNxxnrPHSsUFHh6TFW8BizHjqbiJw5DKbn3p
	 8j6Y00kqHaWwnq8w4zpkTg3ZGkcKQa3Phe/LFLR5ZI7VweZR1Ege7aqndsxNQRscaWIHy
	 ThEV6fx5J1spOdzkEfpasgodwNReTsC6d8oavu04+K+ODoVbHAhT2mQvjjnSjI1NEqCDL
	 4oCFgsWgGmwySCpm2vP4gPVRr+58nNz6o480oeUZG7nqPb3I84JPMB3Ft4+JuSD7BPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wp3x0k0E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17B0D606A6BE;
	Sun,  6 Dec 2026 22:47:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wp3x0k0E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FCBC1F00A1A;
	Sun,  6 Dec 2026 22:47:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796597261;
	bh=Iy2PcI1dD/Lo4UFlYMYnfZcCrsNJhnoP59ml1ZC5iDk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Wp3x0k0EDoGHpGWzDL/2q80qghT9xFxDXNxAuA3kuclDrI/9KYPeBGLQb/YZPX+3/
	 B8rXPyFOPBNtCk2FwMUu7qgktuhMG31eCQf40aEgF2q4nLQHWcAB/DSse1DaiGroR4
	 tSRCWhY//ruRmsSwPY4EnU3Me16aphbCIYXDkBK/Gi+hKCMTqLCcCcNsq3byGI7b6Y
	 aYcdOykAFfJC9L4rA22psOaI0L9o/m+6swkW1Gucxvz4KYY9JsrYAz8tXFIEpoO8PW
	 H+4CJtrfU1GODZ5/j5LIrHS+m4OsoBwQJrz+0xifk0J5GU0wJ1yLm5SLLRPpe4HAbS
	 jCbvx0pbs6KEw==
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
Subject: [PATCH v1 16/21] perf dso: Allow standalone DSOs in dso__list_add()
Date: Sun,  6 Dec 2026 14:47:26 -0800
Message-ID: <20261206224731.3306351-17-namhyung@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261206224731.3306351-1-namhyung@kernel.org>
References: <20261206224731.3306351-1-namhyung@kernel.org>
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

dso__delete() calls dso__data_close() before freeing the struct dso,
ensuring dso_data is removed from dso__data_open before release even
when the DSO is not part of a struct dsos list (such as dso__new_map()
or unit tests).

Drop the assert(dso__dsos(dso)) in dso__list_add() so lazy symbol
loading and other callers can use the DSO data cache on standalone DSOs.

Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/dso.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 01f938f39ce51de8..5b11dcbb7f1173d7 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -542,13 +542,14 @@ static void dso__list_add(struct dso *dso) __must_hold(&dso__data_open_lock)
 {
 	struct dso_data *dso_data = dso__data(dso);
 
-	if (list_empty(&dso_data->open_entry)) {
-		/* Assume the dso is part of dsos, holding it live while on dso__data_open. */
-		assert(dso__dsos(dso));
+	/*
+	 * dso__delete() calls dso__data_close() before freeing dso, so
+	 * dso_data stays valid while on dso__data_open.
+	 */
+	if (list_empty(&dso_data->open_entry))
 		list_add_tail(&dso_data->open_entry, &dso__data_open);
-	} else {
+	else
 		list_move_tail(&dso_data->open_entry, &dso__data_open);
-	}
 	dso__data_open_cnt++;
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

