Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742020;
	b=lOMluU8S25ZycNA/qbkX6cdzW+KCgB8cC5526LEaQS+tnc6KHouKeWOj9n7D9cCFg5R4
	 uvHqB2B434N/e9oHmrvs7j5/bk/eNZ/wEJapTUORW4HcZhHx9Ip83ytTbgbbxUtEAkwU9
	 zlN2PLv3R7zZvJMbPOpHABFkznApUe4jH7pSjBYWPzpqI6+O1m60HZGs//36Efxnv+mv+
	 9L6deXpnC0p+FBIwqBYwXZXmX4bFJ4q9LS8nv/SVb08qcwtTeqRDYKOkiXO399s6APXdL
	 8OcoKbRP1TJYBX1ulgHfFYMsQl644GuQTwb/BdODgJM1tEPzOooCBRWGWfdqxsazvCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742020;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3ym6OkuvQpwHOSDmXwF5KWrhwn3o8HjFjeNl0dBMN1Q=;
	b=CV9qSk98IfwCAbpxYNCAFbCxE50tDV9vx779uPGNruu4WX0DdyYGkfFzszhf0CaKS0oP
	 bI92JHMk6NyDHOmcoNqJdu6skkvFix6gPBRcx8fWnpdVen1ynEQy1cm6c1p7EhyhrCHFh
	 cRlHX28wc3WwrS93TVmfS42apV34NZ4hF0VZ+Q46hbfVIzRws5NthrMDSPHTSTtsACRpr
	 OZ1T58uq4J9pW6uuwS57QIvlzn483dR5DgT/N1TQATuzqrFU0LJboQgJd0GQnsPtK7uG/
	 k8F3OuxoeDpSlelmIghcNFf+WJZ2UWU33kuPupkShGQJp4AqXnorvi/F/mmNFteqskA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=N4EYMGz2;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9799C606A686;
	Tue,  8 Dec 2026 15:00:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9799C606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=N4EYMGz2
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8F08AN1304141;
	Tue, 8 Dec 2026 15:00:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=3ym6OkuvQpwHOSDmX
	wF5KWrhwn3o8HjFjeNl0dBMN1Q=; b=N4EYMGz2LPJ6xgx6/HfskTSvDRx29YrDR
	Ao5IqymPBQUYj9DSIlGZ3IRAvoDzB6aHs9q9Qe4aWXIZcfNP0qNTfQuPpfDj4CEO
	5kI6TB4rh/CO7z6Hu6md7Ke740B7PkmFTZ8TkgOcJ2F6uxlLkf4wXZCvgZgKqhGj
	9wYIIw82L6cHjdRzVZ8JE7SQ5tMWSzw/aLCwh9dWqwbPh1FTAGDXb8kgiRT3r44n
	xXKcs3oaC7gpoklfp1Q60blqLTi9AB3UbMgWNv6rR7wZ1TOBSH6x1hheTrosJwJ/
	ceG/xf0AZWvvjPWFqvsBLmfNX6IZ9G08+L5Zy/21Bd46tllBXHeoA==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca436q9n-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 15:00:08 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8EnI4q3548055;
	Tue, 8 Dec 2026 15:00:05 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwavtw3y-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 15:00:05 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com [10.39.53.233])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8F03dw22217410
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 15:00:03 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7A08B58055;
	Tue,  8 Dec 2026 15:00:03 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 02BA15803F;
	Tue,  8 Dec 2026 15:00:01 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 15:00:00 +0000 (GMT)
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
Subject: [PATCH v3 1/5] perf python: Honor perf script --max-stack
Date: Tue,  8 Dec 2026 15:59:55 +0100
Message-ID: <20261208145953.3851265-8-jremus@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1MiBTYWx0ZWRfXwNLfn7rv9RRS
 FOmIYiEHcyN68WiiwRHCGZFywQeYkYxa0nvGsw6ozFn4/RVDMX3DoEENcygXOzjolshbQrt/ISD
 /1cddu0th1RdegxPKUDh1G1XQabqIHPGYNndrV9s3SeW9l8og5BVnFc5pHSnH9gZHnlqz8pbRgQ
 Nitx7lNLYYbp64bgRMGJM435H0N8CT2u/+0NlyaOFb4e1bbVKLKSw4jOZ9NP0np+j7wF2j2Kd5e
 /fiBEVRdy8Vwhy4MDC+y4ngMiS5d8WBCcn18Mhumi1sJFukuHCdlG9uxaNyCKkfkluanRyibLjc
 N+6izkrcP1jmTchknOPO6+H8bgsxbPJN6bIgRqI4dC/C/6HBSX/gKa9kNbToN2swkPVT2UCJ6LS
 ci4cGANdyX1TBdEUhjjJ4IBeCxa2AVBNcUhE3hAUVYT6Jr8CUhTL/CP3SHXH7Y/8E4sEavRR4JZ
 m/fqeVfhkR4nsKRwWNw==
