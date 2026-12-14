Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797206693;
	b=FLcszv5y/xwSfuixksUaX9/D0G1suZMFqtXr+RBBNblK4F9PJcohSoCj14s6/UiOxMw2
	 mfL+Q3Ds0OHS6AHYbJMCzCCRDHcKJITU8OP0o3CFMTA/ifKY+FEXJ5mwh+lABwr8ryHb/
	 CxHqiVtRce4n0N9UgVCd4WN/gw9h4Mxohq0L61oRanz7CQD4/8HaB94X/UHDwp8BT/X2H
	 XaNR20u+hLEhjsbCezE0Jn52bo/Dx1uNFUh4/RgALx9w6L3i5yjIAFeOmd8wYqqN8UX1A
	 Jw4NO+wFvwUIkx70tHTyvqXBkt4AWhZ6LBiAV87oLVZi07xer9ekNVc2WQEhRIsRWwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206693;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=8zIlIQjFLGQarrC5LTbzAA6/azBRecoDtIbE/y1fUbM=;
	b=R5H/DpHsi8xaQSwO+kjK7hmylQGiqeBEhsx8YXx1G8yXIxYcjZYJYkFPV9q71+X4/+rS
	 sfemia+QVU14Dd4px6ggTjZCPmceL+Eg1k2aE86C4IMP9ixKGPxuzroUrMRREYeqjubsJ
	 C+c4A8ROUtT4G4tBcIQAiF++dpwgz9/uIcEn1nWaf0FcLsWubAHWkyfDStKgHGwIxXWQA
	 J/EaxoatdcKwmukAtal61Pj7KtOvqr1uRXq44Hfk41j/0nH5nACxtPQB8c1gOsed0Q0NV
	 pMDFRxtUWEjirUUqvj16HYrXyaoPCXZP+EcTLJe8RlXJVfnJMBaWOM8CvcSDCa/5KWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fdwsmFnI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06DAE606A6B2;
	Mon, 14 Dec 2026 00:04:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fdwsmFnI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFAB41F01808;
	Mon, 14 Dec 2026 00:04:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797206692;
	bh=8zIlIQjFLGQarrC5LTbzAA6/azBRecoDtIbE/y1fUbM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fdwsmFnIzipSy4hBoyZ5OzSuyKm5wQUCEitOhAuRX0XD0FwGOTqvL9+MKrOhV41d5
	 YPhDCYqdoLu791RW9+KaBphwBKJ0xVNL5k+OORuI9rfrR3WnaakgnXNtwNkbTDCiOC
	 e35Nc4a78cx68DdHYICbWPp2KDonhWHJNoU/Tp0eI0ZnkhZ85Othz3Xc6/XOsBRUdt
	 5tmJnTowIiAQ2c+aL1UeQFGUd2b0f7Gbrm74USel2K0jmhdH+pIEWhVi5jIkZh3cmq
	 CR3BsYelGrQYNwkZO92SAuMVGZ1aXW5KztMJQxLE+DefVp+ItlRV1ig2LcOk1AKZEf
	 bSzFTASL5qjtA==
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
Subject: [PATCH v4 20/26] perf dso: Do not mark permanent error on EMFILE
Date: Sun, 13 Dec 2026 16:04:14 -0800
Message-ID: <20261214000421.407395-21-namhyung@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261214000421.407395-1-namhyung@kernel.org>
References: <20261214000421.407395-1-namhyung@kernel.org>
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
 tools/perf/util/dso.c | 41 +++++++++++++++++++----------------------
 1 file changed, 19 insertions(+), 22 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index d3b834548074a0af..3360b6a59c57a5cb 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -604,9 +604,10 @@ static void close_first_dso(struct dso_data_entry *keep);
 
 static int do_open(char *name) __must_hold(&dso__data_open_lock)
 {
+	int err = 0;
+
 	do {
 		int fd = open(name, O_RDONLY|O_CLOEXEC);
-		int err;
 
 		if (fd >= 0)
 			return fd;
@@ -619,7 +620,7 @@ static int do_open(char *name) __must_hold(&dso__data_open_lock)
 		close_first_dso(NULL);
 	} while (1);
 
-	return -1;
+	return err ? -err : -EINVAL;
 }
 
 char *dso__filename_with_chroot(const struct dso *dso, const char *filename)
@@ -753,6 +754,7 @@ static int __open_dso(struct dso *dso, struct machine *machine,
 
 	mutex_lock(dso__lock(dso));
 
+	errno = 0;
 	name = dso__get_filename(dso, machine ? machine->root_dir : "", &decomp,
 				 type);
 	if (name) {
@@ -1081,22 +1083,29 @@ enum dso_binary_type dso__find_binary_type(struct dso *dso)
 	return ret;
 }
 
-static void try_to_open_dso(struct dso *dso, struct machine *machine,
-			    struct dso_data_entry *entry)
+static int try_to_open_dso(struct dso *dso, struct machine *machine,
+			   struct dso_data_entry *entry)
 	__must_hold(&dso__data_open_lock)
 {
 	int fd;
 	enum dso_data_status status;
 
 	if (entry->fd >= 0)
-		return;
+		return 0;
 
 	fd = open_dso(dso, machine, entry);
-	status = fd >= 0 ? DSO_DATA_STATUS_OK : DSO_DATA_STATUS_ERROR;
+	if (fd >= 0)
+		status = DSO_DATA_STATUS_OK;
+	else if (fd == -EMFILE)
+		status = DSO_DATA_STATUS_UNKNOWN;
+	else
+		status = DSO_DATA_STATUS_ERROR;
 
 	down_write(&dso__data(dso)->lock);
 	entry->status = status;
 	up_write(&dso__data(dso)->lock);
+
+	return fd >= 0 ? 0 : fd;
 }
 
 bool dso__data_is_open(struct dso *dso, enum dso_binary_type type)
@@ -1393,15 +1402,9 @@ static ssize_t file_read(struct dso *dso, struct machine *machine,
 	 * entry->fd might be closed if other thread opened another
 	 * file (dso) due to open file limit (RLIMIT_NOFILE).
 	 */
-	try_to_open_dso(dso, machine, entry);
-
-	if (entry->fd < 0) {
-		down_write(&dso__data(dso)->lock);
-		entry->status = DSO_DATA_STATUS_ERROR;
-		up_write(&dso__data(dso)->lock);
-		ret = entry->fd;
+	ret = try_to_open_dso(dso, machine, entry);
+	if (ret < 0)
 		goto out;
-	}
 
 	ret = pread(entry->fd, data, DSO__DATA_CACHE_SIZE, offset);
 out:
@@ -1549,15 +1552,9 @@ static int file_size(struct dso *dso, struct machine *machine,
 	 * entry->fd might be closed if other thread opened another
 	 * file (dso) due to open file limit (RLIMIT_NOFILE).
 	 */
-	try_to_open_dso(dso, machine, entry);
-
-	if (entry->fd < 0) {
-		down_write(&dso__data(dso)->lock);
-		entry->status = DSO_DATA_STATUS_ERROR;
-		up_write(&dso__data(dso)->lock);
-		ret = entry->fd;
+	ret = try_to_open_dso(dso, machine, entry);
+	if (ret < 0)
 		goto out;
-	}
 
 	if (fstat(entry->fd, &st) < 0) {
 		ret = -errno;
-- 
2.56.1.987.g2ec0ab4260-goog

