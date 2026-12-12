Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797052666;
	b=5FgFAjCG16RCbKt+63VPWYz0NDMSNqu+MbOPFOHYLWiffnDlqjWTOinOOuPZjxRjTre1
	 TpkjdkapaDbIN6zC3QIJYrXE8SGZO4H91h0kD2XRj/eDglLJfwLavC+rsrdDxltowE3oT
	 KzcxXLO+yauvHtM22OtLt/1nP8syD2QJKUF1MV9h+YcnJ478K8+CBfHMyr7q7xq/zF8Gt
	 1Q6351+mzmlSauF1KebaM/ec1FxLBteYGpb0tht6CIFIzQ5blUqY8hCE/z45IOxNkLNuL
	 I2uomnZNrMcYdvSOkC8J9odc3IbC3ZgBXlE1LnLISbyrs0VmcdkBUkwXoZ2CfAhQGvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797052666;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=uhnoPfvCOVd7u2oRSOzmCg/1jvHo7Rmk5g+Sje06GTQ=;
	b=bqVbBNskySblFvluHeHnjUD/Zk3rB7fAljY+feH7Pd9Oi6Ha8CIiTlffWNJAIOMnydWg
	 aNgdur4GaGpoRgiVXRfA38Z3xzIvVwue40lVfxFtwae62hagFbmko2uQsV1s7I3izyi+a
	 Www/WCZssa9fcK2BT3bAKmI/T/D69SsNbydd9NKaoLeuNeGbz0GdPyOGMy0VLPphGP4F8
	 tIMY/SurBsb7xhmfm/uGNVPsHj0aZ0X5/kDa8yDVDFACanmO2VOXpoG3NDpC0yHkXczYl
	 B/dNBGaHSel1PZVAQmSUB4g5xADh53gNsvf5wcX3yGWSk20xk3kf2+s1ZAiiPTHUaYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ro+AU2hQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BECA7606A681;
	Sat, 12 Dec 2026 05:17:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ro+AU2hQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 473961F01828;
	Sat, 12 Dec 2026 05:17:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797052666;
	bh=uhnoPfvCOVd7u2oRSOzmCg/1jvHo7Rmk5g+Sje06GTQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ro+AU2hQCfQHL7NIjIIS1OW54bVBsyPHZn+dqp09B5p49PJYkr9w0iovLSF5OoWZP
	 OAmiOaqR3AnqmJjYB3omcC/iImQ2cRgBoVs+TYXDt8IZJUQSEJsfQO96WILZufc7MJ
	 5sVG/sraLd1Jj7ytqGlYmk72W+mazWXjqqevM2cz440FFM7povA+w2XQk7ipwoQ6ft
	 SeHMDXSp6dNBksOezrzJsV7QpT2obKEHDY/Zxk1kVQ0SUKsVygRzdrUVtkIyaEAa3A
	 5buviI1XjIMUQQrd8yFfXgaktAyfkn4lQo0/KtWxxFEq7D18jXMEWr/zVPJgYd2j43
	 PJMI4RihmnPRg==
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
Subject: [PATCH v3 16/26] perf dso: Pass binary type to dso__data_write_cache_*()
Date: Fri, 11 Dec 2026 21:17:25 -0800
Message-ID: <20261212051736.195902-17-namhyung@kernel.org>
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
index c72d615a6439c78b..d813288abc40b09e 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1848,6 +1848,7 @@ ssize_t dso__data_read_addr(struct dso *dso, struct map *map,
  * dso__data_write_cache_offs - Write data to dso data cache at file offset
  * @dso: dso object
  * @machine: machine object
+ * @type: binary type of DSO data file
  * @offset: file offset
  * @data: buffer to write
  * @size: size of the @data buffer
@@ -1855,19 +1856,22 @@ ssize_t dso__data_read_addr(struct dso *dso, struct map *map,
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
@@ -1875,12 +1879,13 @@ ssize_t dso__data_write_cache_offs(struct dso *dso, struct machine *machine,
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
index 83292f8f0b7a58b5..12680071a49d25a7 100644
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

