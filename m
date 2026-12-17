Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797549433;
	b=i2mtCc+roGLUd6iafbEWAKjgpuwS7MeWwVQql2uy7Nl2mZE0xzVwDKmvsWD0za4gtkuX
	 sMwG4ye5pfGzqEmvfHa6Jq3/JILM0FQtf/Sv2gAJmqOhc/v6JOCUiV05Nm7fPjS+ErG1i
	 B5JqTpdGcoCmg9INSrUnoyDDdChIIanQ2MLluxQSQIPs1hG7+lEJoW15k/KXHnTKekuYX
	 ualeVDsSMpmj4SIHm4BIxmN3dGwvh/eFIWFck8U5FO9vBTxCkVfaGtI2/xtWfT/2U7vTY
	 lZhxbv5a5giZtshhSAKg8BQFbgPUAja4PNAJ97T7a/7THRnOFp+PLoR4AGC72+xDtOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797549433;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=I6M+D12XzP6WJSp2efb7w13rm64Rt3+zIiqeypNnHec=;
	b=0uISiyqA79qlF4fPsE23gKDBhNr5cfKkScNqdwrnLbrVWwHUgvjqyHxyFDdTKv+0k9Tw
	 YHllB/Pn7fuz3f99xAdTxG57EWGV4AljhTZVMxVgqHedui43vORGJdHt4tawS8C5KrbJp
	 6CEr3+8UV0jHXcZQ6xVT5Y8hUb7Po7l9isJnlaAhihYSF2gQX/laszcXtOCvVMtq22Q5Z
	 fQIvKAV0Cp4PHCF0rLhwx+hHWQyNCRftQhC9nM8cQYQ41oI8G0gUI2H1WPxNIPgByUYn6
	 MYc4MkcmtHPcrL5Mt9n8qQ23cucQt+2w1/thnoIR9CDlvfaXN3/dkqyNj0156GaUPrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iCe5ot8d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D984A606A337;
	Thu, 17 Dec 2026 23:17:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iCe5ot8d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EA571F00AE9;
	Thu, 17 Dec 2026 23:17:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797549433;
	bh=I6M+D12XzP6WJSp2efb7w13rm64Rt3+zIiqeypNnHec=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iCe5ot8dMCyR5itXSy4GckoXC/ej1BAYj4npKZLRxyX7C4SVkqewMoUUxPAdLIsHv
	 PkzTCNh9HfYL/zQorzccen2st+t6yLeZOD/PZuyOXo1xIyQPM879307E817ifVLOvJ
	 MkTru/w5EwvB2EeIynt3s2ELvNCQ1R6mscJdCOh3QBhvqF9l0uSvmBne3uQ3i8mYea
	 6hMc6+uhv0Z0+xr6I5ihu+ThVF1CLq/vlE4KtaRlsyaUtwSuZAMaJkqlpl1pIvxQDf
	 A/lbFolvKxm8JKVczJg5iLQXo1rxy2HBNRMBk06pRuNMSN1Ku7ipzzlfSm15iAy0zx
	 nTcpZwf/trsjA==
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
Subject: [PATCH v8 08/19] perf dso: Pass binary type to dso__data_write_cache_*()
Date: Thu, 17 Dec 2026 15:16:52 -0800
Message-ID: <20261217231703.1736290-9-namhyung@kernel.org>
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
index bc4dae76f95cc9b3..261ebecb1136d885 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1942,6 +1942,7 @@ ssize_t dso__data_read_addr(struct dso *dso, struct map *map,
  * dso__data_write_cache_offs - Write data to dso data cache at file offset
  * @dso: dso object
  * @machine: machine object
+ * @type: binary type of DSO data file
  * @offset: file offset
  * @data: buffer to write
  * @size: size of the @data buffer
@@ -1949,19 +1950,22 @@ ssize_t dso__data_read_addr(struct dso *dso, struct map *map,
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
@@ -1969,12 +1973,13 @@ ssize_t dso__data_write_cache_offs(struct dso *dso, struct machine *machine,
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
index 0c4238705569a76d..7fd51e44704ef50f 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -925,33 +925,35 @@ void dso__set_module_info(struct dso *dso, struct kmod_path *m,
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
@@ -985,9 +987,11 @@ bool dso__data_status_seen(struct dso *dso, enum dso_data_status_seen by);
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
2.98.0.rc1.299.g237ac43ce3-goog

