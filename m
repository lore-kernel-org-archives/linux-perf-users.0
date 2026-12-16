Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400844;
	b=bnRWn8v5cM1mfk9DJEEJk6ksAadbi5RFXw607/fByydPxiTbvTH7Z3RBg970JdiipVc8
	 jd1lyrTHyZ26nbp+EknY7rew5+00MKQAtsSwb6DNLLitudgAcGpwUyQ4w+i7qXY/fMgW3
	 Fk0wNyqrfi3tBTr5pLpOIlPKjPvhT7Vtjl9Z16BoymuxEyyF1Xoad0ghBrbcjvkh04l+L
	 7vi1cJcjNVuE7R964LJVLspb5rxFiQLheD6YDu62fCa2gRH6R1XO1zPVMINqO6GQ0ksvS
	 KXgFd752/Go0tzhD9RkVVmvKlp2wcXZjCAcj18cIae1ACvV7R+P3LlOA/SrgqHCL5yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400844;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=KaU2WXdNgDP4u1nEAPy72fbL+mTnEs1Z+Ro/tir8/cY=;
	b=EzQKzpaFJnrMmk2WzdOIYCxAzCfSvjpQPWOBHSR6dWcau1vqNiIeQ/jlCjI6KK2Iv+JY
	 ZrEsRznb3TKg+mQVikYKbWjwHhqFuBMKEkaCPOjYk9NnPq1bJlA8s0e35DR4LwkBOuZSX
	 laqcz3CRZODB+BfsExQiFC9oteGuvYgO/x8eBtwpKw6Eblz77KSvRbDhDIhT9r8izW6Ky
	 maIgC07qK6QPs+93WBTDQDbWQ5LHbFFRE7w8YgWsItoT8iv4NW3UsoYk6v0dSvhyrM/rl
	 /EFV5BoYvLkjuU5WHwkXfjinMWbnJMUy0Lda0wGN0DpvWS/NSiHcDrf0moZ9BI6xH5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OK7m4srg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A180860A2601;
	Wed, 16 Dec 2026 06:00:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OK7m4srg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E93D51F01569;
	Wed, 16 Dec 2026 06:00:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797400844;
	bh=KaU2WXdNgDP4u1nEAPy72fbL+mTnEs1Z+Ro/tir8/cY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OK7m4srgrZiuRv4M3oMwr4pw+7+xc6Fsg0otZnp/NpR2llVjVL7CrM86Fk2HeaL78
	 PSxyxWXxwzRAdkAJVaqTH82bRs8JH+BY6zVb3d7JNXPx4XkRkxNON65B/oMh+oRe4v
	 XAq1l7x+kizW+hJuT2p/otznm+Izk9qHoxbI3JGLwcCnZRhl8i+3IMrkLX9ueji/9K
	 MMVNYWrQktCrBlLa1gXnyAdqkwq2aiOp7/zxXrfPlKxHFKMnJdBs0mRuV6K6GZHUfn
	 aLuObeLGblvwJlL4mrWex7BMMhTANbwuK8yamxV1rMdW88VgotNhS+sRnl+SmnYh3S
	 3K3Lzp5M9C7ng==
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
Subject: [PATCH v5 22/29] perf dso: Do not mark permanent error on EMFILE
Date: Tue, 15 Dec 2026 22:00:23 -0800
Message-ID: <20261216060030.1035826-23-namhyung@kernel.org>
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

Clear errno before dso__get_filename() in __open_dso(), return -err from
do_open(), and avoid setting DSO_DATA_STATUS_ERROR when open_dso() fails
with -EMFILE, so transient file descriptor exhaustion does not
permanently prevent reopening the DSO data file later.

Tested-by: Alireza Haghdoost <haghdoost@uber.com>
Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/dso.c | 42 ++++++++++++++++++++++--------------------
 1 file changed, 22 insertions(+), 20 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 0eabb389bf699e08..fe46bb045ad9b621 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -602,9 +602,10 @@ static void close_first_dso(void);
 
 static int do_open(char *name) __must_hold(&dso__data_open_lock)
 {
+	int err = 0;
+
 	do {
 		int fd = open(name, O_RDONLY|O_CLOEXEC);
-		int err;
 
 		if (fd >= 0)
 			return fd;
@@ -617,7 +618,7 @@ static int do_open(char *name) __must_hold(&dso__data_open_lock)
 		close_first_dso();
 	} while (1);
 
-	return -1;
+	return err ? -err : -EINVAL;
 }
 
 char *dso__filename_with_chroot(const struct dso *dso, const char *filename)
@@ -751,6 +752,7 @@ static int __open_dso(struct dso *dso, struct machine *machine,
 
 	mutex_lock(dso__lock(dso));
 
+	errno = 0;
 	name = dso__get_filename(dso, machine ? machine->root_dir : "", &decomp,
 				 type);
 	if (name) {
@@ -1098,19 +1100,27 @@ static void dso_data__set_status(struct dso *dso, enum dso_binary_type type,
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
+	if (fd >= 0)
+		status = DSO_DATA_STATUS_OK;
+	else if (fd == -EMFILE)
+		status = DSO_DATA_STATUS_UNKNOWN;
+	else
+		status = DSO_DATA_STATUS_ERROR;
+
+	dso_data__set_status(dso, entry->type, status);
+
+	return fd >= 0 ? 0 : fd;
 }
 
 bool dso__data_is_open(struct dso *dso, enum dso_binary_type type)
@@ -1398,13 +1408,9 @@ static ssize_t file_read(struct dso *dso, struct machine *machine,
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
@@ -1550,13 +1556,9 @@ static int file_size(struct dso *dso, struct machine *machine,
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

