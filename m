Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043917;
	b=Obfmunq3y4nRxQvaRKeMzCW86BbNIU03BAJiylbTnh9wPV12L0dFFT/cdcXqHUCxjKgw
	 i36zOntlOoUhFwLqHSKKEdZx2JW4fAvShrPW4O+grOk1Jx6DuCBQOrn1m8ZbUQ3DggoUq
	 H2ZIgixBx1NoViC6F+ilAk2rqagwOl2dJps+jqTK7Q8j/WBHvPgMA2fjVQNacL3pTpLBx
	 qsuQbMMehCspcYTn6IIIwdN6vn01D23tGY8IHItv0jgEJiRmVzC7msrfFcE3zSqx9Wv97
	 M0D9kK2e12X2f56UK8WbnIg1mQ0kDTC3f29yyFVM+eMZO2qv3IfpEf6+zHeW7Zf67+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043917;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Content-Type:Mime-Version:Subject:
	 From:In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:
	 References:To:X-Mailer:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=rFOk2NO81h9z12jBwaY9GIv4DGEBE2050EhuHksjOf0=;
	b=sXY5uMirDJOAsEC589M7+wPFr5eHxs9h2phDwfDnGOCTNVASwRswT9hXfGdWf4yHyXzd
	 V/K3NMepFToTYhnpdmBt/XNwzR1JYNtX7Z00SsWqrAv+loZxDJa16OX3CjnNl/JAEBoVy
	 qs4UvK8B0KNw5QYlrahvVzZ4erzNrN78+K7+kI3Sgq7UCA3DYn7QfVdKsgFYml9EMQkth
	 rEPafWErKgHvL/enNLn0SDaTmdIg6ulYIz3+Po78dPIV7U9PHNDGt0KlY93JiKY4/qE8Y
	 sroZURSoedTPnlsmGV4wPZ4lJI9g7y9tDz075KVTFOhbQhEwRgIErFrXf3NrOAU0ojg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="juiezc/C";
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F29F606A327;
	Mon, 30 Nov 2026 13:05:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F29F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=juiezc/C
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9YkYn2932488;
	Mon, 30 Nov 2026 13:04:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=rFOk2N
	O81h9z12jBwaY9GIv4DGEBE2050EhuHksjOf0=; b=juiezc/CWOKpW9V/zQvKcJ
	8Gz2vLDGZdP1LuqfjusZq5A1SLFLdXceWkoH8TAwCQMYoUjylNohocfJoBVua8Ld
	yemSIYEiJkxKKUr93HX9d9ETowNTFg7+rjgjSPtpUh9UIu0kzRdDkuUGaenis5M2
	lxj8tvqV0lrzQ/jEE7jDtF/H5PRoc5vkReXI4CAycPvjdfpryhYhBmXHocmmCSXC
	wy80HWqE5YBAAnKMdAwg4tGUNtNinTueRORD82Kc7J8lZUewQ4jLVjgXEZQ4wbZ9
	gHi0S03Z2ljKhVI5poClpYFR7pRgVCLSdbcqVmnydpMv6Y7wM7q+P83NdkCsmDEw
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pf3qvkh-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 13:04:46 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9YQ7C2857288;
	Mon, 30 Nov 2026 13:04:45 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4j8bggcscy-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 13:04:45 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com [10.20.54.105])
	by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6AUD4hXF28180840
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 30 Nov 2026 13:04:43 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B39DA20049;
	Mon, 30 Nov 2026 13:04:43 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C9B8220040;
	Mon, 30 Nov 2026 13:04:40 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.124.208.233])
	by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Mon, 30 Nov 2026 13:04:40 +0000 (GMT)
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
In-Reply-To: <awxey0an0NZxalnu@phoenix2>
Date: Mon, 30 Nov 2026 18:34:28 +0530
Cc: Ingo Molnar <mingo@kernel.org>, Thomas Gleixner <tglx@linutronix.de>,
        James Clark <james.clark@linaro.org>, Jiri Olsa <jolsa@kernel.org>,
        Ian Rogers <irogers@google.com>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Clark Williams <williams@redhat.com>, linux-kernel@vger.kernel.org,
        linux-perf-users@vger.kernel.org,
        Arnaldo Carvalho de Melo <acme@redhat.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <89EB6A5F-10E5-4F7C-8932-3125063480D8@linux.ibm.com>
