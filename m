Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742026;
	b=ywmPMLpYE9k67bFVpfz10T+CbkCqX9P4r8Zkm3l0Rpx3RqFt2sFa2optc6GgQpYXJa37
	 zZc6HfuS/KoQ24rNsBkopUCXQnMXASMpF2MFVNip2jfWl0aoo3NG118lvGPjeMeBCAtMP
	 rcL4oS/J3uc7zCbQ2lMJwos+qFnZktcRBRc4mkrdUuj6drdNGFBLhf6kaq+ovg1Fphosn
	 rvvVSE1ivejjQYcQWctnr/7DlQnV/c+HkwY37k14bpNjb17tBpdpJUXRFBtRGyOv+Pf5r
	 XPwtLAiff3yBEORnLQffy90aR/i4qGXwdHvSF8Pv4zAcwqTOZu0LYMvlrzO25ZmsY8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742026;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mUsnvZB2SJQ2lWITUXZU9mHVGGtxk4pYY/C1j8UDcbQ=;
	b=wsBR1I3kq+kSkLZSVMxOMdpXCaEj4w8NmSqa+o8JmmatMUdc3+SkiqEkZyE936kXqjp1
	 p+w+tA+4cLk0zoJtzre6PQC/7MjGAc9WSV3bQ/k2QU5slzXrmyPXze2VPrhTkp9omnDT5
	 OYctoxQ5MICYxSRmsUwrivRvn3CBEdJeOt6ti3PLWNZwMQT/ddpdY0tNzNREDoUAdY2op
	 Udil3iZ3ZVzL0MfDEp9hKu9PpgmnwllVm3eavCtr6TBoLoZPu1YTPphQ+NKTgmbnR4pZv
	 gmTM9roLL9Kf352taMo3BgBfxl3ENkUp6z4vnuP46pquItTXjGYUisXv5hNvNf4kjOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Sdv1U0O2;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92D39606A682;
	Tue,  8 Dec 2026 15:00:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92D39606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Sdv1U0O2
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8F0DcZ1144164;
	Tue, 8 Dec 2026 15:00:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=mUsnvZB2SJQ2lWITU
	XZU9mHVGGtxk4pYY/C1j8UDcbQ=; b=Sdv1U0O2YRsGpgAa4+VAiYkonN7E8pTmb
	yfAJO5zRv2cRuQ9NEmyKei7Q2SHmu0zgmjghvS2++06VDGilhv5xxafGZovX6vZw
	5eYCZanuWvsLofzGEfGIDS5Pt2InczHS/mfurMYE/dGB6btosOljWr+XE8y1cmDc
	tsU2um6c2ZoUBjiS7LvT0pzfiTsFVRVOSk6iSWJCNNi6cLkLi4n8UmN7MOkd3t9n
	cMOG5TYgTW1d5n5DEH47iBGWSm3MI7KNLIHsm+v0j2ODikwwoPVPMY7F7diYC+Fx
	Os12PIYzNISo6a47w2xb7jLca94DFE+8UhWHcMBBfRxode/mFllgg==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qb9uj-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 15:00:17 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8EnGGw3156730;
	Tue, 8 Dec 2026 15:00:16 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcy5h2m6q-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 15:00:16 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com [10.39.53.233])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8F0EY415729300
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 15:00:14 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B5BF65804E;
	Tue,  8 Dec 2026 15:00:14 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3F29158056;
	Tue,  8 Dec 2026 15:00:12 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 15:00:12 +0000 (GMT)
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
Subject: [PATCH v3 5/5] perf python: Honor perf script --demangle and --demangle-kernel
Date: Tue,  8 Dec 2026 15:59:59 +0100
Message-ID: <20261208145953.3851265-12-jremus@linux.ibm.com>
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
Content-Transfer-Encoding: quoted-printable
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: xATKyMrCD2QTCVs4WcN8gzDFPqD3_B5h
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1MiBTYWx0ZWRfX3CuzPVCKBz47
 B8oOSECExdApptalEA7hddWfjDJGqx3X7SldYfO6DhPARtKs1KOf219RRMJ6i2TCQ6Ca9sfIRmS
 vu/iY7ZRRvyBgUL6xioWD+wZPN9W7alVUKdOCEWOwb26wEf2A2/XK3DfDNpRflo/SuuWbBNiKZJ
 G0WpjoCtqHJEV/oVhsqIuQ8kBGcMGokuqnrZYJ3VRpp+h+IcBJz9KRO4wy/0G7t0Qs4UsaSRDpg
 gcgQdDKGLjaGWlir/d/lqYEEpOvpLPp2l1wJ8mB7R8JD8r+BBENnzLYnRYdhishbEOCbj8lK3gi
 N1oo1CO9c/oFmzRj5Td3TUUSf1qclmzN8nGAcaXxzqT6XJjfbZvHXRcdFr4vuk+mQ+k3RbNScsK
 lsU25Bhh46FCkN9vgHNPoyZVtE1JUUKJn1+ckWbRdmnQorGFdmZ+LuRMz2mrmVpSuHjosQlhtR6
 oJQhnoKbJ4Nx+MzqxIQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1MiBTYWx0ZWRfX7fUvE/ER8aHp
 zn32vyPrH8AC1kAEr+4LOE/rM550iXnlNN8XYLVsOyU15PPjsRi0HGPvH9rOXxsM4guLJTpa+yv
 7ArTaRFUNpMDMe76gPLsNdc/IZfQNJo=
