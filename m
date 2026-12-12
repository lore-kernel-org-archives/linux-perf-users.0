Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797052663;
	b=K/BmZAxRkoSkrQufF0TNA4Lc5cdwqrjUjP5cVBGDByuLP/oH+K4CRSLVihAwoMshogZB
	 eC85n0dNZDlLU6FslNIk4DO1zX3WADbq2jMyhuXheLbnmQfPatgMiia0TuD7025RqTSsY
	 Wfuvj0zYzq+bOKNHWTs5buuwG1VQvSURuzsqowu99hEpaUJAlrqQ5X0MRZJGvsLiH10Ek
	 lIyz1QqnQJ9pHYhHK4g+qE5iaDbTXw7ctrcNbYCEyFDArX1gCik6mcO0oUM1JyDBiOYo9
	 y7PSIipb+qVakrJaQQBTu+/wsSwX6LbyxcrGI/ykMLHB++S286I+tQ5TQun4PUjdc0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797052663;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=tGMxqHtre0IIO1aVsgUxhX+kWVYrT6YrcC1z2nJpsC4=;
	b=ZQiUb9sr4ejxmOEYZwAUSIS2K4h5dRTJoWW+L1awhvLF0FrGGa0T0YEvLajinlATkxbz
	 5yY+dvo+sVAySmRB6ixGssJPgTirHEgd3SBwf1m9KjL0jJTBjsyiADEj9xIXTdwwT5Uvg
	 jZOlrPs/3l6d/tpat7jPxW334kRwUika/giDwNzt0tF9VjhcAhK6yNsj9Vj9I9V1e/3Tz
	 CBziTNjpeY20KqXEc+9xdlIZxUpRSWdkpiV1GfAjLbsCOcktDhv+49pWWsJKuyJMwI/ik
	 QGhW1z3qyVJ2HgVl1xINOKUDKqVg6A/9nQkI0F2Xmo/amQLTX8gVUgUUYdmE2WHQ51A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AL38EKdt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AFC660A2620;
	Sat, 12 Dec 2026 05:17:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AL38EKdt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67CC81F01806;
	Sat, 12 Dec 2026 05:17:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797052662;
	bh=tGMxqHtre0IIO1aVsgUxhX+kWVYrT6YrcC1z2nJpsC4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AL38EKdtrzoQcu1cC0jNUWE9WctVb6p6ef2ovYwP/VzkkfiVP83n3CgAeiHwbZCTR
	 LGfa7j56qTVF23auvY97XQaXBa3JGnbBHxWc38HRJoctYY+j3tUlFdECrvnm17AzHn
	 u2vvbI/Z97YY4SxL0qIGHLMoAR8KvsNvVRctpC2Cv3TUw76PjVpvydPStlX1QOFefP
	 TobR6JY5O77M2gtDp4LYo1iFkOxu4i304nrbR1vO+yleldpr9LupEMzy0a5Si4CtIL
	 f0LuKMU4EAN+kJmz1EdOlAi0RfnNB1XBsYRdE2eREd9T38RG6suXHo6EcJyVXM81Xx
	 YOEQyIupk7mbw==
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
Subject: [PATCH v3 09/26] perf dso: Add dso__data_is_open() helper
Date: Fri, 11 Dec 2026 21:17:18 -0800
Message-ID: <20261212051736.195902-10-namhyung@kernel.org>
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

Add dso__data_is_open() helper taking enum dso_binary_type and use it
in tests/dso-data.c instead of checking dso__data(dso)->fd directly.
This prepares for supporting per-binary-type data caches and file
descriptors.

Tested-by: Alireza Haghdoost <haghdoost@uber.com>
Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/tests/dso-data.c | 12 ++++++++----
 tools/perf/util/dso.c       | 11 +++++++++++
 tools/perf/util/dso.h       |  1 +
 3 files changed, 20 insertions(+), 4 deletions(-)

