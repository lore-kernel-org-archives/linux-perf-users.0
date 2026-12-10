Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891870;
	b=SiFvmPWVseNwjY8sQ5lm1KtOHZA6SFwHXjO20aRqtFBTsJkvZzsdzldLus+Llnl2iAea
	 80ChZSZR60zV2PW6hGVAuu3Q8CcRIyEWF9cKWlFQQkXeUcJcAdV/rM4mHT5+awr301dcT
	 NQRWFYPXl3vRoUGdml06JPNDEYRvTveOKfcz4yRONze7PNSc8+ilbKAqRoI/9xb+Zg6IX
	 Tb2bx8aDBJCFa4QojMENr8Jv5/U56x0plTui7cj21/ikV3OrzzogjbDCdn4H5dAf3Iy02
	 Uj7a9VEN1A0VNl0argQ1npIAPs7fx/4PzrTUi9wDEb7kFVThwEf3iD5aF1yrdQwrglw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891870;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Content-Type:Mime-Version:Subject:
	 From:In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:
	 References:To:X-Mailer:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=fphkn8wj9DSIGT0iLFPRNbrnh2up3KZdN2oOVnZM6DI=;
	b=gW8h6WjPBmXwwgf+z0Qbq01Zlj4W+pb29cCCJCFIiqFBk8f0wxzB31ynEL3UZ+3ziyDV
	 /0jYKWYLwH2IiQoyegT9w5+wIkx9SBFXQPf84HVOpQAwiDaQ3Ridef+aUjpjXRaMWi+I1
	 CXAJdUoZgB6rZeYYml3XTfA3H7+yVhAMIkXF8cpfPZ4z3aedSL8n8uMDoAyUC0nP5xoWn
	 ZYGEG84h31HIGBILB+ctRnrAI0iebjRmASfiAhxpsisJLFvi1DVoB4TuRPlM0CPqercxW
	 OePqwIcalCIHq7PqA/vaIQWmlk5tc77T1bQLbPVI13f8qV0dRbCluc+dHa5lSZfNXZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="TJm/4pkj";
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6431B606A32F
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 08:37:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6431B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=TJm/4pkj
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA62JK14144879;
	Thu, 10 Dec 2026 08:37:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=fphkn8
	wj9DSIGT0iLFPRNbrnh2up3KZdN2oOVnZM6DI=; b=TJm/4pkjFOCxgEr/kiZDAn
	nPjvVfLzc3nma5g7bbGJR/g2V9vqfI+883MH19zrPze+CMpMFPYP7b0LQUrGlXQB
	lIPgyoaldcN8G/59MmcxKDVcuT2TYZ2GfAr48i4JE1Vd/xAMMssrqNAE7KGymU3L
	OiX4FJggQJsyNs7IwIST4UM6xzZ84xGEbrd8dW78VAlflraD9ZMwN1jYntJyvEfC
	6BQ4fDrJi4YweD30Jx9Ed5BOyRwpKiIDi1UvgIsYFaG5XL6spe4fuAvsOWNQ4QWO
	8z9DWr3m47vEYOwhxk19W93rBiGq0V7RCoUVFqof78r/hL/CxvGEU2ckh/+rJ/ng
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab487bt-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 08:37:29 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7BD4a3523662;
	Thu, 10 Dec 2026 08:37:28 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jfjxus43t-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 08:37:28 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BA8bRSk29033114
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 08:37:27 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 60D8558063;
	Thu, 10 Dec 2026 08:37:27 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A029258057;
	Thu, 10 Dec 2026 08:37:22 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.124.215.60])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Thu, 10 Dec 2026 08:37:22 +0000 (GMT)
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
Subject: Re: [PATCH v2 0/8] perf tests data: Add build id and list tests
From: Athira Rajeev <atrajeev@linux.ibm.com>
In-Reply-To: <20261209222838.8086-1-acme@kernel.org>
Date: Thu, 10 Dec 2026 14:07:09 +0530
Cc: Namhyung Kim <namhyung@kernel.org>, Ingo Molnar <mingo@kernel.org>,
        Thomas Gleixner <tglx@linutronix.de>,
        James Clark <james.clark@linaro.org>, Jiri Olsa <jolsa@kernel.org>,
        Ian Rogers <irogers@google.com>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Clark Williams <williams@redhat.com>, linux-perf-users@vger.kernel.org,
        Arnaldo Carvalho de Melo <acme@redhat.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <6951324C-A6EB-43A3-BCBF-B8E409178314@linux.ibm.com>
