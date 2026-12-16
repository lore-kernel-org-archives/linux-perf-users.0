Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400842;
	b=xX2Ih/xD10/d6RsrlGZ4yS6wtHxQiEZVQas44Kt7CG52J1m2aiq5fhKWQGJelnv5iSs9
	 nxKa3bBBJarDYRK28UACBEBldqZg2uNbNuJEM//pgpqIMUAGMZYgMHeRL+HVrLsUYm+Qy
	 +JXRP4qaWuM91DEL6jIaFxWF3bpq29RILG6A7zjH+NGOpci3lUZunxta0u3AjenkVaHi4
	 DOCLuBmlsxnsrTc2oWpM58sfD8s8q62PSgSPleNDQoi9qXniOFaSxCIQgBkK0/7r4GAu4
	 W2Ip3+0FpS9eHFIxAL7lHDm01gft6iSqSITUzUK0AhAqlQbSAmDwq9drUVRKji5pFpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400842;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UUaWooz0xwp95sWCUBXNxyeZRUijxWlnYPUJXOu7uXA=;
	b=d8bVWjMFnK3VNvraUln8/A5jGVD5TZMj+cKJz44+jfJk3v4U4uTvzrY/2xAO9xrXaW9N
	 e17px38PPzFp008+rMRjhGMrN5PQ2hjOwXtVGCJbJanZDyc6opoLyNqna1I1UeJl44Ezh
	 LppDQD+HaOWHeaHLZnfm3cx2lexBmVz/l2Pkz+nYumb8QxhzFj5wpTNEliUoBAoQ1LKdC
	 EKXlB7vPV/6/pIj1upAj8/zAf4il+ITe8VzMUIgNpT/ytWMq29IipNxtcQtigHdJYutAg
	 ubCEG7rhnZdN+fz0ivhML21zNyG9dmzT0mcq/c0DmySM1Bo99A6l7l8SEW5ccnK8Wng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MwvqSbC2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6022D606A68E;
	Wed, 16 Dec 2026 06:00:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MwvqSbC2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB8561F01566;
	Wed, 16 Dec 2026 06:00:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797400842;
	bh=UUaWooz0xwp95sWCUBXNxyeZRUijxWlnYPUJXOu7uXA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MwvqSbC2QxROAt0455ojW2RpRzAoe85g+RVZeKTQTWZMZvDExtM7rviK7R9wj4yQK
	 xLxXkkFBKCHQ5OhZjh9nyhuv6PO1p3jeXU3rAQY5fis68h+CXeaZ2xc971xT1OajSA
	 heDx//B43GHXgJJV71I3DK6PDNYD98vxN6MvZEq0mEhAan3Gczc+Pk5aOvRarlc+aq
	 luMhT+Oiyvbn35fvQ53xHasQHRJ7IYHS5/AceylBUQNq21awiLGPtgMu+NY2H83gQA
	 USqsb6zyVIovo5UFnerMsklZsA9qzzENMPqOY1i0FHhJx4RAoQTprhLmRdtpDgM7vk
	 1Ed+RDJuc3ovQ==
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
Subject: [PATCH v5 18/29] perf dso: Pass binary type to dso__data_write_cache_*()
Date: Tue, 15 Dec 2026 22:00:19 -0800
Message-ID: <20261216060030.1035826-19-namhyung@kernel.org>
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
index 60a197e3c65405c6..db1de512af8a0133 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1896,6 +1896,7 @@ ssize_t dso__data_read_addr(struct dso *dso, struct map *map,
  * dso__data_write_cache_offs - Write data to dso data cache at file offset
  * @dso: dso object
  * @machine: machine object
+ * @type: binary type of DSO data file
  * @offset: file offset
  * @data: buffer to write
  * @size: size of the @data buffer
@@ -1903,19 +1904,22 @@ ssize_t dso__data_read_addr(struct dso *dso, struct map *map,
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
@@ -1923,12 +1927,13 @@ ssize_t dso__data_write_cache_offs(struct dso *dso, struct machine *machine,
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
index c6f7d79347e702af..5fc9f2759e706bb5 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -911,33 +911,35 @@ void dso__set_module_info(struct dso *dso, struct kmod_path *m,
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
 bool dso__data_is_open(struct dso *dso, enum dso_binary_type type)
 	__must_not_hold(&dso__data_open_lock);
 bool dso__data_get_fd(struct dso *dso, struct machine *machine,
@@ -971,9 +973,11 @@ bool dso__data_status_seen(struct dso *dso, enum dso_data_status_seen by);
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
index f11bb87c99245ad5..164f8a9864a485b8 100644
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
2.98.0.rc1.278.g4ba0cf19fe-goog

