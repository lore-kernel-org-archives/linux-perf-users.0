Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888980;
	b=0ijWKS9HPs31nvdU/bsL3YxUcOBwpzYlo+AXZ2rA7ab4ckXvKInwgEr1zYmWXgmZ2vb6
	 OLHBruMzNN+0SfOXIhDw/EPPwHVDuf9iveacmVoZdzkPE2Uk2JIyG9QrncfYH3DBq+IPw
	 RKmSgJga5orO/8cyNwUnvD2TZZdXUg/xocXgA3ncwaDscXZL+fpg044qB6OgsFRfcfcf9
	 4eecP4WvMZKGEB7F4qbHVveA9nAH61O8q3t92saeQvRv3iqXawceppKT7zwBw9xLG/76k
	 mnvFNXZ8wcvIYEmxQkGFa/+5sceGJ0vdxFUC+SC+k+TmZDXUDkFAMRYRi+vt3E8ZM3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888980;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0J3XS6v5techYkYfvWzKMCPxP+KivozAOHVsiKkN1LQ=;
	b=ziVeFG1ztHrCgBCGOaWO17kMHDcj0a2qoIL1t7o5CU5U7+cPb+cRDTHrXuzZuQPFh9c5
	 BL1LC5Kgg++thxtFKoKzyRMu0xBooVqOlI0w+A7RcH483LJmTHMl4Xx70kU+erQBKHfxH
	 /3r6Og8Mr63ynW5taUVFpOyhT7YWIIwvOgkqSt+4Z3mKiXuT8evUVvIOC+yQBI9nzfBjS
	 nv7hHnzRi14rgFcHSGOIoBuwkcOvlnKQRU21yblprxyjiGZ5xtaWrzjyMAh3MFvsXeTP6
	 vhw9n8s01zO3Ws4FPRuy3BthC9f40zwCHtbDLk6tG3POEK/OMqO+svgstAZeWPZ7koA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q+lCAYWm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 678F460A2605;
	Thu, 10 Dec 2026 07:49:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q+lCAYWm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B72E21F00A07;
	Thu, 10 Dec 2026 07:49:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796888980;
	bh=0J3XS6v5techYkYfvWzKMCPxP+KivozAOHVsiKkN1LQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q+lCAYWmAl4Vm+y1HiT86DJGjqiTSks+cyPGVGxZCN2PYHQsKt49YmallPpSb1d+s
	 Kb7l1nW5uXwRAY1IzQ6awx7RlBRMn7ybLrP+Ypglq+jWK3ZN7lLPiggCHGsNT8EFHl
	 f59KLFuL3jvcIRKs7XEULYp6HmEzpru8pKr5QAv7pSeS95T7kar8Mw8/+vXbRxuSeB
	 Mdo5nu2ckKh9yZZwBEOwaCwtneK3zdB4TtyCbBji8wxhCpEFB1RqSwOSATY3poH/SL
	 wZxvIkEIDCK36yNg5/r6AgO+zsUWlYx9K5Us+EECf8FY0xxO7i2p+bxgWyPxre2fTw
	 K9zRRTH8GwlsA==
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
Subject: [PATCH v2 21/26] perf dso: Order dso__lock() before dso__data_open_lock
Date: Wed,  9 Dec 2026 23:49:21 -0800
Message-ID: <20261210074926.84472-22-namhyung@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210074926.84472-1-namhyung@kernel.org>
References: <20261210074926.84472-1-namhyung@kernel.org>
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

Previously, dso__data_open_lock was held while acquiring dso__lock(dso)
in __open_dso(), open_dso(), and __dso__find_binary_type(), which
prevented callers holding dso__lock(dso) from using the DSO data cache
without risking a lock-order inversion.

