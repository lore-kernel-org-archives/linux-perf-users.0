Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742018;
	b=VXGxdo6RfQ9hdSQY/01nhzYQ7Z8JDJxkgc8t6bmINa1PQ195NUeGBG6i/4FZKCD3ieKS
	 22IgSAUiSNcy1VeqluDy4aM4GxIiKDFbAJStV3rxleVdnxC+4p756jIOHAoRd1nq2gQcj
	 lbT1m2pOiX9PRRDdl2EprHzxqNDrWPcc6YmlJMkKS8Dd92fI4BTTQSjF/YOHwv7b3CoXz
	 t6FGAlI4gR0hAKM0v7/8XbfCyKvsnN258SVp6bte2r7SZLRJAmDUEErJkzaLZVMdyZXso
	 LxQWEt7Co2oAdopytwonXSi4Ch4E1pYvPtjtQpQoDHdocRqx794bxXp6jE82UbkSgOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742018;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EEenlfJJK6vKkK3rCP/vpOhTobX0MplaWPPcfIlR2x4=;
	b=zKyuOWLk7AWSPL1JvQGqSpipL32SvZV3RSpzgAFVGuvktVFlxrcGEg8ERTS9Qn/peiNl
	 YFLBMZItGFLjj6JvR0cBqh5EKk2C9H91O3QtT2uxpPO11tfxRvjVCXQp8rulo7xe7TZiE
	 bxVlu7aMU8PgBNGowiV6uYX2mUpDDuN94mBdcdjjPl1DhRAIec0GQzC9TdoyHkfg54KNf
	 cVyUY0R3Mh175IqCF5T8JZhCWqIL7bZCP2NrgLvVGjl0irGYhpl8cPKVCZNvGRcpfrHFQ
	 nvmVVVS6VvUogkmkVZusDcVboNo89rOL39cm1Ii72+SlqAjOVOXRzaME6m7AsyOHB4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="OY2+e/QT";
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2716F606A33F;
	Tue,  8 Dec 2026 15:00:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2716F606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=OY2+e/QT
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CUSv93760391;
	Tue, 8 Dec 2026 15:00:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=EEenlfJJK6vKkK3rC
	P/vpOhTobX0MplaWPPcfIlR2x4=; b=OY2+e/QTIHH5herAjBoPqTDJB8xpnZ5cz
	yHx/W5e3U+ysWme5wjmEU5+lmxIc4Mm7q45KMwxvm+yaGcMc2cclJJ6FKeMUsswp
	6un3ZeHlwtcrjigtn/H3jT1sSSh7TZgz8gpr5s/AUBvZVUY3NoGB7lZr5G7jyTMv
	/AtuSOHzoIn5V0HsvbqOI90gOBk35kLnOk1GReTO4wu2XDKRtvX78UQYYfeUUBTX
	aBpi9+PJ4jK2e9JmJEFvifxaDMIIUJQSse7utEheiQLCaYZuaiIWMicAhXrxaXg+
	WCb2VH8t0aarN4RfYfpirwXT5k5MGMIMCprBIw6Ko+PH6bETWbjPw==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7kqs5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 15:00:08 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8EnWow113487;
	Tue, 8 Dec 2026 15:00:07 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jegf6grcd-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 15:00:07 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com [10.39.53.233])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8F06Zu44564820
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 15:00:06 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 41D1758066;
	Tue,  8 Dec 2026 15:00:06 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C9F0158068;
	Tue,  8 Dec 2026 15:00:03 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 15:00:03 +0000 (GMT)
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
Subject: [PATCH v3 2/5] perf python: Support inlined frames in callchains
Date: Tue,  8 Dec 2026 15:59:56 +0100
Message-ID: <20261208145953.3851265-9-jremus@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1MiBTYWx0ZWRfXwXospFrr/7F1
 /Ir/ZI2GXgdKpDSgNtD/KtJ9NaOmU8srTPP+18y06bKzCEaxxTo3Ds7SMMTNOHyFk9pUf40u/hC
 3krUa4YTXrk1eOrdEjY17lCFR3OT7Bj7W2Qs0uRpFupDVXIGTYvhHTCAr04qSLD53wp326H55D5
 wt6jXm9mTRPk6UxHFXEnj2b/qxMRfu8gtrEbFXd8UNrH7mzbKCeLgAVDfCYxt6YILTyFW94oIXn
 ghW/GmAhIj+fmXb3hI7PGiz2g/B8fkW2XDklgyxLkHnwh0skmp0KKHUwAiL11vrt5XgL0QE8bcO
 QQFJUQs/Uyt57w+i96EN8FaSNX4xO4h1CF7l3EsPZfxs9h/lJo5gbniO3iVZNFTMefVs5wxEMsW
 cFxj1wtCOfR6vSuzIgt0c8Gh3T5bAv3H5JE3wWbZpWtgfTYnfHIWspzNEyt1sMkqxUE0Bv/+Ddk
 NspzwNkStgy9bAJwpEQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1MiBTYWx0ZWRfX9x42yX8sYcwh
 6YM4fTV4FeRFrtMPaK+ijY40UBwP3EUAN0uMTlPXaqxpDsIJZ5zYZ3UfcmXnvIQqm2gR7Io7NiC
 5VuDFwkhTuLhXKh27C8u6ZTIhK92Dxc=
