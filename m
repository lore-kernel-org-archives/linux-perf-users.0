Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.149.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672144;
	b=Y/0VqsNmrEytRB6qv7YUq2ZMzZ7QbJklF+lhSC0qFe5DV4ia2+1idqg+uuKitWY43Z3a
	 72fYFrZjzXYZx3KakBf2mVI6jHSMxZe26r1wVlNpOWy2/5G3NsVvwO3LsMCrowGZlYVfg
	 pUcTe6r//KlIJuE0jVee0f3JGSTnW4RDqYovkb8JhSHZ/tLFv+B5hyWHypqQ+1GNVxeXX
	 WrRL3QMi+Pdiffwm8CIlDzmUDW+2ENEzcRv4qe15+nASlx5rphEzCB/MwmG9+sJgONhRA
	 msLgffQq/uiHL9CNx2XqRHu7d/cwXJ4i89t4e8rNFIWGm+tSSaxrJcj+aBnpZPOPTkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672144;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2dlzXZ+ofPc30f8tSavUznHwpf4q8BGs5Jg/ncnQyw4=;
	b=IF9MZdAhZtHaVVNG+++USrASt2WtD3tY6BTz6dZ6FSF+Crxd2zXAHJ4j3mqVE/vI5gsU
	 nee5vtrvOkfqyY4SeJ9L2IIYS10i9F+/1ZcqezHaw1vNsLeuMhFgcpuFhFpVof/zNMl5B
	 oFeiXnB8nITLszRablqApOsdQs4LtYrc5Ik62tnbemaS/+ggaQH6NjbJFK7QRFGGFCTB1
	 yFp3eFo5G2pebDkhoNo/EqEundaZmUnTgDOlsKhqygf0TUurTcNbRKxvOi3ocXYPzIl1D
	 iaixBvqHYBVhx4TwIqiA42ch0Y59FaR48fI+zrWUkkv5CPJ5h+CarysEKCs5UbuzolQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=akamai.com;
	spf=pass smtp.mailfrom=akamai.com;
	dkim=pass header.d=akamai.com header.i=@akamai.com header.a=rsa-sha256 header.s=apr2026.eng header.b=ZL6tR9Mi;
	arc=none smtp.remote-ip=67.231.149.131
