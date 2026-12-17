Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797549433;
	b=c8IQJ+HUvY8PcdKxL6T8bbTePpeteNPR6g2xXp02CnjNSOeiBx+YYOsQeF5R4tEEId8f
	 5zwZ+o/HZpmMSQybcl8f5wZXGslJMe++vvKALU4Iuxk16pye0AhJ22I08eBtQmdwNcMq3
	 XaZw3r+9fUAz2YANOl+WOrdMxEX77asCaKC/XYHesojqJYmePMBCEopMIC44nve/MMECY
	 lJMC5FM+oyYrQEk7kNo+TyUvrCWpM+NSCnwdd/VqfYDHjEBOilRmB/ZuiDRq1aIegQ/iC
	 ishCF/9O4CBWu2tuNhYoZwkvfv/GAjetXIUMChsfZTS//FSOUnnGn8L2nBSMxrbsPCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797549433;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=fdET0aK2wNN86+eUT+cTHsDgawKzw/yIWebwHCJw+tE=;
	b=0QnXSrQKM1ewWHNfNm5C6tDxBzUN1Z8NmBuSsdNdi8caL0MtOkVnKwIpSMr9MiF3T34L
	 0OOvFD08d+tdjoKV1Vc70ZaESipwdRbHd45utl8M/DnwyC+dc3pWlzLyBRbucKnonDOYb
	 sKO3WBtvlHRWe6JqTEsT/hgCozZrccGnfUO4m0Sl+fvsqXKOF6oKee+b7F/0OmVmhsLJP
	 fXUgohuCVFZXGm2cRM4ZwRfmCh+QbiVK3faQF/CSLUeOQ0XSyPwagyH6hYJ4zItCQlQ9P
	 d06LqakwBRQe5p6cWYbanuBOYybCxdZBG3FSfoN9ZfftF0vpz0ZsrVjACYXFN+wym+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SOb14rAx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A476606A69A;
	Thu, 17 Dec 2026 23:17:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SOb14rAx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A30A41F000E7;
	Thu, 17 Dec 2026 23:17:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797549433;
	bh=fdET0aK2wNN86+eUT+cTHsDgawKzw/yIWebwHCJw+tE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SOb14rAxPnbCOITO9mHIT3QWk2c2cKlLrockn6zGe9acetEVNadw2V1xyBa9Q89JR
	 eS2t/anRIKrmeC3KdLmoxLllS36VZUueXaVrtiTp0AgOduf//2WfgFZmJXJaum6XXl
	 Yore6jqRQ35byAMv5cQPAM1ykIM3C+0eAgey0HNBbJHx8pzpxbRpdvGoy4ziqKMCyJ
	 M5Dn1JDNiYBGFqtOaJGSz0/CAjbLpR83wWpz5R1QtxLsM7TMUWEvXSHMb+PDw0c4TA
	 /SBge96NBW05yeDD6+3Icb6gC4VjDzJt6mSiQMGCvU8FBcr1E/RCZ3XMzIuQNb5cUe
	 QsDVnyBKB6iTw==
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
Subject: [PATCH v8 07/19] perf dso: Pass binary type to dso__data_read_addr()
Date: Thu, 17 Dec 2026 15:16:51 -0800
Message-ID: <20261217231703.1736290-8-namhyung@kernel.org>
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
index 85df222f00299501..bc4dae76f95cc9b3 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1919,20 +1919,22 @@ uint16_t dso__e_machine_endian(struct dso *dso, struct machine *machine, uint32_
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
index b9b9ad9ff4c88415..0c4238705569a76d 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -979,8 +979,8 @@ static inline uint16_t dso__e_machine(struct dso *dso, struct machine *machine,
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
2.98.0.rc1.299.g237ac43ce3-goog

