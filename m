Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821881;
	b=J2InbGgMPS4isol0GjntKLMXd+fsbtQIZn8NXmqq7EV3iEZFGJG9a/4d9omfqAANLN3m
	 NxeVW90Wlov3lvdRbnYAG7j9VB3flnfSBj8SbTvzmciq2A68lJ7Rg9thC8hiTtI/koQMr
	 lgjiPH060NWQCOIteZcEvzuBCEJ2JS7DbkttmYpBhE5FmcJJsTFUtImR35vNaOlbYNZsZ
	 ltsDvfExwd17E1bflxuaFWNKqNXo3l2Xw7RmwDmBRDXRKGMTkjrKtR2D19e9XT7q+rFe5
	 DeXNf1pNU1zF44V6nkeKZKPl3TjN1+vyJkZxlxZ4n+rgDIML/g9xJT2ScAYe9lCU3Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821881;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kSwPYPquYDccz3L4ZBllODXM8chGsvxmH47GGcpRoKU=;
	b=4LWTtSRjokcQ/89mHZa2qyc9lVz6t+uCL9YImJ6KKMbKupiX+MQ0fNWoEoIVYb/iFZI9
	 Cpacxsc8nK4mer6f6s65VrrCeERpTyaZ+VdW4RsAuYlhM0lEcPWDwjNv1OqvRfz+A3DNG
	 UzF3Q7zYPCnxmpsx2/sksovFoQv4Kb/anEoLojiGSv8D8xu3sBROwo8qiVdqidS2jrhZy
	 IgO4oLfqn/RmI579Lgb337aH1uBSyT7q9MRXbqCAWF6BZfLLwzquzKxV6zFh/nXl13z2c
	 NVrEQ3a4KBbEib0cWDRdovkrEHHtMpmmX5CHg0cOfIO7SWADTzVEIAbcVMgUPeAk+TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VGf8rh8W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FCA2606A31D
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 13:11:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VGf8rh8W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E6091F0092B;
	Wed,  9 Dec 2026 13:11:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796821881;
	bh=kSwPYPquYDccz3L4ZBllODXM8chGsvxmH47GGcpRoKU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VGf8rh8WRIe2HADtBtFrM72NfFNsX6L/V9AFjJY7hzjC+gtZjx+Z7GlyK6dGtWXrQ
	 MT1fVMy+DvSZ3HtSDny6MfVpmUWFTcM/fDSk6ZtQpkFWiOnDCa6eQM73jR7lrBq2rX
	 kdzRNmH/PrliC2QUTkFaSamrwuLGLn21A8YDNaYqLg67OtEAvWYKuS1O2s6UVl5xhB
	 meQOA7+Jcq1Lhp5fR2fG+oMxwG11Xgk9NtcJfYmTiCn6mJKLO0wxCL4CQPk5qWhEvc
	 ifDRHINH4ZyFyfjdRGhHuAtOQxqu32e3IdzSrOLbLNbp5HNrPwgjQXfOAvJVY+kVtj
	 wy2XTK4qi0Vxw==
Message-ID: <sashiko-outbox-258776@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf/core: avoid 32-bit truncation of pgoff_start in
 perf_mmap_aux()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jingyi Sun" <1045704958@qq.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <tencent_40A131780634A296AB532F77305DD80A5B07@qq.com>
References: <tencent_40A131780634A296AB532F77305DD80A5B07@qq.com>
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
Date: Wed, 09 Dec 2026 13:11:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf/core: 32-bit mmap2() >=3D 4 GiB rejected before
  perf_mmap_aux()
--

commit 23c5aff12881ada31947952cd60e4fca3cc89738
Author: Jingyi Sun <1045704958@qq.com>

perf/core: avoid 32-bit truncation of pgoff_start in perf_mmap_aux()

This commit casts pgoff_start to u64 before shifting by PAGE_SHIFT in
perf_mmap_aux() so the comparison against rb->user_page->aux_offset does
not truncate upper bits on 32-bit architectures.

> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index 1f983fa8fae85..25611c2b7caef 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -7418,7 +7418,7 @@ static int perf_mmap_aux(struct vm_area_struct *vma=
, struct perf_event *event,
>  	if (aux_offset < perf_data_size(rb) + PAGE_SIZE)
>  		return -EINVAL;
> =20
> -	if (aux_offset !=3D pgoff_start << PAGE_SHIFT)
> +	if (aux_offset !=3D (u64)pgoff_start << PAGE_SHIFT)
>  		return -EINVAL;
> =20
>  	/* already mapped with a different offset */

[Severity: Medium]
Can 32-bit mmap2() actually reach perf_mmap_aux() with pgoff_start >=3D
0x100000 (an offset of 4 GiB or more)?

perf_event file descriptors use an anonymous inode from
alloc_anon_inode(), whose i_mode lacks S_IFREG, S_IFBLK, and S_IFSOCK,
and perf_fops does not set FOP_UNSIGNED_OFFSET in fop_flags.

As a result, file_mmap_size_max() returns ULONG_MAX on 32-bit kernels,
so do_mmap() -> file_mmap_ok() rejects any mmap2() offset >=3D 4 GiB with
-EOVERFLOW before perf_mmap() or perf_mmap_aux() is called.

Valid 32-bit mmap2() AUX mappings at or above 4 GiB still fail with
-EOVERFLOW, and neither 32-bit mmap2() failure mode described in the
commit message (including pgoff_start =3D 0x100002 on ARM32 multi_v7) is
reachable via mmap2().

Supporting 32-bit offsets >=3D 4 GiB would also require setting
FOP_UNSIGNED_OFFSET on perf_fops after auditing perf_mmap() and
perf_mmap_to_page() for 32-bit pgoff overflow.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_40A13178063=
4A296AB532F77305DD80A5B07@qq.com?part=3D1
