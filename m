Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657567;
	b=5sI1kyj786H5fV3UIf9+1HPoajR3MKwvgMjhGSCWS7iO9aD8yQFSUdzP+QuigeJRK5Y3
	 ioX3sGnlFAxbi78964a2GKyhgKTy5XI6UT9zWMHAoQvPBpV+/8iNo0IWk3tNtkGE/RbjJ
	 oaNxQIVMO0J1JAYcaZwUWSku6ACriVrYqwKS1tGkpXYaHLKc9xLeQh0HTSSSYeFVSucsN
	 wwyb/QcP4syyxiLMcq7ePAz0AGsG4AmGE7yES9/PhJfJOxHhVxScZ7yGIQ1RXNCxlIJzA
	 6lr6QdSLdYIKdQzaMNjAm1VTsbv6SLCCZ9UjqyOdntsnZxncILRy9bGvJz7Nn71PgqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657567;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:
	 Organization:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=flVyUl/pldWF53R2bXF/PEE8VEBTm6sbhncvx8FEk+w=;
	b=SI4GGD5WUuczUvh+S4QxtmjPgY9ORnTUUiYRz/KJkXEksBGH7gvAiBuhJxKvH5jLRtHt
	 yGpEytYQm05CPMwyM9+5Nc41D93B3K6nTRvKW2kpZbdsXLQBy/Wif1EW47U/y449ZHiHt
	 1GgA9PNL8GQGLVzUKsqm/bOToBxGPi8SJbcPc8ZFy+DSQVEr2/z1VBJIuTqiyMmdvIoUl
	 hWCsrfR//aa/4yphu+rkzLQY4TOD7vVJM4kn/26ynRDwybEO96rD16x4SA673nCdAa54P
	 2WECVyd56hpfPdF77O9YdARJFuBvvORehfN+Ajc2F3qN10+6NHRNWEX/yTewyHrLktQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=TSH92Beu;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC584606A681;
	Mon,  7 Dec 2026 15:32:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC584606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=TSH92Beu
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7FUWAF2672005;
	Mon, 7 Dec 2026 15:32:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=flVyUl
	/pldWF53R2bXF/PEE8VEBTm6sbhncvx8FEk+w=; b=TSH92BeuB3y/hm1R49lHvB
	F3ap8Ynf9gjI41NqmyQK7bYBQQhHSO94Bxs6d1xdnyWrN/4egZ6FmE/lS0+PZHCp
	v71oxHDOJzOULEeyL0TKcEoXXH1VrnC9gZuJcUqRo7kJPzXI8dY/pisbNRQEM7If
	Ai4GgBvbsvqORuqzHtkPkeHeE0Wb4MnO/Kaafl86dMKyCjCh3cKhOR7iwPYkxmd2
	xMinsj8/rE1YHeQQbYDcnutkt4JcQOSv9jOFZ6YBdL94d/JRx7hWpEaK3VoBuCMI
	8FLf5NNHLxkFaNvEMc/Ah6duHgxKUGJgr2s9Q/sjbCQ8Q534m/DWR9Rth7Km6hCA
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca431mpd-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:32:44 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7EP6QO3798878;
	Mon, 7 Dec 2026 15:32:43 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwxk5u8e-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:32:43 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7FWgEh23855676
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 15:32:42 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B759C58058;
	Mon,  7 Dec 2026 15:32:42 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2A3EF58059;
	Mon,  7 Dec 2026 15:32:42 +0000 (GMT)
Received: from [9.68.10.25] (unknown [9.68.10.25])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 15:32:41 +0000 (GMT)
Message-ID: <f1b6637d-bb29-43cb-9b0b-03b59b9fd028@linux.ibm.com>
Date: Mon, 7 Dec 2026 16:32:41 +0100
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
Subject: Re: [PATCH 3/5] perf python: Honor perf script --show-kernel-path
To: sashiko-reviews@lists.linux.dev, Ian Rogers <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
References: <20261204162426.4171717-7-jremus@linux.ibm.com>
 <20261204162426.4171717-10-jremus@linux.ibm.com>
 <sashiko-outbox-250280@kernel.org>
Content-Language: en-US
From: Jens Remus <jremus@linux.ibm.com>
Organization: IBM Deutschland Research & Development GmbH
In-Reply-To: <sashiko-outbox-250280@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfX1LLliXONIAnM
 W07kEcQmqX3CpfHCjZ2tI+UrZmgO2O40TqxKDjr7KSrOmj4wVz47UDrNYtTgaRQxlXxjbzSflDY
 NR7gZ9LD0/yRHs11MiN4b5wDf+adcj5x2GQ0tnJGomkInnXlnv2dkw27dVKaWubKcVsDSDsKPla
 NJuBeeiQvJPhs3ud3qzbcyYgXSJqls/xU5xPR4B/jofi42ykOWdWnBAo14+PXm0JWBQzHcTpaGB
 0gJ8XxtHN/RuVe8ulmEQJAXRiXr4n5aMetYgoZKyaQ7cmvTTMLZlylmlKsugWXDtZBRhlLXaq4K
 uF8tGB4+Vx8uxT9M/YsOn/Z1H8Ww7HTSffiU+l/1bVUT3O2LJpl5ir1zXoMyqkZkqK+/VISSW8A
 TLrEhsdztCt3rljASwlbEoKGd7v9MzUVW8SnCsMEP9nvNQjQ7NzE+6BLhXVIDR0wE/eHVXJ2ixT
 qKyQCOJcHPrlMIF5e7g==
