Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401498;
	b=MZgsMDMksXgHK471Bkb+ybCIw0GVXdEofWMyuqNj7l4hOTF0rkVw5XjEcP/hmjCZjtDF
	 xkyOt4p97CnV7rUFnJHAjNTOZ6gz+aXFRfttVmPsWz2MCriaBuPxs6o2/3wiHYuC49fyI
	 o+RH+cZ+RgGhXqVVw7VfR+HkhPLP5PtNy0U8dT7SsHJA5HHi5jFHeqU1THLyLJXnKZsav
	 TF16bn18hegKft0rv1SJeSv23vNHZHxDC1+RZyepLFZSpuIU8QUuQBEj4xQ0G0QpI6He3
	 rSnMgGteQQ/aPF8GCcG2Fx8slfgPlCvIjyEkbxfW1skGv00aImhjm8fERx/ifhKqE2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401498;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZjucRmJQbI+PETCbZFP44luyGnEFh9C83bsrUigvug0=;
	b=OMkidzY+3I2ur+7jv7EVoXyaB87bfmY4DtrxtPnU3eCc1XZWZQB1l9WOZr26d7MELO2O
	 /sT2Lz6s5vuY8gnF61jUqDDT2YiHRrgNYqgF7H5S9G3rREgokjILu1QbTj9SqHLtrl5FY
	 3SaVk07D5NnZcU6UM0sJ1H0iqY67vNyJLTfxyI+mreCveuWhN76CBI06w87KYt1MestEj
	 2RrytlKWkdCj7y8+TO/oVWVxcyKQTyWOTRkMjMzJFjVYsKXQpXlAAP28qylPQucfQQdfc
	 ngN2dKFuvLIDK2yByBBXMPdEG5bgHsTz3ljsv4wTMMZeGShnSIX8AXI1q3a3S6XGIBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="nnl/e/cJ";
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5C72606A337;
	Fri,  4 Dec 2026 16:24:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5C72606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=nnl/e/cJ
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EYuCP2350734;
	Fri, 4 Dec 2026 16:24:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=ZjucRmJQbI+PETCbZ
	FP44luyGnEFh9C83bsrUigvug0=; b=nnl/e/cJj/FyOPBqIvaJ/2bgdlCPkL4Lh
	KPcxB3C0/dUEtwy47H8L4BJhrxYo0yiE2Hd145mYqKsCQIXeDmw5Ps2jz1jJiT0R
	5NvjdtKVfHCQW0NwvPIdE3Dp8WVPH7XgWPFYNnvVgiJtRAl85yjb9mamWWuXtqRS
	+M+o/zCJGwRS0J1qsDVcRHSCDEB72a6n+zJ/O2Hk+qa6slh61jTdV6b4cq9u5OCd
	UYtC9dMU2BmAKzhdcAiZqZGJ14LzJl0dqftuU2aUAMqzJbZGtmqrrZnzluYpdWBh
	GQEdFS4D3gMN+e8S3emcOxfPi8YJ3h6nDf+0OY+bGf9zhw4CuM06w==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqghjnj6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 16:24:49 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EYHLb1125036;
	Fri, 4 Dec 2026 16:24:48 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jbjn9u81u-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 16:24:48 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4GOlCW9896632
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 16:24:48 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id CCA5A5805A;
	Fri,  4 Dec 2026 16:24:47 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C178258052;
	Fri,  4 Dec 2026 16:24:45 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  4 Dec 2026 16:24:45 +0000 (GMT)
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
Subject: [PATCH 4/5] perf python: Honor perf script --demangle and --demangle-kernel
Date: Fri,  4 Dec 2026 17:24:31 +0100
Message-ID: <20261204162426.4171717-11-jremus@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: sgQyVLQWD4AUWZ1AR92xQnCyPgTLfwxn
X-Proofpoint-GUID: zD1mJ-2hX6-sa72Zyjj298obQyGG1Be5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA2NCBTYWx0ZWRfX8JYBbzSp3Fxd
 buoY3hbdYtRcLd2Vvr0dLyRXmcEtMNDXhO9FVHWbTU7dTnIDU5ECJTMgGg/uS6H10a1IFvimHf4
 +v9Pv88r9Qh+4oSFCNkSxtmh9nkqpJcPXXNgsMSf92ssEtd6BVMPLGmQHJyiQEaj9xRGqUlFmk8
 iKSY5tkz/hY4tkYTzmDlWP/1lEmrKPmdUUSJZwOr/BD4XCxqgZDHaIuULCWXv9X02NxPOVf0tGZ
 g/Pe1Cbub6Vk99ZwOpGeAfIsx9OUSqmiTjrAddrF/bPI3HM14fXhl9ztL7VVQkJeG2bweZWWbPZ
 zlqHzW5ZcaK7u5G9+z4aBF2WF5l7jZrcSVIMwalMG9HHeaRFKvHhaUZHbLcYp3Rrfccs2REBZWT
 b36jrp9wdlDCCcHokgrjA477/Hj4ZWvf37+bDznKsUXQFYfha2xBHJc1D+Jtep1JdT98sZhhkUp
 irQmdB5APAgACM/d6oA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA2NCBTYWx0ZWRfXxnqaqznkUX/8
 gAi7OgTm63Chifah2J547O/nh7YRxTgAkNUvkGKN4ixfYnIBZO+6IkJCVxVzNQktK7tPf4ICzix
 9FJJtmoj4UZUsZSa35up97c26WA7bNo=
