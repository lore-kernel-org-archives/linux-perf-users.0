Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144775;
	b=HgVre+Q5g+6LopDLsH8OY+YmIDANbOwxO4yRQi9WAUOYVRALBQhEA8yC3COtdSCqgwIQ
	 udB3K3UrBuNTsTQOcCF6kyMSzaJHieaiCozTXFptFwVT2ya9CCj0cvuFJKAIiXlHQkfdw
	 DB2lGd6fWrzhS9WyuamF8VEgwmnj9BvNBiLLvACBLEkJ+gi+wYOIXOdrsqQWDLwxLbSNm
	 qF30TRkUk/YIi6KMUXxAjAH0EcEqgXKbi+UVryXckG9Y2uihQsnNQROnZ7T2o/juK2J6g
	 XuVZ5EZRmua+bnfbRE5Zb3CUqR7VsrtVKzh0x9CS00Aou/OYQ5nzY2qpzD3LUl736Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144775;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Content-Type:Mime-Version:Subject:
	 From:In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:
	 References:To:X-Mailer:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=d1EQQ6RDBsVVXnRJ6MpfjXmFBYQJYmSZBoZVOFZm7fw=;
	b=Su8rXuF1kBOrMGB7ZtJOtqDNwXeszJXfJQQjbNv0ID1KLLJxftAChsCGoOECfAdwqGH/
	 deJIqbKEanx4jkoGCvDnYpzGTWsH7pMXspw2MLUUC6w4bl6kWSxBGVC/+s1vb6gY5L/Y9
	 NjgZBowOh1aDlwTw7/OktukJpjwCpeehmoDi3RMrhoN7WbIxdMiuhliNc4brInieH5tlH
	 pVtJptNxVI7Nkz4sIzL6IXRirFVEo6qaKg3C485Vc5OpS+hB4duiRDyBUeXEG+ISKqwiR
	 2D2l36ZvgqWNOjU4Uwmm0sAJ/80kuSuiqHTUNFpHmYlqV9H4P7sd2cl5XCKqk8yvwyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=R2F6majE;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DEA1606A31A
	for <linux-perf-users@vger.kernel.org>; Tue,  1 Dec 2026 17:06:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DEA1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=R2F6majE
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F67rJ2275655;
	Tue, 1 Dec 2026 17:05:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=d1EQQ6
	RDBsVVXnRJ6MpfjXmFBYQJYmSZBoZVOFZm7fw=; b=R2F6majEArebeWKcqEn0tL
	xE4vHY4QoJt8LAX0nEMOdKcVadyJP0knoSEvZpAEOjdbWvq04krG+ev77/U7fOna
	jN7KlvtN2BqCTbLcbOWMF/ATiQxVRHYyuVcfDV41loVo68lFgJC+f+3qEDlcG7oW
	r0fijwaaN4RlCnF1K4gc0JJUOwk0hYnJcn1KDMm/xWA4JBBJVaqqIH3znrqGiuaX
	hfopiPgV9S1O9wReklHdswYp7mg8/Bu+8ZKuYFvvEprLNTxYC2lrUYPwLBLsMEEx
	4A2yv6F0SyAr56LAw1UzQNieBF2y0cqbszXY7/cJ4M5HtX4+qsEhyDxDRUCHNJwQ
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pf3wtxa-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 17:05:40 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F8paj2831723;
	Tue, 1 Dec 2026 17:05:39 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4j8asgsyx3-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 17:05:39 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (smtpav07.fra02v.mail.ibm.com [10.20.54.106])
	by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B1H5bQX51708264
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 1 Dec 2026 17:05:37 GMT
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id AB9832004B;
	Tue,  1 Dec 2026 17:05:37 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B578E20040;
	Tue,  1 Dec 2026 17:05:34 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.39.18.191])
	by smtpav07.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Tue,  1 Dec 2026 17:05:34 +0000 (GMT)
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
Subject: Re: [PATCH v2 00/18] perf tests: Add coverage for the untested perf
 subcommands
