Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443508;
	b=hLoeGBs/gO3XK3Wg428vS00GFR7SAvFLPjv608L3skPjNtdmzPseDoQZROZCUX+CD3PZ
	 j9UqhpvvdQg/YtNoBTJB6ts7EPXujv5xGJTQv3Q/UybF6g/ybyDOqW/jkLiD+adnk2hfL
	 77otndRggYdyB/Ws7sk88m01pz4r/i8CmSuD3pkkiocixFRHMIMbgFwfRny+PzMJ+LMog
	 dKpxP8Xvk0VKc9WoZpOAfs7bXJEDkmx2E+4ExVLB9ktp2tCON8jiF3WAItU75Qne/YAR1
	 Pf6MR/ytJY4L5o6Qn37JRmJmAOs2+mVsb06OT8CD5LFKX4zDeinzkDZrgTkBcdrIlzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443508;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=CClgMvuITSXKXmabAZ5Lb7ib2vj+Bzt+AYt3xWzBrqY=;
	b=kt/CXSEBnwZeJP6HO4E9M2a0fkCLLqrAlTid2S8SdR1/DiKN69BWOczQg3U6KGeTVJyw
	 /bUhVrom24xolCHNC5WZzTKJZ1lw+YM3AY9OudRFFqgQi2gpMspsOfennz7i3IxLKVIfs
	 y+fO6sZyCADitgMHvA0HuOlXdaok4jhwMTGCQKe4r/Sl6Rxwg8tG+RYjsri4u4V4MF+ge
	 z/dOaFObZDULruO4OQvsPhuD8J8z4M5dlCYnmgnlJUNhYFh63Yde1lpouZeH7NF/6L4Ij
	 79VaKc23nPU5X5a2XDfWz5ZaA+Qx3t7/t+L7LCvlwzEyP4VxVBTdxv9TP/BJ42Tj7cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QJBgQnHl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6403606A6B7;
	Wed, 16 Dec 2026 17:51:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QJBgQnHl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E5181F0157C;
	Wed, 16 Dec 2026 17:51:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797443507;
	bh=CClgMvuITSXKXmabAZ5Lb7ib2vj+Bzt+AYt3xWzBrqY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QJBgQnHlfrXZ+zoRHRp29ef/QHj01PU4PCQPMIJlSLBtgplpi6D58YJpL/chUw891
	 KxVR/CaSldDBlHccIi6RDNwEEwbuPB59eLrVIOk6bu00QzHpA6BV2k6h6IN1pDyfyp
	 UwewJ4aXv9kPR6+7oUwG4VRVGAK56fMc6l3NmUzbOAd7oQTUHLKw4U4VLnGoFzx7J6
	 8CsufrwX8aH1EQfuBI9ZqsMLfUR5tmBEMfa3SbG9wtH75p+UYxgmXdm7Bgd5A5+qo4
	 cqKo2NaxQPu8cQmEqVG5Xz1k8/bTku9nwRyx3hNN3k/vWQUW/7bMmNX1FruhanB8VJ
	 8zWIpx7xGmGfA==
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
Subject: [PATCH v6 09/29] perf dso: Add dso__data_is_open() helper
Date: Wed, 16 Dec 2026 09:51:20 -0800
Message-ID: <20261216175141.1175133-10-namhyung@kernel.org>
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

Add dso__data_is_open() helper taking enum dso_binary_type and use it
in tests/dso-data.c instead of checking dso__data(dso)->fd directly.
This prepares for supporting per-binary-type data caches and file
descriptors.

Tested-by: Alireza Haghdoost <haghdoost@uber.com>
Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/tests/dso-data.c | 12 ++++++++----
 tools/perf/util/dso.c       | 11 +++++++++++
 tools/perf/util/dso.h       |  2 ++
 3 files changed, 21 insertions(+), 4 deletions(-)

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
index 16296222f0079b91..0d8ef26a5135b2ab 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1013,6 +1013,17 @@ static void try_to_open_dso(struct dso *dso, struct machine *machine)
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
index d6feeedb2df59d11..a46e7ae4cc204df4 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -939,6 +939,8 @@ void dso__set_module_info(struct dso *dso, struct kmod_path *m,
  *
  * TODO
 */
+bool dso__data_is_open(struct dso *dso, enum dso_binary_type type)
+	__must_not_hold(&dso__data_open_lock);
 bool dso__data_get_fd(struct dso *dso, struct machine *machine, int *fd)
 	__cond_acquires(true, &dso__data_open_lock);
 void dso__data_put_fd(struct dso *dso) __releases(&dso__data_open_lock);
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

