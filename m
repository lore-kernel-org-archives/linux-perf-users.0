Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742023;
	b=Q13ZtNCLzUw9dN4IcRg+FugovmeZe3GLDl9cguB6hkf1TKJqSHiZHLdoINa7xJ2vW14L
	 W0XLU0XqefEmRGS/2wI3ymvPm+5/peF51SNJZUmCUXnOKyhTK5nsLWmiPAKO1wIyD8RGn
	 OCalhNiJlRVBEv16IY+4FtwCDyK1mY5/CQgkYcFCKs5NayAOzvlEIWUv7J14opnFqapDZ
	 T9hGb6awWyqrnmRd5WV4Igo/Mr34v7gtfJsvyYlOBuIdzQ8S7f+d/ZecwPZJbXVQ3HlSC
	 wPSnx3ny8PiXotHJEPJz4qhwuzKX9311tRPjuiCS6bEa/Dkw9UXV1oK+q7ae5apVIsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742023;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bMAoNJ2zAzg4F03CygBs6bdU26poecGaoq6tdxaww+s=;
	b=MrKY3eFZP1xfmy7No2txysuj5WlsbakthPa+SYios3Ss0jXS47Hr6QKOtqrkOAVqhjAq
	 K8Hu4MEY0JDidz2g8gz8QwZIGlFHVTsoCC9T+CBPCZo4Hlnk0WWHDrCckLD5w1awxCd1U
	 weN7+BcH1URlQNEj0Q6N+K2LEfqvNQ/PHvYxlpFVqvAo9v8OYAIAehlGaX0Xp0/dqAHqq
	 1Rz3foGbeo9V3AjBSYixhwB3d0gDK49uqYAznIOG26pm9XvUrg5fSkA1eESQaQflpmuL/
	 SKB4TUrH/QNvojkxZVsnLncPSeNhcNoIwbJKQnggLuYUv0ghMRyu1Emg4u5nkDGg+2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=tOnnT98g;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F094606A339;
	Tue,  8 Dec 2026 15:00:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F094606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=tOnnT98g
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8F08Ac1304100;
	Tue, 8 Dec 2026 15:00:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=bMAoNJ2zAzg4F03Cy
	gBs6bdU26poecGaoq6tdxaww+s=; b=tOnnT98gClEmQmIDeqD7Q8uo5Wb3+ZMBk
	hLqwI64GS0r7JQZZe50Pl6rABM8ZAt6FlGADnUjuf0EUfttU7n9UzwMLRUeKmz68
	Mm5x1QK520Bv85mFzEAt56/IAGA6h6NyXs2JP6SQMZdZJHcunL0oLbsIpGBCZLum
	Hpq6gnHHqr8UTwAKO1EC5VRYMfBECInwgm8BAulvm2IIt7aCOSyCyFkzKdkVs5Lz
	p07fOt+7Qno0JBiu377GAppwz9belKhptAxzWCYmJhNz/XiPnEhwYm8vQPD+2642
	iJQCY9GeB+vz77BcYx14ZjEVKsTyiOmXOg7VtDBotC/b93HmSPtpA==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca436qb5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 15:00:14 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8EnMuK1512386;
	Tue, 8 Dec 2026 15:00:13 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jee28182y-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 15:00:13 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com [10.39.53.233])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8F0CLo31392278
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 15:00:12 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D9C7958060;
	Tue,  8 Dec 2026 15:00:11 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6DB4E58066;
	Tue,  8 Dec 2026 15:00:09 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 15:00:09 +0000 (GMT)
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
Subject: [PATCH v3 4/5] perf python: Honor perf script --show-kernel-path
Date: Tue,  8 Dec 2026 15:59:58 +0100
Message-ID: <20261208145953.3851265-11-jremus@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1MiBTYWx0ZWRfX6Cw0lHc5Yg6Z
 QvhoA1GS91SFrMKtKaprYjxckxztmaDZ3j30CyBqfA3pwfFHsjWgP84TXMYtYhXkmSYT+09CWyA
 /bv7EDk724wbxra/gJ++OtJ2mflGPTzx49nHgr+pcZUH38ZgKLEstuAkor09yjtuzZvExFDWU0l
 Q9j6yKiTM6nb+Lf0u4BIsXqsUSYIeufY1hwxAhpN9axJv4HBJXj8Rz0O6846C2iDOT09Q+Nn1f/
 k9IpgqFkRdP9w7IMoDdhlPeNyY6PD9TROkydoSzHKCxc459YqWH4uLK1bVGU4y/f0t8jKoMxRci
 cHBH8l6w5z48DNvyo5cv2WXf9InsFA2++JAUkmxm0i11sUmjvtp7PgpsWlBqDOLC6fH0FWoSZk9
 wV2Y1tXLG5cXK2dqNER0hQIJj72WP1pqtXtornff1j/X4YcyhF4SCCOfQsI/JZ+P5Bf0lrdpowO
 Ko7OHQi3rT+52je9Owg==