From: Athira Rajeev <atrajeev@linux.ibm.com>
In-Reply-To: <20261127013801.14841-1-acme@kernel.org>
Date: Tue, 1 Dec 2026 22:35:22 +0530
Cc: Namhyung Kim <namhyung@kernel.org>, Ingo Molnar <mingo@kernel.org>,
        Thomas Gleixner <tglx@linutronix.de>,
        James Clark <james.clark@linaro.org>, Jiri Olsa <jolsa@kernel.org>,
        Ian Rogers <irogers@google.com>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Clark Williams <williams@redhat.com>, linux-perf-users@vger.kernel.org,
        Arnaldo Carvalho de Melo <acme@redhat.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <E1C8FBA2-6424-4E4E-8B31-3267262D3BC6@linux.ibm.com>
References: <20261127013801.14841-1-acme@kernel.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>
X-Mailer: Apple Mail (2.3864.300.41.1.7)
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2OCBTYWx0ZWRfX56vdBi1ef6dg
 CTExoDbowhOEESCcq8ETSaq3cm+6Cqpyeuk1TjPjqc1r/rNbNWmSIuNvSXDK2pTe9B5j5ARscHT
 wkA2+hIdZwBwPetvFBhtu8imjYIoUMY=
X-Proofpoint-ORIG-GUID: 3PV1Nnql_a3E5YSWLbJAip6nV9yrHhR5
X-Proofpoint-GUID: Oksmh56dLMNO2y2tr0MiSbu_WV3DOCOe
X-Authority-Analysis: v=2.4 cv=R6eWitRX c=1 sm=1 tr=0 ts=6b0efe65 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8
 a=20KFwNOVAAAA:8 a=VnNF1IyMAAAA:8 a=SCaNsDzt4g4VCYvFcNsA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2OCBTYWx0ZWRfX0x8sz9Oy9dVr
 QZ+GIGhKqnLAM2Uwf2ABfN7myjZK3Ta0fuLU3k0WAKy0b/Ia9MrH72YPO6LIGkC/+nZbQRriT10
 q6zQFYSzL3O0qkjf4+bMNz3flZfeQOZgp5HlF/JXn/7g34yw2vZKo8bXPt3OOnjOVUSGkBvEibu
 Bng4BXY+3w8J8dL3i5Y7JHMOBfBrheomG3LL1kJ/+jKqi8pdyeMWOlGqOfsU4yXr6LadcyTIo43
 EGHGEErY8yNiK20EG963oWsW5ay2YOp7xxD/sxq7AeZrQFiIH/SU9m+zCu7wO4UwkLx8Adv3CLY
 GwQX1NL4NylUzTFmTSIf/ptyTFQ76fq7YFJiJSocVZ26KaqYX0tLSoFE1T8+Vju2beCzHX4npt1
 ZFLLZvpvD1A3qUswVT2SePYYAOMJ/agwRPua7g3nrLrYQwv1t0VwriIXWkMYPlAGeM+wpKF13mE
 7qoL49ki7XrESgdWM+w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 phishscore=0 suspectscore=0 malwarescore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010068



> On 27 Nov 2026, at 7:07=E2=80=AFAM, Arnaldo Carvalho de Melo =
<acme@kernel.org> wrote:
>=20
> From: Arnaldo Carvalho de Melo <acme@redhat.com>
>=20
> Hi,
>=20
> The v13 "perf coverage: A harness for perf, and the fixes it found"
> series is posted but still unmerged.  The coverage analysis showed
> that several perf subcommands had no shell test coverage at all, and =
it
> also caught issues in the existing tests and in perf kmem.  This =
series
> is that result, made independent of the harness: everything here =
applies
> to perf-tools-next with nothing from v13, so it can be considered on =
its
> own while that series is still being reviewed.
>=20

Hi Arnaldo,

Tested and reviewed the series on powerpc (ppc64le).

- Verified there are no new failures before vs after applying the =
series.
- Verified newly added and enhanced test suites pass cleanly, including:
  - perf top tests
  - perf sched tests
  - perf help tests
  - perf config tests
  - perf report and diff sort key tests
  - perf diff tests
  - perf annotate basic tests
  - perf report option tests
  - perf kmem tests
  - perf probe tests
  - perf lock tests

