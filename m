Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597260;
	b=k1efwess3C0CaqclYZDvAUM9tNYWbViyJA6uaHuQI/rjAU9wmAlQmWOUKvPVBmBvOiut
	 3Oo0upiUeGysbdvQu62GKKHsCdx34aPnDN/gy10350730bafqKuIru6b4CY4esO91pgyR
	 l8F6IVBYETY6Niz1rxOsjmkIKzJXPe2yZJ7va4g5dCUE1ThXxl4dBoVZUdMHr/wmrA5CJ
	 M5GCkyARyuYRXdWA4WXW79s1OQcUGHBZnbcM58UPNpjphievqTI5nR724VyZHst6psalT
	 7biiQ/w+7MFWVzFIxmYhNmONCfOPIOkrsMPbbJY/e6oPe5NNBXEGOFaIvCwWIRW+trw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597260;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=PWwJiKRsSFh/cgnZeAsNhkDeosFnkfHTMVAoGLyx9c0=;
	b=2WqVESSRwT81AuUYYC8mMUy69z6wjgxlSqQ342HPOex1I2vCMP6YWTTNx3iJB7NYiKV5
	 YYl2hNmE2ex38jbN/eoJhj588+DB9NzXSLZ+ePk8ux5fK8jNIBPXLs4bw8FqPOYQmrCEV
	 5zw7sFuKJk4+3Kb+DXHuDjcW6BahiyTRmu1MLdCj521muT4gKNnRANH2cldgSSwoQ54Vb
	 HJOoW60o0KLKGcM87vhpeOPpIBraJrPjsPP1YJmX2amyhnONJ5KFrkx7MTvA3zLu6OvmT
	 1hTQl30eY0TBb/iK1l20U3M2hex1jroEahSbMrbjVF80DIDUpCaPCMu7QFJZVSirYlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y2K0h1Zz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 364F6606A6A8;
	Sun,  6 Dec 2026 22:47:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y2K0h1Zz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49CDA1F00A12;
	Sun,  6 Dec 2026 22:47:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796597259;
	bh=PWwJiKRsSFh/cgnZeAsNhkDeosFnkfHTMVAoGLyx9c0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Y2K0h1ZznQibEMskXqj/77Yu3x7B/lMQDdqm+azgBtG9mTKUg4/OkS/EaaAk+Sv7m
	 N1A4KAdzAhG/mYLPCkBMLzmBd9+bEQfbi5/vNJhjujzLluWDYSnU8wgv3krD8at0Y9
	 4LDv4l4jKFwqI289aLY8Gb9vZHoomGM8qKzBMOq1iAbG3TPZmq/Vj9rPlTp3uk7DdV
	 s/X4rKJ7S1JvAk5qpU+pJQlIeo72WqwTYaqXJX4aim/7x7ZCGdnVafvVCjmaNvhQvC
	 m0wSpXz+E4L7cwnWb9GUC9fvrKsjmJ1k5ZyW4h++TcPU6nloH7hqEyz4cNbtpKonQ0
	 PkNhHmpTHqqzA==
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
Subject: [PATCH v1 13/21] perf dso: Pass binary type to dso__data_write_cache_*()
Date: Sun,  6 Dec 2026 14:47:23 -0800
Message-ID: <20261206224731.3306351-14-namhyung@kernel.org>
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

Add an enum dso_binary_type parameter to dso__data_write_cache_offs()
and dso__data_write_cache_addr() instead of assuming
dso__find_binary_type(dso), and update the caller in machine.c.

Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/dso.c     | 15 ++++++++++-----
 tools/perf/util/dso.h     | 22 +++++++++++++---------
 tools/perf/util/machine.c |  1 +
 3 files changed, 24 insertions(+), 14 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 62f694570e7a425b..01f938f39ce51de8 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1789,6 +1789,7 @@ ssize_t dso__data_read_addr(struct dso *dso, struct map *map,
  * dso__data_write_cache_offs - Write data to dso data cache at file offset
  * @dso: dso object
  * @machine: machine object
+ * @type: binary type of DSO data file
  * @offset: file offset
  * @data: buffer to write
  * @size: size of the @data buffer
@@ -1796,19 +1797,22 @@ ssize_t dso__data_read_addr(struct dso *dso, struct map *map,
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
@@ -1816,12 +1820,13 @@ ssize_t dso__data_write_cache_offs(struct dso *dso, struct machine *machine,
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
index 43d9c6b60b454532..15c59ed67c1d0cc2 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -907,33 +907,35 @@ void dso__set_module_info(struct dso *dso, struct kmod_path *m,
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
@@ -966,9 +968,11 @@ bool dso__data_status_seen(struct dso *dso, enum dso_data_status_seen by);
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
index 969f7f64f37d9b61..a3efcae78a8c6f9c 100644
--- a/tools/perf/util/machine.c
+++ b/tools/perf/util/machine.c
@@ -917,6 +917,7 @@ int machine__process_text_poke(struct machine *machine, union perf_event *event,
 		 */
 		map__load(map);
 		ret = dso__data_write_cache_addr(dso, map, machine,
+						 dso__find_binary_type(dso),
 						 event->text_poke.addr,
 						 new_bytes,
 						 event->text_poke.new_len);
-- 
2.56.1.987.g2ec0ab4260-goog

