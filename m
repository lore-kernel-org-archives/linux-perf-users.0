Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797549436;
	b=vmYjWRMnGwqg+EPXG1c3JK4pbBRp7Uw/R3RWH4StN/FlVRqzjFTBq10hdPME0N28Xked
	 2jyRXib4sNlJq5DEpr2X6N59QOW5vucu2EFcYE+ykzOHn5GHoxUnNwhSOSyeFOkHM0P4M
	 1fOHxgCWAYGUvIbw4c9FtpJLIai/SzBOyLQ7WopAvXl1uVI9PLELHCqsPwvfa0h7ieTdR
	 XhpsIK6PygBqTQ1YiQoaXh2RCEYMQn38+HSWC0E2BChGT9G++9D4iLKnVOE2kP+5VAl9I
	 uq46ytrt8D0vM+WBptLq1VgxJHkNnnJTMHI23GrIprGjtc4yG0SXclBeeuz7wKVkRPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797549436;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Fzgb9H76MwDNmgwmHPZaRJyXUFkSat03HBH47A5nAHc=;
	b=Cikn6MDiHLTII5//t2fNq+baXrtFrzYj/MBwFxEjJnDXyFYQPgCZroYgDTeKUklRPcuk
	 IrDOEPnzLV67yMBxkQmYkMfxG7GMUaajyiMERUxdTr+oHx4snSrwItH55NEWcPMIZxHtM
	 y+qpAoqRuRZZIrsmlzCzn8Ma/vgDuxUdej5+Iq8uXh+zS0qNm5JaSNGtgoHbAQy2S32CR
	 eTmeXHftCflDBcIAPikhhyfw/2eEVgtacmp4jmn8yv2YsCk5weS/T6+qavzaOHqEp53Nx
	 nL7h5FOHsbxUmkeMmsO9DpHmGo2LJrrriY+aZtVl4RXWWC/uZfvqcgHQzWboYs8o1og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IQWVx8nU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82D5060A2610;
	Thu, 17 Dec 2026 23:17:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IQWVx8nU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4E901F00AF1;
	Thu, 17 Dec 2026 23:17:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797549436;
	bh=Fzgb9H76MwDNmgwmHPZaRJyXUFkSat03HBH47A5nAHc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IQWVx8nUDm8+sKdzcu5QiRuOwZv33As0iRZfAjyFe2WAYmUkDtAt20JkFp/YfQAmE
	 b49eKS10f9GuNLITrFfq//fwpfCzu5POk5DNTV0WDY5lsKV8W2DoyQhaUVFscoBUnw
	 O9KHBsIllzygaITYgJ+a9Ta7kKfpPeSCoLDoF10opIHUTKW46uKPZH5sXHqJ0+GgCb
	 3dBHNCew/WhvxsVT5Q1sOqNrAKPwDC24J4ftZuxnD4ptewcWpOWhxWCrjmA7hEWHkf
	 t07FiMkj7YEICAvfGM8tod2XVQixyta3zQCYwdMCToyLFjzEyo0ATVsc1byk+213YY
	 ilPUsKNWXmKzA==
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
Subject: [PATCH v8 13/19] perf dso: Order dso__lock() before dso__data_open_lock
Date: Thu, 17 Dec 2026 15:16:57 -0800
Message-ID: <20261217231703.1736290-14-namhyung@kernel.org>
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

Previously, dso__data_open_lock was held while acquiring dso__lock(dso)
in __open_dso(), open_dso(), and __dso__find_binary_type(), which
prevented callers holding dso__lock(dso) from using the DSO data cache
without risking a lock-order inversion.

Extract try_to_open_dso_locked() (keeping mount namespace enter/exit,
filename resolution including DEBUGLINK EMFILE retry, and open inside a
single cycle while holding both locks).  In try_to_open_dso(), drop
dso__data_open_lock, re-acquire dso__lock(dso) and dso__data_open_lock
in canonical order, re-check dso__data_status(), call
try_to_open_dso_locked(), and unlock dso__lock(dso) while keeping
dso__data_open_lock held so waiting threads avoid duplicate opens and
the returned fd cannot be evicted before use.

Note that try_to_open_dso() and try_to_open_dso_locked() do not use
trylocking; both locks are acquired normally with mutex_lock().  The
"try" in the existing helper name refers to attempting to open the
backing file on demand when entry->fd < 0.  They return 0 when
entry->fd is open, or a negative value (-errno from open/namespace
resolution, or -1 if DSO_DATA_STATUS_ERROR is already set) while
leaving dso__data_open_lock held.  On failure, callers unlock
dso__data_open_lock and return failure to their own caller (false from
dso__data_get_fd(), or the negative error from file_read()/file_size());
transient -EMFILE failures remain retryable up to
DSO_DATA_EMFILE_MAX_RETRIES, while other errors mark
DSO_DATA_STATUS_ERROR.