X-Proofpoint-GUID: iLFb1CX5vaWvfNFaXgKmUQgSYQIPbwM8
X-Proofpoint-ORIG-GUID: wpOW4nvW4dCFF20fD6-rBn5ygK1jcyry
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b181b78 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=WD4_vZ1rFt47Yqzfa70A:9
 a=L03L2QfmqWoA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080052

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

Parse the PERF_SYMBOL_* boolean environment variables like boolean
perf config values, so that "true", "yes", "on", "false", "no", "off",
"1" and "0" are honored, but raise a ValueError for any other value,
instead of silently treating it as true.

Signed-off-by: Jens Remus <jremus@linux.ibm.com>
---

Notes (jremus):
    Changes in v3:
    - pyrf_getenv_bool(): Do not use perf_config_bool(), as it treats
      invalid values as true.  Accept true/yes/on, false/no/off, and 0/1,
      and raise a ValueError for any other value.  Return -1 on error.
      (Sashiko AI)
    
    Changes in v2:
    - net_dropmonitor.py: Do not resolve inlined frames. (Sashiko AI)
    - perf-script-python.txt: Document 'inlined' and 'sym_offset'. (Sashiko
      AI)
    - pyrf_getenv_bool(): Use perf_config_bool() to handle 0/1, false/true,
      no/yes, and off/on. (Sashiko AI)

 .../perf/Documentation/perf-script-python.txt | 12 ++---
 tools/perf/builtin-script.c                   |  1 +
 tools/perf/python/net_dropmonitor.py          |  3 +-
 tools/perf/python/perf.pyi                    |  5 ++
 tools/perf/util/python.c                      | 51 +++++++++++++++++--
 5 files changed, 61 insertions(+), 11 deletions(-)

diff --git a/tools/perf/Documentation/perf-script-python.txt b/tools/perf/Documentation/perf-script-python.txt
index baeef48c22af..a1055a015e94 100644
--- a/tools/perf/Documentation/perf-script-python.txt
+++ b/tools/perf/Documentation/perf-script-python.txt
@@ -19,10 +19,10 @@ trace data recorded by `perf record`.
 With the removal of embedded Python interpreter from `perf`, scripts
 are now run as standalone Python programs that import the `perf`
 module to access trace data. Symbol configuration options (`--vmlinux`,
-`--kallsyms`, and `--symfs`), `--max-stack` and `--itrace` options passed to
-`perf script` are forwarded via `PERF_SYMBOL_*`, `PERF_MAX_STACK` and
-`PERF_ITRACE` environment variables to `perf.session`, and can also be passed
-directly to `perf.session`.
+`--kallsyms`, `--symfs` and `--inline`/`--no-inline`), `--max-stack` and
+`--itrace` options passed to `perf script` are forwarded via `PERF_SYMBOL_*`,
+`PERF_MAX_STACK` and `PERF_ITRACE` environment variables to `perf.session`, and
+can also be passed directly to `perf.session`.
 Trace filtering command-line
 options (`-C`, `-c`, `--pid`, `--tid`, `--time`, `--dlfilter`, `--dlarg`) passed
 to `perf script` are not applied to standalone scripts.
@@ -119,7 +119,7 @@ perf.session
 
 Manages a trace session.
 