Received: from mx0a-00190b01.pphosted.com (mx0a-00190b01.pphosted.com [67.231.149.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A02F9606A31C;
	Mon,  7 Dec 2026 19:35:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A02F9606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=akamai.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=akamai.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=akamai.com header.i=@akamai.com header.a=rsa-sha256 header.s=apr2026.eng header.b=ZL6tR9Mi
Received: from pps.filterd (m0122332.ppops.net [127.0.0.1])
	by mx0a-00190b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7EHdD52192612;
	Mon, 7 Dec 2026 19:34:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=akamai.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=apr2026.eng;
	 bh=2dlzXZ+ofPc30f8tSavUznHwpf4q8BGs5Jg/ncnQyw4=; b=ZL6tR9MipGsX
	0zZNJQcHAkdaUv3iCQVU0PA9glIhgaR7O0drU4W0BgW/YvExu6ZsBwvXXI3NtJk3
	cSBlkC2vecGgMpeIcBAiF9fZSbuyieXGwIC9i8PY2MpO9Vou6GA0DqXpud7gbvah
	Vlmu1KjB+xnDBBYws8dK5M0IZf2YJN8uLMfGkgKUfkvyaIr0qGTRbP/ZKqZKt8Fx
	hKldS9GDegUkgxo0hkX4RKi/FqCHWnYmPiJVNDiW+93OY7Q8uI/60Ky7lSn54XCR
	jj/qcarl8cX3FpAf1n3+tf7BJS5WIWZMuu5muLIkIYFNvtFh3f0NE/fpHBTB/jsS
	Fy00nJ0vxQ==
Received: from prod-mail-ppoint3 (a72-247-45-31.deploy.static.akamaitechnologies.com [72.247.45.31] (may be forged))
	by mx0a-00190b01.pphosted.com (PPS) with ESMTPS id 4jcbjnjp8j-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 19:34:58 +0000 (GMT)
Received: from pps.filterd (prod-mail-ppoint3.akamai.com [127.0.0.1])
	by prod-mail-ppoint3.akamai.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JXXkD015485;
	Mon, 7 Dec 2026 14:33:57 -0500
Received: from email.msg.corp.akamai.com ([172.27.50.221])
	by prod-mail-ppoint3.akamai.com (PPS) with ESMTPS id 4je32hr043-8
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 14:33:57 -0500 (EST)
Received: from ustx2ex-dag5mb4.msg.corp.akamai.com (172.27.50.221) by
 ustx2ex-dag5mb4.msg.corp.akamai.com (172.27.50.221) with Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 11:29:03 -0800
Received: from bos-lp8s161b (172.27.164.43) by
 ustx2ex-dag5mb4.msg.corp.akamai.com (172.27.50.221) with Microsoft SMTP
 Server id 15.2.2562.56 via Frontend Transport; Mon, 7 Dec 2026 11:29:02 -0800
Received: by bos-lp8s161b (Postfix, from userid 56609)
	id 48CBC6609E8; Mon,  7 Dec 2026 14:29:01 -0500 (EST)
From: Jacob Lefkowitz <jlefkowi@akamai.com>
To: <vasant.hegde@amd.com>
CC: <acme@kernel.org>, <adrian.hunter@intel.com>,
        <alexander.shishkin@linux.intel.com>, <bchaney@akamai.com>,
        <hang.zhengyang1010@gmail.com>, <irogers@google.com>,
        <james.clark@linaro.org>, <jlefkowi@akamai.com>, <jolsa@kernel.org>,
        <linux-kernel@vger.kernel.org>, <linux-perf-users@vger.kernel.org>,
        <mark.rutland@arm.com>, <mingo@redhat.com>, <mpelland@akamai.com>,
        <namhyung@kernel.org>, <peterz@infradead.org>, <ravi.bangoria@amd.com>
Subject: Re: [PATCH v2 0/2] perf jevents: Add IOMMU PTW & device entry metrics
Date: Mon, 7 Dec 2026 14:29:01 -0500
Message-ID: <20261207192901.85284-1-jlefkowi@akamai.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <bd63e202-7ee0-4943-bdbe-44bf7655afa0@amd.com>
References: <bd63e202-7ee0-4943-bdbe-44bf7655afa0@amd.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11989
 signatures=596817
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 spamscore=0 malwarescore=0 bulkscore=0 suspectscore=0 adultscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070067
X-Authority-Analysis: v=2.4 cv=PN6aavqC c=1 sm=1 tr=0 ts=6b170a62 cx=c_pps
 a=x6EWYSa6xQJ7sIVSrxzgOQ==:117 a=x6EWYSa6xQJ7sIVSrxzgOQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Ifg-1AOnLHOf1gn6spyb:22
 a=4OENtXgxWbduB0e82o7S:22 a=zd2uoN0lAAAA:8 a=HiSgTOgrZknfsxmHA-IA:9
X-Proofpoint-GUID: N3kRqrIx4-MYyLMEu2r1apHyD6wM-dQx
X-Proofpoint-ORIG-GUID: N3kRqrIx4-MYyLMEu2r1apHyD6wM-dQx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2OCBTYWx0ZWRfX2WHkyVgNFWfS
 IpJkyujcihcwvN0JeaYmauezhL583rJBO+YF1cz+T8LtNobn3ocvbQIwCTHGOeVXq8M6EtQ6mpr
 WUmEMuk/22IapAmbSk7FY26IrhjW4DU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2OCBTYWx0ZWRfXwgY7wrZw8IvR
 r1dVVRXHpXj8yEHZF064VdTXGy3RrGE3am8Sy6ntQYPQLCRBS18o05/SG+dcAz9FydSbY38SEap
 /wdBkQFC+cruLmgHqzfliv/BLTJtlOGJfetksH0odHWkjKXHi3439FaPsFOGyxuhF2jGZdjAXHo
 JfG8pkMw+tcjvOdUHoGdzZugNZpkPObJvR9D7tgAD6O53d1Wsy98VvLeCZpERVpw7JOq+vXdvxW
 lNJwyDe3C3B18kBgbLpfX23KUzQyWEF4IzmuutIy9LEPtgRc8015BkOkZUzq5m6feti9ZSu0EqE
 CXuHymhpRpY37VuCoK8m41c9cmQQ49gRQ4fv+vG6J+C6dyKm2kawrloedeMD88WcGVu3HvCTbGE
 cIh/nQJBpGMbETrVShm+nIvWahknOTI3ezIMzfTsGWYFILjav7caRO4Vyn472gmeORTbrzfJlg+
 6ToJTYbweyyshE0zrmA==
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11989
 signatures=596817
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 clxscore=1011
 lowpriorityscore=0 bulkscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 spamscore=0 impostorscore=0 adultscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070068

On Sat, Nov 14, 2026 at 09:30 AM Vasant Hegde <vasant.hegde@amd.com> wrote:
> On 11/14/2026 8:59 AM, Ravi Bangoria wrote:
> > On 10-Nov-26 8:52 AM, Hang Zhengyang wrote:
> > >  - lpm_iommu_ptw_reads_per_tlb_miss is about 0.2: 142588 page table
> > >    reads against 440805 pte and 192018 pde misses.
>
> This one is not adding up. I will check internally and get back to you.

Hi Vasant,

Have you had a moment to double check the results in question? Curious to
hear what you have discovered. Thanks for looking into this!

Thanks,
Jacob
