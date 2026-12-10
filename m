Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888979;
	b=GRnAuxVsJeStRmrJ8GFojB2OYsUd73P3f8bl4EnIshfIKVq62+p7q/hkAuYzermgowbV
	 /6M9tY291ZhhSs6M8yveNuPfKWKIJ3YQSNhqYoC/ZXSvMKTj4ekHloa9QuW1wMF5/MNIl
	 PCyLx0GjNzP6Shj6b8Sf1Qq/0oHhjUnPo4BjRjmSWN+eR2vpnlKfquA6lGM+MjdkfvfSe
	 W6xTJ3TkRSsw+q2v393BMgHT8oY00ZwaXa4/4RNKQYl9+AeBq+EU1Dp2MxlKRNubo201D
	 fN9TxFftjXy4HAcLAlAAAHHheLqXypr2Yu0kgaGRpeMg62Y3Aa9RqNrKrcLq1PP0IqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888979;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=4tQ0ZHyU8mhtuumrqdc6qWXrLrEI5plwDMjesp4lnpU=;
	b=2qcT1+YxJUVnjOjSc7+39Xl9LJZOMbh7/QOl0UVOvC8wDYpFxt8qxmFz1YWCVAzngtI/
	 fO9fpE/vWjM7peK7/IAibLiRGwpTZAMAiPkL9OM9CR/agKdkR90TbC9N9ctGhlpCahg9I
	 i1IQQjvxBK+ITwkZ0wOaPObc9eLqHFXVw0jqozYeqmpDaPuny0zqf4Ty/NcIDIOb0ZxDi
	 xhiSZA/Blocv/y1v/nMqkXdTI9gsBWeTLz63AnwgUENh+Ll3pisnO8TeWac/ReH8aNWSr
	 6XoOdkSBqYdDboRUKQfE73ACDP4LG7PJ5hh0MkKrCSZ6zHf72z6crXcFzXR39+votmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F6lL0Ze8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6E6F606A68A;
	Thu, 10 Dec 2026 07:49:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F6lL0Ze8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 377371F00A06;
	Thu, 10 Dec 2026 07:49:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796888979;
	bh=4tQ0ZHyU8mhtuumrqdc6qWXrLrEI5plwDMjesp4lnpU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F6lL0Ze8d+oKryCghZLNYp5jnc55MjXyt4TN6RVVNTqgqzaosvUfRa5Xr8APP+oTP
	 iCWzurwOmV2T4JdpXM6YS9QJ5VT5+qLxW0FINfauyqhOBlwKG2ZkPmjg/K1pHDL11S
	 CZj4eCD3DzO0LEcZvypo2lE2YHSDWjQFKiu54zLyYoo9JMmB/WAXn2I+PqpjH0Gjvb
	 K2smKKf79RklunJMuG+p2WyySG9Hkwqp1V/WTfZNsXuW958ojAOOwN8kexD0zWWWvp
	 D7LhAiv5On4iSBppjVeOTIxMoLHIH/MrRl9DcME52WEQF9zRNG9FpKetAakFWDFo2b
	 A/gqZe8Vjkv5A==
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
Subject: [PATCH v2 20/26] perf dso: Do not mark permanent error on EMFILE
Date: Wed,  9 Dec 2026 23:49:20 -0800
Message-ID: <20261210074926.84472-21-namhyung@kernel.org>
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

Clear errno before dso__get_filename() in __open_dso(), return -err from
do_open(), and avoid setting DSO_DATA_STATUS_ERROR when open_dso() fails
with -EMFILE, so transient file descriptor exhaustion does not
permanently prevent reopening the DSO data file later.

Signed-off-by: Namhyung Kim <namhyung@kernel.org>
Tested-by: Alireza Haghdoost <haghdoost@uber.com>
---
 tools/perf/util/dso.c | 41 +++++++++++++++++++----------------------
 1 file changed, 19 insertions(+), 22 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 4e52452eee5dc90f..5aa9c99cf8260244 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -602,9 +602,10 @@ static void close_first_dso(struct dso_data_entry *keep);
 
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
 		close_first_dso(NULL);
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
@@ -1078,22 +1080,29 @@ enum dso_binary_type dso__find_binary_type(struct dso *dso)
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
@@ -1384,15 +1393,9 @@ static ssize_t file_read(struct dso *dso, struct machine *machine,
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
@@ -1540,15 +1543,9 @@ static int file_size(struct dso *dso, struct machine *machine,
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

