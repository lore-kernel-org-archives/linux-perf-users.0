Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455045;
	b=2NMd+VQ0HThiUvjENa6+l9cYsRyyEP7oa+TZwbosjomnpmzf0M29nxm/v7KmRbcnViJt
	 NU/ZHlrEZT3yrxdpep+x1P/51sqP0gSyBrH1Tmy8eJikRLbLiVGmtqBtV9/697Xo+lf1G
	 r3EnX3t0pudnKvxv5KQBED2Wl3MN9A4juab79B+n2MiG/Sd3DlRdDcaWTjitVnBjU7+PJ
	 WRdHK+ETP78Wv9KENoukqx8quCYeIPEYaiVqal8lvcX2neJGGlacRxUrhpUNjSr+LxQ/f
	 quGCOZh6eXd2Z2BCwjhu7Cp65YdfB+VPDQ7WP1gPlF8zPlKyFWhr4+Ky0jJhaKvkNAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455045;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=CClgMvuITSXKXmabAZ5Lb7ib2vj+Bzt+AYt3xWzBrqY=;
	b=Pg+h+jidBlUKmOnsln1+6XNGe/P7TGH+gjgT3Gdr7gtoGCwq11LFDaA9tJ08Higinnyk
	 n91r9IJzaYoVSAh2P8D3ILLHR7qzcvr1GUqOLm2NoSJfWrS6xV3pMk7fB2FppYLnxN7Hn
	 kWFyyZV6RrR0h122i1241lzry9LxFW78XG2JD9ZNcdo8M5psWUUZwvxy75xc5ZomXkBCj
	 xO2awk3yatGEyJWWNXFzOoHXo5QKoh0XryJ8gh3qt48KI/dQPMzlP25PD/YDJGuMkcarp
	 UYBJRP2kvV13PGgAtznnjZ5XRF10PggEcWkvJIi3dLo4UiBt5hUmjeWRHltQInGp33Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=czs2MgYR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A97160A6F79;
	Wed, 16 Dec 2026 21:04:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=czs2MgYR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA0FD1F0156B;
	Wed, 16 Dec 2026 21:04:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797455045;
	bh=CClgMvuITSXKXmabAZ5Lb7ib2vj+Bzt+AYt3xWzBrqY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=czs2MgYRmBdi+NdqhG7ApnwnufXQ+QDQTKlG/rBFcpt9tg8kZO/2+2quS1u629P4v
	 8/xGgzHZJLR6nRBpUIhdih9IyAmTblSZg5L4OjLEMx3A3rSXLAQ5TbqgOjQK3El0Au
	 rQTGoZRwktvaCCTwz1IyuDO42KDnDcRjFOSlSqjTPtSycZYx2a94i93+B9aqMESIY/
	 2YWeLtMS7lLlvScAkhv+RBJkjQeo6cvRWf3Cb+LkrlkbC+9HH3sc+k43LIky41WPmK
	 1HSkh8K/jsSgGeuFu1RtAWrgbBQzsqGyryT4hoWoGzI8FgiII768d7FrLCXVKVcIr4
	 92MmWhT1Y6wcg==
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
Subject: [PATCH v7 09/29] perf dso: Add dso__data_is_open() helper
Date: Wed, 16 Dec 2026 13:03:37 -0800
Message-ID: <20261216210357.1287996-10-namhyung@kernel.org>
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

