Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659202;
	b=zIvXT+gU/cPB4K3PT8H2xjoUO55A4wo0l60ff5hUh6CGoH/g2v+qMEi3FeCImfG6KjnR
	 O45dEsPKk0Cn3KQ0o6OTZz1qHWQheJovYTpdTGNR03Ayn4tHm4EhdocYKQIABAycNDCPP
	 dxCyFRYxkf4XkKeeXvS2qSpnXVQ4QlSiZmhm/nIhP/UBdxDVyZuHR96H0mDaKeW1szVW/
	 wY55ptdQ+sUXeu143FQWrHIm3VBUamie9n7X9ViPcuBpPXTxdWucXER+65GcXwt5C1UQY
	 ioFChueyJgDtTGeVSyQGd7us5+ZB5uexDN902EQ+5HllDooSClMsBQtIfIvx9vD/hnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659202;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=b6j19Cfb2jCkSNu5HYXqKQgErUycnGCqN62drzQjYBE=;
	b=n0rAbLJjQ7dt2cNs/hMxHzLjKog0hyEnVXfwQLAsKpPnJJ1zjlvHtlFZp/giraxy73q6
	 rle0DSHh/8WqOOMbJbuD4AJBXGzvnRe3FKp9VGTw+Zjne4uaN9Bad4Wf2NXclf4dL2oxK
	 8EaDib+pw/yVUr6MU2BzDMa6L1EA+U6lSXVq0mxTHq8EkAuu9IeV8XmyjE1lhnuM1YxVC
	 NhMXpWlMXoJ/jawzH0ZeErmHlU3FyXm7us9ZDIcDb1TgrPhRlnH7376fkcSdDpSftxp3a
	 Dee/7PR1KgwOooXKXGseOKAWYizjguqAqexvU04/605HoBxSFb9/ZihMGN3Ru0DLKEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=KFad+vLC;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D68F9606A33A;
	Mon,  7 Dec 2026 16:00:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D68F9606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=KFad+vLC
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7FUQlj2671916;
	Mon, 7 Dec 2026 15:59:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=b6j19Cfb2jCkSNu5H
	YXqKQgErUycnGCqN62drzQjYBE=; b=KFad+vLCDZQtiVgHAjuCCFyA6MxbXLR7/
	Kxdh2G9iwH1ogufTtMNeOWPWP9VH2C2DvHmGm3GqURfxaG8NvtvzfFnaFflgk1lS
	yCa60QYmpIiKegsCCXnOq6bMZOiRMaSM+kWtpe2hQ8rc3HC++UXAd8n3+wUXo/9C
	d6fQEuTl/GX0/dI3sGIPJrZEFYhRe2ylFq3evSsk5TwObwP++LVCDS1P8qO5d5Nz
	nNgBebC37b+LGsJK6X/jbq4MMRdqeEgohQ63S3G0qQ9XIyobZoOwaabcyAtaie0w
	dQ7KbLWoJyHdIHGlfB/1AlNqV/NFjNQjfnKELlCODJIuoyFV1dfVg==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca431qum-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:59:53 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7FYOKF4139951;
	Mon, 7 Dec 2026 15:59:52 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwxk5wp0-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:59:52 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7FxpNP29033016
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 15:59:51 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 173B65806A;
	Mon,  7 Dec 2026 15:59:51 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9F9CB58066;
	Mon,  7 Dec 2026 15:59:48 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 15:59:48 +0000 (GMT)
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
Subject: [PATCH v2 4/5] perf python: Honor perf script --demangle and --demangle-kernel
Date: Mon,  7 Dec 2026 16:59:31 +0100
Message-ID: <20261207155926.2451656-11-jremus@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207155926.2451656-7-jremus@linux.ibm.com>
References: <20261207155926.2451656-7-jremus@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfX+pSMknlYQxoe
 /gAOrDboQ6C5VIkXuVmWSi8j7dWuqAHFndj79WpgAIJCe0u0Hget9LQrKDANuTEm4hdLuoPk7Uz
 I+RqSRT6+3dnhHRV0NBjtXvf1+phBaKyf82ww9Mkn5AFJgGy5KFP0QEJBW6gFTXsgggWiSjnNYI
 FmVZqgPdjFT3E2Os5mR84lby+BHaevsLt+W6bgU8ZnBYssAmE0TTrbjk8Hkxb9D2REL806CXTmQ
 8P7gEagkC3t3V2UhM6LpgO3y4FNrjbORo5wr03Y7ywBaxXdxtZzT9aa2YAHqnaeWTz8RofczFJB
 zKNhRrOW3BbbEbQpzv0zIjIB4QI64AqM06WXaV5/c0n6gxX7GImla8/QAJ/UI3nYYZxmULv4/c5
 KurxVNmLyF+jGGYFUI6VMT2w1jJYctsfnSxfyObbkMoIcSgjOD2uSfUn38Bg2zMYOQU+4bqx/S0
 LMrEdgFvAaD3oUMVhhA==