X-Authority-Analysis: v=2.4 cv=Uc7E26SN c=1 sm=1 tr=0 ts=6b12e951 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=kA8pkMHsBQYHp1q2XVMA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 phishscore=0 malwarescore=0 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040064

The perf.session binding always runs with the default symbol_conf
demangle settings, so --no-demangle and --demangle-kernel of perf
script have no effect on the symbol names of a Python script run by
perf script.

Add demangle and demangle_kernel keyword arguments to perf.session.
When not given, they default to the PERF_SYMBOL_DEMANGLE and
PERF_SYMBOL_DEMANGLE_KERNEL environment variables, which perf script
sets from --[no-]demangle and --[no-]demangle-kernel when running a
Python script.  Otherwise they default to true and false, as before.

Signed-off-by: Jens Remus <jremus@linux.ibm.com>
---
 .../perf/Documentation/perf-script-python.txt |  5 +++--
 tools/perf/builtin-script.c                   |  3 +++
 tools/perf/python/perf.pyi                    | 10 ++++++++-
 tools/perf/util/python.c                      | 21 ++++++++++++++++---
 4 files changed, 33 insertions(+), 6 deletions(-)

diff --git a/tools/perf/Documentation/perf-script-python.txt b/tools/perf/Documentation/perf-script-python.txt
index b4652a67b5bc..e2f05f5d526c 100644
--- a/tools/perf/Documentation/perf-script-python.txt
+++ b/tools/perf/Documentation/perf-script-python.txt
@@ -19,7 +19,8 @@ trace data recorded by `perf record`.
 With the removal of embedded Python interpreter from `perf`, scripts
 are now run as standalone Python programs that import the `perf`
 module to access trace data. Symbol configuration options (`--vmlinux`,
-`--kallsyms`, `--symfs`, `--inline`/`--no-inline` and `--show-kernel-path`)
+`--kallsyms`, `--symfs`, `--inline`/`--no-inline`, `--show-kernel-path`,
+`--demangle`/`--no-demangle` and `--demangle-kernel`)
 and `--itrace` options passed to `perf script` are forwarded via
 `PERF_SYMBOL_*` and `PERF_ITRACE` environment variables to `perf.session`,
 and can also be passed directly to `perf.session`.
@@ -119,7 +120,7 @@ perf.session
 
 Manages a trace session.
 
