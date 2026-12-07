Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657209;
	b=OPZ6PSecu8JbYl3qGjwdx6wf9OEvmbjTFSNmFMN7W1F9VGwDVBezSrQe3pFeVGwlp08M
	 V9s35MqVsU1Stlb77leb542lzzEcQo52X7fa2mByMV91aNLr0GMnCphriKkqALN/5OIpV
	 dCHdknfmOaGlsSnCBpKofH26Vsz0y8CLfaz/LnyaBezWEhRRShHnSNw/gF5szx92i2onb
	 2BLy21B/XM4IUvmEA8CzFyWIQeMx90GkPwHJNicbx80nwVEQgQVonLalJgsqW18nV2rYy
	 IAe+cmBur4MCa1ZULGOHRO2TT61zweYeG6uLUOMXaL+Wvvd6/2yAGSGrykJ9+h2KDTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657209;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:
	 Organization:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Mu0BRGsSpkVDK+HwW1onLw89ds+aUYbxCszqnqBItSc=;
	b=ZAkXEp2LvMs8/kTmpkUPM+ha/XIti56N5yiKb3DQv8cDhgD+VwBxh/37EoTHG1a4bbdV
	 4604U0Aq4/q6LQEJzyPluljNfowxbgYYVZxqYg6ZiydjklDVUQst0Um3omLuolb13Z0hh
	 hiOb3xPL3gdS/qIIeXuiHaxabiVK20j5yBZyvs0BEckXTIeebh+MfQ4fr1rid7ByEbpQT
	 Bo6WNse00mhObaPn6LYpSPNYTXAJctUp/h1IXyvMDc2VAZw5vZNluJtTXnjra42Ta3O8H
	 ykR1Fq0xipCKvo2x2zdkwSGZCMvZfSm/9bNhETMCCdi2KR6OSNDxo+/5xsMFTUdxnjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=gVSqVoaS;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D6FD606A68F;
	Mon,  7 Dec 2026 15:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D6FD606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=gVSqVoaS
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AV0G71913866;
	Mon, 7 Dec 2026 15:26:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=Mu0BRG
	sSpkVDK+HwW1onLw89ds+aUYbxCszqnqBItSc=; b=gVSqVoaSFIoEgGRJo1+iZR
	R8zDWG5xfEEsFZzMfTUL00JhCE6Zv0CfOpzbW+Ds9iUGbWse4fFDdEnmjBwV1yDT
	3pokjNlOAAAKXtPe7IksWQ14Pr7ASaxdGxkpKCJmKAPlCQqI/YzhLPivIddgApSZ
	tSfv/CCSl4nMDDxPBSoDlar3Od7y6Hc92U1m8SFoo7pBRCYEIUFEZw/UOnYCnqY/
	OPCwK5U1jSE+9ZcluQus48Duh1iFLX25dRSm1BGojLgBRKreN4DrCcWlfKv/xKUq
	a9CDNvokPqOO1W0hgRY72Lj9ZNYQm09OuwIZqaT1gzt3W/zXXHlrPvjyrji9N8dw
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca8s1d0y-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:26:43 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7EBwfd3798825;
	Mon, 7 Dec 2026 15:26:43 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwxk5thy-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:26:43 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7FQg4X22938172
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 15:26:42 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5827258063;
	Mon,  7 Dec 2026 15:26:42 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id CA7A158062;
	Mon,  7 Dec 2026 15:26:41 +0000 (GMT)
Received: from [9.68.10.25] (unknown [9.68.10.25])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 15:26:41 +0000 (GMT)
Message-ID: <7604c354-db66-470b-87b4-0979a5a7e0bb@linux.ibm.com>
Date: Mon, 7 Dec 2026 16:26:41 +0100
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
Subject: Re: [PATCH 1/5] perf python: Support inlined frames in callchains
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org, Ian Rogers <irogers@google.com>
References: <20261204162426.4171717-7-jremus@linux.ibm.com>
 <20261204162426.4171717-8-jremus@linux.ibm.com>
 <sashiko-outbox-250215@kernel.org>
