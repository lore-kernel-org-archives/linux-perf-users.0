Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400846;
	b=4y4TXReTHzMx/0RNVo7wwB7sos37YHt+gkVvvBsccHD6EemUeNZF2/eN7XZSMsM3rpuR
	 f+SWwZVtNaSW/7UzwwU9SauUneYq7x4DpTwof2aq4DWCcPycc3Pp567XXPAjBPEV0he20
	 APWDPWOx2DhwDJ3xVugXBsLaRW8nOZb2NzIqu8f/k4RO8ZKP2k1jzSBaDGjDTlnbGg/g6
	 05ytLGwMOWrqXDbNfcEFMZJogjK8mekdt5pfuFKnrMQHtG/b1cuCYHK466RiOJcgf4Qgg
	 JaTccxkadfvKQaHhAsu7jf+obKKyi3YBEUpf3l27akqtWzAgTxjECde/O17PiCdkHoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400846;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=YiUCNmhXatCL/hwYwsyhB8qXHPaAhTnbTSNi0sy1v+I=;
	b=46jBijCPqxKFJW//JzEEb1/M8stEgPxjaj8tiGQMr4tUrSy/nEYRt7JZ8KUe94sxTONA
	 IAbelCxyDPw84sKoD7zvd5zp2H+YKoAokGneGcr6Vd3J+HBEVJE7uh+2ZNkTPRro0gzkf
	 NiY22+0tCYJv3eu85b2P/oTX2Na6zHy2ZGRdjBVcr+caP01IHZr0dqCzRFn4AFKh89FoB
	 51P2Nq6z3WTI+wJ3GQWv9hSixin08KsuEv5LTjZpQ2/Qy5orrSM7ocswDx0J9M1VS0shY
	 yGL9A5S8SxuVGwP571eX8lGy3AMKPsVWirzvyryk6u7hE0M4cZoWK3mPO9O9emIbaFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="TaA/ZEBt";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 284CE60A6F4C;
	Wed, 16 Dec 2026 06:00:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TaA/ZEBt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D3E61F00936;
	Wed, 16 Dec 2026 06:00:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797400845;
	bh=YiUCNmhXatCL/hwYwsyhB8qXHPaAhTnbTSNi0sy1v+I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TaA/ZEBtLtn8v+HnxeP103qA9xxH04P3xkVK6/nu0epZDwxUTbJgESYvSYkDj/89N
	 TNxsn8AhLNdfXk+FxpFDh8F0BXMXPzYQbx0YoJ8sdxPNNn0j6g+1kg0LnKuungzviM
	 KYhbrBKAbXUYLoUwCcywRJP+2+YByIcGbEG9NIj/xxp03LJbyBhDacWP+Z8+ktUFS9
	 /7a2XcHPo1sV2WrhzM94zsa0DBO3fkHifE5Z2/iLkckas4nYWjK87T3y5egcAjFHU4
	 eslsASO49/wqcWJwCRW4eS5EBKHF74LcYU+T+6DR9+/IkmAWCh0oncVy/BYoMUcKOz
	 527EMEdh8A2Tg==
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
Subject: [PATCH v5 25/29] perf dso: Preserve file size on LRU fd eviction
Date: Tue, 15 Dec 2026 22:00:26 -0800
Message-ID: <20261216060030.1035826-26-namhyung@kernel.org>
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
 tools/perf/tests/dso-data.c | 44 +++++++++++++++++++++++++++++++++----
 tools/perf/util/dso.c       | 17 +++++++++-----
 2 files changed, 51 insertions(+), 10 deletions(-)

diff --git a/tools/perf/tests/dso-data.c b/tools/perf/tests/dso-data.c
index 0c45a1528cf5f8e7..154cd8f812308d3c 100644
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
@@ -715,13 +716,24 @@ static int test__dso_data_multi_type_cache(struct test_suite *test __maybe_unuse
 		dso__put(dso);
 	}
 
-	/* Open two binary types on dsos[0] (uses 2 fds). */
+	/* Open two binary types on dsos[0] (uses 2 fds) and cache page 0 of binary. */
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
+					  0, buf, sizeof(buf)) != sizeof(buf) ||
+		    buf[0] != 0) {
+			pr_debug("failed to cache initial binary data on dsos[0]\n");
+			goto out_cleanup;
+		}
+	}
 	if (!dso__data_get_fd(machine.dsos.dsos[0], &machine,
 			      DSO_BINARY_TYPE__FEDORA_DEBUGINFO, &fd)) {
 		pr_debug("failed to open debuginfo type on dsos[0]\n");
@@ -763,20 +775,44 @@ static int test__dso_data_multi_type_cache(struct test_suite *test __maybe_unuse
 		goto out_cleanup;
 	}
 
-	/* Reopening both types on dsos[0] must work cleanly. */
+	/*
+	 * Cached reads on evicted dsos[0] must succeed without reopening the fd,
+	 * while uncached reads and uncached types reopen cleanly.
+	 */
 	{
 		u8 buf[16];
 
 		if (dso__data_read_offset(machine.dsos.dsos[0], &machine,
 					  DSO_BINARY_TYPE__SYSTEM_PATH_DSO,
 					  0, buf, sizeof(buf)) != sizeof(buf)) {
-			pr_debug("failed to reread dsos[0] binary\n");
+			pr_debug("failed to read cached dsos[0] binary\n");
 			goto out_cleanup;
 		}
 		if (buf[0] != 0) {
+			pr_debug("wrong cached binary data\n");
+			goto out_cleanup;
+		}
+		if (dso__data_is_open(machine.dsos.dsos[0],
+				      DSO_BINARY_TYPE__SYSTEM_PATH_DSO)) {
+			pr_debug("cached read should not reopen evicted fd\n");
+			goto out_cleanup;
+		}
+		if (dso__data_read_offset(machine.dsos.dsos[0], &machine,
+					  DSO_BINARY_TYPE__SYSTEM_PATH_DSO,
+					  DSO__DATA_CACHE_SIZE, buf,
+					  sizeof(buf)) != sizeof(buf)) {
+			pr_debug("failed to reread uncached dsos[0] binary\n");
+			goto out_cleanup;
+		}
+		if (buf[0] != (u8)(DSO__DATA_CACHE_SIZE % 251)) {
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
index 5725093d2d3c1d91..8dd7fc6d5081e68c 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -736,25 +736,29 @@ void dso__put_filename(struct dso *dso __maybe_unused, char *filename, bool deco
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
@@ -769,7 +773,7 @@ static void close_data_fd(struct dso_data *dso_data) __must_hold(&dso__data_open
  */
 static void close_dso(struct dso *dso) __must_hold(&dso__data_open_lock)
 {
-	close_data_fd(dso__data(dso));
+	close_data_fd(dso__data(dso), /*reset_size=*/true);
 }
 
 static void close_first_dso(void) __must_hold(&dso__data_open_lock)
@@ -780,7 +784,8 @@ static void close_first_dso(void) __must_hold(&dso__data_open_lock)
 		return;
 
 	dso_data = list_first_entry(&dso__data_open, struct dso_data, open_entry);
-	close_data_fd(dso_data);
+	/* Keep entry->file_size so cached pages stay reachable without reopen. */
+	close_data_fd(dso_data, /*reset_size=*/false);
 }
 
 static rlim_t get_fd_limit(void)
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

