Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597262;
	b=QnhZock9y4VvoFSVMvuY9g8WazLpciJqb0CuSdOLJVTDWrL+FBaDEQ+TmCGKSMJkBHCp
	 b4xrOHnjS84qFyqwtSf4ybQwLigW1HDxTMgywo5dbEYMcJPlH91ysWkAWFLjE+/l0svzF
	 eZ4yYDi/LR9VYCgcyTMQsttxwW2Qnyq9A5IuL5XAU/32gyiv6xNn4SpkVOUgs04TOthvj
	 EksiNW4r+QjYRoGD7L7Ap8v3Toq0ErA3WQ35c2Z2JxxgGO3M6YsOQcoyOdyW7Emxy1TDt
	 wsBIKesPN2xJFovQVX676Hh24kz9o/9diImntIEeA8owM/+YmtvzLJq2X11IrixELSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597262;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Y3Kg+/B4Y5yGnsl2VI3YC0YUoLfaX9N5QfFpnsReH+Y=;
	b=AQ7zmNQ2zHr84OBHkf8wbDPwIdrWeA9OqPwDnGfMfH0n3PxJo2PrhIkKL0u2/yQeu5gv
	 bGlilIOK6vENmNs6FEPi/4XgmernX0IECUUwYwSrvNzSckGZ27Y+u+HjI1FDLF2dwdvEP
	 x2kEUzCE+eEG65bLYDc8fNspLyXnMU3fPjoF8dg/LdsxGzqeLeiLf5gP3FiRrk6MBJH1v
	 KAUOLL3lHvPRk1nFnd31qUBc3S4Pnoo6rGIGh/R0E1IWQdv5qpZ6AhuriMzCm/jN9iniZ
	 cTCiAiELYw9a6QZYOSDApz7EQssyTScgzwL7Rl1J8jqnBsTW8fB+aBVeJbhsLlxsrLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cjPNkNRu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FDAE606A6BD;
	Sun,  6 Dec 2026 22:47:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cjPNkNRu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C74451F00A1B;
	Sun,  6 Dec 2026 22:47:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796597262;
	bh=Y3Kg+/B4Y5yGnsl2VI3YC0YUoLfaX9N5QfFpnsReH+Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cjPNkNRuX7MyKN8egdVTCJiJr9mi4herrKvw13PZQwD0D7eHGVoLeP4Rd4Nn3D4YQ
	 1LaQpPaVy0fmE6AHvOuTwtlxpb6HeRfKppNKzctfHVleI3nDN/AUZ6GG3wVlhwqc/a
	 rvI6C5FfgpAe9DhYCFQY1jG6pFmKfYSqp+FeVsJdau4gQiUbrXWoMXi5Yi+W9JCy7J
	 jERVv8UQBe+weyvLsKMKUASXKy7IKo1F4WgULElybSqSStXQuykP6vcalRNv3QoVM6
	 3gIG/maomGVgbmKngODX3NXsKN1iYQLQ+TvEGiC3cDIQqAJFZ0i0LrkyZFlNSJQMDA
	 xHPt2x5l+b/9Q==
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
Subject: [PATCH v1 17/21] perf dso: Do not mark permanent error on EMFILE
Date: Sun,  6 Dec 2026 14:47:27 -0800
Message-ID: <20261206224731.3306351-18-namhyung@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261206224731.3306351-1-namhyung@kernel.org>
References: <20261206224731.3306351-1-namhyung@kernel.org>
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

Return -errno from do_open() and avoid setting DSO_DATA_STATUS_ERROR
when open_dso() fails with -EMFILE, so transient file descriptor
exhaustion does not permanently prevent reopening the DSO data file
later.

Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/dso.c | 33 ++++++++++++++++-----------------
 1 file changed, 16 insertions(+), 17 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 5b11dcbb7f1173d7..ec0b8b9275d71774 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -608,7 +608,7 @@ static int do_open(char *name) __must_hold(&dso__data_open_lock)
 		close_first_dso();
 	} while (1);
 
-	return -1;
+	return errno ? -errno : -EINVAL;
 }
 
 char *dso__filename_with_chroot(const struct dso *dso, const char *filename)
@@ -1047,19 +1047,26 @@ enum dso_binary_type dso__find_binary_type(struct dso *dso)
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
 	__atomic_store_n(&entry->status, status, __ATOMIC_RELAXED);
+
+	return fd >= 0 ? 0 : fd;
 }
 
 bool dso__data_is_open(struct dso *dso, enum dso_binary_type type)
@@ -1343,13 +1350,9 @@ static ssize_t file_read(struct dso *dso, struct machine *machine,
 	 * entry->fd might be closed if other thread opened another
 	 * file (dso) due to open file limit (RLIMIT_NOFILE).
 	 */
-	try_to_open_dso(dso, machine, entry);
-
-	if (entry->fd < 0) {
-		__atomic_store_n(&entry->status, DSO_DATA_STATUS_ERROR, __ATOMIC_RELAXED);
-		ret = entry->fd;
+	ret = try_to_open_dso(dso, machine, entry);
+	if (ret < 0)
 		goto out;
-	}
 
 	ret = pread(entry->fd, data, DSO__DATA_CACHE_SIZE, offset);
 out:
@@ -1492,13 +1495,9 @@ static int file_size(struct dso *dso, struct machine *machine,
 	 * entry->fd might be closed if other thread opened another
 	 * file (dso) due to open file limit (RLIMIT_NOFILE).
 	 */
-	try_to_open_dso(dso, machine, entry);
-
-	if (entry->fd < 0) {
-		__atomic_store_n(&entry->status, DSO_DATA_STATUS_ERROR, __ATOMIC_RELAXED);
-		ret = entry->fd;
+	ret = try_to_open_dso(dso, machine, entry);
+	if (ret < 0)
 		goto out;
-	}
 
 	if (fstat(entry->fd, &st) < 0) {
 		ret = -errno;
-- 
2.56.1.987.g2ec0ab4260-goog