References: <20261125192312.34134-1-acme@kernel.org>
 <66F9D915-DB49-4567-B42E-9721EFFE03E7@linux.ibm.com>
 <awxey0an0NZxalnu@phoenix2>
To: Arnaldo Carvalho de Melo <acme@kernel.org>,
        Namhyung Kim <namhyung@kernel.org>
X-Mailer: Apple Mail (2.3864.300.41.1.7)
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MiBTYWx0ZWRfX4k0K+ARP/ktD
 yWho/ddaGYiO8Q1RJuN3UAIXto/TPYsx4CmIeI2+96obZtSYypECyXezHrgwBWC+WlM2n3dbRJq
 SclbLVvf4Gao0QpyLX9nsb4r5ni30pk=
X-Proofpoint-ORIG-GUID: fznL8d39wQREPoBakn62q5x8R186TDab
X-Proofpoint-GUID: nu_AJg7d4mdiBTIcpoupvJ_2yZSYc_4j
X-Authority-Analysis: v=2.4 cv=R6eWitRX c=1 sm=1 tr=0 ts=6b0d746e cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=63LwDZubLAaB3QMsVBsA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MiBTYWx0ZWRfXwTqPTMGqJ3T1
 QRjl5teoF3wgJD/vzQPBTFu+cTF/haEXYxEt7uJUCMQJaguMgXtSqKogVQcwXqTG/6hduKJI22T
 koIl1w3Id3X8/RBGClXYx3tQ4GqgacDJcGh0cjWfriawG6p8qrc6dTm6OycMzlQJ7Q16pqCBGWa
 glOXkTQav1hB/YIf+sLFBT+hMXB+httCYvLycs93NDEBp55533q0zoZx+9DKeJeQp3jrU33lnmf
 6aDS9RVtOliQzc6/abvTv9ZbJdVWZKr7ttqgSc1uVaU5G5gHzSATsOFeD7L9ZsDOPIt9jmrvIl8
 2wWbcjV7PoQFeo3lO0EeK69lCT5IO+7KESwrI4O5xFcNQlHfGjOFnbXaN3L9ePjleHZ/PuAIvwh
 rAJdATGZ78o2Sxyl8bB+TQ3kRamleoZDk76DcyMHrDrezKSd8+4KPUoBsmXulSO9NPikYceWiYi
 eD5OmHLyJJh6J4pijgQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 phishscore=0 suspectscore=0 malwarescore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300052



> On 29 Nov 2026, at 10:50=E2=80=AFPM, Arnaldo Carvalho de Melo =
<acme@kernel.org> wrote:
>=20
> On Sun, Nov 29, 2026 at 04:32:33PM +0530, Athira Rajeev wrote:
>>> On 26 Nov 2026, at 12:52=E2=80=AFAM, Arnaldo Carvalho de Melo =
<acme@kernel.org> wrote:
>>> On aarch64 (Raspberry Pi 4, Cortex-A72, clang 19), the full suite as
>>> root, run sequentially, measured 101119 of 232961 lines (43.41%), =
75800
>>> of 171070 in tools/perf/ (44.31%), 142 passed, 133 subtests, 47 =
skipped,
>>> two timed out and one failed (130, the stat test; 17 now selects an
>>> absent CPU instead of an online one).  The parallel test mode starts
>>> every test at once and times out on the four cores, hence =
--sequential
>>> and --timeout (18).
>=20
>> Hi Arnaldo,
>=20
> Hi Athira,
>=20
>> Thanks for adding coverage support to perf. I tried this on powerpc =
and it
>> helps to see where the coverage gaps are.
>=20
> Excellent!
>=20
>> Steps and adding just snippet:
>=20
>> $ make -C tools/perf coverage-prep
>> $ make -C tools/perf coverage
>> $ make -C tools/perf coverage-table COVERAGE_ARGS=3D"--all"
>=20
>> Output of 'make -C tools/perf coverage':
>=20
>> warning: some tests failed, coverage is still collected
>> =3D=3D> Merging 1930 profile files (3.7G)
>> =3D=3D> Generating report
>> warning: 2 functions have mismatched data
>=20
>> Total: 93762 of 212725 lines covered (44.08%)
>> perf: 72088 of 152293 lines covered (47.34%)
>=20
>> Baseline saved: /root/perf-tools-next/tools/perf/cov/baseline.txt
>=20
>> tools/perf (no tests/ or bench/), 100+ executable lines:
>> the 20 biggest uncovered gaps, start here when adding coverage tests.
>> --all for every file: make -C tools/perf coverage-table =
COVERAGE_ARGS=3D"=E2=80=94all=E2=80=9D
>>=20
>> =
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
>> =E2=94=82 File                                     =E2=94=82         =
Lines =E2=94=82         Coverage          =E2=94=82         Funcs =E2=94=82=
         Coverage          =E2=94=82
