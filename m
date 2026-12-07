Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659196;
	b=Dsx6CqFh4+hcYNKdijtHemXHwsveIkA49JuibZfyNVvA/lRk4BdMFNiXowIX4NkuMdBS
	 WQvFYSsE2BZcinxdxckOwS9yV+Vd5SaTomFC4wLtelum9FoeSxROMjk1jzTQY3WfgwLxt
	 Fc8MRBsC6tTdqBU3io+IxnDxCVoFspo1sAMeceXmOvDx476+BnUhn/eFM2Jb97DnT23l0
	 +ixBBX+xtqCCEITsE4TpZ+aG58qUSc7f3bykw9wfCwPnrKqyhdGOQBZVKRXefH5UObAG9
	 0EUD0CFyIA0RCHxVWeCx2m77CrCh+G7kBs9Doth24NOi+Vfs+XK8BFewQX8IvZ8nIEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659196;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=oUJXjzSrJ4949TzyyfPe48evjuQSdZCeEa/5N9yV5UI=;
	b=XJRUBEXfJBmyYOPKT/kl2SAhhspVy95C2ZCSYge8ZTufu6wNSZUSF6M12UanXbFyDKY5
	 7FCqWKcwec+WytaE8BPesZRWflOzk2/YzYKgaes/CEbv2Eq6IeOSXTQEuV3HldxQNRMPL
	 mX8MnWcxQsft+ONjC7K/hhaeoENXGWsYMFITb8gP0bPXaGaYm+OZcFDt/gJHXeuW5hyFL
	 VQSppjlRC3zDgG2rXPBmd609Z5Q++kvINKL4eslhfEPBmZJWQg39VtqhkpbYu0SPhrsUr
	 is0vXSn9uQkp9czYwPCvVLcmaONzxj8lSt/GlOn7NiZa+NSgrXE2XqeXUnkq8QACsJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=NdTURLKn;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E232606A31D;
	Mon,  7 Dec 2026 15:59:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E232606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=NdTURLKn
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7FUvhi1256071;
	Mon, 7 Dec 2026 15:59:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=oUJXjzSrJ4949Tzyy
	fPe48evjuQSdZCeEa/5N9yV5UI=; b=NdTURLKnLZTx3ctF4tlw/0hbAjGGM9LhD
	pihoRIMxwuYmm3htI355167CVh51ZQvML7llW+aYUYoZ5oyXawcG7ZEt+IkKnWmK
	SoiY+epEfOIyBctIh19kq1YVF4D6iU2Vb7s2LVaKKvXZz18vC3Byg/umdleT8X3K
	NgBzlRCcj2/gztehjM0n6NhOEKic0HkLSLJhXUYxV2ft4pTd22YWkh5YQ4bijj+c
	0kCnCm53aVmKMF7d3PosFrWKzeqezbzelKdtVl0EkqaywL/AcX3rK4YFkQzxT+gZ
	mmpcOAh7jQ5gzBnFXcR5GCHmMfhNckI8LqdMp0KfcENS3NCNnPkHw==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7ett7-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:59:44 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7FYJDk1982956;
	Mon, 7 Dec 2026 15:59:44 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwavp01q-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:59:44 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7FxgCk8848310
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 15:59:42 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C31E358063;
	Mon,  7 Dec 2026 15:59:42 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5588E58059;
	Mon,  7 Dec 2026 15:59:40 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 15:59:40 +0000 (GMT)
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
Subject: [PATCH v2 1/5] perf python: Support inlined frames in callchains
Date: Mon,  7 Dec 2026 16:59:28 +0100
Message-ID: <20261207155926.2451656-8-jremus@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1MyBTYWx0ZWRfXyq/DBtdj8Rxf
 295RAKqZfM2F3GjcvlQxJFKe9ci3gH7LdDex8xsivB3I4tz1nLmE0ixAU78Dp15UdE0PueK+9jg
 Ne3yM5HfwcQl6sceiOWE+SaBNxTd/n/HlGsjq7UnKEo3rL9a9V4ZtlpnmEPIfjjmEJsIsr0UDFQ
 Fkr9vABF3X0dapmijLl6dg+kc3WR81BN3pO4U0N3minRIibyxALItOB+yPLNixBx+aGJ07eoCkC
 vmqsZYDBqLEnNArnyf0fKT6l0Ww06sdpLviU3ZZR/tL57I6o0D5kVLTfKlSplVgf1nCDOy6KTqo
 00ReLL4LaUSEVOgSfmVvocykqH4C2AqU1X7FfYVatKf4jv12vX8tNuzsnpCNsKJzd8ndzm1EB6S
 qNmiFIfaiXgI35xdc9+qLvi4/78/ZA1mObJ4aBY1w1zSZM7NIAooRCrUDmcf/jKEAGMS1f3qPQa
 S1c+rLmJuHtKDHn74/A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1MyBTYWx0ZWRfX7hEn+jFNrT7m
 s/TXaSO6rDYCpouCFkLV6y+lOCG88Jasx1YBp3zBnhbwo1A26qgADOLCmSwkjBgmxwIBmzjfcKu
 yS0JT5Qg30n41df7EXW1bAiDV571KIo=
