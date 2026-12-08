Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742034;
	b=nMrqNJJWtlr8v2yKeF73moII+aVnPXQ6Xu2/fgfaX6w30IYc7Vpk4SowgBI/BZNPkTKt
	 2lXKszjwifIQeRhyItY1g1txc2tkUZ7m3lZ7NYm3ByuUTodhGVFwcsZkSwsZi5+Zs6a5x
	 g1bAOQ8MNDtbrVv5GviA+fivftcWduyLxarqLo/Y8P9w4rKCakKUHKGPlamXxoGBmMo2t
	 qGIUjVvxGkgnkjSF1YNMbXGcmEx8xyGCrlpBzVwqM9wSteagZL2f3rj7qWIoU5Zs35ikq
	 qGcRcbM1mmk99VLJWqZ5ExyfdcMtOX0LBuATvtIxu0y+Vuov/KGttJta9SMo+Ssoy2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742034;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2oE8zkn+f5/1ck3uQgRplLkwhx5fscvJZA9/XiC5/YU=;
	b=tz4+GMBfmd6+0Z3drad2FnqS8pqd7HVbJkrEcTWOE4EaYYgcgpqEg+PdxBJavYZY7tQ4
	 y1rxb+lj2v2yiEykIbAgHTA0TW1pBy/ZYCXixwxIrpEmWSbf8K5QkNZ1MPfBjWl3qk69m
	 f3QGiWV8nqB+CdH4Xk1Jxs5TJ57uW72Dr4MmjMPuYZU7SlTtRiYaBoiKUDdeHvS/33TxI
	 +Hv6COXCBStJlPvj4aBhCqZ8szHTKdFuiASvHQWtV1b1oaKMxaPfnkUFhNDc/cRQupSUX
	 laGvlI//uPapCK4KVMahjK4h5+qQUk0UfGONJZJad2eyAFOSbh52CZ8PXK3qssn8Abg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=J0rOhdC4;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF875606A6B8;
	Tue,  8 Dec 2026 15:00:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF875606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=J0rOhdC4
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8F05lb3700605;
	Tue, 8 Dec 2026 15:00:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=2oE8zkn+f5/1ck3uQ
	gRplLkwhx5fscvJZA9/XiC5/YU=; b=J0rOhdC4UaFLCxv3xocfw515uJOOW1ywE
	FrTI3ICC5D2AK7l12PHTBK+1i/ufVQYR9hgWcaLLXpUu6KTeeUz9XKh8fI3c+jMV
	/hJLuu9siPh3k+/PG6E207b+qTbwguuVW4X3xSNxssnEgKhhb+vqmsrJ3KJwZnwa
	TEGVmpReiMLSTuDhNZdKK/mu+y1TOSF/Wc6hux1YDwM8aaKykYBfxCY5OZVq8xX6
	fsbBBuEjr9wTNhykZhw5y3ssvrsA1MfoEc33IdsaMJvNUDF2XJ9OPQL3m2GSnJid
	ewc2fD25zzgGBNgoYjm8KdByPmCmEakob8G9l9oIL5iqv0PzMY9RA==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qpmyn-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 15:00:11 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8EnUNM3156864;
	Tue, 8 Dec 2026 15:00:10 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcy5h2m5a-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 15:00:10 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com [10.39.53.233])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8F090Z50856376
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 15:00:09 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1EA2B58067;
	Tue,  8 Dec 2026 15:00:09 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9BCC858060;
	Tue,  8 Dec 2026 15:00:06 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 15:00:06 +0000 (GMT)
From: Jens Remus <jremus@linux.ibm.com>
To: Ian Rogers <irogers@google.com>,
        Arnaldo Carvalho de Melo <acme@kernel.org>,
        Namhyung Kim <namhyung@kernel.org>,
        Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>
Cc: Jens Remus <jremus@linux.ibm.com>, Jan Polensky <japo@linux.ibm.com>,
        Sumanth Korikkar <sumanthk@linux.ibm.com>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3 3/5] perf python: Export inlined symbol flag in DB export scripts
