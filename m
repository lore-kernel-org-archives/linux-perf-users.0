Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401502;
	b=f91kpohPZxHcC7L92/4VNK5hXi3xHVE363RdigYOj36jN5w2QwMrfFIoocRXfvoEr2vF
	 7k83LE4DfumDavukbko/jsWRjwiOl8BKNTHiCAyqOYm+N3/Eb+LIcje9BZxtK1hG/Y0+l
	 0qzPIUUJMD6nZPoPawtU9HtBP4Vgsji6SUxolBggGp85eT8dvfHpEbqPhZs99/AXsvATj
	 yWBcv+Pu84t1kjd6jFALzoV9pvCtfwIluMyf6nL7kc100VC9Iu84/ygXi3a4NBPq6ox5F
	 hGCGb2JsUIbico2wrNzT9xlsdrJxdc0Z1+bI9XtKfnLyPt/H+Ig4Vln62/0OJurgSOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401502;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=LrRHYQ53Xf1uRZGSY7pfJ2KN2tee2qwEwCTZ7NdmiA0=;
	b=eTFDVlG+9xZyDZczP+0dHZXkuzWyCcB2mvz8qAGLoqzgKP4sAUv8MTPskE0OvcJ4erGx
	 Ckar8+8OH1plX5znz+nuyhiny+Q65v4Bw0VtD21hfEj4kx9cCP96lePSyUu90zH6KfR36
	 swhmfyDsyF/D6fTKdcVuBe6mcl7USJ0GNLGet2P/lHUKUmQWDKVzoSd0m6CijiZoJIkNQ
	 JUgSdIMlUIkMZsK+B/CiKoQWouv6/aLL8/jIz3lhqGYMZ/uV6iauP7qgmRVDQSz/KX9N8
	 rdZzBlm+UJ/upI94tAWsLS0jw/ZqazMQ6uKpYaotHUn1W7PU7NTVrAaWxixj4zwYmdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=q5JK4OCS;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F5A9606A322;
	Fri,  4 Dec 2026 16:25:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F5A9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=q5JK4OCS
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EZKPK1103971;
	Fri, 4 Dec 2026 16:24:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=LrRHYQ53Xf1uRZGSY
	7pfJ2KN2tee2qwEwCTZ7NdmiA0=; b=q5JK4OCS9anYJVXtW4bqYXjALXH29d7yR
	JtA+Q/+w6gUSE7os5rF5RNa2cN5YYHXdIKyi0nsD3bWLJzeuaK0sZvPFZwr8JrFs
	DPlYOvtr3j30m8rE+9zWlGKHuvd6sXYLDmGfGpb6k5Llrd6aIpyOjnBq3z1dX0ij
	Lo7KAIE3uzFaXiLTbmzSyGJ1GQV87WuYtMfExqzsGz4srs2KmQ5Vv8MoPXID5mpC
	BQ8eTSdgsO5H8y7LMcPWv43ZLwOjk2LzdFyGI7vxV4Zd2jyOfX1umekli09xbAA0
	dj3M5Ip48xGXEiHwMMMAIaegc4ktPOML0yE8ZAyFrQZcAS7aL4G1w==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqghtmrt-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 16:24:52 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EYRel1530370;
	Fri, 4 Dec 2026 16:24:51 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jaajskqeq-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 16:24:51 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4GNvkT18743866
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 16:23:58 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 24A8F5805A;
	Fri,  4 Dec 2026 16:24:50 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1985758063;
	Fri,  4 Dec 2026 16:24:48 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  4 Dec 2026 16:24:47 +0000 (GMT)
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
Subject: [PATCH 5/5] perf python: Honor perf script --max-stack
Date: Fri,  4 Dec 2026 17:24:32 +0100
Message-ID: <20261204162426.4171717-12-jremus@linux.ibm.com>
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
Content-Transfer-Encoding: quoted-printable
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=eYyo7LEH c=1 sm=1 tr=0 ts=6b12e954 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=TrgWDyWadzV_4jMhNugA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA2NCBTYWx0ZWRfX2ziLlYVBuIdZ
 MuRxe1A0f7VTDCTCXRhW4YIfXG1nBnHDFtDBQq6jKRx4Hx+BWbEhLUYwzEyehqyZdc7FRGoosRC
 HerMOo4cHzut0LBN2yddGIfMWnVxxG8=