X-Proofpoint-GUID: 9CSNOiHSMcqz8fpanCuNDPG0reVwsfpy
X-Proofpoint-ORIG-GUID: H2XixLNXQ5hkUXZRmr7x98pChMQV7Vvb
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b181b7e cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=t8fwZzYMJi_5BY3Vl-4A:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1MiBTYWx0ZWRfX+AWi9td2aRWA
 LE86BvC02YboUk5W5QSb8O1WXMj9IGLObYaTtU/cI7IW1YQ1x1Y0EEjrJo7DydcR7CnTEkhfUWJ
 Aep2o25w7Lyn+AKizr47YdHZeplQqow=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080052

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

Notes (jremus):
    Changes in v3:
    - Update to changed pyrf_getenv_bool().
    
    Changes in v2:
    - gecko.py: Force kernel DSO resolution for module classification.
      (Sashiko AI)

 .../perf/Documentation/perf-script-python.txt | 10 +++++-----
 tools/perf/builtin-script.c                   |  2 ++
 tools/perf/python/gecko.py                    |  4 +++-
 tools/perf/python/perf.pyi                    |  5 +++++
 tools/perf/util/python.c                      | 20 ++++++++++++++-----
 5 files changed, 30 insertions(+), 11 deletions(-)

diff --git a/tools/perf/Documentation/perf-script-python.txt b/tools/perf/Documentation/perf-script-python.txt
index a1055a015e94..e7a919892bd1 100644
--- a/tools/perf/Documentation/perf-script-python.txt
+++ b/tools/perf/Documentation/perf-script-python.txt
@@ -19,10 +19,10 @@ trace data recorded by `perf record`.
 With the removal of embedded Python interpreter from `perf`, scripts
 are now run as standalone Python programs that import the `perf`
 module to access trace data. Symbol configuration options (`--vmlinux`,
-`--kallsyms`, `--symfs` and `--inline`/`--no-inline`), `--max-stack` and
-`--itrace` options passed to `perf script` are forwarded via `PERF_SYMBOL_*`,
-`PERF_MAX_STACK` and `PERF_ITRACE` environment variables to `perf.session`, and
-can also be passed directly to `perf.session`.
+`--kallsyms`, `--symfs`, `--inline`/`--no-inline` and `--show-kernel-path`),
+`--max-stack` and `--itrace` options passed to `perf script` are forwarded via
+`PERF_SYMBOL_*`, `PERF_MAX_STACK` and `PERF_ITRACE` environment variables to
+`perf.session`, and can also be passed directly to `perf.session`.
 Trace filtering command-line
 options (`-C`, `-c`, `--pid`, `--tid`, `--time`, `--dlfilter`, `--dlarg`) passed
 to `perf script` are not applied to standalone scripts.
@@ -119,7 +119,7 @@ perf.session
 
 Manages a trace session.
 