Date: Tue,  8 Dec 2026 15:59:57 +0100
Message-ID: <20261208145953.3851265-10-jremus@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208145953.3851265-7-jremus@linux.ibm.com>
References: <20261208145953.3851265-7-jremus@linux.ibm.com>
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
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: p1tm1u_psFtj5CM81NOkeyRWE-y4t_Ds
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1MiBTYWx0ZWRfX8DQBxbEW0IA3
 +S2tu5xAk692gqUsUTXKl4zORsS2QQFvrgzD0XJMzg54Vdxrs3Xh7F9HYbR432+v+Gi3xeIEuPr
 LHvkSZs1Ni1hK1C+vBohwaoPKDD6bjrMMOhsaNphRq1QZDwlOJbgb5QCtADyIZnVsr2RnHptqtx
 53as9tax7lkvy2G0kHkthpcEqpBTnE1zUHFUx4LRLLKkTYpI2Htfh4Q3fQ2bTw5TakhzcGfMPqK
 g/G8vARJyj0026w5iacy2NoCCuyK1o86EPjbrVUccHjmqUNXjHQF9Jjc3eMSmewCG55/x1tFcln
 SfitKVzJFloSNAan2ZfRksBbrOShxwn+is+BEsNDkfv1paHkOnHlSUH6XJn0lIjpKUY5jjqytjX
 VjuWxmbZiSxg6Rk09k1jqBmCNQQYujWE5/MKgmjLJUdGXsx6pQxzpaSZ7ZZdgsOnx9I2Wj2CmAs
 2vBkDZQKeKUVsL9ruAQ==
X-Proofpoint-ORIG-GUID: lHRH2nHQe8PJBUdg2TOxEry4W5vzDyXw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1MiBTYWx0ZWRfX4wq+9C6ArHfL
 tvUGBqfqT5CnwuNUO1o2/CqOrsDCLrpEv4U0UAgmUlrW1udYPsGnKBCof4ECZ31jm0n69UvlGdN
 0oHba78tDSUrkpAlFTLhcC8yRLX+WpU=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b181b7b cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=YKSIUhKOgS9D6Hp8JDAA:9
 a=O8hF6Hzn-FEA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080052

Add an inlined column to the symbols table of the SQLite and PostgreSQL
exports, populated from perf.callchain_node.inlined.  An inlined frame
and a regular frame can share their name and DSO, so the flag is part
of the key that identifies a symbol.

Signed-off-by: Jens Remus <jremus@linux.ibm.com>
---

Notes (jremus):
    Changes in v2:
    - export-to-{postgresql|sqlite}.py: Add inlined column to symbols_view.
      (Sashiko AI)
    - export-to-{postgresql|sqlite}.py: get_call_path_ids(),
      process_event(): Improve access to callchain.inlined.

 tools/perf/python/export-to-postgresql.py | 36 +++++++++++++----------
 tools/perf/python/export-to-sqlite.py     | 22 ++++++++------
 2 files changed, 34 insertions(+), 24 deletions(-)

diff --git a/tools/perf/python/export-to-postgresql.py b/tools/perf/python/export-to-postgresql.py
index 9cac64dee361..e07790a60c13 100755
--- a/tools/perf/python/export-to-postgresql.py
+++ b/tools/perf/python/export-to-postgresql.py
@@ -205,7 +205,7 @@ class PostgresExporter:
             'branch_types': {},
             'call_paths': {}
         }
-        self.symbol_rows: Dict[int, tuple[int, int, int, int, str]] = {}
+        self.symbol_rows: Dict[int, tuple[int, int, int, int, bool, str]] = {}
 
         self.next_id = {
             'machine': 1,
@@ -372,6 +372,7 @@ class PostgresExporter:
                     sym_start       bigint,
                     sym_end         bigint,
                     binding         integer,
+                    inlined         boolean,
                     name            varchar(2048))
         """)
         self.do_query("""
@@ -514,7 +515,7 @@ class PostgresExporter:
         self.write_thread(0, 0, 0, -1, -1)
         self.write_comm(0, "unknown", 0, 0, 0)
         self.write_dso(0, 0, "unknown", "unknown", "")
-        self.write_symbol(0, 0, 0, 0, 0, "unknown")
+        self.write_symbol(0, 0, 0, 0, 0, False, "unknown")
         self.write_call_path(0, 0, 0, 0)
         # Sentinel id = 0 rows in sample_table.bin and call_table.bin satisfy
         # PostgreSQL FOREIGN KEY constraints (call_id/return_id -> samples.id
@@ -638,13 +639,15 @@ class PostgresExporter:
         self.files['dso'].write(value)
 
     def write_symbol(self, symbol_id: int, dso_id: int, sym_start: int,
-                      sym_end: int, binding: int, symbol_name: str) -> None:
+                      sym_end: int, binding: int, inlined: bool,
+                      symbol_name: str) -> None:
         """Write symbol to binary file."""
         name_bytes = toserverstr(symbol_name)
         n = len(name_bytes)
