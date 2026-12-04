Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401498;
	b=sQb/JRhy16vjmqL4bh87GaM97igwoGvaVaYbqyb23snoPR2/8w+4NirkGjWXS74CsoEP
	 fJxhFU9oE1EXucE4bZSP3EbfCzfutI7qBlFBK/DWjRlfkH/OEDgqh2bIymL92l6KCMVgm
	 jW1LVyXrCp3ApS+TD29rCL2aoVTQfBHva4SISxPnJc2hyifYHqO4jr/xr+AR4voxbzA+4
	 dcgtWrau7VEv/3rQxivWhEx+zqm/jGHeuBGrCKXN6WCNzclRKzwrQzEO153OaI+ciNkPP
	 vbaleMFavNV+W1IW1tgheCmNRGHcEcJmpleALFo0Sbt+/38yQMN4gf2bGuiWlnRNEkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401498;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=aDRmYIsM4ZsAiAnc/aURBFqUbA+L7F8o+5RGbF07zzg=;
	b=zJo+TCQQynVWo1mP7soW9wi2/sQZCt/0Bic3CFu1yQBuy2NbuanwABxWW+LVIG8JBlLv
	 XuwiUCp+uXosUjIJx+Lmr/CIIk77C4SmgRHsWf6RmqOAOr0Z/ONUsZPdQie5qQbtZwhI6
	 zkvzglZ5fN60ZsXy2JrEGlEmUksffjX3LcGJljvb0ZuBCtXYAI0q9K7iHMJqLXUQhvMSV
	 yGUDz8bYlE6u1y8j2Q6TxLmRIRdQrxb2/Rmb8xm/KzCRzAoDPH7KavRDqkcxSNQQXxUj0
	 S29fmYYJhnje9kuF4iJJ+62AiA8l7JDuAMOk/jCtCKwvXBuuA9bMr4UW2SzV1DM2gcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ksiVLy0L;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5CB6606A338;
	Fri,  4 Dec 2026 16:24:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5CB6606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ksiVLy0L
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EYkGo1102875;
	Fri, 4 Dec 2026 16:24:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=aDRmYIsM4ZsAiAnc/
	aURBFqUbA+L7F8o+5RGbF07zzg=; b=ksiVLy0LsKGyv1cs79ek3AxrFta5DCuW0
	+zo50oPIPEmYed8pJNwBSb5SA2qkQxGq7oQuG9XstQ/oDU2GUFcPCtfIbMUVemik
	lnNr45/4DPQSRIioTc5XaJyWeK0WDaqoZBdVvVnU8nUpWMIoFxLmkM6+fGiR4oHr
	Dv79wlVhR/7nmtbg9Hbym/i44GcnIfzscIbrQZm7cFJfTPELZpON+i9tyQ8NpMDA
	vCB6RiI9VkSrzI+bKgKVbcUQlldHIYQojOfxgHfmrjMXCr4FDSGuzUGIWfESjp26
	/BAvyuFZIqo5qqdbGJVZhHvcucDRj7w5fSWttEBvg8uVuF3CTrHTw==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqghtmrj-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 16:24:47 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EYLSv3669882;
	Fri, 4 Dec 2026 16:24:47 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jb2wa6tk1-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 16:24:47 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4GOjhf18350792
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 16:24:45 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7F6AD5805A;
	Fri,  4 Dec 2026 16:24:45 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 75CFA58052;
	Fri,  4 Dec 2026 16:24:43 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  4 Dec 2026 16:24:43 +0000 (GMT)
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
Subject: [PATCH 3/5] perf python: Honor perf script --show-kernel-path
Date: Fri,  4 Dec 2026 17:24:30 +0100
Message-ID: <20261204162426.4171717-10-jremus@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=eYyo7LEH c=1 sm=1 tr=0 ts=6b12e94f cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=KfizqyMblzikO7lfsxoA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA2NCBTYWx0ZWRfX9pgEsilrjIiH
 4lUglRit6KgVYwgiNcryAj9xUET3YSjey2pkYleHol/8FbWHFIt0DKcX8nVdGfE5hnsLC65pWRD
 M+0kkJr4zFNirpzqpRwson97OiAxOxE=