-- `__init__(data, sample=None, stat=None, context_switch=None, call_return=None, itrace=None, vmlinux=None, kallsyms=None, symfs=None, inline=False, max_stack=127)`: Creates a new session. `data` is a `perf.data` object. `sample` is a callback function called for each sample event. `vmlinux`, `kallsyms`, and `symfs` configure symbol resolution paths. `inline` resolves inlined functions in callchains, which are then flagged by `callchain_node.inlined`. `max_stack` limits the number of resolved callchain entries. When run by `perf script`, the defaults of `inline` and `max_stack` are the values of `--inline`/`--no-inline` and `--max-stack`.
+- `__init__(data, sample=None, stat=None, context_switch=None, call_return=None, itrace=None, vmlinux=None, kallsyms=None, symfs=None, inline=False, show_kernel_path=True, max_stack=127)`: Creates a new session. `data` is a `perf.data` object. `sample` is a callback function called for each sample event. `vmlinux`, `kallsyms`, and `symfs` configure symbol resolution paths. `inline` resolves inlined functions in callchains, which are then flagged by `callchain_node.inlined`. `show_kernel_path` reports the kernel DSO by its vmlinux path rather than `[kernel.kallsyms]`. `max_stack` limits the number of resolved callchain entries. When run by `perf script`, the defaults of `inline`, `show_kernel_path` and `max_stack` are the values of `--inline`/`--no-inline`, `--show-kernel-path` and `--max-stack`.
 - `process_events()`: Reads the trace data and calls the sample callback for each event.
 - `find_thread(pid, tid=-1)`: Returns the thread associated with a PID/TID.
 - `e_machine`: ELF machine architecture ID (`EM_*`) of the session.
diff --git a/tools/perf/builtin-script.c b/tools/perf/builtin-script.c
index 6993240a54b7..27145cd97f57 100644
--- a/tools/perf/builtin-script.c
+++ b/tools/perf/builtin-script.c
@@ -4539,6 +4539,8 @@ int cmd_script(int argc, const char **argv)
 			if (script_itrace_opts)
 				setenv("PERF_ITRACE", script_itrace_opts, 1);
 			setenv("PERF_SYMBOL_INLINE", symbol_conf.inline_name ? "1" : "0", 1);
+			setenv("PERF_SYMBOL_SHOW_KERNEL_PATH",
+			       symbol_conf.show_kernel_path ? "1" : "0", 1);
 			snprintf(max_stack_str, sizeof(max_stack_str), "%u", scripting_max_stack);
 			setenv("PERF_MAX_STACK", max_stack_str, 1);
 
diff --git a/tools/perf/python/gecko.py b/tools/perf/python/gecko.py
index 3427e0770156..3c505d516170 100755
--- a/tools/perf/python/gecko.py
+++ b/tools/perf/python/gecko.py
@@ -290,7 +290,9 @@ class GeckoCLI:
             sys.exit(1)
 
         try:
-            self.session = perf.session(perf.data(input_file), sample=self.process_event)
+            # Force kernel DSO resolution for module classification.
+            self.session = perf.session(perf.data(input_file), sample=self.process_event,
+                                        show_kernel_path=True)
         except (OSError, RuntimeError, ValueError) as e:
             print(f"Error opening session: {e}", file=sys.stderr)
             sys.exit(1)
diff --git a/tools/perf/python/perf.pyi b/tools/perf/python/perf.pyi
index bdfb2ed7324d..fff028b4ddad 100644
--- a/tools/perf/python/perf.pyi
+++ b/tools/perf/python/perf.pyi
@@ -490,6 +490,7 @@ class session:
         kallsyms: Optional[str] = None,
         symfs: Optional[str] = None,
         inline: bool = ...,