With coverage analysis from series : "perf coverage: A harness for perf, =
and the fixes it found=E2=80=9D,
 there is a clear and measurable increase across the codebase:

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
=E2=94=82 TOTAL (perf)                             =E2=94=82  =
80681/158156 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91  51.0% =E2=94=82     5330/8576 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91  62.1% =E2=94=82
=
=E2=94=94=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=B4=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=B4=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=B4=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=B4=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=98

Note: During testing on powerpc, I encountered a timeout in "perf bench =
tests"
specifically with `sched/seccomp-notify`, but this is already existing =
arch/powerpc
issue uncovered by the new smoke test and not introduced by this series. =
I will
investigate that separately Arnaldo.

Thanks for adding and integrating these tests!

Reviewed-by: Athira Rajeev <atrajeev@linux.ibm.com>
Tested-by: Athira Rajeev <atrajeev@linux.ibm.com>

> Patch 1 fixes perf kmem, patches 2-3 fix existing tests, patches 4-18
> add or extend tests for the subcommands the analysis found untested.
> The only production change is (1); the rest is in =
tools/perf/tests/shell/.
>=20
>  - perf kmem's page free path looked up the alloc tree with the order
>    from the free event but the other key fields from the allocation,
>    so a split or reused page missed the entry and the whole stat =
failed
>    with -ENOMEM.  Take the order from the allocation record as well =
(1).
>  - perf top pins its ring buffer to the default data size, so the
>    result does not depend on the host's perf_event_mlock_kb (2).
>  - perf sched captures the workload output before grepping it, so a
>    saturating grep cannot kill the producer with SIGPIPE;
>    --no-inherit was dropped, it is already cleared for CPU-wide
>    recording (3).
>  - help (4) and config (5) get their first tests; help -a works in
>    build trees via a dummy exec path.
>  - script list, fields and dump (6), report and diff sort keys (7).
>  - diff options (8) are checked by what each changes: the compute
>    formulas by their column, --time by a window that shows nothing,
>    -o by the entry order, -b on a file whose entries have no baseline
>    match.
>  - annotate (9) and report (10) options the same way; the ones with
>    nothing to observe in stdio output run as parse checks.
>  - record (11), trace (12) and timechart (13) options.
>  - kmem (14) and bench (15) get their first tests; the bench ones
>    skip cleanly when root or the hardware is missing, including
>    benchmarks that skip themselves with a zero exit status.
>  - lock (16) report and info, probe (17) variable and line listing.
>  - report TUI (18): the six browsers are driven from a pty.
>=20
> Running as non-root on this host, 12 of the 17 scripts exit 0; perf
> sched, kmem, lock and trace need root and exit 2 with their skip
> message, as designed, and timechart exits 2 when perf timechart record
> is not permitted.  Running as root, the five root-only scripts and the
> two with root-gated subtests all pass, including the page allocator
> stats that exposed (1).  All option names and expectations were =
checked
> against the built perf -h output and the sources.
>=20
> What changed from v1
> --------------------
> Sashiko found environment-dependent failures in eleven patches; a
> review pass found four more, and a final check caught the cleanup
> trap turning a missing-symbol skip into a failure.  All are fixed in
> place, with no Fixes: or Reported-by: tags added.
>=20
>  - top (2): -m 512K and --no-bpf-event, so neither the main nor the
>    sideband evlist sizes its ring buffer from perf_event_mlock_kb.
>  - sched (3): no migration is expected from the pinned workloads, and
>    the stats tests skip when /proc/schedstat is absent.
>  - script (6), sort (7), kmem (14): disasm, the "type" sort key and
>    kmem are gated on libcapstone, DWARF and libtraceevent support.
>  - diff (8): cleanup runs before the symbol skips and preserves exit
>    2; --time stays in range and checks perf's status, and later
>    tests cannot mask failures or run on unrecorded files.
>  - record (11): --switch-output=3D4K with a check that a switch really
>    happened, a raised fd limit for parallel streaming, and aio and
>    NUMA gates that skip CPU-less nodes.
>  - trace (12): the syscall list is one -e argument, not three that
>    overwrite each other, and the uid test needs BPF skeletons.
>  - timechart (13): the report option tests exit 2 as a skip when
>    nothing could be recorded, they were reported as Ok.
>  - bench (15): libnuma and CPU gates, hardware breakpoint skips, and
>    a missing uprobe result treated as a skip.
>  - lock (16): a failing perf lock report or info now fails the test,
>    the error trap used to exit with status 0.
>  - probe (17): line listing skips when the kernel source is absent.
>  - report TUI (18): one user-space event and -q avoid the event menu
>    and the kptr_restrict dialog; a closed pty no longer raises EIO.
>  - kmem tool (1): a root run of the new test found page frees that
>    failed with -ENOMEM; the alloc-tree lookup now uses the order
>    recorded at allocation time.
>=20
> The tests, the three fixes and the review fixes were developed with an
> AI coding assistant (OpenCode): it drafted the tests, found the three
> issues above and processed five rounds of review findings.  Every
> commit was reviewed, amended and run here before posting.
>=20
> Arnaldo Carvalho de Melo (18):
>  perf kmem: Use the allocation order when matching page frees
>  perf tests top: Pin the ring buffer size
>  perf tests sched: Exercise the sched views and options
>  perf tests help: Add a basic perf help test
>  perf tests config: Exercise the config file and list options
>  perf tests script: Exercise the list, fields and dump options
>  perf tests sort: Exercise the report and diff sort keys
>  perf tests diff: Exercise the output options
>  perf tests annotate: Exercise the output and filter options
>  perf tests report: Exercise the output and format options
>  perf tests record: Exercise more record options
>  perf tests trace: Exercise the tracing options
>  perf tests timechart: Exercise the report options
>  perf tests kmem: Add a basic perf kmem test
>  perf tests bench: Add smoke tests for perf bench
>  perf tests lock: Exercise perf lock report and info
>  perf tests probe: Exercise the variable and line listing
>  perf tests report: Exercise the TUI browsers
>=20
> tools/perf/builtin-kmem.c                 |   6 +
> tools/perf/tests/shell/annotate.sh        |  64 +++++++++
> tools/perf/tests/shell/bench.sh           | 154 ++++++++++++++++++++
> tools/perf/tests/shell/config.sh          | 134 +++++++++++++++++
> tools/perf/tests/shell/diff.sh            | 232 =
++++++++++++++++++++++++++++--
> tools/perf/tests/shell/help.sh            |  80 +++++++++++
> tools/perf/tests/shell/kmem.sh            | 222 =
++++++++++++++++++++++++++++
> tools/perf/tests/shell/lock_contention.sh |  55 +++++++
> tools/perf/tests/shell/probe_vars.sh      |  87 +++++++++++
> tools/perf/tests/shell/record_options.sh  | 215 =
+++++++++++++++++++++++++++
> tools/perf/tests/shell/report_options.sh  | 122 +++++++++++++++
> tools/perf/tests/shell/report_tui.sh      | 120 ++++++++++++++++
> tools/perf/tests/shell/sched.sh           | 164 +++++++++++++++------
> tools/perf/tests/shell/script.sh          | 135 +++++++++++++++++-
> tools/perf/tests/shell/sort.sh            |  77 ++++++++++
> tools/perf/tests/shell/timechart.sh       |  46 +++++
> tools/perf/tests/shell/top.sh             |  11 +-
> tools/perf/tests/shell/trace_options.sh   | 103 +++++++++++++
> 18 files changed, 1964 insertions(+), 63 deletions(-)
> create mode 100755 tools/perf/tests/shell/bench.sh
> create mode 100755 tools/perf/tests/shell/config.sh
> create mode 100755 tools/perf/tests/shell/help.sh
> create mode 100755 tools/perf/tests/shell/kmem.sh
> create mode 100755 tools/perf/tests/shell/probe_vars.sh
> create mode 100755 tools/perf/tests/shell/record_options.sh
> create mode 100755 tools/perf/tests/shell/report_options.sh
> create mode 100755 tools/perf/tests/shell/report_tui.sh
> create mode 100755 tools/perf/tests/shell/sort.sh
> create mode 100755 tools/perf/tests/shell/trace_options.sh
>=20
> --
> 2.56.0
>=20