X-Proofpoint-ORIG-GUID: yW08tJR0efPHG0CACtz93u6r5fRjK-37
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA2NCBTYWx0ZWRfXxcEvBERF1duZ
 mylHWnh0TpK4mLBEQAXs/59HMwRjvfQYarPCa3WCZgfquFZiUdguazybtzj9M2FL47TDhGB/fYk
 2bmw3lpqCiw4PuaWpWrIeNYG+cE0yWjLLBvVTVFzIxdK69cy9RDdZ9iv2wPi6tBh2CQnekGrikr
 /vk4IMBBtPIdXwgoHO49TrJ2r2KoaEv9J6Agd5Fm1/cJcbPN9HOu6VhxLUb/vdZOfskL8mcsToj
 P7zjtGORL9PbMKLzNwMQDnc3hkBMdPLBNNqpj7+ywJnd8JonGIuVua/26j5vUO+LMn7hOJErPET
 ZEA1ViQbdsXWPFVvGrAk2uE9XCUkjTr7VehUS2OQ9nFbg5fluEeB0w1/rsGNKPTje1/Gc9SXn1S
 VQP9dsYPVKY8km20xHa2KCBZ3zrsqOmg5vp+K4KlNLT/nTe8DiSPJNdYX+UFha9IezMmYEkBrZk
 1ZPmzh4h8+yK2LPHDbA==
X-Proofpoint-GUID: 5yFvX8FlQq-XAmAmFqUAI4tyMhkxjGDJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040064

The perf.session binding forces symbol_conf.show_kernel_path to true,
so callchain_node.dso reports the kernel DSO by its vmlinux path.  perf
script defaults to false and reports it as [kernel.kallsyms].

Add a show_kernel_path keyword argument to perf.session.  When not
given, it defaults to the PERF_SYMBOL_SHOW_KERNEL_PATH environment
variable, which perf script sets from --show-kernel-path when running a
Python script.  Otherwise it defaults to true, as before.

Note that Python scripts run by perf script now see the kernel DSO as
[kernel.kallsyms] by default, as perf script does.  Use
--show-kernel-path to get the previous behavior.

Signed-off-by: Jens Remus <jremus@linux.ibm.com>
---
 tools/perf/Documentation/perf-script-python.txt | 10 +++++-----
 tools/perf/builtin-script.c                     |  2 ++
 tools/perf/python/perf.pyi                      |  7 ++++++-
 tools/perf/util/python.c                        | 15 ++++++++++-----
 4 files changed, 23 insertions(+), 11 deletions(-)

diff --git a/tools/perf/Documentation/perf-script-python.txt b/tools/perf/Documentation/perf-script-python.txt
index 10b124267f89..b4652a67b5bc 100644
--- a/tools/perf/Documentation/perf-script-python.txt
+++ b/tools/perf/Documentation/perf-script-python.txt
@@ -19,10 +19,10 @@ trace data recorded by `perf record`.
 With the removal of embedded Python interpreter from `perf`, scripts
 are now run as standalone Python programs that import the `perf`
 module to access trace data. Symbol configuration options (`--vmlinux`,
-`--kallsyms`, `--symfs` and `--inline`/`--no-inline`) and `--itrace` options
-passed to `perf script` are forwarded via `PERF_SYMBOL_*` and `PERF_ITRACE`
-environment variables to `perf.session`, and can also be passed directly to
-`perf.session`.
+`--kallsyms`, `--symfs`, `--inline`/`--no-inline` and `--show-kernel-path`)
+and `--itrace` options passed to `perf script` are forwarded via
+`PERF_SYMBOL_*` and `PERF_ITRACE` environment variables to `perf.session`,
+and can also be passed directly to `perf.session`.
 Trace filtering command-line
 options (`-C`, `-c`, `--pid`, `--tid`, `--time`, `--dlfilter`, `--dlarg`) passed
 to `perf script` are not applied to standalone scripts.