-        fmt = "!hiqiqiQiQiii" + str(n) + "s"
-        value = struct.pack(fmt, 6, 8, symbol_id, 8, dso_id, 8,
-                            sym_start, 8, sym_end, 4, binding, n, name_bytes)
+        fmt = "!hiqiqiQiQiiiBi" + str(n) + "s"
+        value = struct.pack(fmt, 7, 8, symbol_id, 8, dso_id, 8,
+                            sym_start, 8, sym_end, 4, binding, 1, inlined,
+                            n, name_bytes)
         self.files['symbol'].write(value)
 
     def write_call_path(self, cp_id: int, parent_id: int, symbol_id: int,
@@ -771,18 +774,18 @@ class PostgresExporter:
         return dso_id
 
     def get_symbol_id(self, dso_id: int, name: str, start: int,
-                      end: int) -> int:
+                      end: int, inlined: bool = False) -> int:
         """Get or create symbol ID."""
-        key = (dso_id, name)
+        key = (dso_id, name, inlined)
         if key in self.caches['symbols']:
             symbol_id, cached_start, cached_end = self.caches['symbols'][key]
             if cached_start == 0 and cached_end == 0 and (start != 0 or end != 0):
                 self.caches['symbols'][key] = (symbol_id, start, end)
-                self.symbol_rows[symbol_id] = (dso_id, start, end, 0, name)
+                self.symbol_rows[symbol_id] = (dso_id, start, end, 0, inlined, name)
             return symbol_id
         symbol_id = self.next_id['symbol']
         self.caches['symbols'][key] = (symbol_id, start, end)
-        self.symbol_rows[symbol_id] = (dso_id, start, end, 0, name)
+        self.symbol_rows[symbol_id] = (dso_id, start, end, 0, inlined, name)
         self.next_id['symbol'] += 1
         return symbol_id
 
@@ -886,8 +889,9 @@ class PostgresExporter:
         for node in call_path:
             dso_name = node.dso or "Unknown_dso"
             symbol_name = node.symbol or "Unknown_symbol"
+            inlined = node.inlined or False
             dso_id = self.get_dso_id(dso_name, dso_name, "", machine_id)
-            symbol_id = self.get_symbol_id(dso_id, symbol_name, 0, 0)
+            symbol_id = self.get_symbol_id(dso_id, symbol_name, 0, 0, inlined)
             parent_id = call_path_id
             call_path_id = self.get_call_path_id(parent_id, symbol_id, node.ip)
         return call_path_id, parent_id
@@ -950,6 +954,7 @@ class PostgresExporter:
             for node in reversed(sample.callchain):
                 node_dso = getattr(node, 'dso', None) or getattr(node, 'map', None)
                 node_symbol = getattr(node, 'symbol', None) or getattr(node, 'sym', None)
+                node_inlined = getattr(node, 'inlined', False)
 
                 dso_name = "Unknown_dso"
                 if node_dso:
@@ -963,7 +968,8 @@ class PostgresExporter:
                                    or "Unknown_symbol")
 
                 node_dso_id = self.get_dso_id(dso_name, dso_name, "", machine_id)
-                node_symbol_id = self.get_symbol_id(node_dso_id, symbol_name, 0, 0)
+                node_symbol_id = self.get_symbol_id(node_dso_id, symbol_name, 0, 0,
+                                                    node_inlined)
 
                 parent_id = self.get_call_path_id(parent_id, node_symbol_id, node.ip)
             call_path_id = parent_id
@@ -997,8 +1003,8 @@ class PostgresExporter:
     def finalize(self) -> None:
         """Copy files to database and add keys/views."""
         print("Copying to database...")
-        for symbol_id, (dso_id, sym_start, sym_end, binding, name) in self.symbol_rows.items():
-            self.write_symbol(symbol_id, dso_id, sym_start, sym_end, binding, name)
+        for symbol_id, (dso_id, sym_start, sym_end, binding, inlined, name) in self.symbol_rows.items():
+            self.write_symbol(symbol_id, dso_id, sym_start, sym_end, binding, inlined, name)
         for name, f in self.files.items():
             self.close_output_file(f)
 
@@ -1132,7 +1138,7 @@ class PostgresExporter:
             "SELECT id, name, (SELECT short_name FROM dsos WHERE id=dso_id) AS dso, "
             "dso_id, sym_start, sym_end, "
             "CASE WHEN binding=0 THEN 'local' WHEN binding=1 THEN 'global' ELSE 'weak' END "
-            "AS binding FROM symbols"
+            "AS binding, inlined FROM symbols"
         )
         self.do_query(
             "CREATE VIEW threads_view AS "
diff --git a/tools/perf/python/export-to-sqlite.py b/tools/perf/python/export-to-sqlite.py
index 0a8087e51037..e459d3b8d408 100755
--- a/tools/perf/python/export-to-sqlite.py
+++ b/tools/perf/python/export-to-sqlite.py
@@ -168,6 +168,7 @@ class DatabaseExporter:
                     sym_start BIGINT,
                     sym_end BIGINT,
                     binding INTEGER,
+                    inlined BOOLEAN,
                     name    VARCHAR(2048))
         """)
         self.con.execute("""