X-Proofpoint-GUID: OJXkRx2Hn74zjtEeGjInTrSkFnbhIHC5
X-Proofpoint-ORIG-GUID: aTzs6w-0H957edGHIHXiy70200ZHSk8_
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b181b79 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=vD8_qtYT_vGH8YN-7aMA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1MiBTYWx0ZWRfX4aZJvfFbaAtT
 720PYebO5uYc4pgsMtC7phnCBBAxQT+R1kk5zMzNtzdJdYB22iwVq7vOmw0xB0BJxzT7ohRkEOx
 Cd+baAr9TE3h0pizZ5U6zAjLco5bm/w=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080052

The perf.session binding resolves callchains with a fixed maximum depth
of PERF_MAX_STACK_DEPTH, ignoring the --max-stack option of perf script,
which is also raised to the callchain size of --itrace if larger.

Add a max_stack keyword argument to perf.session.  When not given, it
defaults to the PERF_MAX_STACK environment variable, which perf script
sets from its effective maximum stack depth when running a Python
script.  Otherwise it defaults to PERF_MAX_STACK_DEPTH, as before.

Signed-off-by: Jens Remus <jremus@linux.ibm.com>
---

Notes (jremus):
    Changes in v3:
    - Move to begin of series, so that pyrf_getenv_long() can be reused
      by pyrf_getenv_bool().
    
    Changes in v2:
    - pyrf_session__new(): Raise psession->max_stack to psession->
      itrace_opts.callchain_sz when itrace callchain synthesis is enabled.
      (Sashiko AI)
    - pyrf_getenv_long(): Refactor.

 .../perf/Documentation/perf-script-python.txt |  9 +--
 tools/perf/builtin-script.c                   |  3 +
 tools/perf/python/perf.pyi                    |  6 +-
 tools/perf/util/python.c                      | 67 +++++++++++++++++--
 4 files changed, 76 insertions(+), 9 deletions(-)

diff --git a/tools/perf/Documentation/perf-script-python.txt b/tools/perf/Documentation/perf-script-python.txt
index cbf50b3e5f06..baeef48c22af 100644
--- a/tools/perf/Documentation/perf-script-python.txt
+++ b/tools/perf/Documentation/perf-script-python.txt
@@ -19,9 +19,10 @@ trace data recorded by `perf record`.
 With the removal of embedded Python interpreter from `perf`, scripts
 are now run as standalone Python programs that import the `perf`
 module to access trace data. Symbol configuration options (`--vmlinux`,
-`--kallsyms`, and `--symfs`) and `--itrace` options passed to `perf script`
-are forwarded via `PERF_SYMBOL_*` and `PERF_ITRACE` environment variables
-to `perf.session`, and can also be passed directly to `perf.session`.
+`--kallsyms`, and `--symfs`), `--max-stack` and `--itrace` options passed to
+`perf script` are forwarded via `PERF_SYMBOL_*`, `PERF_MAX_STACK` and
+`PERF_ITRACE` environment variables to `perf.session`, and can also be passed
+directly to `perf.session`.
 Trace filtering command-line
 options (`-C`, `-c`, `--pid`, `--tid`, `--time`, `--dlfilter`, `--dlarg`) passed
 to `perf script` are not applied to standalone scripts.
@@ -118,7 +119,7 @@ perf.session
 
 Manages a trace session.
 
-- `__init__(data, sample=None, stat=None, context_switch=None, call_return=None, itrace=None, vmlinux=None, kallsyms=None, symfs=None)`: Creates a new session. `data` is a `perf.data` object. `sample` is a callback function called for each sample event. `vmlinux`, `kallsyms`, and `symfs` configure symbol resolution paths.
+- `__init__(data, sample=None, stat=None, context_switch=None, call_return=None, itrace=None, vmlinux=None, kallsyms=None, symfs=None, max_stack=127)`: Creates a new session. `data` is a `perf.data` object. `sample` is a callback function called for each sample event. `vmlinux`, `kallsyms`, and `symfs` configure symbol resolution paths. `max_stack` limits the number of resolved callchain entries. When run by `perf script`, the default of `max_stack` is the value of `--max-stack`.
 - `process_events()`: Reads the trace data and calls the sample callback for each event.
 - `find_thread(pid, tid=-1)`: Returns the thread associated with a PID/TID.
 - `e_machine`: ELF machine architecture ID (`EM_*`) of the session.
