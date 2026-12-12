Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797052666;
	b=ne7FAfoM3mRiasRwTkW7YQkcyrGup3+OgudLgUzXphP5UAQaIk7bjFFgYgrBliInpJcd
	 br/CX5GqC1zPLZtjo+vp5F8yT8eoawmSJDm7/Le9We4M2d4Glh34sQpneW0w9XDa7Xc/n
	 oXOA0TrxME1AENF2d1yvFKbYUvr0wkWtm6TW2YMUWKkmTyiLv/kcS465kl9M56mLJWDKK
	 8r0roYC0Sl1v0H+ftJliCRSTe29oC0itCVHlbBrlgRkKd10lEt/V/5bZBaHLUAGZ90mKV
	 mQaQjfZjsnnDoRIHarMm0FCaiLX7lVxMkFHbLTxMh2yewrHKhCc8GQ/W+j/FcxKaxTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797052666;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=d7YB77/BbycsIYYN8Si2dfheYrV2Igx+gfDhtUn+eoU=;
	b=1Ioy0HzLaKxI1hLTMm6/Po649rKpzNUrxUVSxuGNNw/SkBeH3KkpVfYkMS6HgE0zLvK4
	 SyXE+GE5ZXNTUItWVs6NTXQezMcKJNkKDLJKOhnHWuUPvc0Yg9HEutdlRNZyWhi6Y/Whm
	 9+8ZwpJ6LKsic7IcDdOGYQpw4ztjqhOh9/gztMt0hdbxaKcshsGm0jNRt/RON5Hj8eNAg
	 KemUtr3Co0qOjVNG3XGDuDg0oaUZhbBqFkAvP36ydzRzDHmXy+q/Z7KFymnZCIvOl0M7C
	 jszVuDQNMRC4MTj5JmxgmqweLbHcZzZ2CjS/fbIYZlcbGA2s6b5MNk5nOFQricgpF9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uxk9wsU3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88F6E60A383E;
	Sat, 12 Dec 2026 05:17:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uxk9wsU3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B82DB1F01577;
	Sat, 12 Dec 2026 05:17:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797052666;
	bh=d7YB77/BbycsIYYN8Si2dfheYrV2Igx+gfDhtUn+eoU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Uxk9wsU3dqt2DedpUZx/TX0SPRgrOuPEx1Ipc273EBNJb1jKbnkk0EG5GFljdNirD
	 o2zWpBdyflHeEECBsqIz4fiJ5q0VLtToJlcFP3N7LCgwWtmLia71N/jqfM8HBEKwNM
	 tNACkXE3ZCGOVaFJJzbk3a23FPcZ+znX34zpIVsr3JNxaiXn99qJdUlSBqXitzRpPa
	 q2IOR6LvB65nVP1kTl6M/7Apq9yBZQmaBuxjB/U4hqCG2L/3EXVC38e56l4PCNX4sP
	 RX3nbmTOy7gE97Of8PdpkT6keQ2NvYa/bapbN08adtgxNKa0kHRJjkZqzgy8Nuvr7U
	 rwCOlN00O4xSQ==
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
Subject: [PATCH v3 15/26] perf dso: Pass binary type to dso__data_read_addr()
Date: Fri, 11 Dec 2026 21:17:24 -0800
Message-ID: <20261212051736.195902-16-namhyung@kernel.org>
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

Add an enum dso_binary_type parameter to dso__data_read_addr() instead
of assuming dso__find_binary_type(dso), and update existing callers.

Tested-by: Alireza Haghdoost <haghdoost@uber.com>
Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/dso.c              | 10 ++++++----
 tools/perf/util/dso.h              |  4 ++--
 tools/perf/util/unwind-libdw.c     |  4 +++-
 tools/perf/util/unwind-libunwind.c |  2 +-
 4 files changed, 12 insertions(+), 8 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 5be44e9c444ee9c6..c72d615a6439c78b 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1825,20 +1825,22 @@ uint16_t dso__e_machine_endian(struct dso *dso, struct machine *machine, uint32_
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
index 4fd20438a8f583f6..83292f8f0b7a58b5 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -962,8 +962,8 @@ static inline uint16_t dso__e_machine(struct dso *dso, struct machine *machine,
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

