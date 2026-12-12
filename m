Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797052668;
	b=RkbDZLhnoUs7DJenfaKzUrtmBvVWNYkZjgcxj8Ai2J3b+eXS6nENtwrcF8HF90vB8CeD
	 zEsXJ5eJNxq4PQtfohACwwUcPEjcFEAyJHlrUYwekqkJGfPgVuvIWWlNH0jbUX2k0Z+gG
	 0HZEUvj6F1l8D4BS4F+DBb++8EF4i5RwCOrGzq1NaAHZq8KeaTqlmUxOKOEdNFcmuI9vn
	 xpxShwvS8AUXQbliCU+1UrGltVRfwSh0NVh+jjo9u5S38A8/9QRxMzlNebD7v5E3HUWqJ
	 kwDUVEdXPfzCHNOQT+6KkXMSQvQr8H2HMWMw2yEKBab7WTHHU+XtDhdQ3tosIdcxrPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797052668;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bFgsZTJ3gSeZrTfJN/vYLJeM1nUybnLEF7BVVtASwfM=;
	b=xSzBEmqGIG9WjFnwz5ClDEhcTYfwk7GdqNwRdLRCrpIpM/Ujj4ijlIEQyEQRK4HuZmsE
	 Vc01mo7Iw5H98RKfrY+O0603wYQ2jqciuLGI/1NoxJYuJweVgzAVN3kfcctsMmPgIjw0r
	 ZHsc6ITj13yfbWxUK9wuLJy2tsGoc5QJqw5fjVclGbe59o4PACFSR7gaCNOgPX8W+Z+w+
	 IYaxRbpcbQBTBaXh6BhuahM6dStUDbVjn+ZXHJuPgLGuVs/J5tWkHFJBU7GAEKcGb6nMe
	 Pb8r6stXN2YYenxtb0tIUtP80XbmneUuwxaDWeFaWOy3g9vGTJYUm8fE3NbDzSKp/TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dvolmbqF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C890560A2620;
	Sat, 12 Dec 2026 05:17:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dvolmbqF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 514951F01829;
	Sat, 12 Dec 2026 05:17:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797052668;
	bh=bFgsZTJ3gSeZrTfJN/vYLJeM1nUybnLEF7BVVtASwfM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dvolmbqFW7PdjTRdG/LOTx8WGYvd2Qe+L1sBd0ksS4OTEbLwmo4rzz3gg04U8W5rH
	 OQLlf0yMz+yrAumQj9663SVinHho4kbFimLz9yhkIeTLYhD27jLh+QrxCEsGUQeASQ
	 /X9fC4Xuo5AQGCLagkj9pmKXZyOZFiBwTMYeGgW2Nxn8uQBuVan9rvg6+iln0ox0Di
	 Wd/5lWX8ahbRCRjYIi8kvZfvvy2kWvc4jdzlos2xGBVAPN1RLBsGBGwhFAdCs9Lvk1
	 uG3q1mOWcHi5RRE3TG9YgsPCQRyQmQzAGKSlTtg4AT2QL0xH8i3A44ApyovN/KNl1Z
	 wtI5+tv6caytA==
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
Subject: [PATCH v3 20/26] perf dso: Do not mark permanent error on EMFILE
Date: Fri, 11 Dec 2026 21:17:29 -0800
Message-ID: <20261212051736.195902-21-namhyung@kernel.org>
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
index d5024b0bd9eb02b9..d62ec354d648c227 100644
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
@@ -1387,15 +1396,9 @@ static ssize_t file_read(struct dso *dso, struct machine *machine,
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
@@ -1543,15 +1546,9 @@ static int file_size(struct dso *dso, struct machine *machine,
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

