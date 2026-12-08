Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734929;
	b=HIYInPUjqo3k0ast8rC7aysNS0odOKBcJ661Lb50J1v1Q672abLuN2ifeDm0oyO2VBbN
	 GAJBU+EmnLv1E9884jOaOJ6CzXeNeMuOPB3afOfcsm2cBY36wNzZ8CB7I4l3qLevCBVwv
	 vfbQ3A2n7I+Af0gZCRoneImk2uqNKlkNCWwbr9fjmhyeo5TyyEOb/5HyIZOUvfZ+dQFVI
	 hYp4Q9n/bO0AcNYO5pglWxMofnlFd+oYMe6aETXrf8aasCJAIySatI3mdk/6pVdWZnNSi
	 u4eukeWYM8wJSNfAki+s7WV1FQd0+yOULnf3zvnaUni2i8WC3prymM+pSHvV/ETXc2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734929;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:
	 Organization:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WE8GkTLSNw4zq9b0dXz1+CBftECasbc3fPVq9m3wx98=;
	b=yDpTfP2pxI2Ht/hv6sTXupypSk/znHHa9SBhgHSrUR/PF4cU1QxMq2VVMA7dq9jiLk2k
	 LE1K1EVH+HFPYrj7T1jwKmTkdIjfEIhNXV8vvtnrdxh4Y+OzVm5r87il/fJ6VXxFndc7x
	 SfqBgM65DEL7+T6LpjTdI8riqLd5zEwxmdKFub0eXcYV/lsstV7KOmhWq3Nw1KU5A2J7d
	 7ZCGQdr0t8b4uDWoVSmVbDgqKqnNknqTIuIR+MnJ86ovxsf2hxZyCOPeoKbwjseXuNO3+
	 4GztoWaFXIhabrZP0AYkDxQKwDVNk4erGQ8lCcAgI+T9ziqWrjiGzGFUWjBrhF2h+Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ZCNSl5xA;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE064606A31D;
	Tue,  8 Dec 2026 13:02:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE064606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ZCNSl5xA
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CUBuK3394932;
	Tue, 8 Dec 2026 13:02:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=WE8GkT
	LSNw4zq9b0dXz1+CBftECasbc3fPVq9m3wx98=; b=ZCNSl5xAL5/24NCGj0gb5M
	U0VxSXNNz1NWoO/3rSWjMt+q8Ov6I0XfoFfWDi8+T6jS8b/P8MZ4tkSRCC5Xi+15
	hBE9IhhzMiCWuTvK8GHFMXICaBSWkJaZIOexSuBk+vJMC6iqNNqK5fxeaCCUrnX1
	B4AuzxfCMi7xmB2ibKZwKlCh1mXHyTwcNLM7wPsoBeJRB7W1xW6u2ubrfexAJr0W
	9DkkJtDFReQYde5szFpNMXw8ADh8QDEt8wvW2gMqDPY+h/YkC+sKt/5qgd05bR+O
	YWCOylDoVjheHBoesevkXvkjlrYS6vK24Vv+jl55IR2aHqejlGlE3EtbkFCThyBg
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qp5q9-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 13:02:07 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CYJWl3401190;
	Tue, 8 Dec 2026 13:02:06 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwavth6k-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 13:02:06 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8D265k41157362
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 13:02:06 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id EF6F358057;
	Tue,  8 Dec 2026 13:02:05 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6320358067;
	Tue,  8 Dec 2026 13:02:05 +0000 (GMT)
Received: from [9.68.10.25] (unknown [9.68.10.25])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 13:02:05 +0000 (GMT)
Message-ID: <3eef87d7-0db4-431b-a12f-4e9da51fe62b@linux.ibm.com>
Date: Tue, 8 Dec 2026 14:02:04 +0100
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
Subject: Re: [PATCH v2 1/5] perf python: Support inlined frames in callchains
To: sashiko-reviews@lists.linux.dev, Ian Rogers <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
References: <20261207155926.2451656-7-jremus@linux.ibm.com>
 <20261207155926.2451656-8-jremus@linux.ibm.com>
 <sashiko-outbox-254536@kernel.org>
