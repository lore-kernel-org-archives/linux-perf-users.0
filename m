Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400842;
	b=LxUlxYmvPdMrIBtU5gepaNSrBtEy/Rm5+QSaG9usxSSSnufy7Kuj6M5BwYS8hScPHZNV
	 J8WlY57pS3E6X1XPUxYp+ExhH3azSGEtG+qXdI43f9Asl98aDYUAfPZNMnkXSZ+GkZ9ws
	 1GQHGOcpRMG4ZiOZMiTl/K4cnjaIE2igc2CM1zaW0KZ4JhMr8UYi2ZEFmoQFLIXtyJX02
	 0yeyFKQzVZ4ACtzwKOzcpwmDXlvElvmqn54qgE0PXgl8tAOkeLfa7p8O7mzdf8mJM53oE
	 R2NmCaOv7q+ctfEiCxs+sMhB9mSGcZ5kC+/pR1DSE7KjJFnbcf/8RcwbcZ5HFJDVW8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400842;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+lc1YBxrf0pmsEP7grFz2g7gtJ8uZLKME+KBPT0augg=;
	b=nfkGdeQosmYQm0UPKV6YWbsYpnArDQNWrTBmvqzUhxxHQTpKsgUsM3vjBenbaXkgnKtK
	 Ge6XvuTvc2XlQHU/okFr3q2y3YrqlH28q+HcknKHA1aleTINb0npyTdx7dZWtge/DXi47
	 NcBLnpOfMQ1FAQD9iaLQDNv47/5hWzgRunxeCAGcg2NkCQA7ga8ATB/lXvSyp+UEip8ey
	 kzSISRXcMJJeJoQS/kBBSyraQHPo3Be/U5elCjExiwJ28HkzxJE40x7ULQdk3SXwrOk02
	 0snbc1wmb9PZbaiTnMePUHeQKC1gtOx7zstoh5DAglYkhEzcEVo3w69Jct2qWiBMRrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X2bzqk1B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0966B606A6AB;
	Wed, 16 Dec 2026 06:00:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X2bzqk1B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FD6E1F01572;
	Wed, 16 Dec 2026 06:00:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797400841;
	bh=+lc1YBxrf0pmsEP7grFz2g7gtJ8uZLKME+KBPT0augg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=X2bzqk1BchlyzqLEwCA9sUc6Gg+jlwH1sFzkvorEn4B2wqYRacb+sivVbSCaH77GS
	 8Zb+9tCYMdIQ9jHW37/VHsOtoCu8oZ29Dmon4Ub+cvn3YtXTqIXUobdv0RqQFIqvT9
	 QreslCeONkTIJOO2Sdbq65iwe2yJHEj6Gs3QgBxC7IooqlOF2eXTLafj3p8yPP49JC
	 6q8NhZzmhjypn2JI4rL2fRvmXyzPPRKfM/MTHY5bIQ2tQXpDyHnRcMGGjfaYEYPBlm
	 Wyutqe4NxN42SnOPD6mqtlzeNnn9TVxnG3wMYlV0ngWW2lredXDiTeNAgAfWMLATXG
	 CBl3ld3MqxiAw==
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
Subject: [PATCH v5 17/29] perf dso: Pass binary type to dso__data_read_addr()
Date: Tue, 15 Dec 2026 22:00:18 -0800
Message-ID: <20261216060030.1035826-18-namhyung@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261216060030.1035826-1-namhyung@kernel.org>
References: <20261216060030.1035826-1-namhyung@kernel.org>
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
index 6ecabd0b35e39ae4..60a197e3c65405c6 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1873,20 +1873,22 @@ uint16_t dso__e_machine_endian(struct dso *dso, struct machine *machine, uint32_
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

