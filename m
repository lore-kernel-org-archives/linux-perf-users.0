Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443516;
	b=eLUoeNO1EgfBI2qPBR+pehYm5uhYvzxnVh2kVP4oMr2veUZCeQlOExWFYhvBKsnrcxxC
	 FxQDe4yok0SLClqbLSDCWjwKn3Gzzex1ttgqRPj6C5dzzkq161OaYPDVhfJUC6LDS28Id
	 y0cZnnOn4qiYTP2gecpGeBkky09tak5M3P+q/4kecmgSgdiHt8xV/WcjmyPG31mJ/Hi01
	 vW9GPSBuBX3Y2QNWNkRh5rKkIkG52hdaFxZwmz5vQ/+htvd64k8UKn0ZamyHPv3LwNxS+
	 bhkpCfqOjE79W3p54mN58uxMqmAWc+8Ry0MD03oLYHwfdeXdZ1FoPOphk9ofawxJibA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443516;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=AUQDgmip4TuJc70BIMx8zcJ2+ejmexQ2E7YY9On1t9c=;
	b=Yd6xzqou6/qr2Pz9N9PJNwm8eyJZHvl/AZlMWObeUilUzqDF5vEDxSajagSojXwkP1Z7
	 kn1WylRzPST1jG0Ydhcf/isieyAoVpV5iik0CeS7Y19fhJNGyNAiAbLcifNSuxZu2T6FX
	 p+Uo+u4DY+p8wP07hVhlojxi9Q3dGkELGDKnoSJpZqYX1R4bzKn+lxWG0ktsG32Ke3rpZ
	 ONcIltVIkXwqyToYafnCJ85avzGDxwx0+7dhjs9JPjSnUd2FnSUmH/4nUJq8hcNdBkMJx
	 tZLhbi+B8SfGiglfrG/0mpFaniFjPKVSglPBHZhe17fsq/zVauj13rUDYr8qXK0o83g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LYz05PhJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AEDA606A329;
	Wed, 16 Dec 2026 17:51:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LYz05PhJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A41A1F01565;
	Wed, 16 Dec 2026 17:51:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797443515;
	bh=AUQDgmip4TuJc70BIMx8zcJ2+ejmexQ2E7YY9On1t9c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LYz05PhJ9QnQTPfTqRAbr2fKc8/vJlMoA9QT6pXIR5Y6TzdU3HkCKG3bLgV3OiRTD
	 7l0xAB34dzaYIkXudG6oRuEUJZdp4UgzIxm51aN0MkvBdIoPEEwHTyFBFA1KzF8JXp
	 OwxGkWgI5Ct+ogxzV14DQhFNt6slI4xK605h4mSVHNDrADF00QC45DILUI9jn/HHOz
	 9If/Fpq5KYwEYcABDyukFNmdAw5ByH5rXWZ5nc2az0axUiSHQ93NyPrB4kfgCHDNjx
	 XTvteHMBhHbuhwUHrOy98SmJLfibZ+C1lsv498Nt5d8IK7M+qpq/sFKvXpQ1W9R6a9
	 cOpkGAnYkuyRg==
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
Subject: [PATCH v6 25/29] perf dso: Preserve file size on LRU fd eviction
Date: Wed, 16 Dec 2026 09:51:36 -0800
Message-ID: <20261216175141.1175133-26-namhyung@kernel.org>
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

When close_first_dso() evicts an open DSO fd due to RLIMIT_NOFILE
pressure, close_entry_fd() previously cleared entry->file_size to 0 even
though entry->cache still kept its cached pages.  Because the fast paths
in __dso__data_file_size() and data_read_write_offset() require a
non-zero entry->file_size, subsequent reads of already-cached pages
fell back to file_size(), acquired dso__data_open_lock, reopened and
fstat()ed the backing file, and evicted another active DSO.

