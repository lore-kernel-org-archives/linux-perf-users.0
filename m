Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659200;
	b=ZusXDh5BTo0P1It2dTDbEYkDrtKxtk3CNyoeXKaMHWFwmHhG3vtPXf2bLpdO+TZqohF6
	 RV/Gb5emNtSQd72rKD6ClugifUqhBM71Kas47RzpyXyLqPLfyCmboHa/Hqm/J95sxlGPF
	 yBD7TSxU1c46YfWkDX8/th915CKqOLjfIu138odIxmatlUCNbWDR3d+rboYNNLx+avJN2
	 7TCOdGpD2vcRGUqlJJnzUb84np346DWUX4gIxlP+ZeFbD1tctYGJFVp1e7WV9J63daveB
	 kzce0ycvhSFM0u+OBhKsD+6XphHCO9+NmEcaml7sSKNPWzo+woPaHzgEayIzqG2RV5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659200;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AXfLzGjoD2F4WTAKs1tLFYYMukCgCJjG9mvRPirOHOY=;
	b=WSKkFBGYthlovNguJSLWxLC0A/bJykYwZe8mdxmbDHN4QEybeDs+xKB1D8wWsAVqw5HW
	 AljtlxDLYXur/Hi8UgXEG8NxPQ0ATIAaK0U/6SDq8LXP9NPoAtwUWaJNMOi9cIgBH8Xvw
	 Jcc4aKvh+emGiGosUfrRQnFC3nZ+9AEtYXIcWc9Q1h6RwR+5yd07JPeXKMsbg2JXb7kQc
	 3w/hvtT9m2VKAaZit1sOlfil/czSDJAOukhciSsT7dX6hX9ABSiD4BT44LUlxXWheiJ3L
	 gphKEMUlrqaeLXgfBzU/I+gUI4UozPMFv9G+eY/3Rcok1mBT06QrmmMaFy+hGFxenNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=JfUxcSAM;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 930A6606A690;
	Mon,  7 Dec 2026 15:59:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 930A6606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=JfUxcSAM
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7FUZkv2520123;
	Mon, 7 Dec 2026 15:59:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=AXfLzGjoD2F4WTAKs
	1tLFYYMukCgCJjG9mvRPirOHOY=; b=JfUxcSAMxgT1UPkNtNZod0SFTWoeRWs+R
	mXBiBBBe9xapz+uGpnGiaSvzlfGub3pQ1G53Jp7V1fZ8bxK+0XwROtv8m3fcF/5Y
	SVTGwCyUSr6WDk9YZperTLv8OPexGLNmchr/TrExQI5SaGPUXmbZHDG9B8ydKY+l
	WLyHgmq+ElvMnL8Md+MSiI3OXtxHAb2N5zngIKMXOEzRoIhEfYFG/PpQWNl0DoMh
	4Vep+l2cCiWUUjkQ5jp78tCUdDGoQhdR/vfp4q19WUhDXfwMOPt3puAz4sDxSo6N
	4m8pcsMMVppG11K9kU9yRhhdpYclSrNpcZM4zhRUHdRohUeV+ewDw==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jc92c9p0w-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:59:50 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7FZ2kC2740234;
	Mon, 7 Dec 2026 15:59:49 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcymxnmnb-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:59:49 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7FxmiU30736782
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 15:59:48 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 512645806A;
	Mon,  7 Dec 2026 15:59:48 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D824858059;
	Mon,  7 Dec 2026 15:59:45 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 15:59:45 +0000 (GMT)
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
Subject: [PATCH v2 3/5] perf python: Honor perf script --show-kernel-path
Date: Mon,  7 Dec 2026 16:59:30 +0100
Message-ID: <20261207155926.2451656-10-jremus@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=eYao7LEH c=1 sm=1 tr=0 ts=6b16d7f6 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=t8fwZzYMJi_5BY3Vl-4A:9
X-Proofpoint-ORIG-GUID: j8gLl7w_yKNDTnDIjwnbq17hKl41gwLb
X-Proofpoint-GUID: WUheZxBZjR0FainQTO-znQ9GJswV2iW9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfX/gkB1WuMF1hx
 cUiWwh5owqvI5oDooqKWp4aCIMR1oEft7SEwk0Uxh6LRjVNGzpIItVaZZzMNTIhTk/Mrm5GgvDh
 lkFYMkkJievCageMuMCi/5iOL1EDUPo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfX1m9cC97Axeun
 ZO7kEpt4w8Tzx6FX8qyyzpKbB0lqt8t4jBpRZ/Fm/8XQ8c4UA5A/lWUhveiZm6oiStK0UOKrGsE
 lr2Obj0p3MzGJz1M5XUfzIl4egPWlLPXEGpHsZIAuDj+nWL2H/EnSTLx6z+KmQlSvUa/CxZKbA2
 ihJygRqeOs2wlfkjalnVWl9RqjksnMRxLD7uZ5UhkQZ2xN5JwXALwMgKG5cx7PwF6IU6OEuMoTj
 sZcXdqSKUVhvtp/clCaTzKYlmf8540Pg3DwSIvbl8wrjXYbrfunW2Aobp4R/J0MNbd1zASjFOi9
 NDtylrqBGQTil7QUfpL6FfK6K7BsJqKbfYM/ZFGJ3351AbwVtWEfaSX98V3DkpXZBx8P9i5h+DW
 n/tPTjeO/iKdz514yUGAAApFmQ+e8wCgnW/brcb7K2r+pVTGppOnRlPHPPJ0xlipPoKpQwMiSPR
 OlpK+/gcBRFoNBTfLuA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 adultscore=0
 clxscore=1015 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070051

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
    Changes in v2:
    - gecko.py: Force kernel DSO resolution for module classification.
      (Sashiko AI)

 tools/perf/Documentation/perf-script-python.txt | 10 +++++-----
 tools/perf/builtin-script.c                     |  2 ++
 tools/perf/python/gecko.py                      |  4 +++-
 tools/perf/python/perf.pyi                      |  7 ++++++-
 tools/perf/util/python.c                        | 15 ++++++++++-----
 5 files changed, 26 insertions(+), 12 deletions(-)