X-Proofpoint-GUID: q5eaS0M3aZrUr0FidqH8801YwHtE_ZcR
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b181b81 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=7hYz2GLuAegp26VjH1wA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1015 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080052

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

Notes (jremus):
    Changes in v3:
    - Update to changed pyrf_getenv_bool().

 .../perf/Documentation/perf-script-python.txt | 12 +++++----
 tools/perf/builtin-script.c                   |  3 +++
 tools/perf/python/perf.pyi                    |  8 ++++++
 tools/perf/util/python.c                      | 25 +++++++++++++++++--
 4 files changed, 41 insertions(+), 7 deletions(-)

diff --git a/tools/perf/Documentation/perf-script-python.txt b/tools/perf/D=
ocumentation/perf-script-python.txt
index e7a919892bd1..5104cd7de717 100644
--- a/tools/perf/Documentation/perf-script-python.txt
+++ b/tools/perf/Documentation/perf-script-python.txt
@@ -19,10 +19,12 @@ trace data recorded by `perf record`.
 With the removal of embedded Python interpreter from `perf`, scripts
 are now run as standalone Python programs that import the `perf`
 module to access trace data. Symbol configuration options (`--vmlinux`,
-`--kallsyms`, `--symfs`, `--inline`/`--no-inline` and `--show-kernel-path`=
),
-`--max-stack` and `--itrace` options passed to `perf script` are forwarded=
 via
-`PERF_SYMBOL_*`, `PERF_MAX_STACK` and `PERF_ITRACE` environment variables =
to
-`perf.session`, and can also be passed directly to `perf.session`.
+`--kallsyms`, `--symfs`, `--inline`/`--no-inline`, `--show-kernel-path`,
+`--demangle`/`--no-demangle` and `--demangle-kernel`),
+`--max-stack` and `--itrace` options passed to `perf script`
+are forwarded via `PERF_SYMBOL_*`, `PERF_MAX_STACK` and `PERF_ITRACE`
+environment variables to `perf.session`, and can also be passed directly to
+`perf.session`.
 Trace filtering command-line
 options (`-C`, `-c`, `--pid`, `--tid`, `--time`, `--dlfilter`, `--dlarg`) =
passed
 to `perf script` are not applied to standalone scripts.
@@ -119,7 +121,7 @@ perf.session
=20
 Manages a trace session.