X-Proofpoint-GUID: KaRgzOuNQfH31bIPj6Iw4Ir46EKqkqcU
X-Proofpoint-ORIG-GUID: WFgL88OCwsdSYBuA4iTJoWlPNbomnjR6
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b16d19c cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8
 a=VwQbUJbxAAAA:8 a=3o0gZ6YgcZ4b8IU5R4gA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfXxQXcRA6VNQFE
 a5rOUqWECoapH3cB+gy3opZdTVCcjfdHPzoxsG2ok1buCFGJzWyStGppvEmSeKrHHlAF1u8zJyc
 Tv0t4pbT24Fno8faDly17YX7iSRhG3o=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070051

On 12/4/2026 6:13 PM, sashiko-bot@kernel.org wrote:

> This patch adds a show_kernel_path keyword argument to perf.session,
> defaulting to the PERF_SYMBOL_SHOW_KERNEL_PATH environment variable set
> by perf script from --show-kernel-path, or true otherwise.
> 
>> diff --git a/tools/perf/builtin-script.c b/tools/perf/builtin-script.c
>> index 2ab6b17f638e0..ccf7e3fe89349 100644
>> --- a/tools/perf/builtin-script.c
>> +++ b/tools/perf/builtin-script.c
>> @@ -4538,6 +4538,8 @@ int cmd_script(int argc, const char **argv)
>>  			if (script_itrace_opts)
>>  				setenv("PERF_ITRACE", script_itrace_opts, 1);
>>  			setenv("PERF_SYMBOL_INLINE", symbol_conf.inline_name ? "1" : "0", 1);
>> +			setenv("PERF_SYMBOL_SHOW_KERNEL_PATH",
>> +			       symbol_conf.show_kernel_path ? "1" : "0", 1);
>>  
>>  			execvp(__argv[0], (char **)__argv);
>>  			{
> 
> [Severity: Low]
> Does exporting PERF_SYMBOL_SHOW_KERNEL_PATH=0 by default break kernel
> module classification in tools/perf/python/gecko.py?
> 
> When perf script gecko runs without --show-kernel-path, gecko.py opens
> perf.session without passing show_kernel_path, so
> symbol_conf.show_kernel_path becomes false.  For kernel modules,
> pyrf_callchain_node__get_dso() then returns dso__name(dso) ([modname])
> instead of dso__long_name(dso) (the .ko path):
> 
> tools/perf/python/gecko.py:Thread._intern_frame():
>         if (frame_str.find('kallsyms') != -1 or
>                 frame_str.find('/vmlinux') != -1 or
>                 frame_str.endswith('.ko)')):
>             category = self.kernel_category
> 
> Uncompressed kernel module callchain frames now format as
> "symbol (in [modname])" rather than ending in ".ko)", so they fall
> through to user_category instead of kernel_category in Firefox Profiler
> output.

What about forcing show_kernel_path=True in gecko.py:

-            self.session = perf.session(perf.data(input_file), sample=self.process_event)
+            # Force kernel DSO resolution for module classification.
+            self.session = perf.session(perf.data(input_file), sample=self.process_event,
+                                        show_kernel_path=True)

@Ian:  Another option would be to change perf script defaults as follows
so that my patches do not change any of the current behavior.

  perf script:
    --inline --no-show-kernel-path

  perf script -s (or with Python script):
    --no-inline --show-kernel-path

>> diff --git a/tools/perf/util/python.c b/tools/perf/util/python.c

>> @@ -5147,8 +5151,8 @@ static PyObject *pyrf_session__new(PyTypeObject *type, PyObject *args, PyObject
>>  	symbol_conf.kallsyms_name = psession->kallsyms_name;
>>  	symbol_conf.symfs = psession->symfs ?: "";
>>  	symbol_conf.use_callchain = true;
>> -	symbol_conf.show_kernel_path = true;
>>  	symbol_conf.inline_name = psession->inline_name;
>> +	symbol_conf.show_kernel_path = psession->show_kernel_path;
>>  
>>  	/* Reading the header of a pipe may block, let other python threads run. */
>>  	pyrf_session__active = psession;
>> @@ -5220,6 +5224,7 @@ static PyObject *pyrf_session__find_thread_events(struct pyrf_session *psession)
>>  	symbol_conf.kallsyms_name = psession->kallsyms_name;
>>  	symbol_conf.symfs = psession->symfs ?: "";
>>  	symbol_conf.inline_name = psession->inline_name;
>> +	symbol_conf.show_kernel_path = psession->show_kernel_path;
> 
> [Severity: Low]
> Can overwriting the process-global symbol_conf.show_kernel_path
> retroactively alter callchain_node.dso on retained objects from an
> earlier session?
> 
> Unlike the other symbol_conf fields, symbol_conf.show_kernel_path is read
> lazily in pyrf_callchain_node__get_dso() when Python accesses node.dso.
> Because pyrf_event__copy() and pyrf_call_return__new() allow resolved
> callchains to outlive a callback or process_events(), creating or
> processing a second perf.session with a different show_kernel_path value
> silently switches the DSO names reported by retained callchain_node
> objects from the first session.
> 
> Capturing show_kernel_path on struct pyrf_callchain in
> pyrf_sample_event__resolve_callchain() and pyrf_call_path__to_callchain()
> and propagating it to struct pyrf_callchain_node would keep node.dso
> bound to its originating session.

@Ian: IIUC this is a valid issue.  Is that acceptable?

Thanks and regards,
Jens
-- 
Jens Remus
Linux on Z Development (D3303)
jremus@de.ibm.com / jremus@linux.ibm.com

IBM Deutschland Research & Development GmbH; Vorsitzender des Aufsichtsrats: Wolfgang Wendt; Geschäftsführung: David Faller; Sitz der Gesellschaft: Ehningen; Registergericht: Amtsgericht Stuttgart, HRB 243294
IBM Data Privacy Statement: https://www.ibm.com/privacy/

