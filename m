Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795950215;
	b=4hw8YKJzCLaKnwLXcRwmVdaFmsHLSlThfndbDn//NROcO3ZYB0caTDX73w5uh7PTVNmG
	 k4Y5nTMhd+5WPibQMj7qAFKH5IBm/iuwLUb/GSWiamAWgJYZ3+YejLSV93vQO7bNQumSh
	 ZZ2P23OVi/gesYe2C2d9b3qo3pTUNKEkP8KTmIhoOA1ftpU719Dxx9hjbwdUgaaI6ieiv
	 VYM3k/4vU0URC5SrYXMXG5p2s5f2XFlrqW94z5daXT4MFMv8/7TB9V5WuzafLRM9VUEcj
	 ZiY4giayUs9D8im0cRX2rhqzvnvH1kDvaFbfMtGcWRcl0vygDjyCkpa45IFzrLYOBYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795950215;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Content-Type:Mime-Version:Subject:
	 From:In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:
	 References:To:X-Mailer:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZXQcYMgDn157m37RZl3xnREnstChVXLjFUsQCnz8eG4=;
	b=pUsxuF9AH2z5Ji1XvSbx8mr5odwvshVrCV8BrPnXRznAiP3dSsQMa81ua4spEG1tqKzc
	 eYWAu/eV0UfmnNP/JU10KQAxSGCmBF656IWg4o14wvya75pfDJMOxaEDm4CSLkfkwmY3q
	 WO9JjJH4YaHR0Og82G+BOHLR1HCQLjUnYBxepQNRgehXqlntIGgd7kLIB+v8Y4cfGyl0I
	 W0f/KGS5846Vvb7B+7bNF4c//c7B/LhAvk/RJuASsnVgUJ16zE6kBaCV9cBIg3M+Nl4T2
	 4OkzOzYDin7LZtVpLsLQgC2O9lMuvPDvfvGlyHPYfkLPkPCqYkQBA+3xYnCbr4xzuzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=hFk3f4Zi;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4F00606A31C;
	Sun, 29 Nov 2026 11:03:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4F00606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=hFk3f4Zi
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATAZ2oR083755;
	Sun, 29 Nov 2026 11:02:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=ZXQcYM
	gDn157m37RZl3xnREnstChVXLjFUsQCnz8eG4=; b=hFk3f4ZiCxWtLiSlXui5yK
	0ulDD8fMBZtbVBFQadnbuounCBVRtakJg8THpW8Qw0JY+STuL4IqzQsyIBCCHEcD
	C6bBpcDylieGPD/fF4Ypq/cqi898DIDTpd8bXHPuEPhY7HkIROx6iexqaOU/944e
	m+S7mA+GGwTfhWCR0uDT6eB7lH6LRnaiGAAGlHlfgnPt+wzjsljSM3ZAlQKhDo2U
	ILUdiBtrdvul/iRBeb3Zec7OxjtpYwlq911JngMbLrRRZLhxRubhiZ/Nyx2siupS
	V1RIkDro1sUadgXklAFacksc58/U8uM1GpSIOlGODjO60kvfvXgF8kSYcoSiBQ5Q
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7mck42r9-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 29 Nov 2026 11:02:52 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATALc1x2477180;
	Sun, 29 Nov 2026 11:02:52 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4j899s1aw6-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 29 Nov 2026 11:02:51 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6ATB2o3M41615618
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 29 Nov 2026 11:02:50 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 072012004F;
	Sun, 29 Nov 2026 11:02:50 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 134A120043;
	Sun, 29 Nov 2026 11:02:47 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.124.209.15])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Sun, 29 Nov 2026 11:02:46 +0000 (GMT)
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.300.41.1.7\))
Subject: Re: [PATCH v13 00/19] perf coverage: A harness for perf, and the
 fixes it found