@@ -299,7 +300,7 @@ class DatabaseExporter:
             "SELECT id, name, (SELECT short_name FROM dsos WHERE id=dso_id) AS dso, "
             "dso_id, sym_start, sym_end, "
             "CASE WHEN binding=0 THEN 'local' WHEN binding=1 THEN 'global' ELSE 'weak' END "
-            "AS binding FROM symbols"
+            "AS binding, inlined FROM symbols"
         )
         self.con.execute(
             "CREATE VIEW IF NOT EXISTS threads_view AS "
@@ -460,7 +461,7 @@ class DatabaseExporter:
         self.con.execute("INSERT OR IGNORE INTO comms VALUES (0, 'unknown', 0, 0, 0)")
         self.con.execute("INSERT OR IGNORE INTO dsos VALUES (0, 0, 'unknown', 'unknown', '')")
         self.con.execute("INSERT OR IGNORE INTO call_paths VALUES (0, 0, 0, 0)")
-        self.con.execute("INSERT OR IGNORE INTO symbols VALUES (0, 0, 0, 0, 0, 'unknown')")
+        self.con.execute("INSERT OR IGNORE INTO symbols VALUES (0, 0, 0, 0, 0, 0, 'unknown')")
         for b_type, b_name in BRANCH_TYPES:
             self.con.execute("INSERT OR IGNORE INTO branch_types VALUES (?, ?)", (b_type, b_name))
             self.caches['branch_types'][b_type] = b_name
@@ -470,7 +471,7 @@ class DatabaseExporter:
         self.caches['threads'][(0, 0, 0)] = 0
         self.caches['comms'][('unknown', 0)] = 0
         self.caches['dsos'][(0, 'unknown', 'unknown', '')] = 0
-        self.caches['symbols'][(0, 'unknown')] = (0, 0, 0)
+        self.caches['symbols'][(0, 'unknown', False)] = (0, 0, 0)
         # Initialize comm_threads mapping
         self.comm_threads_cache: set[tuple[int, int]] = set()
         self.next_comm_thread_id = 1
@@ -570,9 +571,9 @@ class DatabaseExporter:
         return dso_id
 
     def get_symbol_id(self, dso_id: int, name: str, start: int,
-                      end: int) -> int:
+                      end: int, inlined: bool = False) -> int:
         """Get or create symbol ID."""
-        key = (dso_id, name)
+        key = (dso_id, name, inlined)
         if key in self.caches['symbols']:
             symbol_id, cached_start, cached_end = self.caches['symbols'][key]
             if cached_start == 0 and cached_end == 0 and (start != 0 or end != 0):
@@ -581,8 +582,8 @@ class DatabaseExporter:
                 self.caches['symbols'][key] = (symbol_id, start, end)
             return symbol_id
         symbol_id = self.next_id['symbol']
-        self._exec("INSERT INTO symbols VALUES (?, ?, ?, ?, ?, ?)",
-                   (symbol_id, dso_id, start, end, 0, name))
+        self._exec("INSERT INTO symbols VALUES (?, ?, ?, ?, ?, ?, ?)",
+                   (symbol_id, dso_id, start, end, 0, inlined, name))
         self.caches['symbols'][key] = (symbol_id, start, end)
         self.next_id['symbol'] += 1
         return symbol_id
@@ -641,9 +642,11 @@ class DatabaseExporter:
             for node in reversed(sample.callchain):
                 dso_name = node.dso or "Unknown_dso"
                 symbol_name = node.symbol or "Unknown_symbol"
+                inlined = node.inlined or False
 
                 node_dso_id = self.get_dso_id(dso_name, dso_name, "", machine_id)
-                node_symbol_id = self.get_symbol_id(node_dso_id, symbol_name, 0, 0)
+                node_symbol_id = self.get_symbol_id(node_dso_id, symbol_name, 0, 0,
+                                                    inlined)
 
                 parent_id = self.get_call_path_id(parent_id, node_symbol_id, node.ip)
             call_path_id = parent_id
@@ -759,8 +762,9 @@ class DatabaseExporter:
         for node in call_path:
             dso_name = node.dso or "Unknown_dso"
             symbol_name = node.symbol or "Unknown_symbol"
+            inlined = node.inlined or False
             dso_id = self.get_dso_id(dso_name, dso_name, "", machine_id)
-            symbol_id = self.get_symbol_id(dso_id, symbol_name, 0, 0)
+            symbol_id = self.get_symbol_id(dso_id, symbol_name, 0, 0, inlined)
             parent_id = call_path_id
             call_path_id = self.get_call_path_id(parent_id, symbol_id, node.ip)
         return call_path_id, parent_id
-- 
2.53.0

