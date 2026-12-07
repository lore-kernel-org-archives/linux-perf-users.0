Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657662;
	b=p+kqzWIs3N6IAhJaBC6QF+KN61v4KpE4OAA7pnwPgwWp0FVxLcijU3dKmwZ3An5vVWKE
	 ENubGMyrfJ9+ZuKR74GQYg8kFOqIrQsYXMvK745fqmkZVgLOR+TIxLpaZQLg+RARK6I4P
	 TCVH04sB9rFShUGxeiQ2O+wWrayZ+RwVLCOVFlZR8k0//o9txZQpxOsMB520NULQAjIi+
	 CUhKssocMbEEZMST/EkpuRq0E11o9BpL6la0d4R7bdUavMUO5LrWE9gUnewMPCZLblbYy
	 XuXywggpxAPq6CdMXz0HwkFY+N+7ZWiTvISdNcaWBDVX7G97g1Cks1yKUAH9vd4iPPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657662;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:
	 Organization:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YSzQjHqMaB7UHTUKH97Rf4mEn7qSYuu/BvhORjevEiU=;
	b=EtitPYFmMieAF1vNIAlDDwOfkNyJy1POOaxIBKlT+9bXb8YRjb+6jLYlzZgYp7/MdWaj
	 GlFyEsaqcydjzfh/m0tyP0Gwi+cYdw5pxhoINTwWAk+a4MlndqZOwDoaQTvjJb5kaQC9Q
	 Hbr/tk2bvWqrkf9oswV+avYNl5ajQmuVcWAOvRNx8TNoWwcrizicIns+9+Ha1/7xCWb9G
	 hU9AToNUJgXGNcH6rUsktx4XYHmbL68+XyvsKOzslhHNZeQUu7ZDiIFfxTyf23kHecs9A
	 5WQ6Xsn+7Vbc1YGNUklebuPtlHd+3lPXzHmkWD0JFQR5fo05b1f3MEq9OtIIX4qvGxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=AibbPZDk;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6A4F606A680;
	Mon,  7 Dec 2026 15:34:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6A4F606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=AibbPZDk
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7FURAJ887246;
	Mon, 7 Dec 2026 15:34:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=YSzQjH
	qMaB7UHTUKH97Rf4mEn7qSYuu/BvhORjevEiU=; b=AibbPZDkViQNbYKzAwiM5P
	GqaMTdxHRRWiAONRncf4tj8FS2tWtzm59Q9iZ9KO+zKiIygC0iF6lnM7f3Hhs0K1
	OMhvmbECvbLvFLdNehQ5y9QCw0MYhkFjJNuCElJeWokImmlXuBap/aqH8ZrjrMFR
	UfsGLV+/jflTe3lcYXRDu1ILD/ElSUis/nedYy/76WImeRyp107BQZmwP039RgrS
	WM9wtksoPQWfHesnL8BUkWgHW5szVObd7tiWx7b4vep/HxuAe4DEtX/OmCf/Qgor
	bfAwLmN+M6W4/cxxOUKu/NGYmdG/C6jXD/F6lWwbj/C7e7CxVD12Vrird94/0tyg
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qhk9p-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:34:19 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7FYI034139882;
	Mon, 7 Dec 2026 15:34:18 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwxk5ud1-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:34:18 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7FYHqg30540342
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 15:34:17 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 79B9358059;
	Mon,  7 Dec 2026 15:34:17 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DF18858057;
	Mon,  7 Dec 2026 15:34:16 +0000 (GMT)
Received: from [9.68.10.25] (unknown [9.68.10.25])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 15:34:16 +0000 (GMT)
Message-ID: <97e39104-83fb-4b66-917a-e96d4c9ee278@linux.ibm.com>
Date: Mon, 7 Dec 2026 16:34:16 +0100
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
Subject: Re: [PATCH 5/5] perf python: Honor perf script --max-stack
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org, Ian Rogers <irogers@google.com>
References: <20261204162426.4171717-7-jremus@linux.ibm.com>
 <20261204162426.4171717-12-jremus@linux.ibm.com>
 <sashiko-outbox-250325@kernel.org>