From: Athira Rajeev <atrajeev@linux.ibm.com>
In-Reply-To: <20261125192312.34134-1-acme@kernel.org>
Date: Sun, 29 Nov 2026 16:32:33 +0530
Cc: Namhyung Kim <namhyung@kernel.org>, Ingo Molnar <mingo@kernel.org>,
        Thomas Gleixner <tglx@linutronix.de>,
        James Clark <james.clark@linaro.org>, Jiri Olsa <jolsa@kernel.org>,
        Ian Rogers <irogers@google.com>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Clark Williams <williams@redhat.com>, linux-kernel@vger.kernel.org,
        linux-perf-users@vger.kernel.org,
        Arnaldo Carvalho de Melo <acme@redhat.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <66F9D915-DB49-4567-B42E-9721EFFE03E7@linux.ibm.com>
References: <20261125192312.34134-1-acme@kernel.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>
X-Mailer: Apple Mail (2.3864.300.41.1.7)
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA0MiBTYWx0ZWRfXwJROZDAU0yMh
 s/kDY0hICKM1kj0MUb6axf3zAvqhJCajwLmnPiRmcPelgtM6Z4YErK8xxv1yQKVMu4vaOL3ymf+
 u8sHMDSPtGOGrxDex5Dqb4HFyP4EKMU=
X-Authority-Analysis: v=2.4 cv=MtfHeGae c=1 sm=1 tr=0 ts=6b0c065d cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8
 a=20KFwNOVAAAA:8 a=VnNF1IyMAAAA:8 a=UJ1a9JDP9z05ETqp_GwA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA0MiBTYWx0ZWRfX+dyRZyu+JjxK
 qzrE+OIb+m0pa6e5WJng8UGiBjzhC1lxlRcm1rDkzwMptIbqLPE7qgEIIVwpzsnXgCgZcNmCEoR
 J7FQe1lWdHsKHVcmNyYR8LG9jEublrij0fY48HVMj0r9+M6dO+C3FvoVhqAK/j0Dn76dL7+uqJl
 6YKBxc4e/M71CX2mLr8fVMCVXk0wcD2oz8Do4FL/cZ2IEyoeLBZS+PguYj8ZXQJYpQkBJuYfU3r
 ipuY4/xfFgciU9WTLyVki+fnCkMKaQ8wZC97ZkgsgNqkVJJqug/xy51Ih+v2lR1V28RRjqcOtaQ
 Av9dZEKwCFbzKlmIUD2VXD/T7PqMHBMFJwSGjeZPbdX3pgojB1nN4HlgBwOOseuLXH0kvRMvKbN
 2YJMxhpXsjS7YvmKNX6UEUB/uA4k3CkaxKdxE5Sb8IXhg+YhH1oekhvasRVQLOtPRNew3gJQo2Q
 zZQYYoo7OOGAJ3Ee3gg==
X-Proofpoint-GUID: OXi81ZOl3ud6u-xjOl3SRdsMpCH3-OQ-
X-Proofpoint-ORIG-GUID: 5tHcLZewp43ZbVjI7HD6Do1VPwUKWvfY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 clxscore=1011 priorityscore=1501 lowpriorityscore=0 suspectscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611290042



