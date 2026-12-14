Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797206688;
	b=hEQCfE3TizgW2UX71GTaOX1npvJYgC4qzOOauTqjyZtlQBwR2YP5FamCNilqrfylWc3K
	 5zBiNxbTx8zAI34qW1u2++EEWYbiWU92aHBd1dpVPoRRq02Kq1e0T/zITz6BiT/dLekRw
	 GNf0hVaEiq+PAGWz01Z3hHuCm8N4KUwuj3AFGez8uPBG0JEj/dwmp/Qgykgc55YE7dbM4
	 FGWMZyELfp2CTuYZr4EYtNT3v0rGVrzzhgK/j+QwNLoOtvi0cTCnf4DASB0avNg7PREgM
	 8J/NrDVmwjoB+spxf248eFQRO+St+hjXlN3s2i4IIvgUhqroUZb5KRuQYPRNio23ubQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206688;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=juadxe8QRl6+76qKPxw2s+Yh/zyPDyDdxLMoD+plE7g=;
	b=dH5SdetuvMMVWdGDL7LHUDyu+gwjV7qheo/XpvSzNvdKsjggR9svXMXhlpWjhO3AK6JG
	 oweg+oUfeuRQOLNElo/xtdP4xeHO+k0F6eLr9YSXQYsUeSHBF9uDWThJqy1OGWZZlue4a
	 l0qdBek3C5T2uqzKoFy3SEvDOmfYVQFuLM8RJ879tcX9iksypZYg/VbvY7kH+SABQpj0n
	 aQzPH39FRe5NA9aFdPjoyNkQqHx0Xz6+PHiZ09zBnusNiXLodf3UExw3ttlHvmlbz2M41
	 3nvwOonhYWWXFfTrKwrvZpzVYL3olHEC1qUrd/CGlXGbDIEOG/O00crde2L99iriReg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cn+V8NP9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F319606A6BB;
	Mon, 14 Dec 2026 00:04:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cn+V8NP9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07BF51F01573;
	Mon, 14 Dec 2026 00:04:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797206687;
	bh=juadxe8QRl6+76qKPxw2s+Yh/zyPDyDdxLMoD+plE7g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Cn+V8NP9NWv28dispGzqNjURohiukgJRvMJWqWNwfmKBQnwwIJ/dAkf1XXnNIyz2M
	 C3Oe1GIhcaUpKU6WsAKQCTFTLiEmBsxBDDLIMxgodfOPD2q4phg6V8jXjktO0obg+J
	 d7EVXIzX15hn/xsT0iJ3QPOa2OWuv6QqKFMpuzmgE73ayxpnZi+JPdwdgHW2nAYLm2
	 8QtR9/bwh2D4XVgJJiGtv9QQF58zrEl7aGoOArYnXhY9Du/NlloiYj748nGAO2pXZR
	 LYwvqosnQmHFwIr3dxzuEqjadsW35Ov+jwp8pTVwKAurKDlh8r1W56PO/d/M0A+xe4
	 MgjqRVxMNzwLw==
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
Subject: [PATCH v4 16/26] perf dso: Pass binary type to dso__data_write_cache_*()
Date: Sun, 13 Dec 2026 16:04:10 -0800
Message-ID: <20261214000421.407395-17-namhyung@kernel.org>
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

Add an enum dso_binary_type parameter to dso__data_write_cache_offs()
and dso__data_write_cache_addr() instead of assuming
dso__find_binary_type(dso), and update the caller in machine.c.