@@ -119,7 +119,7 @@ perf.session
 
 Manages a trace session.
 
-- `__init__(data, sample=None, stat=None, context_switch=None, call_return=None, itrace=None, vmlinux=None, kallsyms=None, symfs=None, inline=False)`: Creates a new session. `data` is a `perf.data` object. `sample` is a callback function called for each sample event. `vmlinux`, `kallsyms`, and `symfs` configure symbol resolution paths. `inline` resolves inlined functions in callchains, which are then flagged by `callchain_node.inlined`. When run by `perf script`, the default of `inline` is the value of `--inline`/`--no-inline`.
+- `__init__(data, sample=None, stat=None, context_switch=None, call_return=None, itrace=None, vmlinux=None, kallsyms=None, symfs=None, inline=False, show_kernel_path=True)`: Creates a new session. `data` is a `perf.data` object. `sample` is a callback function called for each sample event. `vmlinux`, `kallsyms`, and `symfs` configure symbol resolution paths. `inline` resolves inlined functions in callchains, which are then flagged by `callchain_node.inlined`. `show_kernel_path` reports the kernel DSO by its vmlinux path rather than `[kernel.kallsyms]`. When run by `perf script`, the defaults of `inline` and `show_kernel_path` are the values of `--inline`/`--no-inline` and `--show-kernel-path`.
 - `process_events()`: Reads the trace data and calls the sample callback for each event.
 - `find_thread(pid, tid=-1)`: Returns the thread associated with a PID/TID.
 - `e_machine`: ELF machine architecture ID (`EM_*`) of the session.
diff --git a/tools/perf/builtin-script.c b/tools/perf/builtin-script.c
index 2ab6b17f638e..ccf7e3fe8934 100644
--- a/tools/perf/builtin-script.c
+++ b/tools/perf/builtin-script.c
@@ -4538,6 +4538,8 @@ int cmd_script(int argc, const char **argv)
 			if (script_itrace_opts)
 				setenv("PERF_ITRACE", script_itrace_opts, 1);
 			setenv("PERF_SYMBOL_INLINE", symbol_conf.inline_name ? "1" : "0", 1);
+			setenv("PERF_SYMBOL_SHOW_KERNEL_PATH",
+			       symbol_conf.show_kernel_path ? "1" : "0", 1);
 
 			execvp(__argv[0], (char **)__argv);
 			{
diff --git a/tools/perf/python/perf.pyi b/tools/perf/python/perf.pyi
index 4fcbaf4694c9..ce75f8999fa7 100644
--- a/tools/perf/python/perf.pyi
+++ b/tools/perf/python/perf.pyi
@@ -489,7 +489,8 @@ class session:
         vmlinux: Optional[str] = None,
         kallsyms: Optional[str] = None,
         symfs: Optional[str] = None,
-        inline: bool = ...
+        inline: bool = ...,
+        show_kernel_path: bool = ...
     ) -> None:
         """Initialize a perf session.
 
@@ -500,6 +501,10 @@ class session:
             inline: Resolve inlined functions in callchains. Defaults to the
                 PERF_SYMBOL_INLINE environment variable set by perf script,
                 otherwise False.
+            show_kernel_path: Report the kernel DSO by its vmlinux path rather
+                than [kernel.kallsyms]. Defaults to the
+                PERF_SYMBOL_SHOW_KERNEL_PATH environment variable set by
+                perf script, otherwise True.
         """
         ...
     e_machine: int