=20
-- `__init__(data, sample=3DNone, stat=3DNone, context_switch=3DNone, call_=
return=3DNone, itrace=3DNone, vmlinux=3DNone, kallsyms=3DNone, symfs=3DNone=
, inline=3DFalse, show_kernel_path=3DTrue, max_stack=3D127)`: Creates a new=
 session. `data` is a `perf.data` object. `sample` is a callback function c=
alled for each sample event. `vmlinux`, `kallsyms`, and `symfs` configure s=
ymbol resolution paths. `inline` resolves inlined functions in callchains, =
which are then flagged by `callchain_node.inlined`. `show_kernel_path` repo=
rts the kernel DSO by its vmlinux path rather than `[kernel.kallsyms]`. `ma=
x_stack` limits the number of resolved callchain entries. When run by `perf=
 script`, the defaults of `inline`, `show_kernel_path` and `max_stack` are =
the values of `--inline`/`--no-inline`, `--show-kernel-path` and `--max-sta=
ck`.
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
index 27145cd97f57..c1e6ce1f0eaf 100644
--- a/tools/perf/builtin-script.c
+++ b/tools/perf/builtin-script.c
@@ -4541,6 +4541,9 @@ int cmd_script(int argc, const char **argv)
 			setenv("PERF_SYMBOL_INLINE", symbol_conf.inline_name ? "1" : "0", 1);
 			setenv("PERF_SYMBOL_SHOW_KERNEL_PATH",
 			       symbol_conf.show_kernel_path ? "1" : "0", 1);
+			setenv("PERF_SYMBOL_DEMANGLE", symbol_conf.demangle ? "1" : "0", 1);
+			setenv("PERF_SYMBOL_DEMANGLE_KERNEL",
+			       symbol_conf.demangle_kernel ? "1" : "0", 1);
 			snprintf(max_stack_str, sizeof(max_stack_str), "%u", scripting_max_stac=
k);
 			setenv("PERF_MAX_STACK", max_stack_str, 1);
=20
diff --git a/tools/perf/python/perf.pyi b/tools/perf/python/perf.pyi
index fff028b4ddad..d1604ab50092 100644
--- a/tools/perf/python/perf.pyi
+++ b/tools/perf/python/perf.pyi
@@ -491,6 +491,8 @@ class session:
         symfs: Optional[str] =3D None,
         inline: bool =3D ...,
         show_kernel_path: bool =3D ...,