diff --git a/tools/perf/builtin-script.c b/tools/perf/builtin-script.c
index b6691ebb1b4e..956b6baa7fbd 100644
--- a/tools/perf/builtin-script.c
+++ b/tools/perf/builtin-script.c
@@ -4435,6 +4435,7 @@ int cmd_script(int argc, const char **argv)
 		};
 		struct sigaction old_int, old_quit, old_term;
 		sigset_t block_mask, old_mask;
+		char max_stack_str[16];
 
 		if (is_python && is_legacy_python_script(script_name)) {
 			pr_err("Error: '%s' uses the removed legacy embedded Python scripting API.\n"
@@ -4537,6 +4538,8 @@ int cmd_script(int argc, const char **argv)
 				setenv("PERF_SYMBOL_SYMFS", symbol_conf.symfs, 1);
 			if (script_itrace_opts)
 				setenv("PERF_ITRACE", script_itrace_opts, 1);
+			snprintf(max_stack_str, sizeof(max_stack_str), "%u", scripting_max_stack);
+			setenv("PERF_MAX_STACK", max_stack_str, 1);
 
 			execvp(__argv[0], (char **)__argv);
 			{
diff --git a/tools/perf/python/perf.pyi b/tools/perf/python/perf.pyi
index 087da00728fd..3fe845090204 100644
--- a/tools/perf/python/perf.pyi
+++ b/tools/perf/python/perf.pyi
@@ -487,7 +487,8 @@ class session:
         itrace: Optional[str] = None,
         vmlinux: Optional[str] = None,
         kallsyms: Optional[str] = None,
-        symfs: Optional[str] = None
+        symfs: Optional[str] = None,
+        max_stack: int = ...
     ) -> None:
         """Initialize a perf session.
 
@@ -495,6 +496,9 @@ class session:
             data: The perf data file to read.
             sample: Callback for sample events.
             stat: Callback for stat events.
+            max_stack: Maximum number of callchain entries to resolve.
+                Defaults to the PERF_MAX_STACK environment variable set by
+                perf script, otherwise 127.
         """
         ...
     e_machine: int
diff --git a/tools/perf/util/python.c b/tools/perf/util/python.c
index 60dbe2dad5eb..57d7e67ba902 100644
--- a/tools/perf/util/python.c
+++ b/tools/perf/util/python.c
@@ -1081,6 +1081,12 @@ static PyTypeObject pyrf_callchain__type = {
 	.tp_as_sequence	= &pyrf_callchain__sequence_methods,
 };
 
+/*
+ * Maximum number of callchain entries to resolve, set from the active
+ * perf.session like the symbol_conf settings.
+ */
+static int pyrf_max_stack = PERF_MAX_STACK_DEPTH;
+
 static int pyrf_sample_event__resolve_callchain(struct pyrf_event *pevent)
 {
 	struct callchain_cursor *cursor;
@@ -1095,7 +1101,7 @@ static int pyrf_sample_event__resolve_callchain(struct pyrf_event *pevent)
 
 	cursor = get_tls_callchain_cursor();
 	if (thread__resolve_callchain(pevent->al.thread, cursor, pevent->sample,
-				      NULL, NULL, PERF_MAX_STACK_DEPTH) != 0)
+				      NULL, NULL, pyrf_max_stack) != 0)
 		return 0;
 
 	callchain_cursor_commit(cursor);
@@ -4241,6 +4247,7 @@ struct pyrf_session {
 	char *vmlinux_name;
 	char *kallsyms_name;
 	char *symfs;
+	int max_stack;
 };
 
 struct pyrf_call_return {
@@ -4958,6 +4965,26 @@ static PyObject *pyrf_session__find_thread(struct pyrf_session *psession, PyObje
 	return result;
 }
 
+/* Return @def when the environment variable is unset or empty. */
+static long pyrf_getenv_long(const char *name, long min, long max, long def)
+{
+	const char *str = getenv(name);
+	char *end;
+	long val;
+
+	if (!str || !str[0])
+		return def;
+
+	errno = 0;
+	val = strtol(str, &end, 10);
+	if (*end || errno || val < min || val > max) {
+		PyErr_Format(PyExc_ValueError, "invalid %s value: %s",
+			     name, str);
+		return -1;
+	}
+	return val;
+}
+
 static PyObject *pyrf_session__new(PyTypeObject *type, PyObject *args, PyObject *kwargs)
 {
 	struct pyrf_data *pdata;
@@ -4965,19 +4992,35 @@ static PyObject *pyrf_session__new(PyTypeObject *type, PyObject *args, PyObject
 	PyObject *call_return = NULL;
 	char *itrace_str = NULL;
 	char *vmlinux_str = NULL, *kallsyms_str = NULL, *symfs_str = NULL;
+	PyObject *max_stack_obj = NULL;
+	long max_stack_arg = -1;
 	static char *kwlist[] = { "data", "sample", "stat", "context_switch",
 				  "call_return", "itrace", "vmlinux", "kallsyms",
-				  "symfs", NULL };
+				  "symfs", "max_stack", NULL };
 	struct pyrf_session *psession;
 	struct perf_session *session;
 
-	if (!PyArg_ParseTupleAndKeywords(args, kwargs, "O!|OOOOzzzz", kwlist,
+	if (!PyArg_ParseTupleAndKeywords(args, kwargs, "O!|OOOOzzzzO", kwlist,
 					 &pyrf_data__type, &pdata,
 					 &sample, &stat, &context_switch,
 					 &call_return, &itrace_str,
-					 &vmlinux_str, &kallsyms_str, &symfs_str))
+					 &vmlinux_str, &kallsyms_str, &symfs_str,
+					 &max_stack_obj))
 		return NULL;
 
+	if (max_stack_obj) {
+		max_stack_arg = PyLong_AsLong(max_stack_obj);
+
+		if (max_stack_arg == -1 && PyErr_Occurred())
+			return NULL;
+		if (max_stack_arg < 0 || max_stack_arg > INT_MAX) {
+			PyErr_Format(PyExc_ValueError,
+				     "invalid max_stack value: %ld",
+				     max_stack_arg);
+			return NULL;
+		}
+	}
+
 	psession = PyObject_New(struct pyrf_session, type);
 	if (!psession)
 		return NULL;
@@ -4997,6 +5040,7 @@ static PyObject *pyrf_session__new(PyTypeObject *type, PyObject *args, PyObject
 	psession->vmlinux_name = NULL;
 	psession->kallsyms_name = NULL;
 	psession->symfs = NULL;
+	psession->max_stack = PERF_MAX_STACK_DEPTH;
 	psession->pdata = NULL;
 	memset(&psession->itrace_opts, 0, sizeof(psession->itrace_opts));
 
@@ -5108,6 +5152,19 @@ static PyObject *pyrf_session__new(PyTypeObject *type, PyObject *args, PyObject
 		}
 	}
 
+	if (max_stack_arg >= 0)
+		psession->max_stack = max_stack_arg;
+	else {
+		long val = pyrf_getenv_long("PERF_MAX_STACK", 0, INT_MAX, psession->max_stack);
+
+		if (val == -1 && PyErr_Occurred())
+			goto err_out;
+		psession->max_stack = val;
+	}
+	if ((psession->itrace_opts.callchain || psession->itrace_opts.add_callchain) &&
+	    (int)psession->itrace_opts.callchain_sz > psession->max_stack)
+		psession->max_stack = (int)psession->itrace_opts.callchain_sz;
+
 	if (pyrf_session__active) {
 		PyErr_SetString(PyExc_RuntimeError,
 				"Another perf.session is currently active");
@@ -5120,6 +5177,7 @@ static PyObject *pyrf_session__new(PyTypeObject *type, PyObject *args, PyObject
 	symbol_conf.use_callchain = true;
 	symbol_conf.show_kernel_path = true;
 	symbol_conf.inline_name = false;
+	pyrf_max_stack = psession->max_stack;
 
 	/* Reading the header of a pipe may block, let other python threads run. */
 	pyrf_session__active = psession;
@@ -5190,6 +5248,7 @@ static PyObject *pyrf_session__find_thread_events(struct pyrf_session *psession)
 	symbol_conf.vmlinux_name = psession->vmlinux_name;
 	symbol_conf.kallsyms_name = psession->kallsyms_name;
 	symbol_conf.symfs = psession->symfs ?: "";
+	pyrf_max_stack = psession->max_stack;
 
 	psession->callback_raised = false;
 	/* Callbacks that use python acquire the GIL, see pyrf_session_tool__sample(). */
-- 
2.53.0

