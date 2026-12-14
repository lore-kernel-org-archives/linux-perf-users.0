Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797206687;
	b=edJZvEivx7iUBitoyvTZGNMsr4amVynLMBmx1ZxL3O0m4FkO769kAzfXIU7MzvPaE9JT
	 OFB3dLcwQUY0uwW4Ji+AwLRzLB+QQ2ROnHjrVDacMethYaDNeEHYy7zjdybqGqMk3bdmA
	 4pnz35eZXl7fU4/WHlXuflJsyfHdfoCVemoKdJkAF1337Es6Wi7FWUPLnfD5TTKxxSdZl
	 o/+GqNx125fS6So9frC4gzxp/YRmUSvIjFxBZLcZrtDW2omZ2qQHtcJOcib0LZR49jxlj
	 YFrRTlurGWJM6+1B/dOWcfMa5x0Z/ELxoYxQpcL1k9+/riT9geeQipSZHFeZzh1kZyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206687;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=W8zNfgq1DChXnS8skT0h/M9XVxJwwm97ECTzk/hlJYA=;
	b=oxo+y2vpLNjPHfeh/oLaTz3j/MghBBdS1ii6AdSiq8iiJK2ZAjmB+YV4C+t3Z7iGm/Tk
	 XUEGBZTaxEnl/MOEVYiG9bF888D/4aCOnUINBd+zNE486hGeYH5hP50nXNqfis4Vr4LZV
	 mQ59QudX1F4T11I9DoXj/VtRw2x8EeO1BsKtwhmNHJyb6j/kFAE4v2tYCtsjBFl8G3t0c
	 7u1R5oVgZYrSSl0/Lr3kXNpeL+NN1gXcW0fClWY4akpB1FjyIvkcdtwQK5o/R3fHBxx7s
	 tT87C1EtgZSIMNwwwZt9q/2i/7Ni/Ng5GR11jz+U/IF96uE5T/fj7tVJSLUiZQ6qyoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A8tbrIQ+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E178606A331;
	Mon, 14 Dec 2026 00:04:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A8tbrIQ+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFEA91F0156B;
	Mon, 14 Dec 2026 00:04:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797206686;
	bh=W8zNfgq1DChXnS8skT0h/M9XVxJwwm97ECTzk/hlJYA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A8tbrIQ+qIwhsGC8KpbbFOlcB4WI2sZA92YMocJMc8LTjQxq74xRGa8k+rOMcWnIm
	 e0CkR/um9ZSM6BdehX92ytEj3MN8VU0hPfR+nvsCSVLcrCo1rHIAGgNB9Eb2P4DoyE
	 1O1sTJofF/MMZIpHaESQXCU5g//tK3w5pB2o+AXWypis1mAO7t7SAyjZNgU9FDvgAO
	 5WDeakCW295tsaogRMXO1S+XcZ4bh7xcH5m/ORs2zBMGNZ4b+dPA0JSpLaOegf/XNe
	 aZ2XSqwpNA9c2iuZxqbxYtbv+ErPRa9ep/4sQOTuvwTK6mYTNaYemg7MasO7++MEEF
	 W6TyEkOxcDwhQ==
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
Subject: [PATCH v4 15/26] perf dso: Pass binary type to dso__data_read_addr()
Date: Sun, 13 Dec 2026 16:04:09 -0800
Message-ID: <20261214000421.407395-16-namhyung@kernel.org>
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
index ef260132eda5d0cf..4afef5e1d0967649 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1874,20 +1874,22 @@ uint16_t dso__e_machine_endian(struct dso *dso, struct machine *machine, uint32_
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
index 059687ccce02c59f..6d9b09cf0b692e2a 100644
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

