Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200245;
	b=3NaunH/Nlnl3ayKB0bsFhBzK1FrEYjf0MlpNEfF2wIQlSLKEXlPU1Khusr+9oOK5TH9F
	 olcRPdMZDv5+OmIPTv9leKbPjTbyt1H64hN4XgvmKbpZSAZuuEYs617blY3gS03QA5lHW
	 E1Ve8rpRqwKyc2PbMtheQnF6aOg6p5s9WhiAujmDxG++6mrLcWI68IcnAXd1oJAYUMz3m
	 EtUCHg+KGJEGrXsUyre/ZFhV2Nusq3KuGYe5jXMfYYgZi+3UrK45cgSpRTfuNtGmCLl/k
	 1MKCgUJpoY+HuXz1R/WawivwY9WmJ022I7MlAS3b8lNvJu97o74X1DbqcOJ9bheXogw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200245;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=iQP4hboi9JuFD+Cs3A0sf3/lt+wBjRg34BGU9/ZGS8U=;
	b=y/z2uX2X1CHDg1EI+CNoOpjvhn0VqzvxnzqimkN/tA6qemc3L6sxoE5ZI4J4Uj1GzSJZ
	 ur8wdnSVkEHwHWrgYRyEhhvlcD4MX6tse/4KYDHne7fcIiiP5R4aQA8i6ShmCS9WdiWWF
	 Sp1gSvK/DNti0O/sBYYif4sIz2iLBSvvzgOV7GaaAF3JpqTcrSjNHYDw90S8PT49CSZKy
	 aymRJnbfQECBuhVJe3Jghi/KtBf4RH87aON++wUz4KPTFS8ITgKw2Kkiw/jHdowCkXDDG
	 LFSP4HZOnd2I/26X6E7/SkQBhyWReUWgjGrFb3EcxUy5TzbZ3NZujavtR/ZgHipt1Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=PDgn+suD;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4871B606A31A;
	Wed,  2 Dec 2026 08:30:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4871B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=PDgn+suD
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B274W2o4176884;
	Wed, 2 Dec 2026 08:29:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=iQP4hb
	oi9JuFD+Cs3A0sf3/lt+wBjRg34BGU9/ZGS8U=; b=PDgn+suDYzdE7c5w5Z/N3Z
	g2YgffMUg2ImfSWXp6HuHh95s5dSUHClYFX8CyCoBppZIwJjMulcccjn6DbjluYz
	p03OodV7LoYhiO2IRL69Fd6iyw0JyI2bcb+76J6WhSyepW2ieRTOom06QQotKUVD
	Tejv7c2SKdYf5xIwtV2dvI8pnk76bIvQGcZxXogdbx+k++wr8Q9+xFDu6WJog4zG
	9zWZNfEWcyi5/8EjM0hIz1x/Gl5Kks1RTRmggel6KkxmYGrTzVePD2UGKdz7hh8H
	KhN9ChmJnp6NbDoooujzJMXI5fqd6H5UiPK4drp/vdb/DWs7/Bwg/xB9Bp363hTw
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pf40uhg-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 08:29:51 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26nFu52046194;
	Wed, 2 Dec 2026 08:29:50 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jaajs8ye3-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 08:29:50 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (smtpav07.fra02v.mail.ibm.com [10.20.54.106])
	by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B28TmRR31785682
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 08:29:48 GMT
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 35B4920040;
	Wed,  2 Dec 2026 08:29:48 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D47FB20043;
	Wed,  2 Dec 2026 08:29:47 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav07.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 08:29:47 +0000 (GMT)
Message-ID: <68e364c8-9a07-4bef-bc09-559ed1ae1a1c@linux.ibm.com>
Date: Wed, 2 Dec 2026 09:29:47 +0100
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
Subject: Re: [RFC PATCH 03/16] KVM: Add NMI-safe guest-to-host IP translation
 infrastructure
To: Ian Rogers <irogers@google.com>, Peter Zijlstra <peterz@infradead.org>,
        Ingo Molnar <mingo@redhat.com>,
        Arnaldo Carvalho de Melo <acme@kernel.org>,
        Namhyung Kim <namhyung@kernel.org>,
        Sean Christopherson <seanjc@google.com>,
        Paolo Bonzini <pbonzini@redhat.com>
Cc: Marc Zyngier <maz@kernel.org>, Alexei Starovoitov <ast@kernel.org>,
        linux-perf-users@vger.kernel.org, kvm@vger.kernel.org,
        bpf@vger.kernel.org, linux-kernel@vger.kernel.org,
        Hendrik Brueckner <brueckner@linux.ibm.com>
References: <20261201232116.1988791-1-irogers@google.com>
 <20261201232116.1988791-4-irogers@google.com>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@linux.ibm.com>
In-Reply-To: <20261201232116.1988791-4-irogers@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMiBTYWx0ZWRfX4K0jtKAAYG5C
 EH8O8DJpKL30CwF2IRoPsTA4zsiuaup5aUdCVHNQQotsFzV82fZSxDvlhY7qtCJg2GceqOlHPll
 PlAstxe8NDIR01h9CJSAQmB/kB0LLO8=
