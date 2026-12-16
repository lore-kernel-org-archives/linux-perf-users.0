Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455052;
	b=PAm8GijGZ3s+2n3M68IPHF2DW1DHwtzHnY7Vi5R9QZ5mIQZURQfanIsdy00/V6Ouayl8
	 F9c2KHuVQ2ELGFAm9IY/Fo9uPd/h3QRNUrbFYC8OYRUMYzd3W0J71FJQCVEuCj6afIbkf
	 0akQx+4YpNLKKqPdOjtplaWZDT4oVAD0oUsCt1Ch7YcrPqNPi0EltvmhjbbZvVsPeWe9W
	 +WBU7OEpKFovsBcWuJgPwJfK73RwfsQuakrjy9TFuA55GNj1H5Vp06+5O6yl0fDXQI/3R
	 rdXmJpKCI+o32A947N3nFHTCvx9VpL7ac/oNZzPPM1EfQKzPk9r8e0XFK6DisRzOUYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455052;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HYpZdTkMcVaJpuhAQ3Lgp2gAb7I5l40IQT96Ysd4yTY=;
	b=oNjY1AI+i2PBQQimcZ2ldCZbjZY6NsZGundZFcvrdejUG1nr1H2U5GIGZnk/Nv3nPmz4
	 w3lEMut1TPxf0tg8YB4raG+WjHyc8lJtMPJ08o8JfUr4tb8LWW8r4eofse6X7WRkYYbPK
	 S3M3axZLlvbLxhv+CfvK7sXsZ6xqbwXB9eiCaS9i5fYIRD/6EbqAlAXoOVe0CKNHZWLDo
	 ADngULuYAJedKeBuFr0+g/sVTUnioG6YuZqozvA9Y+FG1tCuEcaQjqPz0A/X0o11O4TQ8
	 Lv0cZ9nE8tgw/jng+3glp4v+Qtt4KHjixtcV/efGwQGUi4pFRROLIMODniLJ61muX+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SA0ostZG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E52A6076318;
	Wed, 16 Dec 2026 21:04:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SA0ostZG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB2D51F01567;
	Wed, 16 Dec 2026 21:04:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797455052;
	bh=HYpZdTkMcVaJpuhAQ3Lgp2gAb7I5l40IQT96Ysd4yTY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SA0ostZGDgYe5aQiaLgYSRIkrdUXDicwSbfVq0oRCuUCdX5HDotOwJ8/gcvZLVOGQ
	 6RNCYxxFzTWQsn2vuiP+iomVWLtwqtoqq5RaZqTLC4o/+ZGWSdvhJc3AjrNx/DFBhs
	 UAOFsk4sOnkG/3DoF5Hx6s02lES4hBd/sTZPHcUXN6oz4HrnMUY6ih046RFiLnVvPz
	 7yoLLxlvbrNZa03NZnFfOAnJeD9QxzMtHzgcUpY3xThUG7/x3aq7K/pmc4MtZ5J58J
	 qGIdoq+xIv4sbOVPtDs8SUcsvbZZbJuIGxbLBFVJbTvuFiGduPzQwTAbFAePC7AiES
	 KD405UEjewrTQ==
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
Subject: [PATCH v7 23/29] perf dso: Order dso__lock() before dso__data_open_lock
Date: Wed, 16 Dec 2026 13:03:51 -0800
Message-ID: <20261216210357.1287996-24-namhyung@kernel.org>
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

Check try_to_open_dso()'s return value in dso__data_get_fd().  Narrow
dso__data_open_lock in __dso__find_binary_type() to only guard
close_first_dso() on EMFILE retries, and do not set bintype_searched on
transient EMFILE failures so a retry race cannot permanently cache
DSO_BINARY_TYPE__NOT_FOUND.

Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/dso.c | 205 +++++++++++++++++++++---------------------
 1 file changed, 102 insertions(+), 103 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 661dc2aa0fd4bbd0..3de636379aab61c5 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -603,24 +603,16 @@ dso_data__get_entry(struct dso *dso, enum dso_binary_type type)
 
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
 
@@ -699,8 +691,9 @@ static char *__dso__get_filename(struct dso *dso, const char *root_dir,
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
@@ -747,74 +740,7 @@ void dso__put_filename(struct dso *dso __maybe_unused, char *filename, bool deco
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
 static void close_entry_fd(struct dso_data_entry *entry) __must_hold(&dso__data_open_lock)
 {
 	if (entry->fd >= 0) {
@@ -1031,7 +957,6 @@ static int dso__find_binary_type_locked(struct dso *dso)
 
 #define FIND_MAX_RETRY  3
 static int __dso__find_binary_type(struct dso *dso)
-	__must_hold(&dso__data_open_lock)
 {
 	int ret;
 	int retry = 0;
@@ -1042,17 +967,17 @@ static int __dso__find_binary_type(struct dso *dso)
 	mutex_unlock(dso__lock(dso));
 
 	if (ret == -1 && retry++ < FIND_MAX_RETRY) {
+		mutex_lock(&dso__data_open_lock);
 		if (dso__data_open_cnt) {
 			close_first_dso();
+			mutex_unlock(&dso__data_open_lock);
 			goto again;
 		}
+		mutex_unlock(&dso__data_open_lock);
 	}
 
 	if (ret == -1) {
 		mutex_lock(dso__lock(dso));
-		if (!dso__bintype_searched(dso) &&
-		    dso__binary_type(dso) == DSO_BINARY_TYPE__NOT_FOUND)
-			dso__set_bintype_searched(dso);
 		ret = dso__binary_type(dso);
 		mutex_unlock(dso__lock(dso));
 	}
@@ -1063,16 +988,10 @@ static int __dso__find_binary_type(struct dso *dso)
 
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
@@ -1105,17 +1024,11 @@ static void dso_data__set_status(struct dso *dso, enum dso_binary_type type,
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
@@ -1132,6 +1045,91 @@ static int try_to_open_dso(struct dso *dso, struct machine *machine,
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
@@ -1177,7 +1175,8 @@ bool dso__data_get_fd(struct dso *dso, struct machine *machine,
 	if (!entry)
 		goto out_unlock;
 
-	try_to_open_dso(dso, machine, entry);
+	if (try_to_open_dso(dso, machine, entry) < 0)
+		goto out_unlock;
 
 	*fd = entry->fd;
 	if (*fd >= 0)
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

