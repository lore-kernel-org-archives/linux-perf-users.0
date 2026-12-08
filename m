Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742015;
	b=joFcp1h/6AMg1pUGBQLLh0ziHIAX7XEqjPq4hFl0sO1pBZd+nBuj/Nx9j3eRqMFJOFq/
	 HZkoZNS8KEySNcHBZGcT0SmKpDnbs132aJWgmcAQIJDod15YlgcjbJS8widC0u+9jvx6d
	 5a31mTGgpTrxz64LXrdfr23CUCZdqnGVS2/2+9tT1iidR4If+f9pKiy+VdxHBu/d/VSyZ
	 kgo21tPUMYwM9ANavwbqVsRNBsHbIFZTpzVqcENawlCnBhZW3zgpb6SL2Wbm8IcJZeaNd
	 tmFdG8RyLFeU+pgi9jK8PQHwvrwHScdzz8Iqe0lnSHrD8S1TAl0/56plhjPkNnTS8hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742015;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=c9mmdv/pxTDs+/4eM1d3mgjhnQxbePHKFBCbYnCnVag=;
	b=EMQ6QWD9N/kz6+Wk7N9ry5/oabiXDVKcuzpV+iYXbESopzv1Tp/h9kFd+HiGLB2QWSgm
	 82bwx4wE4ddoT5W71/qPgC8/dCjoLkOtuF+Ck2vcNUTzE1Ru4koqaO6jqW/+YCEOWzWVe
	 a4yAOJzj8xdVkQnaXuGxm4zmg4PBUvLMHnT0lAtUnf2QiOvwVdg7t1o8t14ihfOg7IBOC
	 yAwf1JlcYOarVgJvEaMRd+uX0EsyT6bmLinudrdjG4OuDXvvedRBqnDieQIcPPMmVaMbX
	 5FuvDzmP18UP7maWxL/S/3Xw/h58m4QRbbtV33zwZQibZ4R+yAF0yImN4MfBHJkkkHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="ryJb5P/Z";
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5C36606A333;
	Tue,  8 Dec 2026 15:00:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5C36606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ryJb5P/Z
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CUGnP3760278;
	Tue, 8 Dec 2026 15:00:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=c9mmdv/pxTDs+/4eM1d3mgjhnQxbePHKFBCbYnCnV
	ag=; b=ryJb5P/ZsCeco52Slzv7z0usjqVE7qjvxT097R1ZSSlBRwBT4CiYqrvzO
	rM2Nx8Z1+7rD12Sw3eKRPIuMldVcDYZE7iAdmkEpLBwspxtJWPh2REN6WKc6Tcj3
	FwUzQtuf0PWlZc3Ju7NwObt1pMCUZWop/75lj7YZbl/4FhIx3DbfxPUOeVqQxHFg
	NgHIzK4UDj0mxcERyoQ9qZa57vh2ToAnwymwFn8254kdCgjr72EXVAK8wl/ScjIx
	8VXqLCf1IEF++vhL560wjpmd0UYn4TNPYph6VeKHiC3nsHKeyFmUBE6KTZTAp6wE
	OU3sA6NecLurS5qumRYdG2hSOPkTQ==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7kqqj-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 15:00:02 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8EnM3u3548074;
	Tue, 8 Dec 2026 15:00:02 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwavtw32-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 15:00:02 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com [10.39.53.233])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8F00s811993620
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 15:00:00 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A6B0758054;
	Tue,  8 Dec 2026 15:00:00 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2D6885803F;
	Tue,  8 Dec 2026 14:59:58 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 14:59:57 +0000 (GMT)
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
Subject: [PATCH v3 0/5] perf python: Honor more perf script options
Date: Tue,  8 Dec 2026 15:59:54 +0100
Message-ID: <20261208145953.3851265-7-jremus@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1MiBTYWx0ZWRfX048qjVpcxUq1
 u6lV8pe+xRYPF4pfYzu8QN7M2UbTcsADj3ZHjlHLywqbk/cySmGrawtNr1d4haQeo/h6yTN3+j2
 Gyw1UrFC1afE+vabIlwC0Htxdu0/04ge66JvumZzkcx3uKsSTsNns2Tki1JV9BRTgmQTt4sRqr9
 PQivCJuuBe5e4aY+WUBiqMHQOXWL1gYkqZINy7JJpUV0rF211S/62i1UOxEyu14RNKB8XBE3qL/
 X3Dd793ms27lsMplHqy3WFmy4xoBNmqsHGi+4JoFuJjgcgnh2vEYxD0Ojrk7/6qAzOpz+WLDIAw
 0l/Om6dnnApNnd0Kf/RS6+h3Wy8flm7/lCQksZ0tlg+zxBR6a/ciHl6dkzJUlkFTTrUmdA0b3uP
 lIZePTS7m8RdkDAFNHF20RmpIPq1OIU3JYEQTqi5gI8ri9SS+9+yAA8/5U+86KeRl9guGNbISec
 InRCWtNqpi4O5Yb6IDQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1MiBTYWx0ZWRfX4TJ/b4ty0p6i
 BakdAWTZL4sot7jzg75mbuEmee0/Z9cqAFCY4CckH03bFqrNdRCH75QKSffrrpcn4MHAMY8UwLx
 Nrf1igMk7LURYTay1LbZncDkiL8IvZM=
