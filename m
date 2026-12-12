Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797052669;
	b=fJiN50fM0STf/ivDgzRhRK7Oj/f0narUSw24gNeuOcUhIdtxpoFDkM2w51UitYVRl/3n
	 /pa0x1KgT7ZDlFYssmoNGTflRpx5qcjpDFFQkZqwWvH3iTSeMBC2ltDfEciug6bQApHa/
	 eFWWvBd6a+LXkakMLvolfuWaY0f0wrfAR6jq2MBc1FT2jvSRVJosfLtyRfYL4H0AQ85AD
	 cxZzZJh9C/GrYdRr24BmZvDl/KJudeu9oHkf6CwCDm1Ef/Udloi6AWDJBycIee7/eHNHx
	 Z23QzGuUyJ7jtnvN0YBjF/9XwND5sC3lqGVyxxZV6ZyKYrFrFId9RIFar6a8YcxS/fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797052669;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=FBn7QbwBk4tFsgPS/6/HlxKZV+cF0WCgaSPVDGVB60w=;
	b=ThknSGTTP7vGLdvKIyex+zuNMoxGy1bsSfONVF/awM//0lWq+CNKIxGxy0xp89Z8Jb9I
	 m66AdCA1WtGAl6m38R08S5t9wvrB0D8ptgAJk6apber0o34dptrsQnAnYSIFeyJQWl5Lm
	 Vx1Mg2jptp6VHdJ09Xui2zJ6YDZslGkIaKbFwuqTitSBk6/3mFI1Uj2XvffgIJPcK+DCT
	 oYc+YhW2rlglGwrW2AQq3kiLSr/sg747nXoIP+0QzBQy6znnL/s/x14JR3yiAmgSMIxsn
	 cymOAYcvqeROhoAaL93Uh7r+U+4DDDCgkd1FtZ3m06gCz7i9ebtZt4I4ZdqPnX+p9Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PjaL2ZNS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D72F60A2608;
	Sat, 12 Dec 2026 05:17:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PjaL2ZNS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC3B21F01564;
	Sat, 12 Dec 2026 05:17:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797052669;
	bh=FBn7QbwBk4tFsgPS/6/HlxKZV+cF0WCgaSPVDGVB60w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PjaL2ZNSDkGYPgn8GKlWcI7HFthTaYjvzuui7MWqwLbzEK1GQG7y1oa6Bj3XNucxO
	 gtyAJANZ3BRDR7an8TGDeu3sSCLHBzSiWOV3uSsYuC8xYiXAOHhO96qId5pvQ+5CuN
	 RiAXixE+rp76tkEoHGEOTWjWIJR/LjLPA4Gsl6Q94PVT0uLNeI9s9ICBdUn5ZGivPT
	 Z2Pfj9C7Kxv2BZQPr2AQaMiIrKpxBr8Yb4mAWvvwfvKHjxTXjNqchCyxIkfsZQPfku
	 yHg+wq1cyxm6ROLNnztInmM0Wj/GU2inpw3AH1TPng9hR5JskVcX1itrea4LT3SMdJ
	 6cor4dMO3d2lw==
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
Subject: [PATCH v3 21/26] perf dso: Order dso__lock() before dso__data_open_lock
Date: Fri, 11 Dec 2026 21:17:30 -0800
Message-ID: <20261212051736.195902-22-namhyung@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261212051736.195902-1-namhyung@kernel.org>
References: <20261212051736.195902-1-namhyung@kernel.org>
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

Drop dso__data_open_lock in try_to_open_dso() before taking
dso__lock(dso) to resolve and open the file inside a single mount
namespace enter/exit cycle, then re-acquire dso__data_open_lock,
re-check entry->status and entry->fd, and register the fd or retry
after close_first_dso() on -EMFILE (bounded by the initial open fd
count to prevent livelock under concurrent contention).  Check
try_to_open_dso()'s return value in dso__data_get_fd(), and narrow
dso__data_open_lock in __dso__find_binary_type() to only guard
close_first_dso() on EMFILE retries.

Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/dso.c | 186 +++++++++++++++++++++---------------------
 1 file changed, 94 insertions(+), 92 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index d62ec354d648c227..3a66dd20ddaebdce 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -602,24 +602,16 @@ dso_data__get_entry(struct dso *dso, enum dso_binary_type type)
 
 static void close_first_dso(struct dso_data_entry *keep);
 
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
-		close_first_dso(NULL);
-	} while (1);
+	if (fd >= 0)
+		return fd;
 
+	err = errno;
+	pr_debug("dso open failed: %m\n");
 	return err ? -err : -EINVAL;
 }
 