>> =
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
>> =E2=94=82 util/intel-pt.c                          =E2=94=82        =
0/3244 =E2=94=82 =E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=
=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91=E2=96=91=E2=96=91   0.0% =E2=94=82         0/143 =E2=94=82 =
=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=
=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91   0.0% =E2=94=82
>> =E2=94=82 util/intel-pt-decoder/intel-pt-decoder.c =E2=94=82        =
0/3208 =E2=94=82 =E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=
=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91=E2=96=91=E2=96=91   0.0% =E2=94=82         0/119 =E2=94=82 =
=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=
=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91   0.0% =E2=94=82
>> =E2=94=82 builtin-script.c                         =E2=94=82      =
988/3221 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=91=E2=96=91=E2=96=91=E2=
=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91  30.7% =E2=94=82        40/124 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=91=E2=96=91=E2=96=91=E2=
=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91  32.3% =E2=94=82
>> =E2=94=82 builtin-sched.c                          =E2=94=82     =
1539/3737 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=91=E2=
=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91  41.2% =E2=94=82        61/141 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=91=E2=
=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91  43.3% =E2=94=82
>> =E2=94=82 util/auxtrace.c                          =E2=94=82       =
90/2035 =E2=94=82 =E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=
=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91=E2=96=91=E2=96=91   4.4% =E2=94=82        14/128 =E2=94=82 =
=E2=96=88=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=
=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91  10.9% =E2=94=82
>> =E2=94=82 util/annotate.c                          =E2=94=82      =
592/2348 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=
=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91  25.2% =E2=94=82        49/125 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=91=E2=
=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91  39.2% =E2=94=82
>> =E2=94=82 builtin-trace.c                          =E2=94=82     =
1942/3659 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91  53.1% =E2=94=82       135/198 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91  68.2% =E2=94=82
>> =E2=94=82 util/sort.c                              =E2=94=82      =
749/2427 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=91=E2=96=91=E2=96=91=E2=
=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91  30.9% =E2=94=82        70/246 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=91=E2=96=91=E2=96=91=E2=
=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91  28.5% =E2=94=82
>> =E2=94=82 util/session.c                           =E2=94=82     =
1038/2690 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=91=E2=96=91=E2=
=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91  38.6% =E2=94=82        60/125 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91  48.0% =E2=94=82
>> =E2=94=82 util/header.c                            =E2=94=82     =
2467/3941 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91  62.6% =E2=94=82       150/180 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91  83.3% =E2=94=82
>=20
>> For coverage =E2=80=9Call=E2=80=9D
>=20
>> make -C tools/perf coverage-table COVERAGE_ARGS=3D"--all"
>> make: Entering directory '/root/perf-tools-next/tools/perf'
>> every tools/perf file, tests and benches included, most covered =
first.
>>=20
>> =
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
>> =E2=94=82 File                                          =E2=94=82     =
    Lines =E2=94=82         Coverage          =E2=94=82         Funcs =
