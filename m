Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797549437;
	b=mfqIe3dNykmRzLkasZoN6y5Kn2jBxq3vl1Tj+k7hpu4K1sdvUUFR9vsvDQpg+/gAMsXr
	 pIDuusx3Mq96yiHeUYObXp3n1xEOARefkwp7RuRZgKxbNA+CLQCy0C6KV0Py7cRhJh+TC
	 xGoyAT6xVeP4qJB+Z3u/NOJlicT36OowBk3MBWqSh2kk7N0/9wOr+ieWSSUvtY745QNgZ
	 7D561GWCdxfNVg5kRvzhBVoPf6GKz68m2zcg8+irYPBD7JrX4GY7JJJSPYeZZunch7BYs
	 XeJFJUjGWjZDeAJhodV5b4kNJbxH5F/wcund87BdyfzUB+dhdWfPiK/hmigZIUF61DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797549437;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=I2tL4deiesc9G0wzePGSpTe4t0x+lVwmF5lWbsEqp48=;
	b=CIXcFqILJ2Gofge1Rdwso79ZxtFCfkasMh/aZAl5JeF3gdK00WCHeyTuMeGAjXptoEi1
	 aKYBAvr7b5OT2xwnltNv5Dqs55w/oXC0EEgb9uJ3LcI6NxFEO8bQqIJRnixKuE2XYq+YJ
	 6PsfDtA7cagsOHG5Gxu53sO/bLID42AeeKORjgsPsBy29RJ1PB/zzIwIrwF0rN17pJTCm
	 e28bp3GLDmy8JxGNuRULoiy9r0IqpF0TCnVoXcFi7Q/GqYtICG91iyn7vYr0yjPxaigJm
	 tl5SiahJAjADKcty34DD77iJhWf2kUTeOjeL1AXW+cuNsMcrLExIx5okdVbviKnSt7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ks6X77eA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C2AF60A2633;
	Thu, 17 Dec 2026 23:17:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ks6X77eA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E28B71F008B5;
	Thu, 17 Dec 2026 23:17:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797549437;
	bh=I2tL4deiesc9G0wzePGSpTe4t0x+lVwmF5lWbsEqp48=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ks6X77eAqT/ZsTT4jDm0bAWhoiU+Utk6Fk4vsy6mtwszB2uq50f3VQN5qa7f1M2Jz
	 VyM4NDxqGYmvfRNVZc/bYj98VH23K5xuppVefK/stvU1P18dJc0EBxBAjzIRF8hBBR
	 isVspKmqG2uOSwxNe++oH1f8CE6HtzWMRZi57zcx9Sen/BsM2AyysGO/fMsNKT+i0i
	 RNVBHUF5f344IuvW6GbT2q9c/ex/mMcgrOOIdGf6xZTanTsLEM5Xzn4c4sjXl8HATx
	 fH0rRVWRMUGewU4oIdU2YmTEB54EwKHY33FJ1Hi8uITmet8oWDIUsk8NJHWi37y2xD
	 dLAyrGDVsu2Ww==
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
Subject: [PATCH v8 15/19] perf dso: Preserve file size on LRU fd eviction
Date: Thu, 17 Dec 2026 15:16:59 -0800
Message-ID: <20261217231703.1736290-16-namhyung@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261217231703.1736290-1-namhyung@kernel.org>
References: <20261217231703.1736290-1-namhyung@kernel.org>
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
index e454f2d06bfa02c7..c8e802a803f468f6 100644
--- a/tools/perf/tests/dso-data.c
+++ b/tools/perf/tests/dso-data.c
@@ -718,10 +718,11 @@ static int test__dso_data_multi_type_cache(struct test_suite *test __maybe_unuse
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
@@ -742,13 +743,25 @@ static int test__dso_data_multi_type_cache(struct test_suite *test __maybe_unuse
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
@@ -790,20 +803,45 @@ static int test__dso_data_multi_type_cache(struct test_suite *test __maybe_unuse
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
index 8e47930fea39ec69..9cd4dbde4729d963 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -751,21 +751,25 @@ void dso__put_filename(struct dso *dso __maybe_unused, char *filename, bool deco
 }
 
 static void check_data_close(void);
-static int close_entry_fd(struct dso_data_entry *entry) __must_hold(&dso__data_open_lock)
+static int close_entry_fd(struct dso_data_entry *entry, bool reset_size)
+	__must_hold(&dso__data_open_lock)
 {
 	int fd = entry->fd;
 
 	if (fd >= 0) {
 		entry->fd = -1;
-		entry->file_size = 0;
 		WARN_ONCE(dso__data_open_cnt <= 0,
 			  "DSO data fd counter out of bounds.");
 		dso__data_open_cnt--;
 	}
+	if (reset_size && entry->type != DSO_BINARY_TYPE__OOL &&
+	    entry->type != DSO_BINARY_TYPE__BPF_PROG_INFO)
+		entry->file_size = 0;
 	return fd;
 }
 
-static void close_data_fd(struct dso_data *dso_data) __must_hold(&dso__data_open_lock)
+static void close_data_fd(struct dso_data *dso_data, bool reset_size)
+	__must_hold(&dso__data_open_lock)
 {
 	struct dso_data_entry *entry;
 	int fds[4];
@@ -783,7 +787,7 @@ static void close_data_fd(struct dso_data *dso_data) __must_hold(&dso__data_open
 				more = true;
 				break;
 			}
-			fd = close_entry_fd(entry);
+			fd = close_entry_fd(entry, reset_size);
 			if (fd >= 0)
 				fds[nr_fds++] = fd;
 		}
@@ -805,7 +809,7 @@ static void close_data_fd(struct dso_data *dso_data) __must_hold(&dso__data_open
  */
 static void close_dso(struct dso *dso) __must_hold(&dso__data_open_lock)
 {
-	close_data_fd(dso__data(dso));
+	close_data_fd(dso__data(dso), /*reset_size=*/true);
 }
 
 static void close_first_dso(void) __must_hold(&dso__data_open_lock)
@@ -816,7 +820,8 @@ static void close_first_dso(void) __must_hold(&dso__data_open_lock)
 		return;
 
 	dso_data = list_first_entry(&dso__data_open, struct dso_data, open_entry);
-	close_data_fd(dso_data);
+	/* Keep entry->file_size so cached pages stay reachable without reopen. */
+	close_data_fd(dso_data, /*reset_size=*/false);
 }
 
 static rlim_t get_fd_limit(void)
-- 
2.98.0.rc1.299.g237ac43ce3-goog