-- `__init__(data, sample=None, stat=None, context_switch=None, call_return=None, itrace=None, vmlinux=None, kallsyms=None, symfs=None, max_stack=127)`: Creates a new session. `data` is a `perf.data` object. `sample` is a callback function called for each sample event. `vmlinux`, `kallsyms`, and `symfs` configure symbol resolution paths. `max_stack` limits the number of resolved callchain entries. When run by `perf script`, the default of `max_stack` is the value of `--max-stack`.
+- `__init__(data, sample=None, stat=None, context_switch=None, call_return=None, itrace=None, vmlinux=None, kallsyms=None, symfs=None, inline=False, max_stack=127)`: Creates a new session. `data` is a `perf.data` object. `sample` is a callback function called for each sample event. `vmlinux`, `kallsyms`, and `symfs` configure symbol resolution paths. `inline` resolves inlined functions in callchains, which are then flagged by `callchain_node.inlined`. `max_stack` limits the number of resolved callchain entries. When run by `perf script`, the defaults of `inline` and `max_stack` are the values of `--inline`/`--no-inline` and `--max-stack`.
 - `process_events()`: Reads the trace data and calls the sample callback for each event.
 - `find_thread(pid, tid=-1)`: Returns the thread associated with a PID/TID.
 - `e_machine`: ELF machine architecture ID (`EM_*`) of the session.
