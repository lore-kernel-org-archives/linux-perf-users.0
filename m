Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443512;
	b=2sq8X1vLE2M+UCIJXaPLrZcIdZsN+pct4cVdxpGG18v0OV4fTJx7s1HrfTKRKUbgdeAc
	 gTwxyuDYHNVzsUZw8VxIJ71IeB/tsqN4TWwRts2OxvbQYDDPaSnK4RJ3OLL2myOTIwO0N
	 ow20YA7p6PJ//W+LaWzC4D3yz8TvcRF76P1xWBkJn9BuSmwzavGeeL21DdqTTSIc59Nze
	 UsalcU/MiApc9zZ2RaHfcB6Fp1/xIHG9n4JN6zvL1wdNqjEaDMdLwAtOFd8TkP6qkbMog
	 QJqs1UGq6HsVxW+Ea3uZWGcckn+jl42N+siDTlsOt48fQi8SBYNhUS9Vugs4MLK+dWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443512;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=yjYfgDlY/upLTYAQE01b6X0fqyJBrGjgSrrxlka4/X8=;
	b=WWIhBR5HFO7TgwjrClSpoQ5bKxDaoZh/JplGg8nlcqmrAO0vwWZlacS/0zQhGTYTx+mv
	 T+2W4cV1+/K4djVG9CPLDW59zZ4wzzRlLgcHq8ZugDxALs7lO9uX5A5OHoatzSbCWUFkr
	 0t7oGgYVWsrtyZ4QQ2UyjwswLKI3hiy+SJ5WKQTQIXynBndMkp/5yXOC/MocsZDjZKTbx
	 oWxG12Pa2hp/pEjwo84IoKS8f1zjRLCVgWIXdHFVrnWaCq6SByv2IR6kQRON0FekjIAZM
	 SCQvFVml7Msm10XMfZNVQtKJbuW+avnkuSow9ZVSNcV36XW0U/IKCwLVvRIG+mRUmlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mXzefhHC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC6E360A383F;
	Wed, 16 Dec 2026 17:51:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mXzefhHC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73E681F01569;
	Wed, 16 Dec 2026 17:51:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797443511;
	bh=yjYfgDlY/upLTYAQE01b6X0fqyJBrGjgSrrxlka4/X8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mXzefhHC7oeorGMZbLrWWr0yB8Sd/Q4TRll6gNNpBXoigSkGSju2ZFPUJVYgKThbu
	 f3YR+VA93KymyRsYnQsr69izXjh7/Pnig6JNdG+cIu9KIJm6i3wUcXEQD+PX49QkBt
	 RUjYhQuUwrkWmAyDQFtEklX9El4t+dAUWTjWlsa/TMx6AtZcU/81OQNoftS7jdeQEw
	 /TpE9QnusPNxqa9SBIeiqQwb/X5YGWgCiUnxJqd3qzvTbkVWSY+sMzwdasWzHaAir7
	 igSbe8BXDd+nd2PvjT3GkJOi3L5H61Rwm2hgR+GOv2Gvi7ntc8gLkkZgFAz/7uHeh9
	 xCEBZohVD351g==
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
Subject: [PATCH v6 17/29] perf dso: Pass binary type to dso__data_read_addr()
Date: Wed, 16 Dec 2026 09:51:28 -0800
Message-ID: <20261216175141.1175133-18-namhyung@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261216175141.1175133-1-namhyung@kernel.org>
References: <20261216175141.1175133-1-namhyung@kernel.org>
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
index 868a840ea7c6137b..3508f1d638475f27 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1879,20 +1879,22 @@ uint16_t dso__e_machine_endian(struct dso *dso, struct machine *machine, uint32_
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
index 770a245c049dc573..c6f7d79347e702af 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -965,8 +965,8 @@ static inline uint16_t dso__e_machine(struct dso *dso, struct machine *machine,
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
2.98.0.rc1.278.g4ba0cf19fe-goog

