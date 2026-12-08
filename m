Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735199;
	b=n9mPsQgEA3FOaNQuj77M5jXPo6Wu3UlpunsOeL4xcoC4Vyopchg/c1s+dwdnt5thK2fX
	 0jc8NRqCZi/2NMmnQWvX0SuDgOMOlmlA8yw0u/mFvJLaF7jUKzgiqJoGIhOSVSSW085ue
	 WehnACGoZ4AURmtXJiMDfqCOIdSSg+Dlu3x+Z71di780xFmY/u2MZY1RsJE2cabC/1vN+
	 rRiWqkO2nrxVPHxrrW6VUTczSdttdrZXXK0Gsgm9OzGABhsVU9O8b6WOyHdnSHzFHJmrc
	 xTBkS06V/8gdc1WeQM2Pvg5AoKvFAs7Jxwn0F/SDOcb6gf/89JY8NOaRvwOTpTvQMOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735199;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:
	 Organization:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FohOUy0NENzwU858UgTk0pth7Azrk2kz45/JWxMnceI=;
	b=HY45J1RBc8ssUI0x/fRbOVCXb4b0oQD8GLkYzSXo9tPpCcgqM3N8GTu9ns1MqTCxh3Cd
	 xSeCFuhW3Nkg6c/dJhRqlQeX9E45cqaBEx3RHYXpn8x7r+hHpTAfJT170dBeWS9+Zgp+y
	 iD7C9DVcw7adYNhopmUOJVIuoslr6FBx4VI0A98ptYp3ku2Uq4jAllnAFGjiv81uFMweA
	 uEGU1psx9oZ4oGrFxoTs89EiVxl44J7ln/EoYs5IHBhE+Dnq3HA6Chj6aAv6Lp6wTqnHA
	 2Wror5PJG5eYS5S0X86EBQ1eV9kMnCTTC1dSYpQz0KulIOJhUGZA7YYZxV9goIdD+aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=fPSv8eJD;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C78DA606A31D;
	Tue,  8 Dec 2026 13:06:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C78DA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=fPSv8eJD
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CUCFK996618;
	Tue, 8 Dec 2026 13:06:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=FohOUy
	0NENzwU858UgTk0pth7Azrk2kz45/JWxMnceI=; b=fPSv8eJDXdH+BNqwaCNaEj
	w+mHr7k+0vGlGCfYC8JAaQg01p5xlb/UTNbJ/M0Sf69nvD7OgaUR4A/ME0dxLUl0
	XDlUkOG/je3cNGy9WgmFnUTWdVKFplMcNHbRo+y+MNli3mMx2DDrLDYDUfZvmsNs
	ERaufxVSO6tLG6YvAagorxnq2ngUJdx0SjGSZjznhQHZfdga1r3QsCFadf7crYG1
	nNheJUh8bOrIo0xihcyjUOnkH+TciCN3WPkhVS07nDHLBuLeQLm9J0IZrVZ19+yE
	OuB33BqRABXBICPzh9Fj9+p2Nk0YkDoqjPg5zfrVIXAsZnvZsne6hvRoI/W+/U5Q
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca4368np-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 13:06:37 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CYWQr3401638;
	Tue, 8 Dec 2026 13:06:36 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwavthqw-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 13:06:36 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8D6ZKK22479378
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 13:06:35 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9C39758066;
	Tue,  8 Dec 2026 13:06:35 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0F2105805D;
	Tue,  8 Dec 2026 13:06:35 +0000 (GMT)
Received: from [9.68.10.25] (unknown [9.68.10.25])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 13:06:34 +0000 (GMT)
Message-ID: <a9d98333-d877-44b3-a476-fbf9abe867d6@linux.ibm.com>
Date: Tue, 8 Dec 2026 14:06:33 +0100
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 5/5] perf python: Honor perf script --max-stack
To: sashiko-reviews@lists.linux.dev, Ian Rogers <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
References: <20261207155926.2451656-7-jremus@linux.ibm.com>
 <20261207155926.2451656-12-jremus@linux.ibm.com>
 <sashiko-outbox-254652@kernel.org>
