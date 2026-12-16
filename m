Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455053;
	b=T3/IcNTb7HadwcNqxCo+mX8hoMinwuvmpicvRO8zHLUN7bGtEkJ01JlgxQJ2xsLtX4Vz
	 KQ6uI+bIdy4qSyR4P1Bp40RFcPu+TP084+xpbNLj73LLpKlsjNCovAEwGGLXsFYcnfBsT
	 VNMkpfqP6dyIddjhubdPyzSvSwjdBNMXDLn9sKQ0J4K85YrmBTdXVEqNbKG84vjrhq9Nd
	 bCzOE6Hl2oxZuRcIPOwUZxLGdVJKB/NLQ0ks3Yxmwdwg9JTVpQV6Byt0RPJhugRfIgvPe
	 EbgVR4R3DOX1Y5putkZxxqke6TjuzrBTfgzNpckpnFhME3DvmSlntumpgYInrnFJsnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455053;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=AUQDgmip4TuJc70BIMx8zcJ2+ejmexQ2E7YY9On1t9c=;
	b=lqrh4uYZY0/NtjB8DT0hd0wagWvxhz+s2p4SbPQl9WLaEZedgei+nI/ibcp+NrTHO0Jf
	 Qa8Y3KybtURtS6H/w0W2gpdc1yGgQ46wtPB6c7sGBbJXscTtd920hyHRdLpMHUp9U41TI
	 ZBClQQf4IKxljmIOYWKD3XieUSzE+WAmpKNBqCHHFPj16LD20bnYYwsvdyJZeOAXmEJWB
	 L0RnGY0tq1WsASYS4JGra+hsdy9OpBXmqipPasF6J2qEDOuLyDev+ZyeZ87b9+Pltjyha
	 cF461utqnyGaX1YQLxuM4eBJpHEpXVlCVflyuyfvz3Tw+EctKmU/qvNaOsPJxBBMGww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YxYcibWC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 755B76077010;
	Wed, 16 Dec 2026 21:04:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YxYcibWC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F143F1F01569;
	Wed, 16 Dec 2026 21:04:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797455053;
	bh=AUQDgmip4TuJc70BIMx8zcJ2+ejmexQ2E7YY9On1t9c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YxYcibWCj7Z4is2O5SPJT3Wxg2WWuBP7QnJkSvW3HNe+H+cTDbk+B5A6pLul3p29l
	 RaKscQpZonekfvhC11vKk/UdHyQ7jspiaRd0C+AG7XBmW4v/93bc6cbxraArXV5V6m
	 D7RZ/YRyd+ShkxsCTzRnAM2MFYPTcYpu+WJJpJUE9In89rqy/e6z+DMruTaRuWeM6U
	 4IHVQ3lgyvFu9Ja0a1B8cf+ULdOXSRMePzQl3fLxt98U4ULrzYPA24xnS0ybHTlshM
	 I9K7PWnxqshNgEAHfKthjnzq8h/SNiHS55i87pyIYj5yYdTlRcUTJQmrdIPomfTSP4
	 sOiojkhuBkeBg==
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
Subject: [PATCH v7 25/29] perf dso: Preserve file size on LRU fd eviction
Date: Wed, 16 Dec 2026 13:03:53 -0800
Message-ID: <20261216210357.1287996-26-namhyung@kernel.org>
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