> On 26 Nov 2026, at 12:52=E2=80=AFAM, Arnaldo Carvalho de Melo =
<acme@kernel.org> wrote:
>=20
> From: Arnaldo Carvalho de Melo <acme@redhat.com>
>=20
> Hi,
>=20
> Nothing measured how much of perf the test suite reaches.  Patches =
18-19
> add coverage.sh, which builds perf with clang source based coverage, =
runs
> the full test suite and reports line and function coverage, and
> coverage-table.sh, which renders the biggest uncovered gaps over the
> whole tree, not only the files the tests already touch.
>=20
> Patches 1-7 are the fixes the first runs found, 8-17 their tests and =
the
> test fixes.  1 is a build fix for the GTK UI, which the coverage build
> needs; 5 and 6 are parser changes, not regression fixes.
>=20
>  - The GTK UI was not linked with EXTRA_CFLAGS, so the coverage build
>    never saw its counters (1).
>  - Absolute addressing was missing from the data type resolver (2);
>    movabs was not parsed (6).
>  - --insn-stat was printed before the samples were accounted (3).
>  - FEATURE-DUMP did not record features checked outside FEATURE_TESTS
>    (4).
>  - The flexible array member row showed 0.00% while the member said
>    100.00% (7).
>=20
>  - Tests cover the x86 operand parser (8), DW_OP_addrx globals (9, =
test
>    only: fixed upstream by c3991e42f58a3650), the flexible array path
>    (10), a struct pointer kept in a register at -O2 (11) and annotate
>    stats (12).
>  - Intel PT virtual LBR, dlfilter zeroed IP and LBR inline unwinding
>    test fixes (13-15).
>=20
> The full root run used for this series, with clang DWARF 4 on this AMD
> host, measured 112185 of 236044 lines (47.53%), 86374 of 174097 in
> tools/perf/ (49.61%), 170 passed, 160 subtests, 27 skipped and one
> failure (21.2, the known Tracepoint event kernel regression).  The =
total
> includes libbpf and the dlfilters; the Rust workload is built and run =
but
> is not instrumented.
>=20
> That one failure makes the coverage target exit 1 after writing the
> report and the baseline; the data above is from that completed run.
>=20
> On aarch64 (Raspberry Pi 4, Cortex-A72, clang 19), the full suite as
> root, run sequentially, measured 101119 of 232961 lines (43.41%), =
75800
> of 171070 in tools/perf/ (44.31%), 142 passed, 133 subtests, 47 =
skipped,
> two timed out and one failed (130, the stat test; 17 now selects an
> absent CPU instead of an online one).  The parallel test mode starts
> every test at once and times out on the four cores, hence --sequential
> and --timeout (18).
>=20
> The harness, the tests and the review fixes were developed with an AI
> coding assistant (OpenCode): it drafted the scripts and tests, ran the
> coverage probes, and proposed the fixes for the review findings.  This
> round's edits were built and re-run with the annotate and data type
> tests; the coverage table was regenerated from a test suite run.
>=20
> What changed from v12:
>=20
>  - 2, 5, 8: take a bare hex operand for an absolute address only in
>    AT&T disassembly, where an immediate carries $; Intel syntax prints
>    both bare (Namhyung).  The operand parser test now covers it.
>  - 3, 12: print the stats before the annotations in stdio without
>    --code-with-type, where they are final after the resort, and after
>    them where they are still counted during the output (Namhyung).
>  - 19: one executed/total count and one coverage bar per metric, lines
>    and funcs in the same format (Namhyung).  Ship the script =
executable
>    so the Make target and coverage.sh can run it; skip zero-line files
>    in -f so they take the missing-data error path.
>=20
> What changed from v11:
>=20
>  - 12: skip the archs without operand extraction, whose insn-stat
>    totals are zero by design; compare the bad counters numerically.
>  - 18: keep the built python extension so a second root run passes
>    the python tests, purging only its setuptools object cache.
>=20
> Best regards,
>=20
> - Arnaldo
Hi Arnaldo,

Thanks for adding coverage support to perf. I tried this on powerpc and =
it
helps to see where the coverage gaps are.

Steps and adding just snippet:

$ make -C tools/perf coverage-prep
$ make -C tools/perf coverage
$ make -C tools/perf coverage-table COVERAGE_ARGS=3D"--all"

Output of 'make -C tools/perf coverage':

warning: some tests failed, coverage is still collected
=3D=3D> Merging 1930 profile files (3.7G)
=3D=3D> Generating report
warning: 2 functions have mismatched data

Total: 93762 of 212725 lines covered (44.08%)
perf: 72088 of 152293 lines covered (47.34%)

Baseline saved: /root/perf-tools-next/tools/perf/cov/baseline.txt