Check try_to_open_dso()'s return value in dso__data_get_fd().  Narrow
dso__data_open_lock in __dso__find_binary_type() to only guard
close_first_dso() on EMFILE retries, and do not set bintype_searched on
transient EMFILE failures so a retry race cannot permanently cache
DSO_BINARY_TYPE__NOT_FOUND.

Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/dso.c | 239 +++++++++++++++++++++++-------------------
 tools/perf/util/dso.h |   1 +
 2 files changed, 130 insertions(+), 110 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 2c75698ebd8d0f52..3f385ad6b6caf4d2 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -613,24 +613,16 @@ dso_data__get_entry(struct dso *dso, enum dso_binary_type type)
 
 static void close_first_dso(void);
 
-static int do_open(char *name) __must_hold(&dso__data_open_lock)
+static int do_open_once(char *name)
 {
-	int err = 0;
+	int fd = open(name, O_RDONLY|O_CLOEXEC);
+	int err;
 
-	do {
-		int fd = open(name, O_RDONLY|O_CLOEXEC);
-
-		if (fd >= 0)
-			return fd;
-
-		err = errno;
-		pr_debug("dso open failed: %m\n");
-		if (!dso__data_open_cnt || err != EMFILE)
-			break;
-
-		close_first_dso();
-	} while (1);
+	if (fd >= 0)
+		return fd;
 
+	err = errno;
+	pr_debug("dso open failed: %m\n");
 	return err ? -err : -EINVAL;
 }
 