References: <20261209222838.8086-1-acme@kernel.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>
X-Mailer: Apple Mail (2.3864.300.41.1.7)
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzMyBTYWx0ZWRfX1Z4GY0SSwUNI
 e6rD6KMY9l30gHbPdNi8Qsm8FL7IUDOmFuWwzkMiiXWtQUF2EVj3GYN6xSCWNmIVxw/rHeJFHk4
 AtyU/KhyQCQ2/UgrEiEGeLPOtEoMmSVYFRl8q838t65ymhIJJzRSPPYLB01EX33YTklRQhh/aTx
 7zHPeGq/mIh5McyRZ3WQaOIANCHOCf2j/4qzXuXUzog3qj4DAyDlsQ37CNAb5RwEK9q3INWvOOa
 FKdFjlYrnwB8PSySvImhuyAbNIxyIicHQESv4CrvBo9tvTWUmFumdwN+8qChPL5i6a5Jt0xaBe+
 6qvott0Dx1t4y9PrWzoXEg9Ikd8r8vzdNJquFgYPe80bu+2h40hnICJ8/iL9qePPfxTMNasSoXX
 01UMbiY8VfpIJqMs8EPFk5loX0pi1M0QDcxfqmrhbi4Ax9UfypEoJFWyMuQZeNaC/Y5NJPVdOEs
 WorKghh8pkIWi3QbHlQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzMyBTYWx0ZWRfX1xSUMGagf5Eu
 8ZEDFBnDfSz8owJKEwzGHwDqwJOtQrbKBcZAd0Wyp7ME67rG65k/+2njabpPjPOXnJHOjSb3sv8
 q9QPeiJQ1qkQORUXJZxvgtwDHTrFtkk=
X-Proofpoint-GUID: xNK_DqsTVI18fRdqBQTBm2EUuAdyuqIF
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b1a64c9 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=20KFwNOVAAAA:8 a=VnNF1IyMAAAA:8 a=whnJmPIXe0cNEwQqeLwA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: L41awrtgd84-OXpmyQlOZmW8034CPp5t
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100033



> On 10 Dec 2026, at 3:58=E2=80=AFAM, Arnaldo Carvalho de Melo =
<acme@kernel.org> wrote:
>=20
> From: Arnaldo Carvalho de Melo <acme@redhat.com>
>=20
> Hi,
>=20
> The coverage analysis showed that the data pipeline around a recording
> - archiving, the build id cache, buildid-list filters and inject - and
> several perf list options had no shell test coverage.  This series =
adds
> data_pipeline.sh; no production code changes.
>=20
>  - archiving a recording, buildid-cache --missing and --purge-all
>    (1-3).
>  - buildid-list --with-hits filtering and --kernel-maps listing (4-5).
>  - inject -b with a build id list and the --known-build-ids override
>    (6-7).
>  - the perf list options, including the task-clock software encoding
>    and --details (8).

Hi Arnaldo,

Thanks for the additions in coverage.
Tested the changes on powerpc ( ppc64le ) and changes looks good to me

Reviewed-by: Athira Rajeev <atrajeev@linux.ibm.com>
Tested-by: Athira Rajeev <atrajeev@linux.ibm.com>

Thanks
Athira

>=20
> The full script passes its 8 checks as non-root.  The isolated =
coverage
> gain measured for v1 is 172 lines.
>=20
> What changed from v1 (all from the sashiko review):
>=20
>  - The cleanup trap is installed right after the workdir is created,
>    so a mkdir failure or an early signal cannot leak it (patches 1,
>    7).
>  - A perf that is a wrapper script (Debian's /usr/bin/perf) is
>    detected at startup and the script skips instead of failing (patch
>    1).
>  - The build-id rows are matched by field, not by the raw line: the
>    printer pads the id column to 40 characters, so shorter ids broke
>    the single-space substring greps (patches 2, 6, 7).
>  - buildid-list -H rows without a build id are skipped in the field
>    extraction, and the single-DSO case skips instead of failing
>    (patch 4).
>  - --kernel-maps accepts the /lib/modules file paths of resolved
>    modules; only other paths count as userspace (patch 5).
>  - The build id length checks accept any hex length, the readelf
>    comparison takes the truncated prefix perf records, and
>    perf report --header-only failures are caught instead of masked
>    (patch 6).
>  - The 10 byte id comment now says it works around a
>    --known-build-ids truncation bug (d9f2ecbc5e47fca7), which is
>    filed for a separate fix (patch 7).
>  - The perf list comparison runs with --no-desc, since descriptions
>    embed live sensor readings that can change between the two runs
>    (patch 8).
>=20
> The tests were developed with an AI coding assistant (OpenCode): it
> drafted the tests, processed the local and sashiko review findings and
> ran the validation above.  Every commit was reviewed and run here
> before posting.
>  perf tests data: Archive a userspace workload recording
>  perf tests data: Check build-id cache missing entries
>  perf tests data: Purge an isolated build-id cache
>  perf tests data: Verify buildid-list with-hits filtering
>  perf tests data: List kernel map build ids
>  perf tests data: Inject build ids into a recording
>  perf tests data: Override injected build ids from a list
>  perf tests data: Check perf list options
>=20
> tools/perf/tests/shell/data_pipeline.sh | 498 ++++++++++++++++++++++++
> 1 file changed, 498 insertions(+)
> create mode 100755 tools/perf/tests/shell/data_pipeline.sh
>=20
> --=20
> 2.56.0
>=20

