Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597256;
	b=h4CMa5uRkPal6vj74a1b6Lo1l1+c88VFWjQj6nBLKj6GtcxioYLsJmc3n/ubzEG3Day2
	 UjZnQjtzZB51hidkeGI8us0CaEv4GY10ZEojRhGWqJlgkFswytNnL10BbrSjezJyfMKP3
	 +Y6GLmfCZBEnpL75CFHv3KYljjffMBoOtYJGqttWa/JiPD2Vks+cecLrlef78G6D0u8Bg
	 ltV/BrX8wXtQC9FuCcyBo2rQMGM1GmeB44z1v7hOyJN5OaRYUs1V5aX9o3Y/O6hTEwfim
	 Jq5r1zjm0US3m9ZJv7Rw+Kqh3r9+OdmPI/ex0G7ihkhTd4Qjnz76I47892lOBCpPyOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597256;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=v9apyn+eAvQ8hJnbtBaYWsE/VaOPxNGw0i3hcE9rSZU=;
	b=Rc2ACEL+57njVtfSxvf42n8XEkaUnOYqiX18SK/XcDvgm2HNxzNC0DKiBz6jLVOYPrEl
	 tq2ZpV0ZsCHO4aAyc1JqCBzZGUtCc27W3ZIEvgcv4RDX8VSp3VZ8aUovt89JXE+l0VfPX
	 tKhh4Q8zQg1tPX7KanY3yU/wr9l5B4YiyEz/HEV5kJbPfFFaX6pwgCwJzv5egAfqfhmKV
	 Osyz/iK9HZaL78BxTdUA6wmKKUgGTapsrAIW03oKsSD/r791cSTz+Un96bhxnd1shzM92
	 Ho8/7cAnKhuSh2CwPZ8JXBwUxf7ANl+k1cKzS+Ym6ygYonHGhZj2YKD7bVB2QV/LCuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="F/Z1Za/6";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F8DE606A6B3;
	Sun,  6 Dec 2026 22:47:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F/Z1Za/6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86A571F00A2C;
	Sun,  6 Dec 2026 22:47:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796597255;
	bh=v9apyn+eAvQ8hJnbtBaYWsE/VaOPxNGw0i3hcE9rSZU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F/Z1Za/6AdXUvv5BZAWgsTM438F+g067pn/W95da8MVDrgJRKP1IUDiknwrBODF6k
	 YJ/ei+ZrFHsC5KeIlRmkSRRhdsI7eUqxGU67DcGJYtNsPwE3POPOwRle8V1KKZ1f3L
	 G8QiA7ATsJ5xYNnEnyWKyC67iEDpu4mehBwKobnfNrGlMGYtMdM2C4k0qyCpvSk3FC
	 /ZqGJVh6ZFC5vntSxE9bX6fhxdlErpQytums3razUy5BnMHeCpV9yXrDT0aHDGtxXs
	 zBFuJbHqmTP9vcrGP9Yeo5jdihiwf6KKlQQOdMUt7lCsSNWWAybk8E242FwvvusEp9
	 fsqA1+NLC+zQw==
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
Subject: [PATCH v1 06/21] perf dso: Add dso__data_is_open() helper
Date: Sun,  6 Dec 2026 14:47:16 -0800
Message-ID: <20261206224731.3306351-7-namhyung@kernel.org>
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

Add dso__data_is_open() helper and use it in tests/dso-data.c instead of
checking dso__data(dso)->fd directly.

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
index 397455f610441f9f..ec23ad09fa38be06 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1001,6 +1001,17 @@ static void try_to_open_dso(struct dso *dso, struct machine *machine)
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
index 051c1d418b45129c..1b811b69ffe19d9e 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -937,6 +937,7 @@ void dso__set_module_info(struct dso *dso, struct kmod_path *m,
  *
  * TODO
 */
+bool dso__data_is_open(struct dso *dso, enum dso_binary_type type);
 bool dso__data_get_fd(struct dso *dso, struct machine *machine, int *fd)
 	__cond_acquires(true, &dso__data_open_lock);
 void dso__data_put_fd(struct dso *dso) __releases(&dso__data_open_lock);
-- 
2.56.1.987.g2ec0ab4260-goog

