Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597259;
	b=2FTyY6sZSs+ptdKVAOdRc8mrLaACTwyATRXljGj2MjE4NA3WOcGsFc/qUHxi8RLD20Nj
	 qkjbJGWAiB1n2cKenndd0ryaAsiazweL+UbWACqa36CHsZo/p/q++vhoXuNrKiuxkHSVI
	 99LguuDX2bvC7ugcBgkvva2QghmHVEItWlKMPmgVWpLWU+qG1wTG4UxQ0VzPjIwI+ip4E
	 lXGNvzY6O7W3CUHC4ov6GTkGsC256RAU2ClZe/PN+ass5WplYfvNHyhoMjMQUMBT/pyIh
	 nCK7zVF2qK19ysZTP4ecHKrmbcy+nyCdOf+m1oqcKFXv1DybziGgf5k7jB4E0G2dWuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597259;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=7kr1l8Ti0l2UvqG0ZwrgcVgR2zpGGV8mq7u4D90SphY=;
	b=nAgdwchRrgjzTFf88aaA/AH4l/p6+8rdxPFZc/lEvKasQBVj3bD7VLHCJR4pxcA78rG8
	 n0NBOzGBXfYvOTyI8krjsjYOfbd7KFUbSRWt384fLKy4KeOZkwG/8bvtXd0eCwZJw5EoF
	 Dg2coGyhkR2F1cfOBPAGBJQb57838Zx1Eqkgingj1y0jEX8RKjcUIy6radKAlx6COJg0k
	 uEdCL5rR3bYSxUNl1z5FDDDeEZK7QPDGqvCInLf9JcLDFgVx68/c2y5EJaUxGxkW9XVq9
	 lvBWvsgdgfPy4CSii4+9l9ghi910rIWN+zDirRF8mI2mTNLGvTZKjL0LqadfjgvWtHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hAewz5NW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B7C560A2609;
	Sun,  6 Dec 2026 22:47:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hAewz5NW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0B581F01558;
	Sun,  6 Dec 2026 22:47:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796597259;
	bh=7kr1l8Ti0l2UvqG0ZwrgcVgR2zpGGV8mq7u4D90SphY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hAewz5NW8gt6GOOlaeQNE5LgzHQ51tSJL+Nbn7BecLYjAfCOEznhwxh8vG7GaKNHg
	 Fujir2/wce3CYQl7dEiMhvaSd9mA+iC0xhxu+JeP5efiusdNJ1e/EWPvuRVYI8zw+w
	 jhvKfASLLT4vDte4RBtZOkrlohPZ+EomYcIz8sK3rVdyGKKVcdz9wdAoJeKmVweVmH
	 NG/VAP8ODgcfU2aK1HXjjo0+YrY0qTLWENVVHiPxB3iTetP2KgY3ws8mhqgtXDDC0b
	 /EDehZY/q/tfRLvyG97HnoesJbye+tl7r9XtQSuT0VkOFS8cO8tOXDzCXAJ5lHB7oq
	 GvbWsprLtUbQg==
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
Subject: [PATCH v1 12/21] perf dso: Pass binary type to dso__data_read_addr()
Date: Sun,  6 Dec 2026 14:47:22 -0800
Message-ID: <20261206224731.3306351-13-namhyung@kernel.org>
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

Add an enum dso_binary_type parameter to dso__data_read_addr() instead
of assuming dso__find_binary_type(dso), and update existing callers.

Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/dso.c              | 10 ++++++----
 tools/perf/util/dso.h              |  4 ++--
 tools/perf/util/unwind-libdw.c     |  4 +++-
 tools/perf/util/unwind-libunwind.c |  2 +-
 4 files changed, 12 insertions(+), 8 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 2cc3a50d21916435..62f694570e7a425b 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1766,20 +1766,22 @@ uint16_t dso__e_machine_endian(struct dso *dso, struct machine *machine, uint32_
 /**
  * dso__data_read_addr - Read data from dso address
  * @dso: dso object
+ * @map: map object
  * @machine: machine object
- * @add: virtual memory address
+ * @type: binary type of DSO data file
+ * @addr: virtual memory address
  * @data: buffer to store data
  * @size: size of the @data buffer
  *
  * External interface to read data from dso address.
  */
 ssize_t dso__data_read_addr(struct dso *dso, struct map *map,
-			    struct machine *machine, u64 addr,
-			    u8 *data, ssize_t size)
+			    struct machine *machine, enum dso_binary_type type,
+			    u64 addr, u8 *data, ssize_t size)
 {
 	u64 offset = map__map_ip(map, addr);
 
-	return dso__data_read_offset(dso, machine, dso__find_binary_type(dso),
+	return dso__data_read_offset(dso, machine, type,
 				     offset, data, size);
 }
 
diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
index 1fefcfcbd3bec90d..43d9c6b60b454532 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -960,8 +960,8 @@ static inline uint16_t dso__e_machine(struct dso *dso, struct machine *machine,
 	return dso__e_machine_endian(dso, machine, e_flags, NULL);
 }
 ssize_t dso__data_read_addr(struct dso *dso, struct map *map,
-			    struct machine *machine, u64 addr,
-			    u8 *data, ssize_t size);
+			    struct machine *machine, enum dso_binary_type type,
+			    u64 addr, u8 *data, ssize_t size);
 bool dso__data_status_seen(struct dso *dso, enum dso_data_status_seen by);
 enum dso_data_status dso__data_status(struct dso *dso,
 				      enum dso_binary_type type);
diff --git a/tools/perf/util/unwind-libdw.c b/tools/perf/util/unwind-libdw.c
index d49901b1571e9063..6edc4d53b9085250 100644
--- a/tools/perf/util/unwind-libdw.c
+++ b/tools/perf/util/unwind-libdw.c
@@ -222,7 +222,9 @@ static int access_dso_mem(struct unwind_info *ui, Dwarf_Addr addr,
 	if (!dso)
 		goto out_fail;
 
-	size = dso__data_read_addr(dso, al.map, ui->machine, addr, (u8 *)&u, len);
+	size = dso__data_read_addr(dso, al.map, ui->machine,
+				   dso__find_binary_type(dso),
+				   addr, (u8 *)&u, len);
 
 	addr_location__exit(&al);
 	if (size != (ssize_t)len)
diff --git a/tools/perf/util/unwind-libunwind.c b/tools/perf/util/unwind-libunwind.c
index ed1a5c89ff707fc4..e936414d69053b6d 100644
--- a/tools/perf/util/unwind-libunwind.c
+++ b/tools/perf/util/unwind-libunwind.c
@@ -492,7 +492,7 @@ static int access_dso_mem(struct unwind_info *ui, uint64_t addr, void *data_word
 	}
 
 	size = dso__data_read_addr(dso, map, ui->machine,
-				   addr,
+				   dso__find_binary_type(dso), addr,
 				   (u8 *) data_word,
 				   ui->unw_word_t_size);
 	map__put(map);
-- 
2.56.1.987.g2ec0ab4260-goog