@@ -163,7 +163,7 @@ Passed to the `sample` callback function in `perf.session` (or returned by `evli
 - `flags`: Raw sample flags (`PERF_IP_FLAG_*`).
 - `transaction`: Transaction abort/status code.
 - `brstack`: Sequence of branch stack entries (`from_ip`, `to_ip`, `mispred`, `predicted`, `in_tx`, `abort`, `cycles`, `type`), or `None`.
-- `callchain`: Sequence of callchain nodes (`ip`, `symbol`, `dso`), or `None`.
+- `callchain`: Sequence of callchain nodes (`ip`, `symbol`, `dso`, `sym_offset`, `inlined`), or `None`.
 - `srccode(addr=sample_ip)`: Returns a `(filename, line_number, srcline)` tuple for `addr` (defaults to `sample_ip`), or `None`.
 - `insn()`: Returns the raw instruction `bytes` for the sample, or `None`.
 - Dynamic tracepoint fields: For tracepoint events (`PERF_TYPE_TRACEPOINT`), tracepoint format fields can be accessed directly as attributes on the sample object (e.g. `sample.prev_pid`, `sample.id`, `sample.common_flags`).
diff --git a/tools/perf/builtin-script.c b/tools/perf/builtin-script.c
index 956b6baa7fbd..6993240a54b7 100644
--- a/tools/perf/builtin-script.c
+++ b/tools/perf/builtin-script.c
@@ -4538,6 +4538,7 @@ int cmd_script(int argc, const char **argv)
 				setenv("PERF_SYMBOL_SYMFS", symbol_conf.symfs, 1);
 			if (script_itrace_opts)
 				setenv("PERF_ITRACE", script_itrace_opts, 1);
+			setenv("PERF_SYMBOL_INLINE", symbol_conf.inline_name ? "1" : "0", 1);
 			snprintf(max_stack_str, sizeof(max_stack_str), "%u", scripting_max_stack);
 			setenv("PERF_MAX_STACK", max_stack_str, 1);
 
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
index 3fe845090204..bdfb2ed7324d 100644
--- a/tools/perf/python/perf.pyi
+++ b/tools/perf/python/perf.pyi
@@ -353,6 +353,7 @@ class callchain_node:
     symbol: str
     dso: str
     sym_offset: Optional[int]
+    inlined: bool
 
 class callchain:
     """Sequence of callchain frames."""
@@ -488,6 +489,7 @@ class session:
         vmlinux: Optional[str] = None,
         kallsyms: Optional[str] = None,
         symfs: Optional[str] = None,
+        inline: bool = ...,
         max_stack: int = ...
     ) -> None:
         """Initialize a perf session.
@@ -496,6 +498,9 @@ class session:
             data: The perf data file to read.
             sample: Callback for sample events.
             stat: Callback for stat events.
+            inline: Resolve inlined functions in callchains. Defaults to the
+                PERF_SYMBOL_INLINE environment variable set by perf script,
+                otherwise False.
             max_stack: Maximum number of callchain entries to resolve.
                 Defaults to the PERF_MAX_STACK environment variable set by
                 perf script, otherwise 127.
diff --git a/tools/perf/util/python.c b/tools/perf/util/python.c
index 57d7e67ba902..be7466051331 100644
--- a/tools/perf/util/python.c
+++ b/tools/perf/util/python.c
@@ -9,6 +9,7 @@
 #include <stdint.h>
 #include <stdio.h>
 #include <string.h>
+#include <strings.h>
 #include <stdlib.h>
 
 #include <linux/err.h>
@@ -994,11 +995,18 @@ static PyObject *pyrf_callchain_node__get_sym_offset(struct pyrf_callchain_node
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
 
@@ -4247,6 +4255,7 @@ struct pyrf_session {
 	char *vmlinux_name;
 	char *kallsyms_name;
 	char *symfs;
+	bool inline_name;
 	int max_stack;
 };
 
@@ -4985,6 +4994,26 @@ static long pyrf_getenv_long(const char *name, long min, long max, long def)
 	return val;
 }
 
+/*
+ * Return the boolean value of the environment variable, @def when it is unset
+ * or empty, or -1 with a ValueError set when its value is invalid.  Accept
+ * true/yes/on, false/no/off and 1/0.
+ */
+static int pyrf_getenv_bool(const char *name, bool def)
+{
+	const char *str = getenv(name);
+
+	if (!str || !str[0])
+		return def;
+
+	if (!strcasecmp(str, "true") || !strcasecmp(str, "yes") || !strcasecmp(str, "on"))
+		return 1;
+	if (!strcasecmp(str, "false") || !strcasecmp(str, "no") || !strcasecmp(str, "off"))
+		return 0;
+
+	return pyrf_getenv_long(name, 0, 1, def);
+}
+
 static PyObject *pyrf_session__new(PyTypeObject *type, PyObject *args, PyObject *kwargs)
 {
 	struct pyrf_data *pdata;
@@ -4992,20 +5021,21 @@ static PyObject *pyrf_session__new(PyTypeObject *type, PyObject *args, PyObject
 	PyObject *call_return = NULL;
 	char *itrace_str = NULL;
 	char *vmlinux_str = NULL, *kallsyms_str = NULL, *symfs_str = NULL;
+	int inline_arg = -1, flag;
 	PyObject *max_stack_obj = NULL;
 	long max_stack_arg = -1;
 	static char *kwlist[] = { "data", "sample", "stat", "context_switch",
 				  "call_return", "itrace", "vmlinux", "kallsyms",
-				  "symfs", "max_stack", NULL };
+				  "symfs", "inline", "max_stack", NULL };
 	struct pyrf_session *psession;
 	struct perf_session *session;
 
-	if (!PyArg_ParseTupleAndKeywords(args, kwargs, "O!|OOOOzzzzO", kwlist,
+	if (!PyArg_ParseTupleAndKeywords(args, kwargs, "O!|OOOOzzzzpO", kwlist,
 					 &pyrf_data__type, &pdata,
 					 &sample, &stat, &context_switch,
 					 &call_return, &itrace_str,
 					 &vmlinux_str, &kallsyms_str, &symfs_str,
-					 &max_stack_obj))
+					 &inline_arg, &max_stack_obj))
 		return NULL;
 
 	if (max_stack_obj) {
@@ -5040,6 +5070,7 @@ static PyObject *pyrf_session__new(PyTypeObject *type, PyObject *args, PyObject
 	psession->vmlinux_name = NULL;
 	psession->kallsyms_name = NULL;
 	psession->symfs = NULL;
+	psession->inline_name = false;
 	psession->max_stack = PERF_MAX_STACK_DEPTH;
 	psession->pdata = NULL;
 	memset(&psession->itrace_opts, 0, sizeof(psession->itrace_opts));
@@ -5152,6 +5183,17 @@ static PyObject *pyrf_session__new(PyTypeObject *type, PyObject *args, PyObject
 		}
 	}
 
+	/*
+	 * The keyword arguments take precedence over the environment variables
+	 * perf script sets from its command line options, which take
+	 * precedence over the defaults.
+	 */
+	flag = inline_arg >= 0 ? inline_arg :
+		pyrf_getenv_bool("PERF_SYMBOL_INLINE", psession->inline_name);
+	if (flag < 0)
+		goto err_out;
+	psession->inline_name = flag;
+
 	if (max_stack_arg >= 0)
 		psession->max_stack = max_stack_arg;
 	else {
@@ -5176,7 +5218,7 @@ static PyObject *pyrf_session__new(PyTypeObject *type, PyObject *args, PyObject
 	symbol_conf.symfs = psession->symfs ?: "";
 	symbol_conf.use_callchain = true;
 	symbol_conf.show_kernel_path = true;
-	symbol_conf.inline_name = false;
+	symbol_conf.inline_name = psession->inline_name;
 	pyrf_max_stack = psession->max_stack;
 
 	/* Reading the header of a pipe may block, let other python threads run. */
@@ -5248,6 +5290,7 @@ static PyObject *pyrf_session__find_thread_events(struct pyrf_session *psession)
 	symbol_conf.vmlinux_name = psession->vmlinux_name;
 	symbol_conf.kallsyms_name = psession->kallsyms_name;
 	symbol_conf.symfs = psession->symfs ?: "";
+	symbol_conf.inline_name = psession->inline_name;
 	pyrf_max_stack = psession->max_stack;
 
 	psession->callback_raised = false;
-- 
2.53.0