Content-Language: en-US
From: Jens Remus <jremus@linux.ibm.com>
Organization: IBM Deutschland Research & Development GmbH
In-Reply-To: <sashiko-outbox-250215@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=KqjYSmWN c=1 sm=1 tr=0 ts=6b16d033 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8
 a=VwQbUJbxAAAA:8 a=haTeBTj9DPH-aXqM5p0A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: CNAoNqH6I0wQ0_DO2nbzuz1hYtSkSjTv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0OSBTYWx0ZWRfX5DInOsS3IMtk
 BDJoP8GMQg9uilkPSWxDAxaPJBoImp7SszDjdyrHQzwP07Xk16YHoiPLV15rhy7bKKB5n1HmN7v
 I/KSa+Kq2icY0JZJTHfCzBfyOpYpcz6nSv9TeuFl4ssoheRrmQljxpQiDaN626Bj/6BlsC8LPWY
 6WBIGqeXk1YrgWgcw95DCptb56xpGVvTS3Z1k4tFxKX5lKep2nfu35fe5dNTfe0xWScRFLdPa9N
 sFfE8Urv4JUBeuCVeIckBz3QIo67Yiexd5XZNvxSBicagJ9uVQS4noYLH7iifXK3O2jMZknWo4F
 j61QBPOLGgjJpv/lDAHZba+4C7QeobWvQ7o2xV7tTcy/B3VTzMdwrfZuqInsU9tZmXxm6q3mqss
 ib8rTiCxEtX6mEm7RoPOR0CO4drAPWlu/ELBLtx0QCb/4raZ5MvjnvM0IuxuZG9Fvkxl9g8QFC9
 npBrgC3VCfiPwncL0Mg==
X-Proofpoint-ORIG-GUID: xPRrRkmtJHbeG11jLvbajHSOYH_HOjHt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0OSBTYWx0ZWRfX+v3GdyC5YynR
 idntsf4aEYY3WXxNu0sJ22vcoQiM2x/3W4RRDCtfKUgveCd6Z6G6B6awKJIiW1iJhAoOgBIjJvE
 e4hz5oHth0w3Ifr/vjBbHX3JwXuPry0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 clxscore=1015 spamscore=0 malwarescore=0
 bulkscore=0 lowpriorityscore=0 phishscore=0 priorityscore=1501
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070049

On 12/4/2026 5:46 PM, sashiko-bot@kernel.org wrote:

> This commit adds an inline keyword argument to perf.session (defaulting to
> the PERF_SYMBOL_INLINE environment variable set by perf script) and exposes
> an inlined attribute on perf.callchain_node.

>> diff --git a/tools/perf/Documentation/perf-script-python.txt b/tools/perf/Documentation/perf-script-python.txt

>> @@ -118,7 +119,7 @@ perf.session
>>  
>>  Manages a trace session.
>>  
>> -- `__init__(data, sample=None, stat=None, context_switch=None, call_return=None, itrace=None, vmlinux=None, kallsyms=None, symfs=None)`: Creates a new session. `data` is a `perf.data` object. `sample` is a callback function called for each sample event. `vmlinux`, `kallsyms`, and `symfs` configure symbol resolution paths.
>> +- `__init__(data, sample=None, stat=None, context_switch=None, call_return=None, itrace=None, vmlinux=None, kallsyms=None, symfs=None, inline=False)`: Creates a new session. `data` is a `perf.data` object. `sample` is a callback function called for each sample event. `vmlinux`, `kallsyms`, and `symfs` configure symbol resolution paths. `inline` resolves inlined functions in callchains, which are then flagged by `callchain_node.inlined`. When run by `perf script`, the default of `inline` is the value of `--inline`/`--no-inline`.
> 
> [Severity: Low]
> The Sample Object section later in this file still documents callchain as
> a sequence of callchain nodes with only ip, symbol, and dso, omitting the
> newly added inlined attribute (and the pre-existing sym_offset attribute).
> Should that section be updated as well?