-- `__init__(data, sample=None, stat=None, context_switch=None, call_return=None, itrace=None, vmlinux=None, kallsyms=None, symfs=None, inline=False, show_kernel_path=True)`: Creates a new session. `data` is a `perf.data` object. `sample` is a callback function called for each sample event. `vmlinux`, `kallsyms`, and `symfs` configure symbol resolution paths. `inline` resolves inlined functions in callchains, which are then flagged by `callchain_node.inlined`. `show_kernel_path` reports the kernel DSO by its vmlinux path rather than `[kernel.kallsyms]`. When run by `perf script`, the defaults of `inline` and `show_kernel_path` are the values of `--inline`/`--no-inline` and `--show-kernel-path`.
+- `__init__(data, sample=None, stat=None, context_switch=None, call_return=None, itrace=None, vmlinux=None, kallsyms=None, symfs=None, inline=False, show_kernel_path=True, demangle=True, demangle_kernel=False)`: Creates a new session. `data` is a `perf.data` object. `sample` is a callback function called for each sample event. `vmlinux`, `kallsyms`, and `symfs` configure symbol resolution paths. `inline` resolves inlined functions in callchains, which are then flagged by `callchain_node.inlined`. `show_kernel_path` reports the kernel DSO by its vmlinux path rather than `[kernel.kallsyms]`. `demangle` and `demangle_kernel` demangle user space and kernel symbol names. When run by `perf script`, the defaults of `inline`, `show_kernel_path`, `demangle` and `demangle_kernel` are the values of `--inline`/`--no-inline`, `--show-kernel-path`, `--demangle`/`--no-demangle` and `--demangle-kernel`.
 - `process_events()`: Reads the trace data and calls the sample callback for each event.
 - `find_thread(pid, tid=-1)`: Returns the thread associated with a PID/TID.
 - `e_machine`: ELF machine architecture ID (`EM_*`) of the session.
diff --git a/tools/perf/builtin-script.c b/tools/perf/builtin-script.c
index ccf7e3fe8934..0936cf711e8c 100644
--- a/tools/perf/builtin-script.c
+++ b/tools/perf/builtin-script.c
@@ -4540,6 +4540,9 @@ int cmd_script(int argc, const char **argv)
 			setenv("PERF_SYMBOL_INLINE", symbol_conf.inline_name ? "1" : "0", 1);
 			setenv("PERF_SYMBOL_SHOW_KERNEL_PATH",
 			       symbol_conf.show_kernel_path ? "1" : "0", 1);
+			setenv("PERF_SYMBOL_DEMANGLE", symbol_conf.demangle ? "1" : "0", 1);
+			setenv("PERF_SYMBOL_DEMANGLE_KERNEL",
+			       symbol_conf.demangle_kernel ? "1" : "0", 1);
 
 			execvp(__argv[0], (char **)__argv);
 			{
diff --git a/tools/perf/python/perf.pyi b/tools/perf/python/perf.pyi
index ce75f8999fa7..c7f43deb84bf 100644
--- a/tools/perf/python/perf.pyi
+++ b/tools/perf/python/perf.pyi
@@ -490,7 +490,9 @@ class session:
         kallsyms: Optional[str] = None,
         symfs: Optional[str] = None,
         inline: bool = ...,
-        show_kernel_path: bool = ...
+        show_kernel_path: bool = ...,
+        demangle: bool = ...,
+        demangle_kernel: bool = ...
     ) -> None:
         """Initialize a perf session.
 
@@ -505,6 +507,12 @@ class session:
                 than [kernel.kallsyms]. Defaults to the
                 PERF_SYMBOL_SHOW_KERNEL_PATH environment variable set by
                 perf script, otherwise True.
+            demangle: Demangle user space symbol names. Defaults to the
+                PERF_SYMBOL_DEMANGLE environment variable set by perf script,
+                otherwise True.
+            demangle_kernel: Demangle kernel symbol names. Defaults to the
+                PERF_SYMBOL_DEMANGLE_KERNEL environment variable set by perf
+                script, otherwise False.
         """
         ...
     e_machine: int
