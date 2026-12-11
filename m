Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999387;
	b=u89F3DHxTLYtvKnSbXyNY+TMHFOpnbAoRl7RmU7mKyIwzPhPbFmCuXTWfOlYMIhhVtgu
	 WL8uCFBOUnYFpZ/3Gz+S0xPa/J6rGPZuKr9ZYsJTnDZCVj1Oey0nvKi0hcXfDkUP7fXhA
	 w7Vu0gbPe1MnpLVEjIY3Czbu2/aHz5fDfVojAHcJg+Ei0GbJhB3sTxdWB+i19pDONJaNK
	 XdV0CY7jSQLbXya2wrrkY6BD0JKV4ddF96LfEmvDZCgBjcFqK/0DZ+WhxoAQc+f3hGFC/
	 1jZb3fBjOCy6J/H49t56qlbNwENd4jBZ9dafRk7bt3VjslXg3n9iAaTu1fPmHE9q4Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999387;
	h=DMARC-Filter:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version:X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:
	 X-CM-SenderInfo;
	bh=GAzsRww51am10IB3mp4CSrOfNgzUiDFw9umZCNezZNA=;
	b=u2unGZdugtUYkhNyBBglCahRc7GdT4a9ie+JdS/OjGSp9XCR5eERcyABs01ES0nNe6iA
	 w8+wQPVrBstTrqt1btW2E2nX/nSQ2scyk+g1VOt5QtN2nkInxdDYflhy7cOAH75q0VV4S
	 ckWBTYCRTYbfGTI6p1lNrCxWjgste4nxktYGL0BUVDGpSVTtSLtWJzt9SE3mhhuOV96V7
	 Q80SrIl4R8u4FOVj7Dc9J785K0sNTZHnukZ28kXsFEPveafY8sOqrFaANGBvGG0Ur2cex
	 bdly5S0D2lL9BdfqOhAYMLDygb3VobrKQcM6LLvbsxsbdSe4VRULNqx0H0kzqX990fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.21
Received: from cstnet.cn (smtp21.cstnet.cn [159.226.251.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79C6B606A684;
	Fri, 11 Dec 2026 14:29:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79C6B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from edelgard.fodlan.icenowy.me (unknown [112.94.100.186])
	by APP-01 (Coremail) with SMTP id qwCowAA3YPq_CBxrKW69Ag--.25693S2;
	Fri, 11 Dec 2026 22:29:20 +0800 (CST)
Message-ID: <3dd8fc80c3eec084a15ffe9240784fa132da0095.camel@iscas.ac.cn>
Subject: Re: [PATCH] perf symbols: skip local label names in RISC-V binaries
From: Icenowy Zheng <zhengxingda@iscas.ac.cn>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Arnaldo Carvalho de Melo	 <acme@kernel.org>, Namhyung Kim
 <namhyung@kernel.org>, Mark Rutland	 <mark.rutland@arm.com>, Alexander
 Shishkin <alexander.shishkin@linux.intel.com>,  Jiri Olsa
 <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, Adrian Hunter
 <adrian.hunter@intel.com>,  James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-riscv@lists.infradead.org
Date: Fri, 11 Dec 2026 22:29:19 +0800
In-Reply-To: <20261211-perf-rv-ignore-local-label-name-v1-1-f41cabe3c33b@iscas.ac.cn>
References: 
	<20261211-perf-rv-ignore-local-label-name-v1-1-f41cabe3c33b@iscas.ac.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:qwCowAA3YPq_CBxrKW69Ag--.25693S2
X-Coremail-Antispam: 1UD129KBjvJXoW7tFy7try7ZFy8Xr45Jr43ZFb_yoW8Ar45pr
	Z7Ca1fKr15AF1F9anFqr4UXrW7WrsxZrW8Cr1ay3yfCFnavF1qqrZFgFnxWr12qr18Z3WF
	yF1jgFyYgw1kAF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvqb7Iv0xC_tr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IE
	w4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMc
	vjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwACI402YVCY1x02628vn2kIc2xKxwCY
	1x0262kKe7AKxVWUtVW8ZwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8Jw
	C20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAF
	wI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjx
	v20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2
	jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0x
	ZFpf9x07j8KsUUUUUU=
X-CM-SenderInfo: x2kh0wp0lqwv3d6l2u1dvotugofq/

=E5=9C=A8 2026-12-11=E4=BA=94=E7=9A=84 21:44 +0800=EF=BC=8CIcenowy Zheng=E5=
=86=99=E9=81=93=EF=BC=9A
> Kernel modules are partial linked object files, so many local label
> names starting with ".L" are present in them, pointing to addresses
> covered by other symbols (e.g. real function names).
>=20
> This fixes kernel-space callgraphs with a GNU addr2line (which would
> ignore local labels and report the correct function name) when code in
> modules are involved.

Ah I investigated this on a old kernel branch, and something in master
seems to already fixed this.

Sorry for the noise, although it might be worthful to mention that local
labels are also a problem on RISC-V.

Thanks,
Icenowy

>=20
> Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
> ---
>  tools/perf/util/symbol-elf.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>=20
> diff --git a/tools/perf/util/symbol-elf.c b/tools/perf/util/symbol-elf.c
> index 1e2716c6af457..e3405d54e6081 100644
> --- a/tools/perf/util/symbol-elf.c
> +++ b/tools/perf/util/symbol-elf.c
> @@ -1650,10 +1650,12 @@ dso__load_sym_internal(struct dso *dso, struct ma=
p *map, struct symsrc *syms_ss,
>  				continue;
>  		}
> =20
> -		/* Reject RISCV ELF "mapping symbols" */
> +		/* Reject RISCV ELF "mapping symbols" and local labels */
>  		if (ehdr.e_machine =3D=3D EM_RISCV) {
>  			if (elf_name[0] =3D=3D '$' && strchr("dx", elf_name[1]))
>  				continue;
> +			if (elf_name[0] =3D=3D '.' && elf_name[1] =3D=3D 'L')
> +				continue;
>  		}
> =20
>  		/* Reject kernel mapping symbols for kernel DSOs only */
>=20
> ---
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> change-id: 20261211-perf-rv-ignore-local-label-name-8c9d2b255f01
>=20
> Best regards,
> -- =20
> Icenowy Zheng <zhengxingda@iscas.ac.cn>