X-Proofpoint-GUID: yu5hMa-DWnpQlPXRQ0RVB3n2PO9bZutl
X-Proofpoint-ORIG-GUID: c92F3dWc7Wczg9_ttjjGd3D4PzSTTnMR
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b16d7f9 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=kA8pkMHsBQYHp1q2XVMA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfX2J+fDK2/bjnJ
 rTkV038kJSNB19xmS611kh7Ct0Ok7caKhQGf0LPOtXunnfdbY9Sb6i7jj5PKOL1gJwXXUrNMVzC
 yDg1ZNayXGMPHA7bSxo2b8BQBrwyzws=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070051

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
index 000086f3d20d..13bc6df58286 100644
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
index acbe6d6868d5..78704946a03c 100644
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
@@ -4986,18 +4988,21 @@ static PyObject *pyrf_session__new(PyTypeObject *type, PyObject *args, PyObject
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
@@ -5021,6 +5026,8 @@ static PyObject *pyrf_session__new(PyTypeObject *type, PyObject *args, PyObject
 	psession->symfs = NULL;
 	psession->inline_name = false;
 	psession->show_kernel_path = true;
+	psession->demangle = true;
+	psession->demangle_kernel = false;
 	psession->pdata = NULL;
 	memset(&psession->itrace_opts, 0, sizeof(psession->itrace_opts));
 
@@ -5141,6 +5148,10 @@ static PyObject *pyrf_session__new(PyTypeObject *type, PyObject *args, PyObject
 		pyrf_getenv_bool("PERF_SYMBOL_INLINE", psession->inline_name);
 	psession->show_kernel_path = show_kernel_path_arg >= 0 ? show_kernel_path_arg :
 		pyrf_getenv_bool("PERF_SYMBOL_SHOW_KERNEL_PATH", psession->show_kernel_path);
+	psession->demangle = demangle_arg >= 0 ? demangle_arg :
+		pyrf_getenv_bool("PERF_SYMBOL_DEMANGLE", psession->demangle);
+	psession->demangle_kernel = demangle_kernel_arg >= 0 ? demangle_kernel_arg :
+		pyrf_getenv_bool("PERF_SYMBOL_DEMANGLE_KERNEL", psession->demangle_kernel);
 
 	if (pyrf_session__active) {
 		PyErr_SetString(PyExc_RuntimeError,
@@ -5154,6 +5165,8 @@ static PyObject *pyrf_session__new(PyTypeObject *type, PyObject *args, PyObject
 	symbol_conf.use_callchain = true;
 	symbol_conf.inline_name = psession->inline_name;
 	symbol_conf.show_kernel_path = psession->show_kernel_path;
+	symbol_conf.demangle = psession->demangle;
+	symbol_conf.demangle_kernel = psession->demangle_kernel;
 
 	/* Reading the header of a pipe may block, let other python threads run. */
 	pyrf_session__active = psession;
@@ -5226,6 +5239,8 @@ static PyObject *pyrf_session__find_thread_events(struct pyrf_session *psession)
 	symbol_conf.symfs = psession->symfs ?: "";
 	symbol_conf.inline_name = psession->inline_name;
 	symbol_conf.show_kernel_path = psession->show_kernel_path;
+	symbol_conf.demangle = psession->demangle;
+	symbol_conf.demangle_kernel = psession->demangle_kernel;
 
 	psession->callback_raised = false;
 	/* Callbacks that use python acquire the GIL, see pyrf_session_tool__sample(). */
-- 
2.53.0

