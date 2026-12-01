Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145205;
	b=eBUBl1P/cGvJCnM0dQgD2CGwOjy4Zw7Fh/ySnno6sV3BV3gd5YT5XQt3rNfZ3yKmvEFA
	 ZWg/cqVMF1W2/MWehsfLsMD5q+YDP2bEznZ6nNAlyVNVu0ltS5yaGU6Ie7+6vJyhrxaih
	 yVOsR1A9AnW3TfVjvGyxXtK13p0rUOamC9eDljltzrnVfU4RG4YuZPYD4UNvixR1MHbkO
	 7FR3AxmP5Xqrx76WKfP41U33A+lmGcdYqusdr9cMraDcCd7/hOZg1LzZogoUiIPRw+2AW
	 +2VHcUooU2kxM7PtVxLoea/XiDTi2AAhAbepM2CxGijtFzNHVXpdgmc1IeUBiutlXJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145205;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Content-Type:Mime-Version:Subject:
	 From:In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:
	 References:To:X-Mailer:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=a85yKW4tAPigWuIPX08/BaQ1v5f74OGkNXk+BLO+ke8=;
	b=uRVnaPIaEwSCgsuHDAHeeJNxABBFRo/ssBhGdqwWvqUOudsSKMKykoIDgeyo3JolTNm/
	 inDyHjPpeUUJDeAMEHMRTt8SUPuTlalpC3Ce50gZs9j1ijntNnPkENydzxnMaCzl5qptw
	 /U2j/eu4czhPuevNI9DpTmNv9LfcCtbf5vyr1m5Hd5XJ+wwDgM/W36U19ebMSP4W/rYP+
	 giwwg22jCfbiVse75BGOyvSDoTqL9wubX8hBFUooFaeEJF4ZUk/ZrMNDNWto3Bs8Qe1kh
	 6ai35i3O9K5NuqeCH/KY9w5pVK1y/H7uGerCmbD2y8NzMDNljxovkCSOaS8eHtJllHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=dipyQLom;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95300606A31A;
	Tue,  1 Dec 2026 17:13:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95300606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=dipyQLom
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6DKQ2083572;
	Tue, 1 Dec 2026 17:13:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=a85yKW
	4tAPigWuIPX08/BaQ1v5f74OGkNXk+BLO+ke8=; b=dipyQLomqunz5P09oGKQ9y
	GYBPtm6wMYybWqeWRxO8hbTfsH5qcCadbxwXFL57WAm/6JMeoCv7FVgb86dRb/1i
	90GzTkdc4JyEKwIUkhPuVXThca1RF3uHn+VqF7/DP+eIc/dXbIUaYihFk4ApKzEi
	j6YaMgqa4ifc4cd3RltIDcabDeQbEfNDV1kC/UpeKjKrjYB/q9Egd8NQErVee2lz
	09bUW5eRxHfr9QEP20IYQL1NjeevuokznuKfXgCxbBNuvoGK/ZTbXOO8ar8FggkW
	BKmP+meKMPnGROWx0W8bxnQfxYzLIT28e+kvKVH72i2HVomlXF36MvsYDA7DpL2w
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7mckdg7a-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 17:13:02 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F95XC1019481;
	Tue, 1 Dec 2026 17:13:02 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4j89nvj6mc-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 17:13:01 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (smtpav07.fra02v.mail.ibm.com [10.20.54.106])
	by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B1HCx6C48234954
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 1 Dec 2026 17:13:00 GMT
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D009A20043;
	Tue,  1 Dec 2026 17:12:59 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id ADE8920040;
	Tue,  1 Dec 2026 17:12:56 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.39.18.191])
	by smtpav07.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Tue,  1 Dec 2026 17:12:56 +0000 (GMT)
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
In-Reply-To: <aw3qYofgRgW9Pezk@phoenix2>
Date: Tue, 1 Dec 2026 22:42:44 +0530
Cc: Namhyung Kim <namhyung@kernel.org>, Ingo Molnar <mingo@kernel.org>,
        Thomas Gleixner <tglx@linutronix.de>,
        James Clark <james.clark@linaro.org>, Jiri Olsa <jolsa@kernel.org>,
        Ian Rogers <irogers@google.com>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Clark Williams <williams@redhat.com>, linux-kernel@vger.kernel.org,
        linux-perf-users@vger.kernel.org,
        Arnaldo Carvalho de Melo <acme@redhat.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <0FE8095F-D20B-4C41-8266-A76AC659CEBF@linux.ibm.com>