diff --git a/tools/perf/util/python.c b/tools/perf/util/python.c
index b5426dfaee01..18a8468c0eb2 100644
--- a/tools/perf/util/python.c
+++ b/tools/perf/util/python.c
@@ -4249,6 +4249,7 @@ struct pyrf_session {
 	char *kallsyms_name;
 	char *symfs;
 	bool inline_name;
+	bool show_kernel_path;
 };
 
 struct pyrf_call_return {
@@ -4983,19 +4984,19 @@ static PyObject *pyrf_session__new(PyTypeObject *type, PyObject *args, PyObject
 	PyObject *call_return = NULL;
 	char *itrace_str = NULL;
 	char *vmlinux_str = NULL, *kallsyms_str = NULL, *symfs_str = NULL;
-	int inline_arg = -1;
+	int inline_arg = -1, show_kernel_path_arg = -1;
 	static char *kwlist[] = { "data", "sample", "stat", "context_switch",
 				  "call_return", "itrace", "vmlinux", "kallsyms",
-				  "symfs", "inline", NULL };
+				  "symfs", "inline", "show_kernel_path", NULL };
 	struct pyrf_session *psession;
 	struct perf_session *session;
 
-	if (!PyArg_ParseTupleAndKeywords(args, kwargs, "O!|OOOOzzzzp", kwlist,
+	if (!PyArg_ParseTupleAndKeywords(args, kwargs, "O!|OOOOzzzzpp", kwlist,
 					 &pyrf_data__type, &pdata,
 					 &sample, &stat, &context_switch,
 					 &call_return, &itrace_str,
 					 &vmlinux_str, &kallsyms_str, &symfs_str,
-					 &inline_arg))
+					 &inline_arg, &show_kernel_path_arg))
 		return NULL;
 
 	psession = PyObject_New(struct pyrf_session, type);
@@ -5018,6 +5019,7 @@ static PyObject *pyrf_session__new(PyTypeObject *type, PyObject *args, PyObject
 	psession->kallsyms_name = NULL;
 	psession->symfs = NULL;
 	psession->inline_name = false;
+	psession->show_kernel_path = true;
 	psession->pdata = NULL;
 	memset(&psession->itrace_opts, 0, sizeof(psession->itrace_opts));
 
@@ -5136,6 +5138,8 @@ static PyObject *pyrf_session__new(PyTypeObject *type, PyObject *args, PyObject
 	 */
 	psession->inline_name = inline_arg >= 0 ? inline_arg :
 		pyrf_getenv_bool("PERF_SYMBOL_INLINE", psession->inline_name);
+	psession->show_kernel_path = show_kernel_path_arg >= 0 ? show_kernel_path_arg :
+		pyrf_getenv_bool("PERF_SYMBOL_SHOW_KERNEL_PATH", psession->show_kernel_path);
 
 	if (pyrf_session__active) {
 		PyErr_SetString(PyExc_RuntimeError,
@@ -5147,8 +5151,8 @@ static PyObject *pyrf_session__new(PyTypeObject *type, PyObject *args, PyObject
 	symbol_conf.kallsyms_name = psession->kallsyms_name;
 	symbol_conf.symfs = psession->symfs ?: "";
 	symbol_conf.use_callchain = true;
-	symbol_conf.show_kernel_path = true;
 	symbol_conf.inline_name = psession->inline_name;
+	symbol_conf.show_kernel_path = psession->show_kernel_path;
 
 	/* Reading the header of a pipe may block, let other python threads run. */
 	pyrf_session__active = psession;
@@ -5220,6 +5224,7 @@ static PyObject *pyrf_session__find_thread_events(struct pyrf_session *psession)
 	symbol_conf.kallsyms_name = psession->kallsyms_name;
 	symbol_conf.symfs = psession->symfs ?: "";
 	symbol_conf.inline_name = psession->inline_name;
+	symbol_conf.show_kernel_path = psession->show_kernel_path;
 
 	psession->callback_raised = false;
 	/* Callbacks that use python acquire the GIL, see pyrf_session_tool__sample(). */
-- 
2.53.0