tools/perf (no tests/ or bench/), 100+ executable lines:
the 20 biggest uncovered gaps, start here when adding coverage tests.
--all for every file: make -C tools/perf coverage-table =
COVERAGE_ARGS=3D"=E2=80=94all=E2=80=9D

=
=E2=94=8C=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=AC=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=AC=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=AC=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=AC=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=90
=E2=94=82 File                                     =E2=94=82         =
Lines =E2=94=82         Coverage          =E2=94=82         Funcs =E2=94=82=
         Coverage          =E2=94=82
=
=E2=94=9C=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=BC=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=BC=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=BC=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=BC=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=A4
=E2=94=82 util/intel-pt.c                          =E2=94=82        =
0/3244 =E2=94=82 =E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=
=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91=E2=96=91=E2=96=91   0.0% =E2=94=82         0/143 =E2=94=82 =
=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=
=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91   0.0% =E2=94=82
=E2=94=82 util/intel-pt-decoder/intel-pt-decoder.c =E2=94=82        =
0/3208 =E2=94=82 =E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=
=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91=E2=96=91=E2=96=91   0.0% =E2=94=82         0/119 =E2=94=82 =
=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=
=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91   0.0% =E2=94=82
=E2=94=82 builtin-script.c                         =E2=94=82      =
988/3221 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=91=E2=96=91=E2=96=91=E2=
=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91  30.7% =E2=94=82        40/124 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=91=E2=96=91=E2=96=91=E2=
=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91  32.3% =E2=94=82
=E2=94=82 builtin-sched.c                          =E2=94=82     =
1539/3737 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=91=E2=
=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91  41.2% =E2=94=82        61/141 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=91=E2=
=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91  43.3% =E2=94=82
=E2=94=82 util/auxtrace.c                          =E2=94=82       =
90/2035 =E2=94=82 =E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=
=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91=E2=96=91=E2=96=91   4.4% =E2=94=82        14/128 =E2=94=82 =
=E2=96=88=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=
=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91  10.9% =E2=94=82
=E2=94=82 util/annotate.c                          =E2=94=82      =
592/2348 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=
=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91  25.2% =E2=94=82        49/125 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=91=E2=
=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91  39.2% =E2=94=82
=E2=94=82 builtin-trace.c                          =E2=94=82     =
1942/3659 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91  53.1% =E2=94=82       135/198 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91  68.2% =E2=94=82
=E2=94=82 util/sort.c                              =E2=94=82      =
749/2427 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=91=E2=96=91=E2=96=91=E2=
=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91  30.9% =E2=94=82        70/246 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=91=E2=96=91=E2=96=91=E2=
=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91  28.5% =E2=94=82
=E2=94=82 util/session.c                           =E2=94=82     =
1038/2690 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=91=E2=96=91=E2=
=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91  38.6% =E2=94=82        60/125 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91  48.0% =E2=94=82
=E2=94=82 util/header.c                            =E2=94=82     =
2467/3941 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91  62.6% =E2=94=82       150/180 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91  83.3% =E2=94=82

For coverage =E2=80=9Call=E2=80=9D

make -C tools/perf coverage-table COVERAGE_ARGS=3D"--all"
make: Entering directory '/root/perf-tools-next/tools/perf'
every tools/perf file, tests and benches included, most covered first.

=
=E2=94=8C=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=AC=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=AC=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=AC=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=AC=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=90
=E2=94=82 File                                          =E2=94=82        =
 Lines =E2=94=82         Coverage          =E2=94=82         Funcs =E2=94=82=
         Coverage          =E2=94=82
=
=E2=94=9C=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=BC=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=BC=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=BC=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=BC=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=A4
=E2=94=82 builtin-version.c                             =E2=94=82        =
 12/12 =E2=94=82 =E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88=E2=96=88=E2=96=88 100.0% =E2=94=82           2/2 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88 100.0% =E2=94=82