Pass reset_size to close_data_fd()/close_entry_fd() so explicit
dso__data_close() continues to reset regular-file entry->file_size while
close_first_dso() preserves it.  Extend test__dso_data_multi_type_cache()
to verify that cached reads on an evicted DSO succeed without reopening
its fd while uncached reads still reopen it.

Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/tests/dso-data.c | 46 +++++++++++++++++++++++++++++++++----
 tools/perf/util/dso.c       | 17 +++++++++-----
 2 files changed, 53 insertions(+), 10 deletions(-)

diff --git a/tools/perf/tests/dso-data.c b/tools/perf/tests/dso-data.c
index 0c45a1528cf5f8e7..e565b681bda4136e 100644
--- a/tools/perf/tests/dso-data.c
+++ b/tools/perf/tests/dso-data.c
@@ -691,10 +691,11 @@ static int test__dso_data_multi_type_cache(struct test_suite *test __maybe_unuse
 	for (i = 0; i < dso_cnt; i++) {
 		struct dso *dso;
 		char name[64];
+		size_t fsize = i == 0 ? 2 * DSO__DATA_CACHE_SIZE : DSO__DATA_CACHE_SIZE;
 
 		scnprintf(name, sizeof(name), "/bin/dso_%d", i);
 		scnprintf(path, sizeof(path), "%s%s", symfs, name);
-		if (write_test_file(path, DSO__DATA_CACHE_SIZE, i))
+		if (write_test_file(path, fsize, i))
 			goto out_cleanup;
 
 		if (i == 0) {
@@ -715,13 +716,25 @@ static int test__dso_data_multi_type_cache(struct test_suite *test __maybe_unuse
 		dso__put(dso);
 	}
 
-	/* Open two binary types on dsos[0] (uses 2 fds). */
+	/* Open two binary types on dsos[0] (uses 2 fds) and cache EOF page of binary. */
 	if (!dso__data_get_fd(machine.dsos.dsos[0], &machine,
 			      DSO_BINARY_TYPE__SYSTEM_PATH_DSO, &fd)) {
 		pr_debug("failed to open binary type on dsos[0]\n");
 		goto out_cleanup;
 	}
 	dso__data_put_fd(machine.dsos.dsos[0]);
+	{
+		u8 buf[16];
+
+		if (dso__data_read_offset(machine.dsos.dsos[0], &machine,
+					  DSO_BINARY_TYPE__SYSTEM_PATH_DSO,
+					  2 * DSO__DATA_CACHE_SIZE - 8,
+					  buf, sizeof(buf)) != 8 ||
+		    buf[0] != (u8)((2 * DSO__DATA_CACHE_SIZE - 8) % 251)) {
+			pr_debug("failed to cache initial binary data on dsos[0]\n");
+			goto out_cleanup;
+		}
+	}
 	if (!dso__data_get_fd(machine.dsos.dsos[0], &machine,
 			      DSO_BINARY_TYPE__FEDORA_DEBUGINFO, &fd)) {
 		pr_debug("failed to open debuginfo type on dsos[0]\n");
@@ -763,20 +776,45 @@ static int test__dso_data_multi_type_cache(struct test_suite *test __maybe_unuse
 		goto out_cleanup;
 	}
 
-	/* Reopening both types on dsos[0] must work cleanly. */
+	/*
+	 * Cached reads (including crossing a 4 KiB-aligned EOF) on evicted
+	 * dsos[0] must succeed without reopening the fd, while uncached reads
+	 * and uncached types reopen cleanly.
+	 */
 	{
 		u8 buf[16];
 
+		if (dso__data_read_offset(machine.dsos.dsos[0], &machine,
+					  DSO_BINARY_TYPE__SYSTEM_PATH_DSO,
+					  2 * DSO__DATA_CACHE_SIZE - 8,
+					  buf, sizeof(buf)) != 8) {
+			pr_debug("failed to read cached dsos[0] binary\n");
+			goto out_cleanup;
+		}
+		if (buf[0] != (u8)((2 * DSO__DATA_CACHE_SIZE - 8) % 251)) {
+			pr_debug("wrong cached binary data\n");
+			goto out_cleanup;
+		}
+		if (dso__data_is_open(machine.dsos.dsos[0],
+				      DSO_BINARY_TYPE__SYSTEM_PATH_DSO)) {
+			pr_debug("cached read should not reopen evicted fd\n");
+			goto out_cleanup;
+		}
 		if (dso__data_read_offset(machine.dsos.dsos[0], &machine,
 					  DSO_BINARY_TYPE__SYSTEM_PATH_DSO,
 					  0, buf, sizeof(buf)) != sizeof(buf)) {
-			pr_debug("failed to reread dsos[0] binary\n");
+			pr_debug("failed to reread uncached dsos[0] binary\n");
 			goto out_cleanup;
 		}
 		if (buf[0] != 0) {
 			pr_debug("wrong reopened binary data\n");
 			goto out_cleanup;
 		}
+		if (!dso__data_is_open(machine.dsos.dsos[0],
+				       DSO_BINARY_TYPE__SYSTEM_PATH_DSO)) {
+			pr_debug("uncached read should reopen evicted fd\n");
+			goto out_cleanup;
+		}
 		if (dso__data_read_offset(machine.dsos.dsos[0], &machine,
 					  DSO_BINARY_TYPE__FEDORA_DEBUGINFO,
 					  0, buf, sizeof(buf)) != sizeof(buf)) {
diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index bb547ff4d358eaf3..1b1a21a7f09e9068 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -741,25 +741,29 @@ void dso__put_filename(struct dso *dso __maybe_unused, char *filename, bool deco
 }
 
 static void check_data_close(void);
-static void close_entry_fd(struct dso_data_entry *entry) __must_hold(&dso__data_open_lock)
+static void close_entry_fd(struct dso_data_entry *entry, bool reset_size)
+	__must_hold(&dso__data_open_lock)
 {
 	if (entry->fd >= 0) {
 		close(entry->fd);
 		entry->fd = -1;
-		entry->file_size = 0;
 		WARN_ONCE(dso__data_open_cnt <= 0,
 			  "DSO data fd counter out of bounds.");
 		dso__data_open_cnt--;
 	}
+	if (reset_size && entry->type != DSO_BINARY_TYPE__OOL &&
+	    entry->type != DSO_BINARY_TYPE__BPF_PROG_INFO)
+		entry->file_size = 0;
 }
 
-static void close_data_fd(struct dso_data *dso_data) __must_hold(&dso__data_open_lock)
+static void close_data_fd(struct dso_data *dso_data, bool reset_size)
+	__must_hold(&dso__data_open_lock)
 {
 	struct dso_data_entry *entry;
 
 	down_write(&dso_data->lock);
 	list_for_each_entry(entry, &dso_data->entries, node)
-		close_entry_fd(entry);
+		close_entry_fd(entry, reset_size);
 	up_write(&dso_data->lock);
 
 	list_del_init(&dso_data->open_entry);
@@ -774,7 +778,7 @@ static void close_data_fd(struct dso_data *dso_data) __must_hold(&dso__data_open
  */
 static void close_dso(struct dso *dso) __must_hold(&dso__data_open_lock)
 {
-	close_data_fd(dso__data(dso));
+	close_data_fd(dso__data(dso), /*reset_size=*/true);
 }
 
 static void close_first_dso(void) __must_hold(&dso__data_open_lock)
@@ -785,7 +789,8 @@ static void close_first_dso(void) __must_hold(&dso__data_open_lock)
 		return;
 
 	dso_data = list_first_entry(&dso__data_open, struct dso_data, open_entry);
-	close_data_fd(dso_data);
+	/* Keep entry->file_size so cached pages stay reachable without reopen. */
+	close_data_fd(dso_data, /*reset_size=*/false);
 }
 
 static rlim_t get_fd_limit(void)
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