Content-Language: en-US
From: Jens Remus <jremus@linux.ibm.com>
Organization: IBM Deutschland Research & Development GmbH
In-Reply-To: <sashiko-outbox-254652@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NCBTYWx0ZWRfX3Koicq/nP1Mw
 fnXSo0NRhNzZ/VoKPIKyrhQu8opFPjQcww5RFm5DeMl4vha2QaaWEkUfJAjw4+iW/tVLDUTQgP6
 KjhrbKxCxMzpP0nzbq1Gtez4Cdz9keyFp+wjTEdwfcTVfg7yB4Hrcg7Mdt/7QuammN5Q2AeW8Rd
 jttEK8WZtYLzOI23B0/q0R0GZ3jdEplR1WNUKZtcWtc7UlEEcSlBJiPnulsUoa02Fz7YXAzayY2
 bHguLcb2At6aWI/mxcuouDhqFbKSw2fXaJmIfd0olj8FEp0Iu9pe6rQ0kVvr53w1B2z3S5ZFbWC
 17V4gswMx2obl0mxK1jwjIrLseNNKmytHbnY5uxMJfQ0ulHLZ3RdbePVjMpGSnTWXgG5GaS6PzU
 oq0cv4dfh4Ma8cBo8OKOwwCkm1CntwqkXurh1a6Ex7XWRcTWzBlGKkzV93Pt1iUuC8teWIUuh+g
 78nrt8y8D+DXEYolfNA==
X-Proofpoint-GUID: J36SvPcjy9kEdcr9B8C8kvVdACtBGnjU
X-Proofpoint-ORIG-GUID: Q6VA5SpPGOGOw23QoY4j39h8jQmCaWQp
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b1800dd cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8
 a=VwQbUJbxAAAA:8 a=4qcPcnpwCfyZAxKGZQ0A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NCBTYWx0ZWRfX36saLob5IX2t
 kTW/MeE/X+k4IeUV5DdxC1QkmB3nmnVJYkFwe1bAttM3QwCE2mZHJBEFgYJipnCwgh5zhVFITr2
 HksL/3lCidWz2lNouSI/VS9cm0QsVU8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080044

On 12/7/2026 6:48 PM, sashiko-bot@kernel.org wrote:

> This commit adds a max_stack keyword argument to perf.session and forwards
> perf script's --max-stack setting through the PERF_MAX_STACK environment
> variable, replacing the fixed PERF_MAX_STACK_DEPTH limit when resolving
> callchains.

>> diff --git a/tools/perf/util/python.c b/tools/perf/util/python.c

>> @@ -4989,22 +5016,39 @@ static PyObject *pyrf_session__new(PyTypeObject *type, PyObject *args, PyObject
> [ ... ]
>> +	if (max_stack_obj) {
>> +		max_stack_arg = PyLong_AsLong(max_stack_obj);
>> +
>> +		if (max_stack_arg == -1 && PyErr_Occurred())
>> +			return NULL;
>> +		if (max_stack_arg < 0 || max_stack_arg > INT_MAX) {
>> +			PyErr_Format(PyExc_ValueError,
>> +				     "invalid max_stack value: %ld",
>> +				     max_stack_arg);
>> +			return NULL;
>> +		}
>> +	}
> 
> [Severity: Medium]
> Can allowing max_stack=0 here (and via PERF_MAX_STACK below) overflow
> ui->entries[] in libdw__get_entries()?
> 
> On a DWARF callchain with max_stack=0, pyrf_sample_event__resolve_callchain()
> reaches libdw__get_entries(), which lacks a max_stack <= 0 check.  It
> allocates zero ui->entries[] slots and sets ui->max_stack to 0:
> 
> tools/perf/util/unwind-libdw.c:frame_callback() {
>     ...
> 	return entry(pc, ui) || !(--ui->max_stack) ?
> 	       DWARF_CB_ABORT : DWARF_CB_OK;
> }
> 
> Because entry() runs first, it writes frame 0 to ui->entries[ui->idx++] out
> of bounds, and --ui->max_stack then decrements 0 to -1 so unwinding continues
> overflowing the heap.
> 
> Additionally, on 32-bit hosts, allowing values up to INT_MAX can wrap size_t
> in the zalloc() calculation in libdw__get_entries() and
> __libunwind_arch_unwind_info__new_i386(), producing an undersized buffer and
> an immediate out-of-bounds write.
> 
> Returning early when pyrf_max_stack is 0 (or guarding max_stack <= 0 in
> libdw__get_entries()) and capping the upper bound would avoid both overflows.

For this series I would rather not want to do more checking than perf
script does.  perf-script with/without script and --max-stack 0 does
disable formatting of callchain entries.

Whether a max_stack value of zero or large values cause issues is not
subject of this series.

Ian, would you be fine with that approach?

Thanks and regards,
Jens
-- 
Jens Remus
Linux on Z Development (D3303)
jremus@de.ibm.com / jremus@linux.ibm.com

IBM Deutschland Research & Development GmbH; Vorsitzender des Aufsichtsrats: Wolfgang Wendt; Geschäftsführung: David Faller; Sitz der Gesellschaft: Ehningen; Registergericht: Amtsgericht Stuttgart, HRB 243294
IBM Data Privacy Statement: https://www.ibm.com/privacy/