X-Proofpoint-ORIG-GUID: v0VGp6qM1utE0ryfH6wrVfpJPO3RUGhH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA2NCBTYWx0ZWRfX9+n+z4p3pEup
 1PDHZAtUb1ZBA3isXtLGLAEBSGbVw/nq3Wr9xfCJLnnsX3kx13+1xxQxL0mjzd5e2VEbnNX25M2
 mso81oHbuMH4y9E0IEAHiD7U0phdAhSLikdW2htEEhJtD9WmaZNDQIZX91mukY9YAvI1XFiI2ZK
 pNfH5Y7k4E3sVHR8Wjqy1EXyWKzEkww1CvfLS9/CSX0bP8KrS0FxvZy6kae08/OXQ2lEKRwKGEy
 9tH3ka+4aOG0j05/2/vyZ2sbaXv3/+yDmcY1PwvNuarIVv7G+bHsExYZJje9/K0i1i3e2VGtWk4
 B5zv8lwoj9F8TPALuOPw1aS7KTnoLYuPoU/EFGBEjtC/DzL8TNMX44uODdo5+uO3FGK8cLp+kA+
 QEyo9tv9Q1v0Ch0zQ3dSLhEGDs59JSFHY1Rs/oWae+tGRgkxrQo0+a85Z9nI7VutjTZOwNrVKEl
 wSuGd1UDj+KVlUvnHyA==
X-Proofpoint-GUID: Ucd1cgJ0flRQHbx01be4Y6wWJs5Q_iHZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040064

The perf.session binding resolves callchains with a fixed maximum depth
of PERF_MAX_STACK_DEPTH, ignoring the --max-stack option of perf script,
which is also raised to the callchain size of --itrace if larger.

Add a max_stack keyword argument to perf.session.  When not given, it
defaults to the PERF_MAX_STACK environment variable, which perf script
sets from its effective maximum stack depth when running a Python
script.  Otherwise it defaults to PERF_MAX_STACK_DEPTH, as before.

Signed-off-by: Jens Remus <jremus@linux.ibm.com>
---
 .../perf/Documentation/perf-script-python.txt | 11 ++--
 tools/perf/builtin-script.c                   |  3 +
 tools/perf/python/perf.pyi                    |  6 +-
 tools/perf/util/python.c                      | 65 +++++++++++++++++--
 4 files changed, 75 insertions(+), 10 deletions(-)

diff --git a/tools/perf/Documentation/perf-script-python.txt b/tools/perf/D=
ocumentation/perf-script-python.txt
index e2f05f5d526c..108deafeada3 100644
--- a/tools/perf/Documentation/perf-script-python.txt
+++ b/tools/perf/Documentation/perf-script-python.txt
@@ -20,10 +20,11 @@ With the removal of embedded Python interpreter from `p=
erf`, scripts
 are now run as standalone Python programs that import the `perf`
 module to access trace data. Symbol configuration options (`--vmlinux`,
 `--kallsyms`, `--symfs`, `--inline`/`--no-inline`, `--show-kernel-path`,
-`--demangle`/`--no-demangle` and `--demangle-kernel`)
-and `--itrace` options passed to `perf script` are forwarded via
-`PERF_SYMBOL_*` and `PERF_ITRACE` environment variables to `perf.session`,
-and can also be passed directly to `perf.session`.
+`--demangle`/`--no-demangle` and `--demangle-kernel`),
+`--max-stack` and `--itrace` options passed to `perf script`
+are forwarded via `PERF_SYMBOL_*`, `PERF_MAX_STACK` and `PERF_ITRACE`
+environment variables to `perf.session`, and can also be passed directly to
+`perf.session`.
 Trace filtering command-line
 options (`-C`, `-c`, `--pid`, `--tid`, `--time`, `--dlfilter`, `--dlarg`) =
passed
 to `perf script` are not applied to standalone scripts.