References: <20261125192312.34134-1-acme@kernel.org>
 <66F9D915-DB49-4567-B42E-9721EFFE03E7@linux.ibm.com>
 <awxey0an0NZxalnu@phoenix2>
 <89EB6A5F-10E5-4F7C-8932-3125063480D8@linux.ibm.com>
 <aw3qYofgRgW9Pezk@phoenix2>
To: Arnaldo Carvalho de Melo <acme@kernel.org>
X-Mailer: Apple Mail (2.3864.300.41.1.7)
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2OCBTYWx0ZWRfX8Pd+eRfVwYV8
 Lx/vOQo/fODmPJLAWVldvXYxBOyHS9Bz2GAcqoE1YM6x5BJdZ4iylId1hl4yU8Xu/E4rKi+Bjh2
 d5x2Tmdjf7aiT08IZQhPRHhnD+MXOtY=
X-Authority-Analysis: v=2.4 cv=MtfHeGae c=1 sm=1 tr=0 ts=6b0f001f cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=PEzHFSOcQmOLwW6u7-sA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2OCBTYWx0ZWRfX//87cpB9oM2i
 N8Y+aGPc+HwjtgnCbS5dJ2fu4tLo4mKEUZJRYBZDxGqKoz7Gtcegz/Ont/aHVPYlcRbnDVftLlT
 uUZK5TUuPIdXvqEuVABoXHJnGOxhGjaU2d8UmUoni6bipzsQV+E6KcoI3QdRSxmS7puEhNHky82
 h3whQU5QbfJlgi6og51MP3j4zziWM4o/wPw6ymAL/clBMPh6ZWYXzp85vx2b870nMX9HX522+bX
 rG5PEq2KWM2ZWHnTvE8UTUnQVWqsw4nNzJtTiwClOftTUgi1Mteh2cTevYUJpJuEC/06Hpk1b39
 gFkxQxquBTfMaCqQPAc5Q/VOBIpHNV38j/gBnuOg6HUU6ZyE6E/tlo8udPVjhiCiJq3d4+kAbkz
 JemQ4ysVORoK6Y+XjeHhsR/ORn4tOr1UQUruuFG3c+oOCkYL1fYbZLhSZasBYb3mmORQ+BmNNTf
 zWfbVXEUdOwoaUVUXVg==
X-Proofpoint-GUID: aDyLn1EHfR6-tnpz6zxOoPA3hQJftWbr
X-Proofpoint-ORIG-GUID: azZssh-Srk9w0gZbPTDLuhrTBS6zzu5F
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 suspectscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010068



> On 1 Dec 2026, at 2:58=E2=80=AFAM, Arnaldo Carvalho de Melo =
<acme@kernel.org> wrote:
>=20
> On Mon, Nov 30, 2026 at 06:34:28PM +0530, Athira Rajeev wrote:
>>> On 29 Nov 2026, at 10:50=E2=80=AFPM, Arnaldo Carvalho de Melo =
<acme@kernel.org> wrote:
>>> On Sun, Nov 29, 2026 at 04:32:33PM +0530, Athira Rajeev wrote:
>>>> Tested-by: Athira Rajeev <atrajeev@linux.ibm.com>
>=20
>>> Thanks a lot!
>=20
>>> there's another series posted that add more perf test tests, new =
ones
>>> and additions to existing ones eggs will most likely bump the code
>>> that's tested/covered in ppc64.
>=20
>> Sure Arnaldo, I am trying this series next "perf tests: Add coverage =
for the untested perf subcommands=E2=80=9D, and will share the feedback =
soon
>=20
> Thanks a lot for testing, really appreciated.
>=20
> We need to have good coverage in these days where implementing new
> features that end up changing existing infrastructure may instabilize
> the codebase, better allow for experimentation by having a good safety
> net in the form of regression tests and coverage analysis.

Hi Arnaldo,

Completely agree =E2=80=94 having solid regression tests and coverage =
definitely helps.
I tested the series on powerpc and have replied with my Reviewed-by and
Tested-by on the series thread.

Thanks
Athira

>=20
> Working with this I found and fixed several patches, I'm trying to =
ease
> review by having fixes first, tests and then some changes in
> infrastructure that helps further testing.
>=20
> Reviewing is hard, we need to facilitate it as much as we can, =
otherwise
> things gets to a standstill and progress stalls.
>=20
> I'm working now in more regression tests that are independent of these
> two series that are, as well, independend of each other.
>=20
> - Arnaldo