=E2=94=82 tests/bitmap.c                                =E2=94=82        =
 33/33 =E2=94=82 =E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88=E2=96=88=E2=96=88 100.0% =E2=94=82           3/3 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88 100.0% =E2=94=82
=E2=94=82 tests/event_update.c                          =E2=94=82        =
 63/63 =E2=94=82 =E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88=E2=96=88=E2=96=88 100.0% =E2=94=82           5/5 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88 100.0% =E2=94=82
=E2=94=82 tests/kmod-path.c                             =E2=94=82       =
112/112 =E2=94=82 =E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88=E2=96=88=E2=96=88 100.0% =E2=94=82           3/3 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88 100.0% =E2=94=82
=E2=94=82 tests/mem.c                                   =E2=94=82        =
 34/34 =E2=94=82 =E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88=E2=96=88=E2=96=88 100.0% =E2=94=82           2/2 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88 100.0% =E2=94=82
=E2=94=82 tests/pe-file-parsing.c                       =E2=94=82        =
   4/4 =E2=94=82 =E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88=E2=96=88=E2=96=88 100.0% =E2=94=82           1/1 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88 100.0% =E2=94=82
=E2=94=82 tests/pfm.c                                   =E2=94=82        =
   6/6 =E2=94=82 =E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88=E2=96=88=E2=96=88 100.0% =E2=94=82           2/2 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88 100.0% =E2=94=82
=E2=94=82 tests/sdt.c                                   =E2=94=82        =
   4/4 =E2=94=82 =E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88=E2=96=88=E2=96=88 100.0% =E2=94=82           1/1 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88 100.0% =E2=94=82
=E2=94=82 tests/subcmd-help.c                           =E2=94=82        =
 79/79 =E2=94=82 =E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88=E2=96=88=E2=96=88 100.0% =E2=94=82           4/4 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88 100.0% =E2=94=82
=E2=94=82 tests/thread-map.c                            =E2=94=82        =
 86/86 =E2=94=82 =E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88=E2=96=88=E2=96=88 100.0% =E2=94=82           4/4 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88 100.0% =E2=94=82
=E2=94=82 tests/thread-maps-share.c                     =E2=94=82        =
 47/47 =E2=94=82 =E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88=E2=96=88=E2=96=88 100.0% =E2=94=82           1/1 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88 100.0% =E2=94=82
=E2=94=82 tests/util.c                                  =E2=94=82        =
 49/49 =E2=94=82 =E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88=E2=96=88=E2=96=88 100.0% =E2=94=82           4/4 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88 100.0% =E2=94=82
=E2=94=82 tests/workloads/datasym.c                     =E2=94=82        =
 19/19 =E2=94=82 =E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88=E2=96=88=E2=96=88 100.0% =E2=94=82           2/2 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88 100.0% =E2=94=82
=E2=94=82 tests/workloads/inlineloop.c                  =E2=94=82        =
 26/26 =E2=94=82 =E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88=E2=96=88=E2=96=88 100.0% =E2=94=82           5/5 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88 100.0% =E2=94=82
=E2=94=82 trace/beauty/fs_at_flags.c                    =E2=94=82        =
 22/22 =E2=94=82 =E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88=E2=96=88=E2=96=88 100.0% =E2=94=82           4/4 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88 100.0% =E2=94=82


Notes:
- The default table is ordered by uncovered lines, so on powerpc the
x86/arm-only files (intel-pt*, arm-spe, kvm) rank first at 0%. They
can't be exercised on this arch, so the useful targets here are
builtin-script.c, builtin-sched.c, util/annotate.c and util/sort.c.
- --all sorts the other way (most covered first) and includes tests/
and bench/.

Tested-by: Athira Rajeev <atrajeev@linux.ibm.com>

Thanks
Athira

