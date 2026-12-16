Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455051;
	b=LCb96SNElvekoptk9RRN2YOUnMLdpYn1kCW0moaApC5xtRbBn+QPGAOPTVJeMVkcQCFv
	 +S3MIF+8QVbaSJsdbm8c5SnrlsVbC4uoigtYOLvrJnQqHQuHKgCWkKZYb4EQ/ZhfOWg3t
	 u4G50BOf0dhZ+civo/ZiekowikWrF/l2I61aJEdPrPuqrenldZeT99EwD41qeTZ0pUFFj
	 UpyYN9bkZhZBDPblqlhwpsiIOSxyX+afaSJu/SjbDaxX5HDSS/a8FcBXun+4hvDi8dteC
	 n/9oUcx2Uszb+0poJcCVmVxHg41aOySy/9vOkjdH/dgVWYZWtSdrxknzu4vroqoct3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455051;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bDyLA8Gi23IJmjKWw1BD8KIAAJ3+qdfiy/YW1mIK6ME=;
	b=3ujWAaXYb+CDISiYMjqMBF5a4KoEPuoLziTszDXh3Ba3fl2u0R4oSoz9sq8+igRjCOrF
	 9/kxJGu6QS+UU5iUJ5tEfXS0Fw0QDt0K48BlDs3YsqfnMj+jk0cOsINbmLF3pzBEB8ZzM
	 8zEEnHxXFlheO3lHiLBWdpQmESCOpAUb2ghv/3lsCHeuPJWtJvq0IRK87urWuZ1t5hYzo
	 0SZpkepQDGSrgNrY9o3q7g40uQlUAuFVDAggAUPlox2Ak2VIfNK2PckLE8/0w2n98eP/d
	 G78jWZk1eqDJXtPn5R0BT5LNkV1fQwSMeX4lUlZ+AJ6uSPy1fmeXUtBAFa1q+DToWvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YKp1Nrwx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BB8E60757FB;
	Wed, 16 Dec 2026 21:04:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YKp1Nrwx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E53C61F01577;
	Wed, 16 Dec 2026 21:04:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797455051;
	bh=bDyLA8Gi23IJmjKWw1BD8KIAAJ3+qdfiy/YW1mIK6ME=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YKp1NrwxpCUStemxO7LcppDx/JAVtKffRtl/q1UcqCzZhY905q9I+POExmAP7S367
	 4w2lfZ6JrevG9ucRJe7z++4M+vcPQYiKC1pj0SgrbkUk241uB6Vmq8AjxJnDMVu65o
	 Ajej36kWD4OYJ3+dck9fMT/dWgpiMplnYSIXbprgG1bPpSjcWw++XddKJSaD4vuLpM
	 r+b4/cmPM8uxTbPp14HTBVUwN4Y1gAQEDG24Z6Ooygel0nyf4djKhpgV/rVhingn4F
	 nhSzyPwXen2hKNiSJQW49r3u6UBPUJDit5+yisc5fLBE6gpNgXC4tqJIvsRv5NYAYZ
	 apBVO3qKbtRcQ==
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
Subject: [PATCH v7 21/29] perf dso: Allow standalone DSOs in dso__list_add()
Date: Wed, 16 Dec 2026 13:03:49 -0800
Message-ID: <20261216210357.1287996-22-namhyung@kernel.org>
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

dso__delete() calls dso__data_close() before freeing the struct dso,
ensuring dso_data is removed from dso__data_open before release even
when the DSO is not part of a struct dsos list (such as dso__new_map()
or unit tests).

Drop the assert(dso__dsos(dso)) in dso__list_add() so lazy symbol
loading and other callers can use the DSO data cache on standalone DSOs.

Tested-by: Alireza Haghdoost <haghdoost@uber.com>
Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/dso.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index a047cb45da77c9f3..19bfd39da927ed26 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -543,13 +543,14 @@ static void dso__list_add(struct dso *dso) __must_hold(&dso__data_open_lock)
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
2.98.0.rc1.278.g4ba0cf19fe-goog