@@ -120,7 +121,7 @@ perf.session
=20
 Manages a trace session.
=20
-- `__init__(data, sample=3DNone, stat=3DNone, context_switch=3DNone, call_=
return=3DNone, itrace=3DNone, vmlinux=3DNone, kallsyms=3DNone, symfs=3DNone=
, inline=3DFalse, show_kernel_path=3DTrue, demangle=3DTrue, demangle_kernel=
=3DFalse)`: Creates a new session. `data` is a `perf.data` object. `sample`=
 is a callback function called for each sample event. `vmlinux`, `kallsyms`=
, and `symfs` configure symbol resolution paths. `inline` resolves inlined =
functions in callchains, which are then flagged by `callchain_node.inlined`=
. `show_kernel_path` reports the kernel DSO by its vmlinux path rather than=
 `[kernel.kallsyms]`. `demangle` and `demangle_kernel` demangle user space =
and kernel symbol names. When run by `perf script`, the defaults of `inline=
`, `show_kernel_path`, `demangle` and `demangle_kernel` are the values of `=
--inline`/`--no-inline`, `--show-kernel-path`, `--demangle`/`--no-demangle`=
 and `--demangle-kernel`.
+- `__init__(data, sample=3DNone, stat=3DNone, context_switch=3DNone, call_=
return=3DNone, itrace=3DNone, vmlinux=3DNone, kallsyms=3DNone, symfs=3DNone=
, inline=3DFalse, show_kernel_path=3DTrue, demangle=3DTrue, demangle_kernel=
=3DFalse, max_stack=3D127)`: Creates a new session. `data` is a `perf.data`=
 object. `sample` is a callback function called for each sample event. `vml=
inux`, `kallsyms`, and `symfs` configure symbol resolution paths. `inline` =
resolves inlined functions in callchains, which are then flagged by `callch=
ain_node.inlined`. `show_kernel_path` reports the kernel DSO by its vmlinux=
 path rather than `[kernel.kallsyms]`. `demangle` and `demangle_kernel` dem=
angle user space and kernel symbol names. `max_stack` limits the number of =
resolved callchain entries. When run by `perf script`, the defaults of `inl=
ine`, `show_kernel_path`, `demangle`, `demangle_kernel` and `max_stack` are=
 the values of `--inline`/`--no-inline`, `--show-kernel-path`, `--demangle`=
/`--no-demangle`, `--demangle-kernel` and `--max-stack`.
 - `process_events()`: Reads the trace data and calls the sample callback f=
or each event.
 - `find_thread(pid, tid=3D-1)`: Returns the thread associated with a PID/T=
ID.
 - `e_machine`: ELF machine architecture ID (`EM_*`) of the session.
diff --git a/tools/perf/builtin-script.c b/tools/perf/builtin-script.c
index 0936cf711e8c..c1e6ce1f0eaf 100644
--- a/tools/perf/builtin-script.c
+++ b/tools/perf/builtin-script.c
@@ -4435,6 +4435,7 @@ int cmd_script(int argc, const char **argv)
 		};
 		struct sigaction old_int, old_quit, old_term;
 		sigset_t block_mask, old_mask;
