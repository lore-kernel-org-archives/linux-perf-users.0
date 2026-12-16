Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443514;
	b=2sUAlEhryqo2NftevXXw9exb9AryXbjlrTF5BSHwwDPieo2LtbBljtPivQnLc1BBNZ55
	 J8Sy4jPTYCrhfNu9cqfnC6SnLAwmdWES3ngPGQj6IrpQ6PEQEUCwZVEAQaEtfkTs8q2G/
	 oV6bAMEP7enjBbvVqrWxJeGjQ6bqv/Wj2BeTTT+SbnddSqRuuWZV6HwP1oYxhY9kD4t0x
	 J/wqlr6bsCIfx6Cpoxbn7Ff3xZ8YQ0v+VxVmqIzhaPK1k9WFlDwL3/jh8oR2LUt6ZY1aw
	 zPftLta+omxHMquuaxOcFXWwqT1mRYAKCt4/Jee5Kb6CnCoRpFPTCpQhrvDM0tlConA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443514;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=KshIPbjVuLNW9fvzh0nF3fnffKm7bJ4cbOtCONvIPyY=;
	b=lcTLGNqZP8i0Oi0TJ8cjo7noM+oOTN2irrMkDa3CAYuUSLVZLSGHgvwcQZjLe7Z1aJ1i
	 jj3a3vcIAr2APO5uZF5W5W0mxTc3T6IYr6F2kF5pYfDTlviXEt07ntnX+nQAR2l64DPjZ
	 0d17wkPj5BIVOebMc1Y++jng5i6mKAYDuRwakYqOFgdEHMxJe66SowmVHp3kOn0VauaXc
	 Du1Cw2fUp+gnSo+uV+FN7gIiBnjVwDE5Lo9vAaIOvrUUvUAduvxa7oq4znpB/pC10ixO/
	 O8CVmDu4p8N9DFvrWAN1FuNTKKqOe1NarTA8OIuREA+J3lSUKr0bi+xaC4Vd8DW7H/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J4QTXEpC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87DDF60A6F70;
	Wed, 16 Dec 2026 17:51:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J4QTXEpC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF1431F0157C;
	Wed, 16 Dec 2026 17:51:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797443514;
	bh=KshIPbjVuLNW9fvzh0nF3fnffKm7bJ4cbOtCONvIPyY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=J4QTXEpC6bSk/kw9z3LWNBOERrTCGiRXfrb44fYB7smEIEJrPEAswIHAdQB870CVd
	 iEWTuCWM6AvYOY59siuKOoOc6iks1M3hF8wKEFLu+YN0wFUU7Zk/DIEvQv6vnqiL60
	 ZyMOKG9GCnaSK9ZCj+/bKYJmzrFlyGLrMVgt/V1RY+mTdA65fhI4O1qXpnQvcrYBRh
	 +n+ms/krQKdlYuuu01bbWhfRUy2h2XrAnhkn6c3zA8lzIvlSGTcu109TURZmAjz09J
	 Srxu4w7D5dam8PoXCaaZxXWF3JvDdzHBXTZSDe237WlIVptFd+aRRzg8Wut2r1AKVM
	 aNvvGj+8tEcjw==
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
Subject: [PATCH v6 22/29] perf dso: Do not mark permanent error on EMFILE
Date: Wed, 16 Dec 2026 09:51:33 -0800
Message-ID: <20261216175141.1175133-23-namhyung@kernel.org>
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