+        demangle: bool =3D ...,
+        demangle_kernel: bool =3D ...,
         max_stack: int =3D ...
     ) -> None:
         """Initialize a perf session.
@@ -506,6 +508,12 @@ class session:
                 than [kernel.kallsyms]. Defaults to the
                 PERF_SYMBOL_SHOW_KERNEL_PATH environment variable set by
                 perf script, otherwise True.
+            demangle: Demangle user space symbol names. Defaults to the
+                PERF_SYMBOL_DEMANGLE environment variable set by perf scri=
pt,
+                otherwise True.
+            demangle_kernel: Demangle kernel symbol names. Defaults to the
+                PERF_SYMBOL_DEMANGLE_KERNEL environment variable set by pe=
rf
+                script, otherwise False.
             max_stack: Maximum number of callchain entries to resolve.
                 Defaults to the PERF_MAX_STACK environment variable set by
                 perf script, otherwise 127.
diff --git a/tools/perf/util/python.c b/tools/perf/util/python.c
index 10694793bcc0..7ffbb07472b3 100644
--- a/tools/perf/util/python.c
+++ b/tools/perf/util/python.c
@@ -4257,6 +4257,8 @@ struct pyrf_session {
 	char *symfs;
 	bool inline_name;
 	bool show_kernel_path;
+	bool demangle;
+	bool demangle_kernel;
 	int max_stack;
 };
=20
@@ -5023,21 +5025,24 @@ static PyObject *pyrf_session__new(PyTypeObject *ty=
pe, PyObject *args, PyObject
 	char *itrace_str =3D NULL;
 	char *vmlinux_str =3D NULL, *kallsyms_str =3D NULL, *symfs_str =3D NULL;
 	int inline_arg =3D -1, show_kernel_path_arg =3D -1, flag;
+	int demangle_arg =3D -1, demangle_kernel_arg =3D -1;
 	PyObject *max_stack_obj =3D NULL;
 	long max_stack_arg =3D -1;
 	static char *kwlist[] =3D { "data", "sample", "stat", "context_switch",
 				  "call_return", "itrace", "vmlinux", "kallsyms",
 				  "symfs", "inline", "show_kernel_path",
-				  "max_stack", NULL };
+				  "demangle", "demangle_kernel", "max_stack",
+				  NULL };
 	struct pyrf_session *psession;
 	struct perf_session *session;
=20
-	if (!PyArg_ParseTupleAndKeywords(args, kwargs, "O!|OOOOzzzzppO", kwlist,
+	if (!PyArg_ParseTupleAndKeywords(args, kwargs, "O!|OOOOzzzzppppO", kwlist,
 					 &pyrf_data__type, &pdata,
 					 &sample, &stat, &context_switch,
 					 &call_return, &itrace_str,
 					 &vmlinux_str, &kallsyms_str, &symfs_str,
 					 &inline_arg, &show_kernel_path_arg,
+					 &demangle_arg, &demangle_kernel_arg,
 					 &max_stack_obj))
 		return NULL;
=20
@@ -5075,6 +5080,8 @@ static PyObject *pyrf_session__new(PyTypeObject *type=
, PyObject *args, PyObject
 	psession->symfs =3D NULL;
 	psession->inline_name =3D false;
 	psession->show_kernel_path =3D true;
+	psession->demangle =3D true;
+	psession->demangle_kernel =3D false;
 	psession->max_stack =3D PERF_MAX_STACK_DEPTH;
 	psession->pdata =3D NULL;
 	memset(&psession->itrace_opts, 0, sizeof(psession->itrace_opts));
@@ -5202,6 +5209,16 @@ static PyObject *pyrf_session__new(PyTypeObject *typ=
e, PyObject *args, PyObject
 	if (flag < 0)
 		goto err_out;
 	psession->show_kernel_path =3D flag;
+	flag =3D demangle_arg >=3D 0 ? demangle_arg :
+		pyrf_getenv_bool("PERF_SYMBOL_DEMANGLE", psession->demangle);
+	if (flag < 0)
+		goto err_out;
+	psession->demangle =3D flag;
+	flag =3D demangle_kernel_arg >=3D 0 ? demangle_kernel_arg :
+		pyrf_getenv_bool("PERF_SYMBOL_DEMANGLE_KERNEL", psession->demangle_kerne=
l);
+	if (flag < 0)
+		goto err_out;
+	psession->demangle_kernel =3D flag;
=20
 	if (max_stack_arg >=3D 0)
 		psession->max_stack =3D max_stack_arg;
@@ -5228,6 +5245,8 @@ static PyObject *pyrf_session__new(PyTypeObject *type=
, PyObject *args, PyObject
 	symbol_conf.use_callchain =3D true;
 	symbol_conf.inline_name =3D psession->inline_name;
 	symbol_conf.show_kernel_path =3D psession->show_kernel_path;
+	symbol_conf.demangle =3D psession->demangle;
+	symbol_conf.demangle_kernel =3D psession->demangle_kernel;
 	pyrf_max_stack =3D psession->max_stack;
=20
 	/* Reading the header of a pipe may block, let other python threads run. =
*/
@@ -5301,6 +5320,8 @@ static PyObject *pyrf_session__find_thread_events(str=
uct pyrf_session *psession)
 	symbol_conf.symfs =3D psession->symfs ?: "";
 	symbol_conf.inline_name =3D psession->inline_name;
 	symbol_conf.show_kernel_path =3D psession->show_kernel_path;
+	symbol_conf.demangle =3D psession->demangle;
+	symbol_conf.demangle_kernel =3D psession->demangle_kernel;
 	pyrf_max_stack =3D psession->max_stack;
=20
 	psession->callback_raised =3D false;
--=20
2.53.0