I'll add sym_offset and inline to the documentation.

>> diff --git a/tools/perf/builtin-script.c b/tools/perf/builtin-script.c

>> @@ -4537,6 +4537,7 @@ int cmd_script(int argc, const char **argv)
>>  				setenv("PERF_SYMBOL_SYMFS", symbol_conf.symfs, 1);
>>  			if (script_itrace_opts)
>>  				setenv("PERF_ITRACE", script_itrace_opts, 1);
>> +			setenv("PERF_SYMBOL_INLINE", symbol_conf.inline_name ? "1" : "0", 1);
> 
> [Severity: Medium]
> Can exporting PERF_SYMBOL_INLINE=1 by default cause
> tools/perf/python/net_dropmonitor.py to report an inlined function name
> paired with the enclosing function's offset?
> 
> Because symbol_conf.inline_name defaults to true and callchains default to
> callee order, sample.callchain now yields the innermost inlined frame
> before the enclosing frame with the same ip.  new_inline_sym() copies
> base_sym->start, so sym_offset is still relative to the enclosing function.
> 
> tools/perf/python/net_dropmonitor.py:DropMonitor.process_event() {
>     ...
>                         if entry_ip == location and sym_name and sym_name != "[unknown]":
>                             if sym_off is not None:
>                                 self.resolved_syms[location] = (sym_name, sym_off)
>                                 self.callchain_syms.pop(location, None)
>                             else:
>                                 self.callchain_syms[location] = sym_name
>                             break
>     ...
> }
> 
> DropMonitor.process_event() breaks on the first matching entry_ip without
> checking entry.inlined, so an inlined frame at a drop location prints a
> mismatched (inlined_name, enclosing_offset) pair.  Skipping frames where
> entry.inlined is true would preserve the enclosing symbol and offset.

Forcing inline=False in net_dropmonitor.py would be simpler:

+        # Drops are reported per function, do not resolve inlined frames.
         session = perf.session(perf.data(args.input), sample=monitor.process_event,
-                               kallsyms=args.kallsyms)
+                               kallsyms=args.kallsyms, inline=False)


@Ian:  Another option would be to change perf script defaults as follows
so that my patches do not change any of the current behavior.

  perf script:
    --inline --no-show-kernel-path

  perf script -s (or with Python script):
    --no-inline --show-kernel-path

>> diff --git a/tools/perf/util/python.c b/tools/perf/util/python.c

>> @@ -4958,6 +4966,16 @@ static PyObject *pyrf_session__find_thread(struct pyrf_session *psession, PyObje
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
>> +	return strcmp(str, "0") != 0;
>> +}
> 
> [Severity: Low]
> Should pyrf_getenv_bool() use perf_config_bool() instead of only checking
> for "0"?
> 
> With strcmp(str, "0") != 0, a user running a standalone script with
> PERF_SYMBOL_INLINE=false (or "no"/"off") silently gets true, since the
> documentation does not restrict the variable to 0/1.
> 
> python.c already includes config.h, so calling perf_config_bool(name, str)
> after the empty-string check (matching perf_env_bool() in util/config.c)
> would handle standard boolean values consistently.

Makes sense.  I'll do that.

Regards,
Jens
-- 
Jens Remus
Linux on Z Development (D3303)
jremus@de.ibm.com / jremus@linux.ibm.com

IBM Deutschland Research & Development GmbH; Vorsitzender des Aufsichtsrats: Wolfgang Wendt; Geschäftsführung: David Faller; Sitz der Gesellschaft: Ehningen; Registergericht: Amtsgericht Stuttgart, HRB 243294
IBM Data Privacy Statement: https://www.ibm.com/privacy/

