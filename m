Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888977;
	b=xkNtMXugu4Yg+n+PTT6FoPgHfITIxNFLd+yX+EoSdk+54r3IDfpI+SZ95F5WRIIQ/AO3
	 KH1J+CYCfLVVLVJS+yC/HNFhfMtJ5pgferU6Z/D1nhDN98J75Xt2VLss8FRDmHModbPS9
	 GxnwA7AB1x3Ub3yHxqKnuKMUskLIzCCGV9DwKLOalJxnWNZzv9GgL1wD78brZDqVppENp
	 BgsORz8KAsUzKX3/AvzCH7LygaOJ/znd0LXw47uhgCXhctVc3/MK4IMXg7ALF1aMv6ueH
	 OydMaiRoHZElkIRUZqTKR6uR2L2KzuZqbVgm1BioHs5DDMAJhVpwe07bYBARzuIx6Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888977;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=DevngXWQl7MZKGZWXnEd8HKdzTDCqgbmkr80Vv69w0U=;
	b=ci5SdQ3/0f7Kzj37DGFJ5YvWXUqxccMfxVB3w1tj0mrjwTgtFV5e0sZE38TUsOQmRBOZ
	 tFOKJYOgB8qqL2xchZd8qY3LIRYM3R65SXitUxR6KKahjNfrHeMuTAZjKGkfplUiRzJ2f
	 Dx0BaxJAqd6/ulFdCk1kSDdeoVtnFNcHIRYya2VSdS0aPui/e5ITX7Ho3FJEuhb0J1ccv
	 hRTguCs2AiyMDVzmNlxqATxrl+qPQSkpscaO+dNfzev63v+cME7HYcF6GiONTzgZhmJtZ
	 4WGmsM/5E4QQwo5NUFq1H96szPbfxkxJp/XM1WRPnFUMvmutE14d+gQPcrXzwwFwVEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TJMR1pt8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35DB6606A6B0;
	Thu, 10 Dec 2026 07:49:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TJMR1pt8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91B731F00AC9;
	Thu, 10 Dec 2026 07:49:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796888977;
	bh=DevngXWQl7MZKGZWXnEd8HKdzTDCqgbmkr80Vv69w0U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TJMR1pt8tCvVEDxrvAk3knanKJKs9vZD6JptL/g92k6YmaaCT//nCBToKgusXNPeT
	 7d5UthEm5Dl4BJGpXkS/9wxa6C2NX4QKAD//AT5WAjNEJuHBoVA5sRbywXRI7hLCjO
	 i6kFVcYTMtkTabJH18jQhOjan9x0Kc052AP2DIvnpbUefNyG/AF9LcvkReb61Vr0El
	 UCFc4aAuHjRnUJad2UK9NZ2s9zp3qO6nIEgPny23aQsEwaxKJwQziAn6gXvzINEsdf
	 93zNtll+NXp6TpX9HxKm5GrDfTXVQChY3U0qrImJL1mCCPR1T9IuKiY8IVwnoG4BGe
	 BJFc/PMHG/U7w==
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
Subject: [PATCH v2 15/26] perf dso: Pass binary type to dso__data_read_addr()
Date: Wed,  9 Dec 2026 23:49:15 -0800
Message-ID: <20261210074926.84472-16-namhyung@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210074926.84472-1-namhyung@kernel.org>
References: <20261210074926.84472-1-namhyung@kernel.org>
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
Tested-by: Alireza Haghdoost <haghdoost@uber.com>
---
 tools/perf/util/dso.c              | 10 ++++++----
 tools/perf/util/dso.h              |  4 ++--
 tools/perf/util/unwind-libdw.c     |  4 +++-
 tools/perf/util/unwind-libunwind.c |  2 +-
 4 files changed, 12 insertions(+), 8 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 3994a8d360a001a8..a1db36d5bc31a0ec 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1822,20 +1822,22 @@ uint16_t dso__e_machine_endian(struct dso *dso, struct machine *machine, uint32_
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
index cd7055cb65aab958..2fbd2338ac0c87e2 100644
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