diff --git a/tools/perf/tests/dso-data.c b/tools/perf/tests/dso-data.c
index 6ef59929e6c03df2..edcecc73235e615c 100644
--- a/tools/perf/tests/dso-data.c
+++ b/tools/perf/tests/dso-data.c
@@ -297,14 +297,16 @@ static int test__dso_data_cache(struct test_suite *test __maybe_unused, int subt
 	}
 
 	/* verify the first one is already open */
-	TEST_ASSERT_VAL("dsos[0] is not open", dso__data(machine.dsos.dsos[0])->fd != -1);
+	TEST_ASSERT_VAL("dsos[0] is not open",
+			dso__data_is_open(machine.dsos.dsos[0], DSO_BINARY_TYPE__SYSTEM_PATH_DSO));
 
 	/* open +1 dso to reach the allowed limit */
 	fd = dso__data_fd(machine.dsos.dsos[i], &machine);
 	TEST_ASSERT_VAL("failed to get fd", fd > 0);
 
 	/* should force the first one to be closed */
-	TEST_ASSERT_VAL("failed to close dsos[0]", dso__data(machine.dsos.dsos[0])->fd == -1);
+	TEST_ASSERT_VAL("failed to close dsos[0]",
+			!dso__data_is_open(machine.dsos.dsos[0], DSO_BINARY_TYPE__SYSTEM_PATH_DSO));
 
 	/* cleanup everything */
 	dsos__delete(&machine.dsos);
@@ -381,7 +383,8 @@ static int test__dso_data_reopen(struct test_suite *test __maybe_unused, int sub
 	 * dso_0 should get closed, because we reached
 	 * the file descriptor limit
 	 */
-	TEST_ASSERT_VAL("failed to close dso_0", dso__data(dso_0)->fd == -1);
+	TEST_ASSERT_VAL("failed to close dso_0",
+			!dso__data_is_open(dso_0, DSO_BINARY_TYPE__SYSTEM_PATH_DSO));
 
 	/* open dso_0 */
 	fd = dso__data_fd(dso_0, &machine);
@@ -391,7 +394,8 @@ static int test__dso_data_reopen(struct test_suite *test __maybe_unused, int sub
 	 * dso_1 should get closed, because we reached
 	 * the file descriptor limit
 	 */
-	TEST_ASSERT_VAL("failed to close dso_1", dso__data(dso_1)->fd == -1);
+	TEST_ASSERT_VAL("failed to close dso_1",
+			!dso__data_is_open(dso_1, DSO_BINARY_TYPE__SYSTEM_PATH_DSO));
 
 	/* cleanup everything */
 	close(fd_extra);
diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 2273627775193ed0..c9603e886b494932 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1011,6 +1011,17 @@ static void try_to_open_dso(struct dso *dso, struct machine *machine)
 		dso_data->status = DSO_DATA_STATUS_ERROR;
 }
 
+bool dso__data_is_open(struct dso *dso, enum dso_binary_type type __maybe_unused)
+{
+	bool open;
+
+	mutex_lock(&dso__data_open_lock);
+	open = dso__data(dso)->fd >= 0;
+	mutex_unlock(&dso__data_open_lock);
+
+	return open;
+}
+
 /**
  * dso__data_get_fd - Get dso's data file descriptor
  * @dso: dso object
diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
index d6feeedb2df59d11..562f0e849463a641 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -939,6 +939,7 @@ void dso__set_module_info(struct dso *dso, struct kmod_path *m,
  *
  * TODO
 */
+bool dso__data_is_open(struct dso *dso, enum dso_binary_type type);
 bool dso__data_get_fd(struct dso *dso, struct machine *machine, int *fd)
 	__cond_acquires(true, &dso__data_open_lock);
 void dso__data_put_fd(struct dso *dso) __releases(&dso__data_open_lock);
-- 
2.56.1.987.g2ec0ab4260-goog

