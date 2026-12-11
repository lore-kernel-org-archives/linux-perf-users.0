Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997290;
	b=gpSnOEwr+iwQ4IrPuaXdb2wbEvTopyXqh0OWXp+JFNULmjTQFyxNujbyCC6TIwCN7Of/
	 IqppmdmUxG5X2ojI/G8RnrRJBhovicAAHLYs5L9qDW4qR+9UJdNDDKYKOTM6yT76tl+Tb
	 5pT5ua6azaelMpm0OlXDXmzhdVhZbDMCXFN+J1vgb1TsGeRQQT9rMnt+ehE09EyZHkyzf
	 eNIrYgewVhT+HbyxYgCBeU6gKyeeN53m2TdPDLs07k2myiIr1ynsjYuFVlN0aSghs4uBW
	 DPXOquN2QVKMAR9IjbSszh0u7qTINuBbWdDVOSO+B8lEleXcA/U4QX8mBnLUnDG8XEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997290;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=L8rzhYiv61QRSIu2XG6mOMYawbtkt7ttS0G7GP+xcEI=;
	b=vda2v2c5u7yr3DahEiF5/1sPinuKSmPWMA6ko/rwyoY4sW+zFbUnLToxa1ZKLSByzaCL
	 whzEHlNOoKnxP8DXfbJA7f/fAGt9mQEoq4J/ItvbTMHp/iMVGSQK3/hf2syZThcGe65ac
	 oSwM51tVUwZiP5wyHTsSmWPDlZkljBPM5zsojFTZPwncvKf+T9f9bCeEp/227PTMyfmF8
	 MwZn5+SR/cqvtf0k9TbMkNYpw5d5uGCCJroVMQg2QgN4zE7OjzMAuF5rZlzlTqJ4VXzcJ
	 6G9wFZPp53cR8GiMdlLdC7lB7t7zuGCr1nsyL/BqVQx3zcT0u5/x9R+ulV48OKSdNNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GSxZ/iqa";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85D8E606A331
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 13:54:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GSxZ/iqa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F4761F0092B;
	Fri, 11 Dec 2026 13:54:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796997290;
	bh=L8rzhYiv61QRSIu2XG6mOMYawbtkt7ttS0G7GP+xcEI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GSxZ/iqa0z+wSrKTthI4Wgk+ZmzwmGl6+nTQxwA62fb+at+rG5MWw7ZhCzr6H8ig1
	 hangeQYcDBdr5/qQ685TbenCIj9UVqgZh5MosmNhh5J6FxuBKbpPCBShNh94lr3cKm
	 ztQ1LKnS0AEKQJRxsGHurBQ49Vm5TOFAEWa5Kx3SpJi5e9A/jzwBJLA2Ch+GwJ95kf
	 hjg/g5tW1CJmZ0oEJa6lJvuc5Jw5oAQJCUGXzJmmSLW2XZbqLBZvKQmacs3dzg1X0G
	 u0RMWrz5PiNVn3sdj0hnX9McJOO5wwjuO6VQ9XduKtmhUnZ4vERwzXJU+D4hacKUez
	 VNFXfzB7VzBxw==
Message-ID: <sashiko-outbox-263572@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf symbols: skip local label names in RISC-V binaries
Reply-To: sashiko-reviews@lists.linux.dev
To: "Icenowy Zheng" <zhengxingda@iscas.ac.cn>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261211-perf-rv-ignore-local-label-name-v1-1-f41cabe3c33b@iscas.ac.cn>
References: <20261211-perf-rv-ignore-local-label-name-v1-1-f41cabe3c33b@iscas.ac.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 13:54:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf symbols: redundant RISC-V .L filter alters userspace
  symbol loading
--

commit 9f790d9776c7a59e5f031a3d80224c42dcac96ed
Author: Icenowy Zheng <zhengxingda@iscas.ac.cn>

perf symbols: skip local label names in RISC-V binaries

This commit filters out symbols starting with ".L" when loading RISC-V ELF
binaries in dso__load_sym_internal().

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

[Severity: Medium]
Is this check redundant for kernel modules, and does it unintentionally drop
.L-prefixed symbols from userspace RISC-V binaries?

Right below this block, dso__load_sym_internal() already skips ".L" symbols
for kernel DSOs via is_ignored_kernel_symbol(), added in 43b16bf3e730 ("per=
f:
Apply is_ignored_kernel_symbol() filter in ELF loading path for kernel DSOs=
").
Kernel module DSOs have dso__kernel(dso) set in dsos__findnew_module_dso().

Because the new check is not gated on dso__kernel(dso), it is a no-op for
kernel modules and only changes behavior for userspace RISC-V ELF binaries,
dropping all .L-prefixed symbols there unlike other architectures.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-perf-rv-ig=
nore-local-label-name-v1-1-f41cabe3c33b@iscas.ac.cn?part=3D1