Resolve the filename and take a reference on dso__nsinfo(dso) under
dso__lock(dso) after temporarily dropping dso__data_open_lock in
try_to_open_dso(), then re-check entry->status and entry->fd after
re-acquiring dso__data_open_lock before opening.  Also narrow
dso__data_open_lock in __dso__find_binary_type() to only guard
close_first_dso() on EMFILE retries, and guard the fallback NOT_FOUND
write with dso__bintype_searched() so a concurrent lookup result is not
overwritten.

Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/dso.c | 159 ++++++++++++++++++++++++++++--------------
 1 file changed, 106 insertions(+), 53 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 5aa9c99cf8260244..0cc20f9dbba2994c 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -694,8 +694,9 @@ static char *__dso__get_filename(struct dso *dso, const char *root_dir,
 			/*
 			 * Use a standard errno value, not the negative custom
 			 * DSO_LOAD_ERRNO stored in dso__load_errno(dso):
-			 * __open_dso() computes fd = -errno, so a negative
-			 * errno produces a positive fd that looks valid.
+			 * dso__prepare_open_locked() computes err = -errno, so
+			 * a negative errno produces a positive fd that looks
+			 * valid.
 			 */
 			errno = EIO;
 			goto out;
@@ -742,59 +743,82 @@ void dso__put_filename(struct dso *dso __maybe_unused, char *filename, bool deco
 	free(filename);
 }
 
-static int __open_dso(struct dso *dso, struct machine *machine,
-		      enum dso_binary_type type)
-	__must_hold(&dso__data_open_lock)
-{
-	int fd = -EINVAL;
+struct dso_open_path {
 	char *name;
-	bool decomp = false;
+	struct nsinfo *nsi;
+	bool decomp;
+	int err;
+};
 
-	mutex_lock(dso__lock(dso));
+static void dso__prepare_open_locked(struct dso *dso, struct machine *machine,
+				     enum dso_binary_type type,
+				     struct dso_open_path *path)
+	__must_hold(dso__lock(dso))
+{
+	struct nscookie nsc;
+	bool nsenter = dso_binary_type__needs_ns(type);
 
+	path->nsi = nsenter ? nsinfo__get(dso__nsinfo(dso)) : NULL;
+	path->decomp = false;
+	path->err = 0;
+
+	if (path->nsi)
+		nsinfo__mountns_enter(path->nsi, &nsc);
 	errno = 0;
-	name = dso__get_filename(dso, machine ? machine->root_dir : "", &decomp,
-				 type);
-	if (name) {
-		fd = do_open(name);
-	} else {
-		if (errno == 0)
-			errno = ENOENT;
-		fd = -errno;
-	}
+	path->name = dso__get_filename(dso, machine ? machine->root_dir : "",
+				       &path->decomp, type);
+	if (!path->name)
+		path->err = errno ? -errno : -ENOENT;
+	if (path->nsi)
+		nsinfo__mountns_exit(&nsc);
+}
 
-	dso__put_filename(dso, name, decomp);
-	mutex_unlock(dso__lock(dso));
-	return fd;
+static void cleanup_open_path(struct dso *dso, struct dso_open_path *path)
+{
+	struct nscookie nsc;
+	bool nsenter = path->decomp && path->nsi != NULL;
+
+	if (nsenter)
+		nsinfo__mountns_enter(path->nsi, &nsc);
+	dso__put_filename(dso, path->name, path->decomp);
+	if (nsenter)
+		nsinfo__mountns_exit(&nsc);
+	nsinfo__zput(path->nsi);
+	path->name = NULL;
+	path->decomp = false;
 }
 
 static void check_data_close(struct dso_data_entry *keep);
 
 /**
- * open_dso - Open DSO data file
+ * open_dso_path - Open DSO data file from a resolved path
  * @dso: dso object
- * @machine: machine object
  * @entry: DSO data entry for the target binary type
+ * @path: pre-resolved filename and mount namespace snapshot
  *
- * Open @dso's data file descriptor and updates
+ * Open @dso's data file descriptor and update the
  * list/count of open DSO objects.
  */
-static int open_dso(struct dso *dso, struct machine *machine,
-		    struct dso_data_entry *entry)
+static int open_dso_path(struct dso *dso, struct dso_data_entry *entry,
+			 struct dso_open_path *path)
 	__must_hold(&dso__data_open_lock)
 {
-	int fd;
 	struct nscookie nsc;
-	bool nsenter = dso_binary_type__needs_ns(entry->type);
+	bool nsenter = path->nsi != NULL;
+	int fd;
 
-	if (nsenter) {
-		mutex_lock(dso__lock(dso));
-		nsinfo__mountns_enter(dso__nsinfo(dso), &nsc);
-		mutex_unlock(dso__lock(dso));
-	}
-	fd = __open_dso(dso, machine, entry->type);
+	if (nsenter)
+		nsinfo__mountns_enter(path->nsi, &nsc);
+	if (path->name)
+		fd = do_open(path->name);
+	else
+		fd = path->err;
+	dso__put_filename(dso, path->name, path->decomp);
 	if (nsenter)
 		nsinfo__mountns_exit(&nsc);
+	nsinfo__zput(path->nsi);
+	path->name = NULL;
+	path->decomp = false;
 
 	if (fd >= 0) {
 		entry->fd = fd;
@@ -1037,7 +1061,6 @@ static int dso__find_binary_type_locked(struct dso *dso)
 
 #define FIND_MAX_RETRY  3
 static int __dso__find_binary_type(struct dso *dso)
-	__must_hold(&dso__data_open_lock)
 {
 	int ret;
 	int retry = 0;
@@ -1048,17 +1071,22 @@ static int __dso__find_binary_type(struct dso *dso)
 	mutex_unlock(dso__lock(dso));
 
 	if (ret == -1 && retry++ < FIND_MAX_RETRY) {
+		mutex_lock(&dso__data_open_lock);
 		if (dso__data_open_cnt) {
 			close_first_dso(NULL);
+			mutex_unlock(&dso__data_open_lock);
 			goto again;
 		}
+		mutex_unlock(&dso__data_open_lock);
 	}
 
 	if (ret == -1) {
 		mutex_lock(dso__lock(dso));
-		dso__set_binary_type(dso, DSO_BINARY_TYPE__NOT_FOUND);
-		ret = DSO_BINARY_TYPE__NOT_FOUND;
-		dso__set_bintype_searched(dso);
+		if (!dso__bintype_searched(dso)) {
+			dso__set_binary_type(dso, DSO_BINARY_TYPE__NOT_FOUND);
+			dso__set_bintype_searched(dso);
+		}
+		ret = dso__binary_type(dso);
 		mutex_unlock(dso__lock(dso));
 	}
 
@@ -1068,29 +1096,16 @@ static int __dso__find_binary_type(struct dso *dso)
 
 enum dso_binary_type dso__find_binary_type(struct dso *dso)
 {
-	int ret;
-
 	if (dso__bintype_searched(dso))
 		return dso__binary_type(dso);
 
-	mutex_lock(&dso__data_open_lock);
-	ret = __dso__find_binary_type(dso);
-	mutex_unlock(&dso__data_open_lock);
-
-	return ret;
+	return __dso__find_binary_type(dso);
 }
 
-static int try_to_open_dso(struct dso *dso, struct machine *machine,
-			   struct dso_data_entry *entry)
-	__must_hold(&dso__data_open_lock)
+static int set_open_status(struct dso *dso, struct dso_data_entry *entry, int fd)
 {
-	int fd;
 	enum dso_data_status status;
 
-	if (entry->fd >= 0)
-		return 0;
-
-	fd = open_dso(dso, machine, entry);
 	if (fd >= 0)
 		status = DSO_DATA_STATUS_OK;
 	else if (fd == -EMFILE)
@@ -1105,6 +1120,44 @@ static int try_to_open_dso(struct dso *dso, struct machine *machine,
 	return fd >= 0 ? 0 : fd;
 }
 
+static int try_to_open_dso(struct dso *dso, struct machine *machine,
+			   struct dso_data_entry *entry)
+	__must_hold(&dso__data_open_lock)
+{
+	struct dso_open_path path;
+	enum dso_data_status status;
+	int fd;
+
+	if (entry->fd >= 0)
+		return 0;
+
+	/*
+	 * Keep lock ordering as dso__lock() -> dso__data_open_lock.
+	 * Drop dso__data_open_lock while resolving the filename under
+	 * dso__lock(), then re-check status and fd after re-acquiring it.
+	 */
+	mutex_unlock(&dso__data_open_lock);
+	mutex_lock(dso__lock(dso));
+	dso__prepare_open_locked(dso, machine, entry->type, &path);
+	mutex_unlock(dso__lock(dso));
+	mutex_lock(&dso__data_open_lock);
+
+	down_read(&dso__data(dso)->lock);
+	status = entry->status;
+	up_read(&dso__data(dso)->lock);
+	if (status == DSO_DATA_STATUS_ERROR) {
+		cleanup_open_path(dso, &path);
+		return -1;
+	}
+	if (entry->fd >= 0) {
+		cleanup_open_path(dso, &path);
+		return 0;
+	}
+
+	fd = open_dso_path(dso, entry, &path);
+	return set_open_status(dso, entry, fd);
+}
+
 bool dso__data_is_open(struct dso *dso, enum dso_binary_type type)
 {
 	struct dso_data_entry *entry;
-- 
2.56.1.987.g2ec0ab4260-goog

