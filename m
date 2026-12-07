Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659197;
	b=iRLe32mqM1FHEbjbMwyCyLw8sPzkVmdfU4mcYKJKT6p2hjAffhcxKCg2x6lGsSiSr4xQ
	 FEZnSiFobMaYXfu/Zd0l1Y7f8csJ1T1AxOgZ5JrMAbt//PYa1qej8uy3fAdruDcdalY0a
	 z9kUlnEJlo2YAGFj0Tq8Tl3SJMlNX9nwTfj+G7SIJijraLzEVhLeCARTx/vLwkFs6J0/2
	 EbAAy7HQ7Vxm5/y4zPBz6r6qb2sqXMCrfnP4dLyPHLZV0ba5J47gKaIIviGKFXGUQHm/N
	 P17wKzG7bPX8haJ8HPB1sCxyLRa8ePX0uFHGKEv3cg8ez9WxH15xRQuYZZJbeU3Xemw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659197;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ElgfkajaNZiRnxSj0gu6K9aIuy02eBxMhWcXXJ+2Pfs=;
	b=YZvEP9a7Ge+y8jEuVOScmk05hRWI1vPS5C0BUI+jvPxwAdUHJ1j1YGhAt2UygwvMI53N
	 UiYFhZFMxwezxRrlD9jBCFH31FekSpCsZwVnqBZZp2zO+EV4onGRUMFEnLv/ksHkgbBZh
	 1zncKD9ww8YhOUTN1TITBZBEQ+d/vvCIOsTIJ9eJO2ELnrqCBOuKlqh3HlNXOfOBjSqeA
	 CZ6QFEaW04lCd3mwZFwNcrKWt1ip7A9r9gmBef3gRzW49YYFuUPi60/vgXJehp4+7BPCl
	 ji6gevAhTHSNZUX49hRH9LjwddzdImlIDHFmK/dIci4aIyTeFEB9NSRawM7NkLXgzYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Q+NZYUqE;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B65A8606A332;
	Mon,  7 Dec 2026 15:59:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B65A8606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Q+NZYUqE
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7FUw4t1256087;
	Mon, 7 Dec 2026 15:59:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=ElgfkajaNZiRnxSj0gu6K9aIuy02eBxMhWcXXJ+2P
	fs=; b=Q+NZYUqE99NdMIIQ7Hei4rqmOwEzfCZkb6qlwA6Zb6cWLTyWlOqAOFMV2
	nFJAOVIfH4+7hzlHZIWyLZY0F4waRw74oGJ/9w/wxyyWeFRYXBCqBIUURa6vyPAl
	OISiX0jiP4xKHgJuMuBIRfM9JLdzmDZ8YrGObQtVWNKO9HiCd8rooGBqPEcAsjmd
	Xka2ilD7BI1hoLTq/Uk+vuZFy7lCa3wBAJmu9sUBhA7imhMSkd9ldBLN84JYK7pM
	rq+AIUz6vq+0IMUvEBpxWfVbKHnlaKXxU6yVynfwrb48VM96gkH9hPihOrnz9rpO
	qWPQOwp50YHpJUdvgcLWHXyw7kWeg==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7ett1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:59:42 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7FYJxQ3815072;
	Mon, 7 Dec 2026 15:59:41 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxeh5tsu-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:59:41 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7Fxe0V24117762
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 15:59:40 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 071C858067;
	Mon,  7 Dec 2026 15:59:40 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 84EC858065;
	Mon,  7 Dec 2026 15:59:37 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 15:59:37 +0000 (GMT)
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
Subject: [PATCH v2 0/5] perf python: Honor more perf script options
Date: Mon,  7 Dec 2026 16:59:27 +0100
Message-ID: <20261207155926.2451656-7-jremus@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfX1FC0V8bbZwU8
 pXolfjHrL/GhK6ApzMRF2IAQzvusU/UdUe53fzQouq0FiANo9Wu7jkRdVs9rXjJOi6ncrDg2tLZ
 NtBgox+kU5SFN9Bsw262QozEnswL1KIC/HGVq5uv9453wjaAs61lLi8A+lg+2oQdcgjKSLLKilP
 daWS8Y0eyGRxe5W+6kCgpS8yz5aSsTPmtImXnfzqGAg4Pkz+97/v5b24iMJ2qke64iyKCCEBsc5
 dAYaTRA2pVVcyaYA5MR+GIlvzOuvEjkOX8C3Lq9fiCpJ3Xawx2pMRqsed5CULuD/xDnZwvp3BZQ
 Qb/RtIGlG0zv7CZ5vUa/i0TZzf6CMHE55Ijv9I40Am0ZRekYrOR1NyHZUSG0EEvRzZuICal+S3X
 ysogM1inwxkpKmuWe3KT0uwoqDEAZm77dzZtyHhU67wbz+nqODftVNYmwfGE5tTWXmmzlE28ycC
 oLOAXqJbUUpeGjnWPVQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfX+0mdQQnNn6/k
 IxJKLGzJKh8unHwBjopJ9Sqx+z6/U04Fz9NdBRN/PaT05mEB98wvw6yZ9ZjK4FzJGiHmiU7IakH
 9AaCznLaamTES+AfVqLa7Tx9gzz+OuE=
X-Proofpoint-GUID: kwAaT5OHnCwMKfIQ0vXAqBHytnW7P65c
X-Proofpoint-ORIG-GUID: xympEozTwRWsOrkaPSadyftIdxSq46F2
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b16d7ee cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=irbZPtjif2LfH5uPJckA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070051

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
  perf python: Support inlined frames in callchains
  perf python: Export inlined symbol flag in DB export scripts
  perf python: Honor perf script --show-kernel-path
  perf python: Honor perf script --demangle and --demangle-kernel
  perf python: Honor perf script --max-stack

 .../perf/Documentation/perf-script-python.txt |  13 +-
 tools/perf/builtin-script.c                   |   9 ++
 tools/perf/python/export-to-postgresql.py     |  36 ++---
 tools/perf/python/export-to-sqlite.py         |  22 ++--
 tools/perf/python/gecko.py                    |   4 +-
 tools/perf/python/net_dropmonitor.py          |   3 +-
 tools/perf/python/perf.pyi                    |  24 +++-
 tools/perf/util/python.c                      | 123 +++++++++++++++++-
 8 files changed, 196 insertions(+), 38 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.53.0