X-Proofpoint-GUID: zUR7M-GtwKeHr9Q4vkIAdBKvKDk90FsD
X-Proofpoint-ORIG-GUID: p6wVQWREsp4z48iClSsOJGOKVgoTbNp9
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b16d7f0 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=4vtWy-nXjkmq-7a2TgkA:9
 a=L03L2QfmqWoA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070053

The perf.session binding forces symbol_conf.inline_name to false, so
callchains never contain inlined frames, unlike perf script, which
resolves them by default and offers --no-inline to disable it.

Add an inline keyword argument to perf.session.  When not given, it
defaults to the PERF_SYMBOL_INLINE environment variable, which perf
script sets from --inline/--no-inline when running a Python script,
like it already does for --vmlinux, --kallsyms, --symfs and --itrace.
Otherwise it defaults to false, as before.

Add the inlined flag to perf.callchain_node, so that scripts can tell
inlined frames from the frame of the function they are inlined into.

This enables perf script -s <script-file> using a Python script to
generate output identical to perf script.

Note that Python scripts run by perf script now resolve inlined frames
by default, as perf script does.  Use --no-inline to disable it.

Pass inline=False in net_dropmonitor.py, since it reports drops per
function and pairs a symbol name with an offset from the symbol start,
which would be inconsistent for inlined frames.

Parse the PERF_SYMBOL_* boolean environment variables with
perf_config_bool(), so that values such as "false", "no" and "off"
are honored.

Signed-off-by: Jens Remus <jremus@linux.ibm.com>
---

Notes (jremus):
    Changes in v2:
    - net_dropmonitor.py: Do not resolve inlined frames. (Sashiko AI)
    - perf-script-python.txt: Document 'inlined' and 'sym_offset'. (Sashiko
      AI)
    - pyrf_getenv_bool(): Use perf_config_bool() to handle 0/1, false/true,
      no/yes, and off/on. (Sashiko AI)

 .../perf/Documentation/perf-script-python.txt | 11 +++---
 tools/perf/builtin-script.c                   |  1 +
 tools/perf/python/net_dropmonitor.py          |  3 +-
 tools/perf/python/perf.pyi                    |  7 +++-
 tools/perf/util/python.c                      | 39 +++++++++++++++++--
 5 files changed, 50 insertions(+), 11 deletions(-)

diff --git a/tools/perf/Documentation/perf-script-python.txt b/tools/perf/Documentation/perf-script-python.txt
index cbf50b3e5f06..ba89d07cb9d9 100644
--- a/tools/perf/Documentation/perf-script-python.txt
+++ b/tools/perf/Documentation/perf-script-python.txt
@@ -19,9 +19,10 @@ trace data recorded by `perf record`.
 With the removal of embedded Python interpreter from `perf`, scripts
 are now run as standalone Python programs that import the `perf`
 module to access trace data. Symbol configuration options (`--vmlinux`,
-`--kallsyms`, and `--symfs`) and `--itrace` options passed to `perf script`
-are forwarded via `PERF_SYMBOL_*` and `PERF_ITRACE` environment variables
-to `perf.session`, and can also be passed directly to `perf.session`.
+`--kallsyms`, `--symfs` and `--inline`/`--no-inline`) and `--itrace` options
+passed to `perf script` are forwarded via `PERF_SYMBOL_*` and `PERF_ITRACE`
+environment variables to `perf.session`, and can also be passed directly to
+`perf.session`.
 Trace filtering command-line
 options (`-C`, `-c`, `--pid`, `--tid`, `--time`, `--dlfilter`, `--dlarg`) passed
 to `perf script` are not applied to standalone scripts.
@@ -118,7 +119,7 @@ perf.session
 
 Manages a trace session.
 
-- `__init__(data, sample=None, stat=None, context_switch=None, call_return=None, itrace=None, vmlinux=None, kallsyms=None, symfs=None)`: Creates a new session. `data` is a `perf.data` object. `sample` is a callback function called for each sample event. `vmlinux`, `kallsyms`, and `symfs` configure symbol resolution paths.
+- `__init__(data, sample=None, stat=None, context_switch=None, call_return=None, itrace=None, vmlinux=None, kallsyms=None, symfs=None, inline=False)`: Creates a new session. `data` is a `perf.data` object. `sample` is a callback function called for each sample event. `vmlinux`, `kallsyms`, and `symfs` configure symbol resolution paths. `inline` resolves inlined functions in callchains, which are then flagged by `callchain_node.inlined`. When run by `perf script`, the default of `inline` is the value of `--inline`/`--no-inline`.
 - `process_events()`: Reads the trace data and calls the sample callback for each event.
 - `find_thread(pid, tid=-1)`: Returns the thread associated with a PID/TID.
 - `e_machine`: ELF machine architecture ID (`EM_*`) of the session.
