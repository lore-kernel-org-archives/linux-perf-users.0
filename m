Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401507;
	b=qFb4lRWbmQv9CU3PBgFX26shX7gifJCTwvTL7bvyQdE8NKryEHb6hr6d8FsI6jwbb9z6
	 wrRtpsf/bHro6U6DtGbeLRm+raKzgjO6+0j06RHmfXiMIxt/6KCqJqHEysrs4Qy3hUP74
	 W6SBBz88OfvC2ZKqEbhS6sMxQuU8OeofNAlXHlOjz1zw3GSmy6/5xFi0T8YfL6aA/1HWR
	 BkyzYIw/FDYVW6Yl3c0DHy94rpTiY2gACJ1ubSbmiyhQQx5yMLKH9fwmm8Ypvk8ZzTJgl
	 KLQo5IKkk5TllCfYxM0d+W6A6bmlpn+ezDjmkP6Ab36yzsPSsWm6E5X3eSsvzkxoU/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401507;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=JxMCZZWqI7Lz3W15u9LfpU70NwKGu467dV/pyXsjNi4=;
	b=DgWS1YBGCEoSWZpJ6E2aZ8L5ZlplSdKcASPuUc6Wowp7rFb8hiZ+kuwdT/xxz6f1pzFJ
	 HzgpY9wgnK/ec2VRyP70BNYFpPGuvrXSHeaWPyt/jrmRvV+5mCbn8y06cCeHiQaDhac1L
	 4BFugHOLIezsApS+kWJx3uR08YOWk4di4ZZnLynC2rZX0m02E5waMb8ndgMDbmydKgyB1
	 RXbPO6paJkgrcuOQIU3IkOjneTIMXpB/KE76TDM6wrmmGNc85GLhBECMHMLvwtkS/QeP2
	 VTKSaoUk33bRp5RGqdznIFTd7WMK5PsSDIJ14PoP2AQ6EvcOMTJXdb7nwmqDByp7X/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Jrmhx3m5;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62A77606A32C;
	Fri,  4 Dec 2026 16:25:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62A77606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Jrmhx3m5
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EYhZj2517104;
	Fri, 4 Dec 2026 16:24:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=JxMCZZWqI7Lz3W15u
	9LfpU70NwKGu467dV/pyXsjNi4=; b=Jrmhx3m5ChPVcHkTIYbp8Mu1BvuPvrY7S
	hrx4vkg/RpNIXNrYNlo3APQNyxaNi934iFMPJN7aLAOmfGYsqSz9Z//4oNaiqLDP
	xiUI43rnd4uHrhbwo5sTzxP+WLH2AlPh4Be0ZlJ34LUxrAgqNWOJFHAeYU/Pgwnt
	JzKVyqdNX+Gu5Mob0zT1OShubepy6LgAp7Sx/pOO6cqEiSa9Ca3eZVTdqWoXCiUW
	obHxByyjoC3ySsnponGzZGa65oRF+FWomF+7JYMehGwopva33q6+2eTbSn4GE+og
	5KTj/UK5z0/RCIAfuIx0tJft/pMHCA/FMbwEriSrOLfqfmRezkWIw==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqgc2s7q-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 16:24:44 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EYgZg1125538;
	Fri, 4 Dec 2026 16:24:44 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jbjn9u81s-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 16:24:44 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4GOh5o21692942
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 16:24:43 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 34E9A58056;
	Fri,  4 Dec 2026 16:24:43 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 29FE25805E;
	Fri,  4 Dec 2026 16:24:41 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  4 Dec 2026 16:24:40 +0000 (GMT)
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
Subject: [PATCH 2/5] perf python: Export inlined symbol flag in DB export scripts
Date: Fri,  4 Dec 2026 17:24:29 +0100
Message-ID: <20261204162426.4171717-9-jremus@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204162426.4171717-7-jremus@linux.ibm.com>
References: <20261204162426.4171717-7-jremus@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: ewacg9JJKUktAqvNapJIkj_3rQO4F5WV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA2NCBTYWx0ZWRfXzRPx1Fm7T7pa
 KmpR4lMlhvmfdiDfzrw+7vQv+V2BuChIVo7ZTswCwbRTtNE/9H+NsCvcVNMuLSkTDtdXCeXpoPN
 lw8cNf1FQbl7oCk84f1TDIjr0jUwrDYAd5QBnzViOBxObGSCvKI5Z553GReZJCDB2YcifX8lMBW
 VfpHLXierz0v1MFWZJjrZ1vav4hG2NIqohzsh/NuBTNOYxx62xn9/D1PHA1UwRPlK1gGetFoxPb
 etkNWnbG3Vul5LuT2QqrZekj+afhTG8t1eT3FMgkHsQlvQWmaQdNWHjR6ZOFGIbXj2W4wYWFV89
 gmvsD5MhA9Fb6K89tz583/N0spg7fmHzQ/TMNNZ+VjjbNXnCFJ+QSJSt5S3UZlVr9OfGu452gI8
 DI3dLL1mTwyz0BR/nuDhgQmBJGLQtEhrCzgobWau7UBqLrE5j8TBRSe0C/BRJsrs7AR2PKNOQAO
 N5UjA7sQny9Bill4tyA==