>=20
> Arnaldo Carvalho de Melo (19):
>  perf build: Link the GTK UI with EXTRA_CFLAGS
>  perf annotate: Handle absolute addressing in data type profiling
>  perf annotate: Print the stats where the counters are final
>  perf build: Record the features checked outside FEATURE_TESTS
>  perf annotate-x86: Record immediates in a 64-bit field
>  perf annotate-x86: Parse movabs like a mov
>  perf annotate-data: Count flexible array accesses for the whole =
struct
>  perf test: Exercise the x86 operand parser
>  perf test: Exercise DW_OP_addrx global variables
>  perf test: Exercise the flexible array member path
>  perf test: Exercise data type resolution from a register
>  perf test: Exercise the annotate stats output
>  perf test: Fix the Intel PT virtual LBR check
>  perf test: Drop samples without an IP in the dlfilter test
>  perf test: Skip the LBR inline unwinding check when unsupported
>  perf test: Skip the trace summary BPF tests without kernel BTF
>  perf test: Avoid online CPUs in the offline stat test
>  perf scripts: Add a coverage harness for perf
>  perf scripts: Add a coverage table
>=20
> tools/perf/.gitignore                         |   1 +
> tools/perf/Documentation/perf-annotate.txt    |   2 +-
> tools/perf/Makefile                           |  15 +-
> tools/perf/Makefile.config                    |   8 +
> tools/perf/Makefile.perf                      |  12 +-
> tools/perf/builtin-annotate.c                 |  68 ++-
> tools/perf/scripts/coverage-table.sh          | 339 ++++++++++++
> tools/perf/scripts/coverage.sh                | 494 ++++++++++++++++++
> tools/perf/tests/Build                        |   1 +
> tools/perf/tests/annotate-ops.c               | 184 +++++++
> tools/perf/tests/builtin-test.c               |   4 +
> tools/perf/tests/shell/addr2line_inlines.sh   |  19 +-
> tools/perf/tests/shell/annotate_stats.sh      | 186 +++++++
> .../perf/tests/shell/data_type_flex_array.sh  | 135 +++++
> tools/perf/tests/shell/data_type_global.sh    |  73 +++
> tools/perf/tests/shell/data_type_register.sh  |  86 +++
> tools/perf/tests/shell/script_dlfilter.sh     |   2 +-
> tools/perf/tests/shell/stat.sh                |  21 +-
> tools/perf/tests/shell/test_intel_pt.sh       |  10 +-
> tools/perf/tests/shell/trace_summary.sh       |   9 +
> tools/perf/tests/tests.h                      |   4 +
> tools/perf/tests/workloads/Build              |   6 +
> tools/perf/tests/workloads/flex_array.c       |  71 +++
> tools/perf/tests/workloads/global_data.c      |  57 ++
> tools/perf/tests/workloads/regptr.c           |  60 +++
> tools/perf/ui/browsers/annotate-data.c        |   7 +-
> tools/perf/util/annotate-arch/annotate-x86.c  |  58 +-
> tools/perf/util/annotate-data.c               |  27 +-
> tools/perf/util/annotate-data.h               |   8 +
> tools/perf/util/annotate.c                    |  31 +-
> tools/perf/util/annotate.h                    |  13 +-
> 31 files changed, 1954 insertions(+), 57 deletions(-)
> create mode 100755 tools/perf/scripts/coverage-table.sh
> create mode 100755 tools/perf/scripts/coverage.sh
> create mode 100644 tools/perf/tests/annotate-ops.c
> create mode 100755 tools/perf/tests/shell/annotate_stats.sh
> create mode 100755 tools/perf/tests/shell/data_type_flex_array.sh
> create mode 100755 tools/perf/tests/shell/data_type_global.sh
> create mode 100755 tools/perf/tests/shell/data_type_register.sh
> create mode 100644 tools/perf/tests/workloads/flex_array.c
> create mode 100644 tools/perf/tests/workloads/global_data.c
> create mode 100644 tools/perf/tests/workloads/regptr.c
>=20
> --=20
> 2.56.0
>=20
>=20

