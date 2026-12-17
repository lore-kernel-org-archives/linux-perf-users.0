Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797549436;
	b=KXe7vA0bH39h+7RXAovK/7SnghpwP7J+ltQtKKjVdkEt0ESik07Vk7OmnFIdvYvn3dlX
	 XRJpM+hn7p4QETE6QZmarhlgdRqmqbWqGEQ3XdqcGEAcOSRtqjP01KN5+tlez6SeHsEkb
	 QZYGTsj70bY0PYv6rNwzTICceawP6mJJTgasV7ftOK/rlcgFRB9PfXaSlj6ZdQrMyPNhm
	 xEm8K1ap5hWNnJwCEicbBTAOVGy4yuZoJxykSRiHfTataA+108uY7jPTsFRnu12vzo0OP
	 sZL4HdsQpZllZx4C9pu6URpsdV39Uwtf/wiVp2FfuG3a9enD2MlDfiD6eHNJblZxe9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797549436;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1qg2aOJXnG4XqPREfOrwAuYC4W5g4TFqjrCoMBLZsVM=;
	b=hyluw8OtLnrKotOVJmFHLfJ2UrnPqj0HVeUpGs1P+pc0PYE4eK7Y36lZma1ICA4nkCxM
	 HOpN0Oe82AExOK4jSsqP8LL2fQ2//WArVsA8SRqU6uaOImyfjyGw5bDb+IiSvdNRPHkD0
	 /IoNX1GYqPqO2+ch5OhEnVT6PzMovHOXejzqeCnUugwm9y7uRkPZsKAky9OPp3ruHpwUG
	 QQ0DE2lVjLqt5fZlHWghef/fL0XkvXW1PYuhrS973LGrd4UDiPYj9QCY3iggucTh8VDIM
	 kF9WfwAdI6BP4wJM8Sr5Je3pE2xdPv/5KtkE44Hnv+pLmbloI2EpZ27LbT+cz6lh15A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JSlEsbra;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08615606A6BF;
	Thu, 17 Dec 2026 23:17:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JSlEsbra
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54F921F000DB;
	Thu, 17 Dec 2026 23:17:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797549435;
	bh=1qg2aOJXnG4XqPREfOrwAuYC4W5g4TFqjrCoMBLZsVM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JSlEsbraw0s87nuLJIZt6WQGcf19aWn7mvYzuqEjx5bZPehJMwu0vZq7EebxcROWC
	 F9bjB0YFfhE981CtzYGB03wPOGnlmFDs2WvZNYQbjfrtsOVgzlS56n61e2J80pCMgi
	 2O960pOZegC0blsxjPu6ZeeTKqh8owW9UT/S7LDCGZ2zkliJ5L9utLH6d+D8iT5zEZ
	 wk6o2vQqHWi782JmW8mxEb5AwnEiCi7Rtuwvf5XgVfow2koGwydaUcbq3z/8BBmReX
	 /c8iCWCARZ86z2ff5xsed9t+7SUeKC27bzHHqn38Oz1tpnc70AQGUC0Zdwl1JYot2d
	 NGAKYznh57eqQ==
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
Subject: [PATCH v8 12/19] perf dso: Do not mark permanent error on EMFILE
Date: Thu, 17 Dec 2026 15:16:56 -0800
Message-ID: <20261217231703.1736290-13-namhyung@kernel.org>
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
 tools/perf/util/dso.c | 50 ++++++++++++++++++++++++++-----------------
 1 file changed, 30 insertions(+), 20 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 261ebecb1136d885..2c75698ebd8d0f52 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -523,12 +523,15 @@ void dso__set_module_info(struct dso *dso, struct kmod_path *m,
 	dso__set_short_name(dso, strdup(m->name), true);
 }
 
+#define DSO_DATA_EMFILE_MAX_RETRIES	3
+
 /**
  * struct dso_data_entry - Per-binary-type file descriptor and data cache state
  * @node: List node linking this entry into &struct dso_data.entries
  * @cache: RB-tree root of cached data blocks (&struct dso_cache) for @type
  * @type: Binary type of the backing file (e.g., executable, debuginfo, symtab)
  * @fd: Open file descriptor for @type, or -1 if closed
+ * @emfile_retries: Consecutive -EMFILE open retry count for @type
  * @file_size: Cached size in bytes of the backing file for @type, or 0 if unset
  *
  * Protected by &struct dso_data.lock.
@@ -538,6 +541,7 @@ struct dso_data_entry {
 	struct rb_root		cache;
 	enum dso_binary_type	type;
 	int			fd;
+	u8			emfile_retries;
 	u64			file_size;
 };
 
@@ -611,9 +615,10 @@ static void close_first_dso(void);
 
 static int do_open(char *name) __must_hold(&dso__data_open_lock)
 {
+	int err = 0;
+
 	do {
 		int fd = open(name, O_RDONLY|O_CLOEXEC);
-		int err;
 
 		if (fd >= 0)
 			return fd;
@@ -626,7 +631,7 @@ static int do_open(char *name) __must_hold(&dso__data_open_lock)
 		close_first_dso();
 	} while (1);
 
-	return -1;
+	return err ? -err : -EINVAL;
 }
 
 char *dso__filename_with_chroot(const struct dso *dso, const char *filename)
@@ -762,6 +767,7 @@ static int __open_dso(struct dso *dso, struct machine *machine,
 
 	mutex_lock(dso__lock(dso));
 
+	errno = 0;
 	name = dso__get_filename(dso, machine ? machine->root_dir : "", &decomp,
 				 type);
 	if (name) {
@@ -1130,19 +1136,31 @@ static void dso_data__set_status(struct dso *dso, enum dso_binary_type type,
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
@@ -1434,13 +1452,9 @@ static ssize_t file_read(struct dso *dso, struct machine *machine,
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
@@ -1587,13 +1601,9 @@ static int file_size(struct dso *dso, struct machine *machine,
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
2.98.0.rc1.299.g237ac43ce3-goog