+        show_kernel_path: bool = ...,
         max_stack: int = ...
     ) -> None:
         """Initialize a perf session.
@@ -501,6 +502,10 @@ class session:
             inline: Resolve inlined functions in callchains. Defaults to the
                 PERF_SYMBOL_INLINE environment variable set by perf script,
                 otherwise False.
+            show_kernel_path: Report the kernel DSO by its vmlinux path rather
+                than [kernel.kallsyms]. Defaults to the
+                PERF_SYMBOL_SHOW_KERNEL_PATH environment variable set by
+                perf script, otherwise True.
             max_stack: Maximum number of callchain entries to resolve.
                 Defaults to the PERF_MAX_STACK environment variable set by
                 perf script, otherwise 127.
diff --git a/tools/perf/util/python.c b/tools/perf/util/python.c
index be7466051331..10694793bcc0 100644
--- a/tools/perf/util/python.c
+++ b/tools/perf/util/python.c
@@ -4256,6 +4256,7 @@ struct pyrf_session {
 	char *kallsyms_name;
 	char *symfs;
 	bool inline_name;
+	bool show_kernel_path;
 	int max_stack;
 };
 
@@ -5021,21 +5022,23 @@ static PyObject *pyrf_session__new(PyTypeObject *type, PyObject *args, PyObject
 	PyObject *call_return = NULL;
 	char *itrace_str = NULL;
 	char *vmlinux_str = NULL, *kallsyms_str = NULL, *symfs_str = NULL;
-	int inline_arg = -1, flag;
+	int inline_arg = -1, show_kernel_path_arg = -1, flag;
 	PyObject *max_stack_obj = NULL;
 	long max_stack_arg = -1;
 	static char *kwlist[] = { "data", "sample", "stat", "context_switch",
 				  "call_return", "itrace", "vmlinux", "kallsyms",
-				  "symfs", "inline", "max_stack", NULL };
+				  "symfs", "inline", "show_kernel_path",
+				  "max_stack", NULL };
 	struct pyrf_session *psession;
 	struct perf_session *session;
 
-	if (!PyArg_ParseTupleAndKeywords(args, kwargs, "O!|OOOOzzzzpO", kwlist,
+	if (!PyArg_ParseTupleAndKeywords(args, kwargs, "O!|OOOOzzzzppO", kwlist,
 					 &pyrf_data__type, &pdata,
 					 &sample, &stat, &context_switch,
 					 &call_return, &itrace_str,
 					 &vmlinux_str, &kallsyms_str, &symfs_str,
-					 &inline_arg, &max_stack_obj))
+					 &inline_arg, &show_kernel_path_arg,
+					 &max_stack_obj))
 		return NULL;
 
 	if (max_stack_obj) {
@@ -5071,6 +5074,7 @@ static PyObject *pyrf_session__new(PyTypeObject *type, PyObject *args, PyObject
 	psession->kallsyms_name = NULL;
 	psession->symfs = NULL;
 	psession->inline_name = false;
+	psession->show_kernel_path = true;
 	psession->max_stack = PERF_MAX_STACK_DEPTH;
 	psession->pdata = NULL;
 	memset(&psession->itrace_opts, 0, sizeof(psession->itrace_opts));
@@ -5193,6 +5197,11 @@ static PyObject *pyrf_session__new(PyTypeObject *type, PyObject *args, PyObject
 	if (flag < 0)
 		goto err_out;
 	psession->inline_name = flag;
+	flag = show_kernel_path_arg >= 0 ? show_kernel_path_arg :
+		pyrf_getenv_bool("PERF_SYMBOL_SHOW_KERNEL_PATH", psession->show_kernel_path);
+	if (flag < 0)
+		goto err_out;
+	psession->show_kernel_path = flag;
 
 	if (max_stack_arg >= 0)
 		psession->max_stack = max_stack_arg;
@@ -5217,8 +5226,8 @@ static PyObject *pyrf_session__new(PyTypeObject *type, PyObject *args, PyObject
 	symbol_conf.kallsyms_name = psession->kallsyms_name;
 	symbol_conf.symfs = psession->symfs ?: "";
 	symbol_conf.use_callchain = true;
-	symbol_conf.show_kernel_path = true;
 	symbol_conf.inline_name = psession->inline_name;
+	symbol_conf.show_kernel_path = psession->show_kernel_path;
 	pyrf_max_stack = psession->max_stack;
 
 	/* Reading the header of a pipe may block, let other python threads run. */
@@ -5291,6 +5300,7 @@ static PyObject *pyrf_session__find_thread_events(struct pyrf_session *psession)
 	symbol_conf.kallsyms_name = psession->kallsyms_name;
 	symbol_conf.symfs = psession->symfs ?: "";
 	symbol_conf.inline_name = psession->inline_name;
+	symbol_conf.show_kernel_path = psession->show_kernel_path;
 	pyrf_max_stack = psession->max_stack;
 
 	psession->callback_raised = false;
-- 
2.53.0