+		char max_stack_str[16];
=20
 		if (is_python && is_legacy_python_script(script_name)) {
 			pr_err("Error: '%s' uses the removed legacy embedded Python scripting A=
PI.\n"
@@ -4543,6 +4544,8 @@ int cmd_script(int argc, const char **argv)
 			setenv("PERF_SYMBOL_DEMANGLE", symbol_conf.demangle ? "1" : "0", 1);
 			setenv("PERF_SYMBOL_DEMANGLE_KERNEL",
 			       symbol_conf.demangle_kernel ? "1" : "0", 1);
+			snprintf(max_stack_str, sizeof(max_stack_str), "%u", scripting_max_stac=
k);
+			setenv("PERF_MAX_STACK", max_stack_str, 1);
=20
 			execvp(__argv[0], (char **)__argv);
 			{
diff --git a/tools/perf/python/perf.pyi b/tools/perf/python/perf.pyi
index c7f43deb84bf..d1604ab50092 100644
--- a/tools/perf/python/perf.pyi
+++ b/tools/perf/python/perf.pyi
@@ -492,7 +492,8 @@ class session:
         inline: bool =3D ...,
         show_kernel_path: bool =3D ...,
         demangle: bool =3D ...,
-        demangle_kernel: bool =3D ...
+        demangle_kernel: bool =3D ...,
+        max_stack: int =3D ...
     ) -> None:
         """Initialize a perf session.
=20
@@ -513,6 +514,9 @@ class session:
             demangle_kernel: Demangle kernel symbol names. Defaults to the
                 PERF_SYMBOL_DEMANGLE_KERNEL environment variable set by pe=
rf
                 script, otherwise False.
+            max_stack: Maximum number of callchain entries to resolve.
+                Defaults to the PERF_MAX_STACK environment variable set by
+                perf script, otherwise 127.
         """
         ...
     e_machine: int
diff --git a/tools/perf/util/python.c b/tools/perf/util/python.c
index fe468a0f0aa4..7ddc127e3ef6 100644
--- a/tools/perf/util/python.c
+++ b/tools/perf/util/python.c
@@ -1088,6 +1088,12 @@ static PyTypeObject pyrf_callchain__type =3D {
 	.tp_as_sequence	=3D &pyrf_callchain__sequence_methods,
 };
=20
+/*
+ * Maximum number of callchain entries to resolve, set from the active
+ * perf.session like the symbol_conf settings.
+ */
+static int pyrf_max_stack =3D PERF_MAX_STACK_DEPTH;
+
 static int pyrf_sample_event__resolve_callchain(struct pyrf_event *pevent)
 {
 	struct callchain_cursor *cursor;
@@ -1102,7 +1108,7 @@ static int pyrf_sample_event__resolve_callchain(struc=
t pyrf_event *pevent)
=20
 	cursor =3D get_tls_callchain_cursor();
 	if (thread__resolve_callchain(pevent->al.thread, cursor, pevent->sample,
-				      NULL, NULL, PERF_MAX_STACK_DEPTH) !=3D 0)
+				      NULL, NULL, pyrf_max_stack) !=3D 0)
 		return 0;
=20
 	callchain_cursor_commit(cursor);
@@ -4252,6 +4258,7 @@ struct pyrf_session {
 	bool show_kernel_path;
 	bool demangle;
 	bool demangle_kernel;
+	int max_stack;
 };
=20
 struct pyrf_call_return {
@@ -4979,6 +4986,26 @@ static bool pyrf_getenv_bool(const char *name, bool =
def)
 	return strcmp(str, "0") !=3D 0;
 }
=20
+/* Return @def when the environment variable is unset or empty. */
+static long pyrf_getenv_long(const char *name, long min, long max, long de=
f)
+{
+	const char *str =3D getenv(name);
+	char *end;
+	long val;
+
+	if (str && str[0]) {
+		errno =3D 0;
+		val =3D strtol(str, &end, 10);
+		if (*end || errno || val < min || val > max) {
+			PyErr_Format(PyExc_ValueError, "invalid %s value: %s",
+				     name, str);
+			return -1;
+		}
+		return val;
+	}
+	return def;
+}
+
 static PyObject *pyrf_session__new(PyTypeObject *type, PyObject *args, PyO=
bject *kwargs)
 {
 	struct pyrf_data *pdata;
@@ -4988,22 +5015,39 @@ static PyObject *pyrf_session__new(PyTypeObject *ty=
pe, PyObject *args, PyObject
 	char *vmlinux_str =3D NULL, *kallsyms_str =3D NULL, *symfs_str =3D NULL;
 	int inline_arg =3D -1, show_kernel_path_arg =3D -1;
 	int demangle_arg =3D -1, demangle_kernel_arg =3D -1;
+	PyObject *max_stack_obj =3D NULL;
+	long max_stack_arg =3D -1;
 	static char *kwlist[] =3D { "data", "sample", "stat", "context_switch",
 				  "call_return", "itrace", "vmlinux", "kallsyms",
 				  "symfs", "inline", "show_kernel_path",
-				  "demangle", "demangle_kernel", NULL };
+				  "demangle", "demangle_kernel", "max_stack",
+				  NULL };
 	struct pyrf_session *psession;
 	struct perf_session *session;
=20
-	if (!PyArg_ParseTupleAndKeywords(args, kwargs, "O!|OOOOzzzzpppp", kwlist,
+	if (!PyArg_ParseTupleAndKeywords(args, kwargs, "O!|OOOOzzzzppppO", kwlist,
 					 &pyrf_data__type, &pdata,
 					 &sample, &stat, &context_switch,
 					 &call_return, &itrace_str,
 					 &vmlinux_str, &kallsyms_str, &symfs_str,
 					 &inline_arg, &show_kernel_path_arg,
-					 &demangle_arg, &demangle_kernel_arg))
+					 &demangle_arg, &demangle_kernel_arg,
+					 &max_stack_obj))
 		return NULL;
=20
+	if (max_stack_obj) {
+		max_stack_arg =3D PyLong_AsLong(max_stack_obj);
+
+		if (max_stack_arg =3D=3D -1 && PyErr_Occurred())
+			return NULL;
+		if (max_stack_arg < 0 || max_stack_arg > INT_MAX) {
+			PyErr_Format(PyExc_ValueError,
+				     "invalid max_stack value: %ld",
+				     max_stack_arg);
+			return NULL;
+		}
+	}
+
 	psession =3D PyObject_New(struct pyrf_session, type);
 	if (!psession)
 		return NULL;
@@ -5027,6 +5071,7 @@ static PyObject *pyrf_session__new(PyTypeObject *type=
, PyObject *args, PyObject
 	psession->show_kernel_path =3D true;
 	psession->demangle =3D true;
 	psession->demangle_kernel =3D false;
+	psession->max_stack =3D PERF_MAX_STACK_DEPTH;
 	psession->pdata =3D NULL;
 	memset(&psession->itrace_opts, 0, sizeof(psession->itrace_opts));
=20
@@ -5152,6 +5197,16 @@ static PyObject *pyrf_session__new(PyTypeObject *typ=
e, PyObject *args, PyObject
 	psession->demangle_kernel =3D demangle_kernel_arg >=3D 0 ? demangle_kerne=
l_arg :
 		pyrf_getenv_bool("PERF_SYMBOL_DEMANGLE_KERNEL", psession->demangle_kerne=
l);
=20
+	if (max_stack_arg >=3D 0)
+		psession->max_stack =3D max_stack_arg;
+	else {
+		long val =3D pyrf_getenv_long("PERF_MAX_STACK", 0, INT_MAX, psession->ma=
x_stack);
+
+		if (val =3D=3D -1 && PyErr_Occurred())
+			goto err_out;
+		psession->max_stack =3D val;
+	}
+
 	if (pyrf_session__active) {
 		PyErr_SetString(PyExc_RuntimeError,
 				"Another perf.session is currently active");
@@ -5166,6 +5221,7 @@ static PyObject *pyrf_session__new(PyTypeObject *type=
, PyObject *args, PyObject
 	symbol_conf.show_kernel_path =3D psession->show_kernel_path;
 	symbol_conf.demangle =3D psession->demangle;
 	symbol_conf.demangle_kernel =3D psession->demangle_kernel;
+	pyrf_max_stack =3D psession->max_stack;
=20
 	/* Reading the header of a pipe may block, let other python threads run. =
*/
 	pyrf_session__active =3D psession;
@@ -5240,6 +5296,7 @@ static PyObject *pyrf_session__find_thread_events(str=
uct pyrf_session *psession)
 	symbol_conf.show_kernel_path =3D psession->show_kernel_path;
 	symbol_conf.demangle =3D psession->demangle;
 	symbol_conf.demangle_kernel =3D psession->demangle_kernel;
+	pyrf_max_stack =3D psession->max_stack;
=20
 	psession->callback_raised =3D false;
 	/* Callbacks that use python acquire the GIL, see pyrf_session_tool__samp=
le(). */
--=20
2.53.0