@@ -709,8 +701,9 @@ static char *__dso__get_filename(struct dso *dso, const char *root_dir,
 			/*
 			 * Use a standard errno value, not the negative custom
 			 * DSO_LOAD_ERRNO stored in dso__load_errno(dso):
-			 * __open_dso() computes fd = -errno, so a negative
-			 * errno produces a positive fd that looks valid.
+			 * try_to_open_dso_locked() computes fd = -errno, so a
+			 * negative errno produces a positive fd that looks
+			 * valid.
 			 */
 			errno = EIO;
 			goto out;
@@ -757,74 +750,7 @@ void dso__put_filename(struct dso *dso __maybe_unused, char *filename, bool deco
 	free(filename);
 }
 
-static int __open_dso(struct dso *dso, struct machine *machine,
-		      enum dso_binary_type type)
-	__must_hold(&dso__data_open_lock)
-{
-	int fd = -EINVAL;
-	char *name;
-	bool decomp = false;
-
-	mutex_lock(dso__lock(dso));
-
-	errno = 0;
-	name = dso__get_filename(dso, machine ? machine->root_dir : "", &decomp,
-				 type);
-	if (name) {
-		fd = do_open(name);
-	} else {
-		if (errno == 0)
-			errno = ENOENT;
-		fd = -errno;
-	}
-
-	dso__put_filename(dso, name, decomp);
-	mutex_unlock(dso__lock(dso));
-	return fd;
-}
-
 static void check_data_close(void);
-
-/**
- * open_dso - Open DSO data file
- * @dso: dso object
- * @machine: machine object
- * @entry: DSO data entry for the target binary type
- *
- * Open @dso's data file descriptor and updates
- * list/count of open DSO objects.
- */
-static int open_dso(struct dso *dso, struct machine *machine,
-		    struct dso_data_entry *entry)
-	__must_hold(&dso__data_open_lock)
-{
-	int fd;
-	struct nscookie nsc;
-	bool nsenter = dso_binary_type__needs_ns(entry->type);
-
-	if (nsenter) {
-		mutex_lock(dso__lock(dso));
-		nsinfo__mountns_enter(dso__nsinfo(dso), &nsc);
-		mutex_unlock(dso__lock(dso));
-	}
-	fd = __open_dso(dso, machine, entry->type);
-	if (nsenter)
-		nsinfo__mountns_exit(&nsc);
-
-	if (fd >= 0) {
-		/*
-		 * Check if adding the new descriptor crosses the allowed open
-		 * DSO limit before updating entry->fd or dso__data_open.
-		 */
-		check_data_close();
-		entry->fd = fd;
-		dso__list_add(dso);
-		return entry->fd;
-	}
-
-	return fd;
-}
-
 static int close_entry_fd(struct dso_data_entry *entry) __must_hold(&dso__data_open_lock)
 {
 	int fd = entry->fd;
@@ -1062,7 +988,6 @@ static int dso__find_binary_type_locked(struct dso *dso)
 
 #define FIND_MAX_RETRY  3
 static int __dso__find_binary_type(struct dso *dso)
-	__must_hold(&dso__data_open_lock)
 {
 	int ret;
 	int retry = 0;
@@ -1070,23 +995,40 @@ static int __dso__find_binary_type(struct dso *dso)
 again:
 	mutex_lock(dso__lock(dso));
 	ret = dso__find_binary_type_locked(dso);
+	if (ret != -1) {
+		RC_CHK_ACCESS(dso)->bintype_emfile_retries = 0;
+		mutex_unlock(dso__lock(dso));
+		return ret;
+	}
+	if (RC_CHK_ACCESS(dso)->bintype_emfile_retries >= FIND_MAX_RETRY) {
+		dso__set_binary_type(dso, DSO_BINARY_TYPE__NOT_FOUND);
+		dso__set_bintype_searched(dso);
+		mutex_unlock(dso__lock(dso));
+		return DSO_BINARY_TYPE__NOT_FOUND;
+	}
 	mutex_unlock(dso__lock(dso));
 
-	if (ret == -1 && retry++ < FIND_MAX_RETRY) {
+	if (retry++ < FIND_MAX_RETRY) {
+		mutex_lock(&dso__data_open_lock);
 		if (dso__data_open_cnt) {
 			close_first_dso();
+			mutex_unlock(&dso__data_open_lock);
 			goto again;
 		}
+		mutex_unlock(&dso__data_open_lock);
 	}
 
-	if (ret == -1) {
-		mutex_lock(dso__lock(dso));
-		if (!dso__bintype_searched(dso) &&
-		    dso__binary_type(dso) == DSO_BINARY_TYPE__NOT_FOUND)
+	mutex_lock(dso__lock(dso));
+	if (!dso__bintype_searched(dso)) {
+		if (RC_CHK_ACCESS(dso)->bintype_emfile_retries < FIND_MAX_RETRY) {
+			RC_CHK_ACCESS(dso)->bintype_emfile_retries++;
+		} else {
+			dso__set_binary_type(dso, DSO_BINARY_TYPE__NOT_FOUND);
 			dso__set_bintype_searched(dso);
-		ret = dso__binary_type(dso);
-		mutex_unlock(dso__lock(dso));
+		}
 	}
+	ret = dso__binary_type(dso);
+	mutex_unlock(dso__lock(dso));
 
 	return ret;
 }
@@ -1094,16 +1036,10 @@ static int __dso__find_binary_type(struct dso *dso)
 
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
 
 static void dso_data__set_status(struct dso *dso, enum dso_binary_type type,
@@ -1136,17 +1072,11 @@ static void dso_data__set_status(struct dso *dso, enum dso_binary_type type,
 	}
 }
 
-static int try_to_open_dso(struct dso *dso, struct machine *machine,
-			   struct dso_data_entry *entry)
+static int set_open_status(struct dso *dso, struct dso_data_entry *entry, int fd)
 	__must_hold(&dso__data_open_lock)
 {
-	int fd;
 	enum dso_data_status status;
 
-	if (entry->fd >= 0)
-		return 0;
-
-	fd = open_dso(dso, machine, entry);
 	if (fd >= 0) {
 		entry->emfile_retries = 0;
 		status = DSO_DATA_STATUS_OK;
@@ -1163,6 +1093,91 @@ static int try_to_open_dso(struct dso *dso, struct machine *machine,
 	return fd >= 0 ? 0 : fd;
 }
 
+static int register_open_fd(struct dso *dso, struct dso_data_entry *entry, int fd)
+	__must_hold(&dso__data_open_lock)
+{
+	/*
+	 * Check if adding the new descriptor crosses the allowed open DSO
+	 * limit before updating entry->fd or dso__data_open.
+	 */
+	check_data_close();
+	entry->fd = fd;
+	dso__list_add(dso);
+	return set_open_status(dso, entry, fd);
+}
+
+static int try_to_open_dso_locked(struct dso *dso, struct machine *machine,
+				  struct dso_data_entry *entry)
+	__must_hold(dso__lock(dso))
+	__must_hold(&dso__data_open_lock)
+{
+	struct nscookie nsc;
+	bool nsenter = dso_binary_type__needs_ns(entry->type);
+	bool decomp = false;
+	char *name;
+	int fd;
+
+	if (entry->fd >= 0)
+		return 0;
+
+	if (nsenter)
+		nsinfo__mountns_enter(dso__nsinfo(dso), &nsc);
+	do {
+		errno = 0;
+		name = dso__get_filename(dso, machine ? machine->root_dir : "",
+					 &decomp, entry->type);
+		if (!name) {
+			fd = errno ? -errno : -ENOENT;
+			if (fd != -EMFILE || !dso__data_open_cnt)
+				break;
+			close_first_dso();
+			continue;
+		}
+		do {
+			fd = do_open_once(name);
+			if (fd != -EMFILE || !dso__data_open_cnt)
+				break;
+			close_first_dso();
+		} while (1);
+		dso__put_filename(dso, name, decomp);
+		break;
+	} while (1);
+	if (nsenter)
+		nsinfo__mountns_exit(&nsc);
+
+	if (fd >= 0)
+		return register_open_fd(dso, entry, fd);
+	return set_open_status(dso, entry, fd);
+}
+
+static int try_to_open_dso(struct dso *dso, struct machine *machine,
+			   struct dso_data_entry *entry)
+	__must_hold(&dso__data_open_lock)
+{
+	int ret;
+
+	if (entry->fd >= 0)
+		return 0;
+
+	/*
+	 * Keep lock ordering as dso__lock() -> dso__data_open_lock.  Re-acquire
+	 * both in canonical order so waiting threads re-check entry->fd instead
+	 * of opening duplicates, and unlock dso__lock() while keeping
+	 * dso__data_open_lock held so entry->fd cannot be evicted on return.
+	 */
+	mutex_unlock(&dso__data_open_lock);
+	mutex_lock(dso__lock(dso));
+	mutex_lock(&dso__data_open_lock);
+
+	if (dso__data_status(dso, entry->type) == DSO_DATA_STATUS_ERROR)
+		ret = -1;
+	else
+		ret = try_to_open_dso_locked(dso, machine, entry);
+
+	mutex_unlock(dso__lock(dso));
+	return ret;
+}
+
 bool dso__data_is_open(struct dso *dso, enum dso_binary_type type)
 {
 	struct dso_data_entry *entry;
@@ -1196,7 +1211,8 @@ bool dso__data_get_fd(struct dso *dso, struct machine *machine,
 	struct dso_data_entry *entry;
 
 	*fd = -1;
-	if (dso__data_status(dso, type) == DSO_DATA_STATUS_ERROR)
+	if (type == DSO_BINARY_TYPE__NOT_FOUND ||
+	    dso__data_status(dso, type) == DSO_DATA_STATUS_ERROR)
 		return false;
 
 	mutex_lock(&dso__data_open_lock);
@@ -1208,7 +1224,8 @@ bool dso__data_get_fd(struct dso *dso, struct machine *machine,
 	if (!entry)
 		goto out_unlock;
 
-	try_to_open_dso(dso, machine, entry);
+	if (try_to_open_dso(dso, machine, entry) < 0)
+		goto out_unlock;
 
 	*fd = entry->fd;
 	if (*fd >= 0)
@@ -1630,7 +1647,8 @@ static int __dso__data_file_size(struct dso *dso, struct machine *machine,
 	struct dso_data_entry *entry;
 	u64 size = 0;
 
-	if (dso__data_status(dso, type) == DSO_DATA_STATUS_ERROR)
+	if (type == DSO_BINARY_TYPE__NOT_FOUND ||
+	    dso__data_status(dso, type) == DSO_DATA_STATUS_ERROR)
 		return -1;
 
 	down_read(&dso__data(dso)->lock);
@@ -1698,7 +1716,8 @@ static ssize_t data_read_write_offset(struct dso *dso, struct machine *machine,
 	if (size < 0)
 		return -1;
 
-	if (dso__data_status(dso, type) == DSO_DATA_STATUS_ERROR)
+	if (type == DSO_BINARY_TYPE__NOT_FOUND ||
+	    dso__data_status(dso, type) == DSO_DATA_STATUS_ERROR)
 		return -1;
 
 	if (out && size) {
diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
index 99b0926ff91ed71f..6bf88afcac34a4ae 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -402,6 +402,7 @@ DECLARE_RC_STRUCT(dso) {
 	u8		 binary_type;
 	bool		 bintype_searched;
 	bool		 loaded;
+	u8		 bintype_emfile_retries;
 	/* Under the DSO lock. */
 	enum dso_lazy_names lazy_names;
 	u8		 rel;
-- 
2.98.0.rc1.299.g237ac43ce3-goog