X-Proofpoint-ORIG-GUID: iRJKATsqWsq6twXtFdgLUv7g2yOFIIq0
X-Proofpoint-GUID: rE189l7ITxXLWFnYlQ6SP0s8kZdc5etL
X-Authority-Analysis: v=2.4 cv=R6eWitRX c=1 sm=1 tr=0 ts=6b0fd700 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=1XWaLZrsAAAA:8
 a=Q38cYjeQcSIVbElLLHMA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMiBTYWx0ZWRfX0AzQhh1bszK1
 p8YVkKtdlhhbhLy5TmGVctasWYGGBmx59ovbCmPC/awsE1caM4fEfgnujsiB0tH5A+yjatq5PdW
 cgh7BUKGWfcKB1QUWAp3F2buZ2P0RP0D8WBrPwRQdzYX5verTz5Kx3QBBMpxfoXsrUnbXeSNREM
 NLHebaSiKRztaJExu/vebRd1w28T5lI0M3qm96HIgOAFHSAiXQuDP9ir0swu2upMpcmQuJhhwQX
 V5mrHwzVyu6/eu2iKZma4dNQfucCazwBuOIDskCuoZ+1l6viiBrgZr9dP+afzEbuGYimmGQwHm1
 o+6T6D4yp9eEVD1JMOG5/1rC+lMndsUqGV3oJ5IdnFLgy0m6i4TvXCWLQAvGx22iGFOJOSpmyDt
 CmFHFUk1lpX8kYeL5V6F6wm6F7E1tC2gJ72+ZlubOI1hNiFlZFZz/Mj51seAB/BFS619f9A9uAL
 nVeRIU/42mDsnU8146A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 phishscore=0 suspectscore=0 malwarescore=0 clxscore=1011 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020032



Am 02.12.26 um 00:21 schrieb Ian Rogers:
> Wire up kvm_guest_get_host_ip() in common KVM code and provide the
> NMI-safe primitives architectures need to implement
> kvm_arch_vcpu_get_ip_gpa() for PERF_SAMPLE_HOST_IP.
> 
> Because perf PMIs run in NMI or hardirq-disabled context and cannot
> sleep or mix SRCU flavors on kvm->srcu:
> 
> - Pair synchronize_srcu_expedited(&kvm->srcu) with
>    synchronize_rcu_expedited() in kvm_swap_active_memslots() and add an
>    RCU-protected, read-only memslot lookup helper
>    (kvm_vcpu_gfn_to_hva_nofault()) so NMI callers never touch kvm->srcu
>    or last_used_slot caches.
> - Add kvm_vcpu_read_guest_nofault() using copy_from_user_nofault() so
>    arch guest page-table reads are non-faulting, NMI-safe, and support
>    KVM_MEM_READONLY memslots.
> - Add a __weak kvm_arch_vcpu_get_ip_gpa() default returning INVALID_GPA
>    and wire kvm_guest_get_host_ip() into kvm_guest_cbs.get_host_ip.
> 
> Signed-off-by: Ian Rogers <irogers@google.com>
> ---
>   include/linux/kvm_host.h |  3 ++
>   virt/kvm/kvm_main.c      | 64 ++++++++++++++++++++++++++++++++++++++++
>   2 files changed, 67 insertions(+)
> 
> diff --git a/include/linux/kvm_host.h b/include/linux/kvm_host.h
> index fe300a22ab0f..c3e5366d01ea 100644
> --- a/include/linux/kvm_host.h
> +++ b/include/linux/kvm_host.h
> @@ -1468,6 +1468,8 @@ DEFINE_VCPU_MAP_CLASS(_readonly);
>   
>   unsigned long kvm_vcpu_gfn_to_hva(struct kvm_vcpu *vcpu, gfn_t gfn);
>   unsigned long kvm_vcpu_gfn_to_hva_prot(struct kvm_vcpu *vcpu, gfn_t gfn, bool *writable);
> +int kvm_vcpu_read_guest_nofault(struct kvm_vcpu *vcpu, gpa_t gpa, void *data,
> +				unsigned long len);
>   int kvm_vcpu_read_guest_page(struct kvm_vcpu *vcpu, gfn_t gfn, void *data, int offset,
>   			     int len);
>   int kvm_vcpu_read_guest_atomic(struct kvm_vcpu *vcpu, gpa_t gpa, void *data,
> @@ -1821,6 +1823,7 @@ static inline bool kvm_arch_intc_initialized(struct kvm *kvm)
>   
>   #ifdef CONFIG_GUEST_PERF_EVENTS
>   unsigned long kvm_arch_vcpu_get_ip(struct kvm_vcpu *vcpu);
> +gpa_t kvm_arch_vcpu_get_ip_gpa(struct kvm_vcpu *vcpu);
>   
>   void __kvm_register_perf_callbacks(unsigned int (*pt_intr_handler)(void),
>   				   void (*mediated_pmi_handler)(void));
> diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
> index 83e727bf6452..7935d4a346a3 100644
> --- a/virt/kvm/kvm_main.c
> +++ b/virt/kvm/kvm_main.c
> @@ -1658,6 +1658,7 @@ static void kvm_swap_active_memslots(struct kvm *kvm, int as_id)
>   	mutex_unlock(&kvm->slots_arch_lock);
>   
>   	synchronize_srcu_expedited(&kvm->srcu);
> +	synchronize_rcu_expedited();

Probably not critical but maybe limit that to architectures that implement CONFIG_GUEST_PERF_EVENTS.



cc Hendrik. We might want to look at GUEST_PERF_EVENTSfor s390 in general. Right now this
perf_arch_instruction_pointer() returns the _guest_ PSW address when the interrupt hit (or via hw sample)
If we decide to change that, we could re-use the existing gaccess DAT walker to also implement
this here for s390.

This might also be relevant for our arm on s390.