diff --git a/tools/perf/util/python.c b/tools/perf/util/python.c
index 18a8468c0eb2..fe468a0f0aa4 100644
--- a/tools/perf/util/python.c
+++ b/tools/perf/util/python.c
@@ -4250,6 +4250,8 @@ struct pyrf_session {
 	char *symfs;
 	bool inline_name;
 	bool show_kernel_path;
+	bool demangle;
+	bool demangle_kernel;
 };
 
 struct pyrf_call_return {
@@ -4985,18 +4987,21 @@ static PyObject *pyrf_session__new(PyTypeObject *type, PyObject *args, PyObject
 	char *itrace_str = NULL;
 	char *vmlinux_str = NULL, *kallsyms_str = NULL, *symfs_str = NULL;
 	int inline_arg = -1, show_kernel_path_arg = -1;
+	int demangle_arg = -1, demangle_kernel_arg = -1;
 	static char *kwlist[] = { "data", "sample", "stat", "context_switch",
 				  "call_return", "itrace", "vmlinux", "kallsyms",
-				  "symfs", "inline", "show_kernel_path", NULL };
+				  "symfs", "inline", "show_kernel_path",
+				  "demangle", "demangle_kernel", NULL };
 	struct pyrf_session *psession;
 	struct perf_session *session;
 
-	if (!PyArg_ParseTupleAndKeywords(args, kwargs, "O!|OOOOzzzzpp", kwlist,
+	if (!PyArg_ParseTupleAndKeywords(args, kwargs, "O!|OOOOzzzzpppp", kwlist,
 					 &pyrf_data__type, &pdata,
 					 &sample, &stat, &context_switch,
 					 &call_return, &itrace_str,
 					 &vmlinux_str, &kallsyms_str, &symfs_str,
-					 &inline_arg, &show_kernel_path_arg))
+					 &inline_arg, &show_kernel_path_arg,
+					 &demangle_arg, &demangle_kernel_arg))
 		return NULL;
 
 	psession = PyObject_New(struct pyrf_session, type);
@@ -5020,6 +5025,8 @@ static PyObject *pyrf_session__new(PyTypeObject *type, PyObject *args, PyObject
 	psession->symfs = NULL;
 	psession->inline_name = false;
 	psession->show_kernel_path = true;
+	psession->demangle = true;
+	psession->demangle_kernel = false;
 	psession->pdata = NULL;
 	memset(&psession->itrace_opts, 0, sizeof(psession->itrace_opts));
 
@@ -5140,6 +5147,10 @@ static PyObject *pyrf_session__new(PyTypeObject *type, PyObject *args, PyObject
 		pyrf_getenv_bool("PERF_SYMBOL_INLINE", psession->inline_name);
 	psession->show_kernel_path = show_kernel_path_arg >= 0 ? show_kernel_path_arg :
 		pyrf_getenv_bool("PERF_SYMBOL_SHOW_KERNEL_PATH", psession->show_kernel_path);
+	psession->demangle = demangle_arg >= 0 ? demangle_arg :
+		pyrf_getenv_bool("PERF_SYMBOL_DEMANGLE", psession->demangle);
+	psession->demangle_kernel = demangle_kernel_arg >= 0 ? demangle_kernel_arg :
+		pyrf_getenv_bool("PERF_SYMBOL_DEMANGLE_KERNEL", psession->demangle_kernel);
 
 	if (pyrf_session__active) {
 		PyErr_SetString(PyExc_RuntimeError,
@@ -5153,6 +5164,8 @@ static PyObject *pyrf_session__new(PyTypeObject *type, PyObject *args, PyObject
 	symbol_conf.use_callchain = true;
 	symbol_conf.inline_name = psession->inline_name;
 	symbol_conf.show_kernel_path = psession->show_kernel_path;
+	symbol_conf.demangle = psession->demangle;
+	symbol_conf.demangle_kernel = psession->demangle_kernel;
 
 	/* Reading the header of a pipe may block, let other python threads run. */
 	pyrf_session__active = psession;
@@ -5225,6 +5238,8 @@ static PyObject *pyrf_session__find_thread_events(struct pyrf_session *psession)
 	symbol_conf.symfs = psession->symfs ?: "";
 	symbol_conf.inline_name = psession->inline_name;
 	symbol_conf.show_kernel_path = psession->show_kernel_path;
+	symbol_conf.demangle = psession->demangle;
+	symbol_conf.demangle_kernel = psession->demangle_kernel;
 
 	psession->callback_raised = false;
 	/* Callbacks that use python acquire the GIL, see pyrf_session_tool__sample(). */
-- 
2.53.0