=E2=94=82         Coverage          =E2=94=82
>> =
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
>> =E2=94=82 builtin-version.c                             =E2=94=82     =
    12/12 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88 100.0% =E2=94=82           2/2 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88 100.0% =E2=94=82
>> =E2=94=82 tests/bitmap.c                                =E2=94=82     =
    33/33 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88 100.0% =E2=94=82           3/3 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88 100.0% =E2=94=82
>> =E2=94=82 tests/event_update.c                          =E2=94=82     =
    63/63 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88 100.0% =E2=94=82           5/5 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88 100.0% =E2=94=82
>> =E2=94=82 tests/kmod-path.c                             =E2=94=82     =
  112/112 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88 100.0% =E2=94=82           3/3 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88 100.0% =E2=94=82
>> =E2=94=82 tests/mem.c                                   =E2=94=82     =
    34/34 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88 100.0% =E2=94=82           2/2 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88 100.0% =E2=94=82
>> =E2=94=82 tests/pe-file-parsing.c                       =E2=94=82     =
      4/4 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88 100.0% =E2=94=82           1/1 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88 100.0% =E2=94=82
>> =E2=94=82 tests/pfm.c                                   =E2=94=82     =
      6/6 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88 100.0% =E2=94=82           2/2 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88 100.0% =E2=94=82
>> =E2=94=82 tests/sdt.c                                   =E2=94=82     =
      4/4 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88 100.0% =E2=94=82           1/1 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88 100.0% =E2=94=82
>> =E2=94=82 tests/subcmd-help.c                           =E2=94=82     =
    79/79 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88 100.0% =E2=94=82           4/4 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88 100.0% =E2=94=82
>> =E2=94=82 tests/thread-map.c                            =E2=94=82     =
    86/86 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88 100.0% =E2=94=82           4/4 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88 100.0% =E2=94=82
>> =E2=94=82 tests/thread-maps-share.c                     =E2=94=82     =
    47/47 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88 100.0% =E2=94=82           1/1 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88 100.0% =E2=94=82
>> =E2=94=82 tests/util.c                                  =E2=94=82     =
    49/49 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88 100.0% =E2=94=82           4/4 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88 100.0% =E2=94=82
>> =E2=94=82 tests/workloads/datasym.c                     =E2=94=82     =
    19/19 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88 100.0% =E2=94=82           2/2 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88 100.0% =E2=94=82
>> =E2=94=82 tests/workloads/inlineloop.c                  =E2=94=82     =
    26/26 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88 100.0% =E2=94=82           5/5 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88 100.0% =E2=94=82
>> =E2=94=82 trace/beauty/fs_at_flags.c                    =E2=94=82     =
    22/22 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88 100.0% =E2=94=82           4/4 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88 100.0% =E2=94=82
>>=20
>>=20
>> Notes:
>> - The default table is ordered by uncovered lines, so on powerpc the
>> x86/arm-only files (intel-pt*, arm-spe, kvm) rank first at 0%. They
>> can't be exercised on this arch, so the useful targets here are
>=20
> I think we can have in the codebase simple perf.data files with Intel
> pt, coresight records, sometimes we find problems that are relevant to
> the most plausible use case for those encodings when doing cross
> analysis.

Sure

>=20
>> builtin-script.c, builtin-sched.c, util/annotate.c and util/sort.c.
>> - --all sorts the other way (most covered first) and includes tests/
>> and bench/.
>>=20
>> Tested-by: Athira Rajeev <atrajeev@linux.ibm.com>
>=20
> Thanks a lot!
>=20
> there's another series posted that add more perf test tests, new ones
> and additions to existing ones eggs will most likely bump the code
> that's tested/covered in ppc64.

Sure Arnaldo, I am trying this series next "perf tests: Add coverage for =
the untested perf subcommands=E2=80=9D, and will share the feedback soon

Thanks
Athira
>=20
> - Arnaldo