Tested-by: Alireza Haghdoost <haghdoost@uber.com>
Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/dso.c     | 15 ++++++++++-----
 tools/perf/util/dso.h     | 22 +++++++++++++---------
 tools/perf/util/machine.c |  1 +
 3 files changed, 24 insertions(+), 14 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 4afef5e1d0967649..69c6da3feab35b4f 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1897,6 +1897,7 @@ ssize_t dso__data_read_addr(struct dso *dso, struct map *map,
  * dso__data_write_cache_offs - Write data to dso data cache at file offset
  * @dso: dso object
  * @machine: machine object
+ * @type: binary type of DSO data file
  * @offset: file offset
  * @data: buffer to write
  * @size: size of the @data buffer
@@ -1904,19 +1905,22 @@ ssize_t dso__data_read_addr(struct dso *dso, struct map *map,
  * Write into the dso file data cache, but do not change the file itself.
  */
 ssize_t dso__data_write_cache_offs(struct dso *dso, struct machine *machine,
-				   u64 offset, const u8 *data_in, ssize_t size)
+				   enum dso_binary_type type, u64 offset,
+				   const u8 *data_in, ssize_t size)
 {
 	u8 *data = (u8 *)data_in; /* cast away const to use same fns for r/w */
 
-	return data_read_write_offset(dso, machine, dso__find_binary_type(dso),
+	return data_read_write_offset(dso, machine, type,
 				      offset, data, size, false);
 }
 
 /**
  * dso__data_write_cache_addr - Write data to dso data cache at dso address
  * @dso: dso object
+ * @map: map object
  * @machine: machine object
- * @add: virtual memory address
+ * @type: binary type of DSO data file
+ * @addr: virtual memory address
  * @data: buffer to write
  * @size: size of the @data buffer
  *
@@ -1924,12 +1928,13 @@ ssize_t dso__data_write_cache_offs(struct dso *dso, struct machine *machine,
  * the file itself.
  */
 ssize_t dso__data_write_cache_addr(struct dso *dso, struct map *map,
-				   struct machine *machine, u64 addr,
+				   struct machine *machine,
+				   enum dso_binary_type type, u64 addr,
 				   const u8 *data, ssize_t size)
 {
 	u64 offset = map__map_ip(map, addr);
 
-	return dso__data_write_cache_offs(dso, machine, offset, data, size);
+	return dso__data_write_cache_offs(dso, machine, type, offset, data, size);
 }
 
 struct map *dso__new_map(const char *name)
diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
index 6d9b09cf0b692e2a..549a141e7cc7f5f6 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -909,33 +909,35 @@ void dso__set_module_info(struct dso *dso, struct kmod_path *m,
  * The dso__data* interface allows caching of opened file descriptors
  * to speed up the dso data accesses. The idea is to leave the file
  * descriptor opened ideally for the whole life of the dso object.
+ * Each binary type maintains its own file descriptor and data cache.
  *
  * The current usage of the dso__data_* interface is as follows:
  *
  * Get DSO's fd:
  *   int fd;
- *   if (dso__data_get_fd(dso, machine, &fd)) {
+ *   if (dso__data_get_fd(dso, machine, type, &fd)) {
  *       USE 'fd' SOMEHOW
  *       dso__data_put_fd(dso);
  *   }
  *
  * Read DSO's data:
- *   n = dso__data_read_offset(dso_0, &machine, 0, buf, BUFSIZE);
- *   n = dso__data_read_addr(dso_0, &machine, 0, buf, BUFSIZE);
+ *   n = dso__data_read_offset(dso_0, &machine, type, 0, buf, BUFSIZE);
+ *   n = dso__data_read_addr(dso_0, map, &machine, type, 0, buf, BUFSIZE);
  *
  * Eventually close DSO's fd:
  *   dso__data_close(dso);
  *
  * It is not necessary to close the DSO object data file. Each time new
  * DSO data file is opened, the limit (RLIMIT_NOFILE/2) is checked. Once
- * it is crossed, the oldest opened DSO object is closed.
+ * it is crossed, all associated fds of the oldest opened DSO object
+ * are closed.
  *
- * The dso__delete function calls close_dso function to ensure the
- * data file descriptor gets closed/unmapped before the dso object
+ * The dso__delete function calls close_dso function to ensure all
+ * data file descriptors get closed/unmapped before the dso object
  * is freed.
  *
  * TODO
-*/
+ */
 bool dso__data_is_open(struct dso *dso, enum dso_binary_type type);
 bool dso__data_get_fd(struct dso *dso, struct machine *machine,
 		      enum dso_binary_type type, int *fd)
@@ -968,9 +970,11 @@ bool dso__data_status_seen(struct dso *dso, enum dso_data_status_seen by);
 enum dso_data_status dso__data_status(struct dso *dso,
 				      enum dso_binary_type type);
 ssize_t dso__data_write_cache_offs(struct dso *dso, struct machine *machine,
-				   u64 offset, const u8 *data, ssize_t size);
+				   enum dso_binary_type type, u64 offset,
+				   const u8 *data, ssize_t size);
 ssize_t dso__data_write_cache_addr(struct dso *dso, struct map *map,
-				   struct machine *machine, u64 addr,
+				   struct machine *machine,
+				   enum dso_binary_type type, u64 addr,
 				   const u8 *data, ssize_t size);
 
 struct map *dso__new_map(const char *name);
diff --git a/tools/perf/util/machine.c b/tools/perf/util/machine.c
index 954dff2659f7c0a2..25a80a2e721a0741 100644
--- a/tools/perf/util/machine.c
+++ b/tools/perf/util/machine.c
@@ -919,6 +919,7 @@ int machine__process_text_poke(struct machine *machine, union perf_event *event,
 		 */
 		map__load(map);
 		ret = dso__data_write_cache_addr(dso, map, machine,
+						 dso__find_binary_type(dso),
 						 event->text_poke.addr,
 						 new_bytes,
 						 event->text_poke.new_len);
-- 
2.56.1.987.g2ec0ab4260-goog