Content-Language: en-US
From: Jens Remus <jremus@linux.ibm.com>
Organization: IBM Deutschland Research & Development GmbH
In-Reply-To: <sashiko-outbox-250325@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: Eg9xoRGwVsSFPCqo1Gm-fe3Zk5U2XJBy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfX2Ne0Chp5z3ds
 1XtYe+tx1ewfhkSbFkZJWZlefqa+r5YfWrE3LEP6VU+ZjbmsscFybUkWDLdAZaRMCTVCql9bPQF
 cUS89PHXQ4yGqCVRMtJbj1XjcBCGamBahmaEymMFKWzZn3K5j9sYMlZqCCMfPfTMoB9rs+yt6F9
 fC6IKDZc211mTJ/BjcUg22lRZKo8cNhTsc4AdClqVgARGHTT1T2RjMKRiJojWzEAYbMXu2+opZ9
 VZdSOwWCLuuBrG2yFxj9MBomZaJLGqkTGFgrNDnnOEnbmGXZcdf63UEJ6KmeCRG9BxbuHv80iZF
 p+HMPg1oslPCUFnWEMCVMP/EJT2URX/ZqBqpBQ2MYox42fupwSiHQeXirHKgADA9Q3C5PUoq7Wd
 OJfLI2SKQVb53NboNq/ArEiC77GURsL/IEf/BGdJ6d30577EXh6cwJ2eAmgvoZRoJWaBolPQyRP
 bbqXcFbMkJOuIjA+6ug==
X-Proofpoint-ORIG-GUID: oHahoXuwPO8pKtAkw1sve6Pb_-9baDiP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfX5rJ5Xdr7MvRd
 KqbFycV2Uij7s+JGxuMOOIFqgxQZD22yzojkcmLYufF9xTj20B/PYlRQMRrUXq5BIyA430KNVIU
 nsw0npiqIhwNMSV7onNZBLpxnyCFZyM=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b16d1fb cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8
 a=VwQbUJbxAAAA:8 a=e1qVfsVkaLzTDO4jRNIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070051

On 12/4/2026 6:35 PM, sashiko-bot@kernel.org wrote:

> This commit adds a max_stack keyword argument to perf.session and
> forwards perf script's effective maximum stack depth via the
> PERF_MAX_STACK environment variable.

>> diff --git a/tools/perf/util/python.c b/tools/perf/util/python.c

>> @@ -5152,6 +5197,16 @@ static PyObject *pyrf_session__new(PyTypeObject *type, PyObject *args, PyObject
>>  	psession->demangle_kernel = demangle_kernel_arg >= 0 ? demangle_kernel_arg :
>>  		pyrf_getenv_bool("PERF_SYMBOL_DEMANGLE_KERNEL", psession->demangle_kernel);
>>  
>> +	if (max_stack_arg >= 0)
>> +		psession->max_stack = max_stack_arg;
>> +	else {
>> +		long val = pyrf_getenv_long("PERF_MAX_STACK", 0, INT_MAX, psession->max_stack);
>> +
>> +		if (val == -1 && PyErr_Occurred())
>> +			goto err_out;
>> +		psession->max_stack = val;
>> +	}
> 
> [Severity: Low]
> Should psession->max_stack also be raised to
> psession->itrace_opts.callchain_sz when itrace callchain synthesis is
> enabled?

Makes sense.  I'll do that.

> 
> Both cmd_script() and cmd_report() raise max_stack to
> itrace_synth_opts.callchain_sz when callchain or add_callchain is set
> and callchain_sz is larger.
> 
> When a script like export-to-sqlite.py passes itrace directly to
> perf.session() (for example --itrace=g256) without max_stack,
> psession->max_stack stays at 127 and synthesized callchains are
> silently truncated above that depth.

Regards,
Jens
-- 
Jens Remus
Linux on Z Development (D3303)
jremus@de.ibm.com / jremus@linux.ibm.com

IBM Deutschland Research & Development GmbH; Vorsitzender des Aufsichtsrats: Wolfgang Wendt; Geschäftsführung: David Faller; Sitz der Gesellschaft: Ehningen; Registergericht: Amtsgericht Stuttgart, HRB 243294
IBM Data Privacy Statement: https://www.ibm.com/privacy/

