Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455052;
	b=wieAAGiIQem/EdSL6UZaHdzuboSaZChSH7XmVlZhGCD0IGlCoSH23vCip6VtLrEQ5xQd
	 3Vr9Ba/e9g2C+/BtG1ZdGxe+APfKgKg6n+fcHuAKdJjtTYGJYnxfZ2Lw3hLWELfK9O2Rm
	 yF0IcS0NTvH7z7gCGOethy+NA9VFoFn3PcqQfMVNLkXkdjkMiFUuQgnMqRy8PTi98emhQ
	 llxCTXlqJmWxSV4PxyEfEwWLqRctrs9M31715dV9et+ShigHOc71atfM26i25KDkMO6t4
	 wm0SNFkbntbNQFVPaBS1Gk0FsV5+uh0mml/Bp5KAuqh3Ul9F2PHCkEyfMPE5hoJ6unA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455052;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=KshIPbjVuLNW9fvzh0nF3fnffKm7bJ4cbOtCONvIPyY=;
	b=N56DfmixgbFAaS+q8ExqB36ngqTeisB3rzxVUO+ZCQ9MWtnMzM8fpz7nCEMq3b4TXES9
	 rv9HD0Be6mADQAc02EbG9DQpIw53baM984ny6AEGfo5Ll+DwUHTQdMvXFGJFXvfuvclWu
	 XtvXb4gJuRFk+r0+IDjLyC0DGpNqGUlWEeFPnSUspk4qLpSnJ7/0MX+LgrKsaxXwl4RYF
	 tbeeltsuftX27MOj0CJgzYEBsAYgnB7pF657Fu2u6blhyqEut287BL/Hlw5LCqmVIYXXC
	 VtkSUcrHs/oSCuBhfuGI2BN5hHKEG9K1PiORpxwQKQKPu3xu6QcqbXwQvxHINQViOxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KOMp3VA4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D06060757C8;
	Wed, 16 Dec 2026 21:04:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KOMp3VA4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F1561F0156B;
	Wed, 16 Dec 2026 21:04:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797455051;
	bh=KshIPbjVuLNW9fvzh0nF3fnffKm7bJ4cbOtCONvIPyY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KOMp3VA4UktmxBiVvKQloQaKkZz4URSvF7TWgsVxCzdal0x/PPfbe4QVpLPQxl6US
	 7m/thRX4SKBFyYsazNNLPPt4r652/6Caj8R6knVcmdGj9scsBaBtir049PVfVV6uxa
	 lJrQkAfoVW60QBZBqClruU0q5vg5BXMWyXQ0IKfJqkYOEKSb/jfbGYaBr/fXndTKl5
	 syrFwmd5XWAb3puAdpjre5N5UremVnbuQbNZljdCoHiylGxG7koKQuih/i0YfIzKm7
	 Gaqnt/Lo5F6GVsk7+kBecmVntigvo8rZtw5CUPW11b1Kz4bkcSYvTtysIJjzQeijFa
	 Xquf3yMpZivFw==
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
Subject: [PATCH v7 22/29] perf dso: Do not mark permanent error on EMFILE
Date: Wed, 16 Dec 2026 13:03:50 -0800
Message-ID: <20261216210357.1287996-23-namhyung@kernel.org>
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

Clear errno before dso__get_filename() in __open_dso(), return -err from
do_open(), and avoid immediately setting DSO_DATA_STATUS_ERROR when
open_dso() fails with -EMFILE, so transient file descriptor exhaustion
does not permanently prevent reopening the DSO data file later.

Bound consecutive -EMFILE retries per entry via emfile_retries
(DSO_DATA_EMFILE_MAX_RETRIES) before falling back to
DSO_DATA_STATUS_ERROR, preventing unbounded retries in hot paths if
file descriptor exhaustion persists outside DSO data caching.

Tested-by: Alireza Haghdoost <haghdoost@uber.com>
Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/dso.c | 49 +++++++++++++++++++++++++------------------
 1 file changed, 29 insertions(+), 20 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 19bfd39da927ed26..661dc2aa0fd4bbd0 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -523,11 +523,14 @@ void dso__set_module_info(struct dso *dso, struct kmod_path *m,
 	dso__set_short_name(dso, strdup(m->name), true);
 }
 