X-Proofpoint-GUID: E6G9A5HKM64VoI61iY0_6FIfdpJ3wi3L
X-Proofpoint-ORIG-GUID: k4NUCav9z9bS2fKCVoqnWcn3Hv-RxC1l
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b181b72 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=irbZPtjif2LfH5uPJckA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080052

Changes in v3 (see individual patch notes):
- Fixed Sashiko findings.
- Reordered patches, so that pyrf_genenv_bool() can use
  pyrf_genenv_long().

Changes in v2 (see individual patch notes):
- Fixed Sashiko findings.
- Rebased on top of v7.4-rc6.

While updating my own perf scripts for commit b02aa1d1343f ("perf
script: Support standalone scripts and remove embedded scripting") I
noticed that perf script accepts but ignores most of its options when
running a Python script:

  $ perf script [<options>] -s ~/my_script.py

Only --vmlinux, --kallsyms, --symfs and --itrace are forwarded to the
script's perf.session, via environment variables.  perf.session itself
hard-codes the other symbol settings, and two of them differ from the
perf script defaults: it does not resolve inlined frames, and it reports
the kernel DSO by its vmlinux path.  So a script cannot reproduce the
output of plain perf script.  Neither the command line nor the script
itself can change these settings, because perf.session has no arguments
for them.  I use some of these options, so this series forwards
--inline, --show-kernel-path, --max-stack, --demangle and
--demangle-kernel.

For each option, perf.session gains a keyword argument, so a script can
set it itself.  If it is not given, perf.session uses an environment
variable set by perf script from the option, and otherwise the previous
hard-coded value.  Scripts run directly only gain the keyword arguments,
their defaults do not change.

Behavior change: Python scripts run by perf script now resolve inlined
frames and report the kernel DSO as "[kernel.kallsyms]", like perf script
does.  Use --no-inline and --show-kernel-path to get the old behavior.

An alternative would be to make perf script defaults depend on whether
a script is specified, so that there is no behavior change:

  perf script:
    --inline --no-show-kernel-path

  perf script -s (or with Python script):
    --no-inline --show-kernel-path

Patch 1 also adds callchain_node.inlined, so scripts can tell inlined
frames from the frame they are inlined into.  Patch 2 exports this flag
in the SQLite and PostgreSQL export scripts, which adds a column to the
symbols table.

Note: On s390 test_export_to_sqlite_python.sh fails, independent of this
series, because "perf record -g" defaults to --call-graph dwarf there.
The resulting samples exceed sizeof(union perf_event), which commit
2c672ffdad4b ("perf python: Lazily copy events and samples from
process_events") rejects with "Unexpected event size: 4168 < 8536".

Based on v7.4-rc6.

Regards,
Jens

Jens Remus (5):
  perf python: Honor perf script --max-stack
  perf python: Support inlined frames in callchains
  perf python: Export inlined symbol flag in DB export scripts
  perf python: Honor perf script --show-kernel-path
  perf python: Honor perf script --demangle and --demangle-kernel

 .../perf/Documentation/perf-script-python.txt |  13 +-
 tools/perf/builtin-script.c                   |   9 ++
 tools/perf/python/export-to-postgresql.py     |  36 +++--
 tools/perf/python/export-to-sqlite.py         |  22 +--
 tools/perf/python/gecko.py                    |   4 +-
 tools/perf/python/net_dropmonitor.py          |   3 +-
 tools/perf/python/perf.pyi                    |  24 ++-
 tools/perf/util/python.c                      | 145 +++++++++++++++++-
 8 files changed, 218 insertions(+), 38 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.53.0