@@ -162,7 +163,7 @@ Passed to the `sample` callback function in `perf.session` (or returned by `evli
 - `flags`: Raw sample flags (`PERF_IP_FLAG_*`).
 - `transaction`: Transaction abort/status code.
 - `brstack`: Sequence of branch stack entries (`from_ip`, `to_ip`, `mispred`, `predicted`, `in_tx`, `abort`, `cycles`, `type`), or `None`.
-- `callchain`: Sequence of callchain nodes (`ip`, `symbol`, `dso`), or `None`.
+- `callchain`: Sequence of callchain nodes (`ip`, `symbol`, `dso`, `sym_offset`, `inlined`), or `None`.
 - `srccode(addr=sample_ip)`: Returns a `(filename, line_number, srcline)` tuple for `addr` (defaults to `sample_ip`), or `None`.
 - `insn()`: Returns the raw instruction `bytes` for the sample, or `None`.
 - Dynamic tracepoint fields: For tracepoint events (`PERF_TYPE_TRACEPOINT`), tracepoint format fields can be accessed directly as attributes on the sample object (e.g. `sample.prev_pid`, `sample.id`, `sample.common_flags`).
diff --git a/tools/perf/builtin-script.c b/tools/perf/builtin-script.c
index b6691ebb1b4e..2ab6b17f638e 100644
--- a/tools/perf/builtin-script.c
+++ b/tools/perf/builtin-script.c
@@ -4537,6 +4537,7 @@ int cmd_script(int argc, const char **argv)
 				setenv("PERF_SYMBOL_SYMFS", symbol_conf.symfs, 1);
 			if (script_itrace_opts)
 				setenv("PERF_ITRACE", script_itrace_opts, 1);
+			setenv("PERF_SYMBOL_INLINE", symbol_conf.inline_name ? "1" : "0", 1);
 
 			execvp(__argv[0], (char **)__argv);
 			{
diff --git a/tools/perf/python/net_dropmonitor.py b/tools/perf/python/net_dropmonitor.py
index fff637b5c7e9..ed48980ca032 100755
--- a/tools/perf/python/net_dropmonitor.py
+++ b/tools/perf/python/net_dropmonitor.py
@@ -159,8 +159,9 @@ if __name__ == "__main__":
     session = None
 
     try:
+        # Drops are reported per function, do not resolve inlined frames.
         session = perf.session(perf.data(args.input), sample=monitor.process_event,
-                               kallsyms=args.kallsyms)
+                               kallsyms=args.kallsyms, inline=False)
         session.process_events()
     except KeyboardInterrupt:
         print("\nStopping trace...")
diff --git a/tools/perf/python/perf.pyi b/tools/perf/python/perf.pyi
index 087da00728fd..4fcbaf4694c9 100644
--- a/tools/perf/python/perf.pyi
+++ b/tools/perf/python/perf.pyi
@@ -353,6 +353,7 @@ class callchain_node:
     symbol: str
     dso: str
     sym_offset: Optional[int]
+    inlined: bool
 
 class callchain:
     """Sequence of callchain frames."""
@@ -487,7 +488,8 @@ class session:
         itrace: Optional[str] = None,
         vmlinux: Optional[str] = None,
         kallsyms: Optional[str] = None,
-        symfs: Optional[str] = None
+        symfs: Optional[str] = None,
+        inline: bool = ...
     ) -> None:
         """Initialize a perf session.
 
@@ -495,6 +497,9 @@ class session:
             data: The perf data file to read.
             sample: Callback for sample events.
             stat: Callback for stat events.
+            inline: Resolve inlined functions in callchains. Defaults to the
+                PERF_SYMBOL_INLINE environment variable set by perf script,
+                otherwise False.
         """
         ...
     e_machine: int
diff --git a/tools/perf/util/python.c b/tools/perf/util/python.c
index 60dbe2dad5eb..f28d565f2444 100644
--- a/tools/perf/util/python.c
+++ b/tools/perf/util/python.c
@@ -994,11 +994,18 @@ static PyObject *pyrf_callchain_node__get_sym_offset(struct pyrf_callchain_node
 	return PyLong_FromUnsignedLongLong(addr - pnode->sym->start);
 }
 
+static PyObject *pyrf_callchain_node__get_inlined(struct pyrf_callchain_node *pnode,
+						  void *closure __maybe_unused)
+{
+	return PyBool_FromLong(pnode->sym && symbol__inlined(pnode->sym));
+}
+
 static PyGetSetDef pyrf_callchain_node__getset[] = {
 	{ .name = "ip",         .get = (getter)pyrf_callchain_node__get_ip, },
 	{ .name = "symbol",     .get = (getter)pyrf_callchain_node__get_symbol, },
 	{ .name = "dso",        .get = (getter)pyrf_callchain_node__get_dso, },
 	{ .name = "sym_offset", .get = (getter)pyrf_callchain_node__get_sym_offset, },
+	{ .name = "inlined",    .get = (getter)pyrf_callchain_node__get_inlined, },
 	{ .name = NULL, },
 };
 
@@ -4241,6 +4248,7 @@ struct pyrf_session {
 	char *vmlinux_name;
 	char *kallsyms_name;
 	char *symfs;
+	bool inline_name;
 };
 
 struct pyrf_call_return {
@@ -4958,6 +4966,17 @@ static PyObject *pyrf_session__find_thread(struct pyrf_session *psession, PyObje
 	return result;
 }
 
+/* Return @def when the environment variable is unset or empty. */
+static bool pyrf_getenv_bool(const char *name, bool def)
+{
+	const char *str = getenv(name);
+
+	if (!str || !str[0])
+		return def;
+
+	return perf_config_bool(name, str);
+}
+
 static PyObject *pyrf_session__new(PyTypeObject *type, PyObject *args, PyObject *kwargs)
 {
 	struct pyrf_data *pdata;
@@ -4965,17 +4984,19 @@ static PyObject *pyrf_session__new(PyTypeObject *type, PyObject *args, PyObject
 	PyObject *call_return = NULL;
 	char *itrace_str = NULL;
 	char *vmlinux_str = NULL, *kallsyms_str = NULL, *symfs_str = NULL;
+	int inline_arg = -1;
 	static char *kwlist[] = { "data", "sample", "stat", "context_switch",
 				  "call_return", "itrace", "vmlinux", "kallsyms",
-				  "symfs", NULL };
+				  "symfs", "inline", NULL };
 	struct pyrf_session *psession;
 	struct perf_session *session;
 
-	if (!PyArg_ParseTupleAndKeywords(args, kwargs, "O!|OOOOzzzz", kwlist,
+	if (!PyArg_ParseTupleAndKeywords(args, kwargs, "O!|OOOOzzzzp", kwlist,
 					 &pyrf_data__type, &pdata,
 					 &sample, &stat, &context_switch,
 					 &call_return, &itrace_str,
-					 &vmlinux_str, &kallsyms_str, &symfs_str))
+					 &vmlinux_str, &kallsyms_str, &symfs_str,
+					 &inline_arg))
 		return NULL;
 
 	psession = PyObject_New(struct pyrf_session, type);
@@ -4997,6 +5018,7 @@ static PyObject *pyrf_session__new(PyTypeObject *type, PyObject *args, PyObject
 	psession->vmlinux_name = NULL;
 	psession->kallsyms_name = NULL;
 	psession->symfs = NULL;
+	psession->inline_name = false;
 	psession->pdata = NULL;
 	memset(&psession->itrace_opts, 0, sizeof(psession->itrace_opts));
 
@@ -5108,6 +5130,14 @@ static PyObject *pyrf_session__new(PyTypeObject *type, PyObject *args, PyObject
 		}
 	}
 
+	/*
+	 * The keyword arguments take precedence over the environment variables
+	 * perf script sets from its command line options, which take
+	 * precedence over the defaults.
+	 */
+	psession->inline_name = inline_arg >= 0 ? inline_arg :
+		pyrf_getenv_bool("PERF_SYMBOL_INLINE", psession->inline_name);
+
 	if (pyrf_session__active) {
 		PyErr_SetString(PyExc_RuntimeError,
 				"Another perf.session is currently active");
@@ -5119,7 +5149,7 @@ static PyObject *pyrf_session__new(PyTypeObject *type, PyObject *args, PyObject
 	symbol_conf.symfs = psession->symfs ?: "";
 	symbol_conf.use_callchain = true;
 	symbol_conf.show_kernel_path = true;
-	symbol_conf.inline_name = false;
+	symbol_conf.inline_name = psession->inline_name;
 
 	/* Reading the header of a pipe may block, let other python threads run. */
 	pyrf_session__active = psession;
@@ -5190,6 +5220,7 @@ static PyObject *pyrf_session__find_thread_events(struct pyrf_session *psession)
 	symbol_conf.vmlinux_name = psession->vmlinux_name;
 	symbol_conf.kallsyms_name = psession->kallsyms_name;
 	symbol_conf.symfs = psession->symfs ?: "";
+	symbol_conf.inline_name = psession->inline_name;
 
 	psession->callback_raised = false;
 	/* Callbacks that use python acquire the GIL, see pyrf_session_tool__sample(). */
-- 
2.53.0