+#define DSO_DATA_EMFILE_MAX_RETRIES	3
+
 struct dso_data_entry {
 	struct list_head	node;
 	struct rb_root		cache;
 	enum dso_binary_type	type;
 	int			fd;
+	u8			emfile_retries;
 	u64			file_size;
 };
 
@@ -602,9 +605,10 @@ static void close_first_dso(void);
 
 static int do_open(char *name) __must_hold(&dso__data_open_lock)
 {
+	int err = 0;
+
 	do {
 		int fd = open(name, O_RDONLY|O_CLOEXEC);
-		int err;
 
 		if (fd >= 0)
 			return fd;
@@ -617,7 +621,7 @@ static int do_open(char *name) __must_hold(&dso__data_open_lock)
 		close_first_dso();
 	} while (1);
 
-	return -1;
+	return err ? -err : -EINVAL;
 }
 
 char *dso__filename_with_chroot(const struct dso *dso, const char *filename)
@@ -753,6 +757,7 @@ static int __open_dso(struct dso *dso, struct machine *machine,
 
 	mutex_lock(dso__lock(dso));
 
+	errno = 0;
 	name = dso__get_filename(dso, machine ? machine->root_dir : "", &decomp,
 				 type);
 	if (name) {
@@ -1100,19 +1105,31 @@ static void dso_data__set_status(struct dso *dso, enum dso_binary_type type,
 	}
 }
 
-static void try_to_open_dso(struct dso *dso, struct machine *machine,
-			    struct dso_data_entry *entry)
+static int try_to_open_dso(struct dso *dso, struct machine *machine,
+			   struct dso_data_entry *entry)
 	__must_hold(&dso__data_open_lock)
 {
 	int fd;
+	enum dso_data_status status;
 
 	if (entry->fd >= 0)
-		return;
+		return 0;
 
 	fd = open_dso(dso, machine, entry);
-	dso_data__set_status(dso, entry->type,
-			     fd >= 0 ? DSO_DATA_STATUS_OK :
-				       DSO_DATA_STATUS_ERROR);
+	if (fd >= 0) {
+		entry->emfile_retries = 0;
+		status = DSO_DATA_STATUS_OK;
+	} else if (fd == -EMFILE &&
+		   entry->emfile_retries < DSO_DATA_EMFILE_MAX_RETRIES) {
+		entry->emfile_retries++;
+		status = DSO_DATA_STATUS_UNKNOWN;
+	} else {
+		status = DSO_DATA_STATUS_ERROR;
+	}
+
+	dso_data__set_status(dso, entry->type, status);
+
+	return fd >= 0 ? 0 : fd;
 }
 
 bool dso__data_is_open(struct dso *dso, enum dso_binary_type type)
@@ -1400,13 +1417,9 @@ static ssize_t file_read(struct dso *dso, struct machine *machine,
 	 * entry->fd might be closed if other thread opened another
 	 * file (dso) due to open file limit (RLIMIT_NOFILE).
 	 */
-	try_to_open_dso(dso, machine, entry);
-
-	if (entry->fd < 0) {
-		dso_data__set_status(dso, entry->type, DSO_DATA_STATUS_ERROR);
-		ret = entry->fd;
+	ret = try_to_open_dso(dso, machine, entry);
+	if (ret < 0)
 		goto out;
-	}
 
 	ret = pread(entry->fd, data, DSO__DATA_CACHE_SIZE, offset);
 out:
@@ -1552,13 +1565,9 @@ static int file_size(struct dso *dso, struct machine *machine,
 	 * entry->fd might be closed if other thread opened another
 	 * file (dso) due to open file limit (RLIMIT_NOFILE).
 	 */
-	try_to_open_dso(dso, machine, entry);
-
-	if (entry->fd < 0) {
-		dso_data__set_status(dso, type, DSO_DATA_STATUS_ERROR);
-		ret = entry->fd;
+	ret = try_to_open_dso(dso, machine, entry);
+	if (ret < 0)
 		goto out;
-	}
 
 	if (fstat(entry->fd, &st) < 0) {
 		ret = -errno;
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