Content-Language: en-US
From: Jens Remus <jremus@linux.ibm.com>
Organization: IBM Deutschland Research & Development GmbH
In-Reply-To: <sashiko-outbox-254536@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: OkdM9GiQcIAqqo8crNzU5bIIck4ABYDA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NCBTYWx0ZWRfX4+A4DwEhyRtr
 /QVVugNLWpHq+5msHndJIzJryPxgl/KMqGkck54SPGINeb5eRv+FnIkC2YK9iAnl3X1iN71ADwc
 cla3QDX81pS+LbboCDBF+nruYIiFqunsgXz3DcMjxe1LqHGCeAcTNkWedr+8AF5z/qrtD/pUjOM
 MVuAyqf1QVTw13TILW9Z55cXOrZ1G/MdHdrLUwRa2Rpx2g6I2/dog1bntSvGCSKkONo+0xUMKnQ
 OLwXyH8dZ7Mi+WMSCgUyzEfWV+hcPVyWH1SWhTkFcxRfqoN8N+WU7+FOAIvrsNrbwyJcXg9Qa3T
 ILdYPl3Zm9fDERIFo9b59MHObm/J0YsAtJTHpgGgBAZOHjAwOGFMdbJ3sHu2g9meAaNDWCTfcZ5
 0drsdK2KAagXVTNae/H81lEjF3gnOJF6wc4UcNSgNFzjfrqblytFgluTa/bNLvH4pFqDEHknp9/
 nvmUQARCLmYfbhhumwA==
X-Proofpoint-ORIG-GUID: ajpe84Wm-E--RHKTcsMBfZLvSIUnEyWw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NCBTYWx0ZWRfXxULpvACeatuI
 04hAtLVk9PAu8IUgaBYRnlt12R+fv6hLswRnhGrClbM2N2TTd+XZW1h1pD9To7yCeUR1jtsBE9E
 HS3IEo+iL6vPFvpeBcsEWp8wjVl7Vp0=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b17ffcf cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8
 a=VwQbUJbxAAAA:8 a=ZaqVhniOR_In0ZvrTyYA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080044

On 12/7/2026 6:02 PM, sashiko-bot@kernel.org wrote:

> This commit adds an inline keyword argument to perf.session and an inlined
> attribute to perf.callchain_node, with perf script forwarding
> --inline/--no-inline through the PERF_SYMBOL_INLINE environment variable.
> It also introduces pyrf_getenv_bool() to parse boolean environment
> variables with perf_config_bool().

>> diff --git a/tools/perf/util/python.c b/tools/perf/util/python.c

>> @@ -4958,6 +4966,17 @@ static PyObject *pyrf_session__find_thread(struct pyrf_session *psession, PyObje
>>  	return result;
>>  }
>>  
>> +/* Return @def when the environment variable is unset or empty. */
>> +static bool pyrf_getenv_bool(const char *name, bool def)
>> +{
>> +	const char *str = getenv(name);
>> +
>> +	if (!str || !str[0])
>> +		return def;
>> +
>> +	return perf_config_bool(name, str);
>> +}
> 
> [Severity: Low]
> Does perf_config_bool() turn invalid PERF_SYMBOL_INLINE values into true?
> 
> When str is not a recognized boolean or integer (for example a typo like
> "flase"), perf_config_bool_or_int() warns that the bad value is being
> ignored and returns -1, which perf_config_bool() double-negates:

Valid.  Ian, is that perf_config_bool() behavior intended?

> 
> tools/perf/util/config.c:perf_config_bool_or_int() {
>     ...
> 	return perf_config_int(&ret, name, value) < 0 ? -1 : ret;
> }
> 
> tools/perf/util/config.c:perf_config_bool() {
> 	int discard;
> 	return !!perf_config_bool_or_int(name, value, &discard);
> }
> 
> As a result, an invalid environment variable silently enables
> symbol_conf.inline_name instead of falling back to def (false) or raising
> ValueError.
I'll send a v3 with a custom pyrf_genenv_bool() implementation.

Regards,
Jens
-- 
Jens Remus
Linux on Z Development (D3303)
jremus@de.ibm.com / jremus@linux.ibm.com

IBM Deutschland Research & Development GmbH; Vorsitzender des Aufsichtsrats: Wolfgang Wendt; Geschäftsführung: David Faller; Sitz der Gesellschaft: Ehningen; Registergericht: Amtsgericht Stuttgart, HRB 243294
IBM Data Privacy Statement: https://www.ibm.com/privacy/