X-Authority-Analysis: v=2.4 cv=A435rKWG c=1 sm=1 tr=0 ts=6b12e94d cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=0ixFtogoYyb5tI33-lkA:9
 a=O8hF6Hzn-FEA:10
X-Proofpoint-GUID: 9_t-BEmAxX57hY-n4EAvtNCeNvCJO8mY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA2NCBTYWx0ZWRfX2E7XFcsq932F
 //VSGA2+RbJ/ECOfmLHMQMPx1ZQqr3WtwZC5qxiCKhGPnVmxqciZHh+cTf8TZYYQQR7HvibKD2Q
 tGvTLjf1nMeku8net+d6J8m4H0xxS1c=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040064

Add an inlined column to the symbols table of the SQLite and PostgreSQL
exports, populated from perf.callchain_node.inlined.  An inlined frame
and a regular frame can share their name and DSO, so the flag is part
of the key that identifies a symbol.

Signed-off-by: Jens Remus <jremus@linux.ibm.com>
---
 tools/perf/python/export-to-postgresql.py | 32 +++++++++++++----------
 tools/perf/python/export-to-sqlite.py     | 18 +++++++------
 2 files changed, 28 insertions(+), 22 deletions(-)

diff --git a/tools/perf/python/export-to-postgresql.py b/tools/perf/python/export-to-postgresql.py
index 9cac64dee361..4f303d239440 100755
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
 
@@ -887,7 +890,7 @@ class PostgresExporter:
             dso_name = node.dso or "Unknown_dso"
             symbol_name = node.symbol or "Unknown_symbol"
             dso_id = self.get_dso_id(dso_name, dso_name, "", machine_id)
-            symbol_id = self.get_symbol_id(dso_id, symbol_name, 0, 0)
+            symbol_id = self.get_symbol_id(dso_id, symbol_name, 0, 0, node.inlined)
             parent_id = call_path_id
             call_path_id = self.get_call_path_id(parent_id, symbol_id, node.ip)
         return call_path_id, parent_id
@@ -963,7 +966,8 @@ class PostgresExporter:
                                    or "Unknown_symbol")
 
                 node_dso_id = self.get_dso_id(dso_name, dso_name, "", machine_id)
-                node_symbol_id = self.get_symbol_id(node_dso_id, symbol_name, 0, 0)
+                node_symbol_id = self.get_symbol_id(node_dso_id, symbol_name, 0, 0,
+                                                    getattr(node, 'inlined', False))
 
                 parent_id = self.get_call_path_id(parent_id, node_symbol_id, node.ip)
             call_path_id = parent_id
@@ -997,8 +1001,8 @@ class PostgresExporter:
     def finalize(self) -> None:
         """Copy files to database and add keys/views."""
         print("Copying to database...")
-        for symbol_id, (dso_id, sym_start, sym_end, binding, name) in self.symbol_rows.items():
-            self.write_symbol(symbol_id, dso_id, sym_start, sym_end, binding, name)
+        for symbol_id, (dso_id, sym_start, sym_end, binding, inlined, name) in self.symbol_rows.items():
+            self.write_symbol(symbol_id, dso_id, sym_start, sym_end, binding, inlined, name)
         for name, f in self.files.items():
             self.close_output_file(f)
 
diff --git a/tools/perf/python/export-to-sqlite.py b/tools/perf/python/export-to-sqlite.py
index 0a8087e51037..e582bb6004fd 100755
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
@@ -643,7 +644,8 @@ class DatabaseExporter:
                 symbol_name = node.symbol or "Unknown_symbol"
 
                 node_dso_id = self.get_dso_id(dso_name, dso_name, "", machine_id)
-                node_symbol_id = self.get_symbol_id(node_dso_id, symbol_name, 0, 0)
+                node_symbol_id = self.get_symbol_id(node_dso_id, symbol_name, 0, 0,
+                                                    node.inlined)
 
                 parent_id = self.get_call_path_id(parent_id, node_symbol_id, node.ip)
             call_path_id = parent_id
@@ -760,7 +762,7 @@ class DatabaseExporter:
             dso_name = node.dso or "Unknown_dso"
             symbol_name = node.symbol or "Unknown_symbol"
             dso_id = self.get_dso_id(dso_name, dso_name, "", machine_id)
-            symbol_id = self.get_symbol_id(dso_id, symbol_name, 0, 0)
+            symbol_id = self.get_symbol_id(dso_id, symbol_name, 0, 0, node.inlined)
             parent_id = call_path_id
             call_path_id = self.get_call_path_id(parent_id, symbol_id, node.ip)
         return call_path_id, parent_id
-- 
2.53.0