@@ -696,8 +688,9 @@ static char *__dso__get_filename(struct dso *dso, const char *root_dir,
 			/*
 			 * Use a standard errno value, not the negative custom
 			 * DSO_LOAD_ERRNO stored in dso__load_errno(dso):
-			 * __open_dso() computes fd = -errno, so a negative
-			 * errno produces a positive fd that looks valid.
+			 * open_dso_once_locked() computes fd = -errno, so a
+			 * negative errno produces a positive fd that looks
+			 * valid.
 			 */
 			errno = EIO;
 			goto out;
@@ -744,75 +737,34 @@ void dso__put_filename(struct dso *dso __maybe_unused, char *filename, bool deco
 	free(filename);
 }
 
-static int __open_dso(struct dso *dso, struct machine *machine,
-		      enum dso_binary_type type)
-	__must_hold(&dso__data_open_lock)
+static int open_dso_once_locked(struct dso *dso, struct machine *machine,
+				enum dso_binary_type type)
+	__must_hold(dso__lock(dso))
 {
-	int fd = -EINVAL;
-	char *name;
+	struct nscookie nsc;
+	bool nsenter = dso_binary_type__needs_ns(type);
 	bool decomp = false;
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
-static void check_data_close(struct dso_data_entry *keep);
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
+	char *name;
 	int fd;
-	struct nscookie nsc;
-	bool nsenter = dso_binary_type__needs_ns(entry->type);
 
-	if (nsenter) {
-		mutex_lock(dso__lock(dso));
+	if (nsenter)
 		nsinfo__mountns_enter(dso__nsinfo(dso), &nsc);
-		mutex_unlock(dso__lock(dso));
-	}
-	fd = __open_dso(dso, machine, entry->type);
+	errno = 0;
+	name = dso__get_filename(dso, machine ? machine->root_dir : "",
+				 &decomp, type);
+	if (name)
+		fd = do_open_once(name);
+	else
+		fd = errno ? -errno : -ENOENT;
+	dso__put_filename(dso, name, decomp);
 	if (nsenter)
 		nsinfo__mountns_exit(&nsc);
 
-	if (fd >= 0) {
-		entry->fd = fd;
-		dso__list_add(dso);
-		/*
-		 * Check if we crossed the allowed number of opened DSOs
-		 * and close older entries if needed, without evicting the
-		 * descriptor just opened.
-		 */
-		check_data_close(entry);
-		return entry->fd;
-	}
-
 	return fd;
 }
 
+static void check_data_close(struct dso_data_entry *keep);
+
 static void close_entry_fd(struct dso_data_entry *entry) __must_hold(&dso__data_open_lock)
 {
 	if (entry->fd >= 0) {
@@ -1039,7 +991,6 @@ static int dso__find_binary_type_locked(struct dso *dso)
 
 #define FIND_MAX_RETRY  3
 static int __dso__find_binary_type(struct dso *dso)
-	__must_hold(&dso__data_open_lock)
 {
 	int ret;
 	int retry = 0;
@@ -1050,10 +1001,13 @@ static int __dso__find_binary_type(struct dso *dso)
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
@@ -1071,29 +1025,16 @@ static int __dso__find_binary_type(struct dso *dso)
 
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
@@ -1108,6 +1049,66 @@ static int try_to_open_dso(struct dso *dso, struct machine *machine,
 	return fd >= 0 ? 0 : fd;
 }
 
+static int register_open_fd(struct dso *dso, struct dso_data_entry *entry, int fd)
+	__must_hold(&dso__data_open_lock)
+{
+	entry->fd = fd;
+	dso__list_add(dso);
+	/*
+	 * Check if we crossed the allowed number of opened DSOs and close
+	 * older entries if needed, without evicting the descriptor just opened.
+	 */
+	check_data_close(entry);
+	return set_open_status(dso, entry, fd);
+}
+
+static int try_to_open_dso(struct dso *dso, struct machine *machine,
+			   struct dso_data_entry *entry)
+	__must_hold(&dso__data_open_lock)
+{
+	enum dso_data_status status;
+	long retries = dso__data_open_cnt;
+
+	if (entry->fd >= 0)
+		return 0;
+
+	/*
+	 * Keep lock ordering as dso__lock() -> dso__data_open_lock.  Drop
+	 * dso__data_open_lock while resolving and opening the file inside a
+	 * single mount namespace enter/exit cycle under dso__lock(), then
+	 * re-check status and fd after re-acquiring dso__data_open_lock.
+	 */
+	do {
+		int fd;
+
+		mutex_unlock(&dso__data_open_lock);
+		mutex_lock(dso__lock(dso));
+		fd = open_dso_once_locked(dso, machine, entry->type);
+		mutex_unlock(dso__lock(dso));
+		mutex_lock(&dso__data_open_lock);
+
+		down_read(&dso__data(dso)->lock);
+		status = entry->status;
+		up_read(&dso__data(dso)->lock);
+		if (status == DSO_DATA_STATUS_ERROR) {
+			if (fd >= 0)
+				close(fd);
+			return -1;
+		}
+		if (entry->fd >= 0) {
+			if (fd >= 0)
+				close(fd);
+			return 0;
+		}
+		if (fd >= 0)
+			return register_open_fd(dso, entry, fd);
+		if (fd != -EMFILE || !dso__data_open_cnt || retries-- <= 0)
+			return set_open_status(dso, entry, fd);
+
+		close_first_dso(NULL);
+	} while (1);
+}
+
 bool dso__data_is_open(struct dso *dso, enum dso_binary_type type)
 {
 	struct dso_data_entry *entry;
@@ -1172,7 +1173,8 @@ bool dso__data_get_fd(struct dso *dso, struct machine *machine,
 	if (status == DSO_DATA_STATUS_ERROR)
 		goto out_unlock;
 
-	try_to_open_dso(dso, machine, entry);
+	if (try_to_open_dso(dso, machine, entry) < 0)
+		goto out_unlock;
 
 	*fd = entry->fd;
 	if (*fd >= 0)
-- 
2.56.1.987.g2ec0ab4260-goog