diff --git a/tools/perf/Documentation/perf-script-python.txt b/tools/perf/Documentation/perf-script-python.txt
index ba89d07cb9d9..000086f3d20d 100644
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
index f28d565f2444..acbe6d6868d5 100644
--- a/tools/perf/util/python.c
+++ b/tools/perf/util/python.c
@@ -4249,6 +4249,7 @@ struct pyrf_session {
 	char *kallsyms_name;
 	char *symfs;
 	bool inline_name;
+	bool show_kernel_path;
 };
 
 struct pyrf_call_return {
@@ -4984,19 +4985,19 @@ static PyObject *pyrf_session__new(PyTypeObject *type, PyObject *args, PyObject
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
@@ -5019,6 +5020,7 @@ static PyObject *pyrf_session__new(PyTypeObject *type, PyObject *args, PyObject
 	psession->kallsyms_name = NULL;
 	psession->symfs = NULL;
 	psession->inline_name = false;
+	psession->show_kernel_path = true;
 	psession->pdata = NULL;
 	memset(&psession->itrace_opts, 0, sizeof(psession->itrace_opts));
 
@@ -5137,6 +5139,8 @@ static PyObject *pyrf_session__new(PyTypeObject *type, PyObject *args, PyObject
 	 */
 	psession->inline_name = inline_arg >= 0 ? inline_arg :
 		pyrf_getenv_bool("PERF_SYMBOL_INLINE", psession->inline_name);
+	psession->show_kernel_path = show_kernel_path_arg >= 0 ? show_kernel_path_arg :
+		pyrf_getenv_bool("PERF_SYMBOL_SHOW_KERNEL_PATH", psession->show_kernel_path);
 
 	if (pyrf_session__active) {
 		PyErr_SetString(PyExc_RuntimeError,
@@ -5148,8 +5152,8 @@ static PyObject *pyrf_session__new(PyTypeObject *type, PyObject *args, PyObject
 	symbol_conf.kallsyms_name = psession->kallsyms_name;
 	symbol_conf.symfs = psession->symfs ?: "";
 	symbol_conf.use_callchain = true;
-	symbol_conf.show_kernel_path = true;
 	symbol_conf.inline_name = psession->inline_name;
+	symbol_conf.show_kernel_path = psession->show_kernel_path;
 
 	/* Reading the header of a pipe may block, let other python threads run. */
 	pyrf_session__active = psession;
@@ -5221,6 +5225,7 @@ static PyObject *pyrf_session__find_thread_events(struct pyrf_session *psession)
 	symbol_conf.kallsyms_name = psession->kallsyms_name;
 	symbol_conf.symfs = psession->symfs ?: "";
 	symbol_conf.inline_name = psession->inline_name;
+	symbol_conf.show_kernel_path = psession->show_kernel_path;
 
 	psession->callback_raised = false;
 	/* Callbacks that use python acquire the GIL, see pyrf_session_tool__sample(). */
-- 
2.53.0

