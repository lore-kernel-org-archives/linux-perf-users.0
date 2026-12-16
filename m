Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455049;
	b=IqE2kk3xH9hbz6jxK/nNIT3YacJtnBvAJk+PIN6MWFiwbEkKPObaqAC6gVtQwseCaM1e
	 jU8QJfCo09slAZCCWDGxIaL8U+nCHm2E29Zgw+vTaUrZAXwZTKm8ZceGeMreiW4kWhh85
	 VG9bpRwA1eAQ687UeZxumkMkjKE/fozPSWC5SFdOyyIzVh2lD6m9Z8jsVrw9cpPE94G21
	 oldZovEBHBl+dJvO0Os1goS4+KIaGpvm0J8cCjXAY6LI/pT2Fb73fn38BDAbol5nKQpAs
	 5fM1XXbDaooxT2juYb4fGoCvKT0wq71EhDPoou0nkvOJl9swWbTcYAQoFbktz3Gh9dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455049;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=yjYfgDlY/upLTYAQE01b6X0fqyJBrGjgSrrxlka4/X8=;
	b=ZQ2g8d2i6qocj1pXs2ue9eReCSbYL0vO8tV0mpLl2g0yeXX8yB4zSFP5T8sP9BYV6YzU
	 2wcbYtRR2OyfMbAMc9qDUoaMgESsFbcqg4ykaJhGnhzfJdKsQRU1CWnrfhvXFS9zPx72v
	 /TdhJFeaVNmgwvCQbT8gRgT2Ve1K/Rnj6x//yk8EBrvhHBc55N4eRyHFMUwUhdvTxjUKI
	 4iRgzUf8CnRMrcsKck5CasJmDWO8wAPYFWfiqFJyBUg1Dvl0g51mDaikdsljXZPDbalKM
	 dwYJPvL4h7VmaSJXWEAAvR2m+TvnH/z4wAWZC7I9cxScRVifXZLRIfen5GW3n3XA4zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kINiXBt/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B5546074378;
	Wed, 16 Dec 2026 21:04:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kINiXBt/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3A0D1F01809;
	Wed, 16 Dec 2026 21:04:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797455049;
	bh=yjYfgDlY/upLTYAQE01b6X0fqyJBrGjgSrrxlka4/X8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kINiXBt/10doQHIH+jUovaGjRZYxN6qJ5Ic7mlMXEmPz7Cn+/NV2PIdH2gXLFR9a3
	 uRaUHOR413yQ1J/4hMyqXY8HXkBlY8/agV1W9hPtXGJS0gPFlaQ8xWtJhatvpzc86e
	 6pAhf86u02SPPvCQjMJiFt/PEFTSsOWbIaJ43PqMdqODUnYl20mhF7+NYthhY2ml/8
	 TSShN0dRM9HETubrmEbOOqMlJNnSvtmsnMA0jR0JNI/4my2KeglNf/f2eGpJ4OKVbS
	 3Rj3xRtJS6fmBFxJOeZWUTg5xT99zWECuswKu/TtxPKHqY8heUl+6Cr5/qiq5GVOkw
	 Jw48/aBmUorcg==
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
Subject: [PATCH v7 17/29] perf dso: Pass binary type to dso__data_read_addr()
Date: Wed, 16 Dec 2026 13:03:45 -0800
Message-ID: <20261216210357.1287996-18-namhyung@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261216210357.1287996-1-namhyung@kernel.org>
References: <20261216210357.1287996-1-namhyung@kernel.org>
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

