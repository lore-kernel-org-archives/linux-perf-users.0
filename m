Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796442583;
	b=fTMxdRLkhVCPcUSFpoMrIx854qZvgVGYwmE3AaHDv2lMJQR9thcj0s/LbqWwsqrW1sDL
	 ERUkpGPupWlEYtB+Soe4TeBWmLe8qLcsfYRCVrxGSi5F+HBcXtvUujwsD/JEt06j+OfEH
	 oYqyalOud799hxHmqbwEZXve/J503/xzHwLi1jsrsjHrf0cB4NSnHxf+KyHKuEUag8W+P
	 LShunEgcYE7Tz5fjSQi3HAC/Qk2FKYiAMIeVWc48xVD9GtsRUkCq7O7sHNMz7/B9Nmnnn
	 d+vqsPOwZWYAZQOCR3X0iopVHbaKD+UzsXtPUVOB8SW5vGlFs9ysnWsrY5iqRPNsUig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796442583;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=UrspMitlpxqccsSAhELCdQqNqf2JtTrMgT0k7ZiWs34=;
	b=wG4CSLUgN4ObkH9e+pWbmr+bA/K2Dt2NHNAgx8tLdyl8danj4uNjWjYzUM7+WRySU7XY
	 TrDDnogrAJvlYg8JLa5agb7EcahrHcnNkrhWUonD6kOMzv9rqe9L7yxNC//J974gsNoB7
	 PaS3eDqLUOoshvHUv+6i8Z5QyCuGs88xgYujfzUcXAvyilzdqouzhaDFmoT/WIP5olsS3
	 TmbxxQgGPWrtGBwxnTF5FcZWQDOmyiz4mcS02bUoNmFrN2K6263vFwzFZZQc5kA+GXri1
	 vf+TDrQ+TqZl4dyxDW0wsjcz5j9UYQBohVqpDC6yocYm4vCwucMX7YmJ9sfoo15NqwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RDpihXS0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA73C606A322
	for <linux-perf-users@vger.kernel.org>; Sat,  5 Dec 2026 03:49:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RDpihXS0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33E461F0092B;
	Sat,  5 Dec 2026 03:49:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796442583;
	bh=UrspMitlpxqccsSAhELCdQqNqf2JtTrMgT0k7ZiWs34=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RDpihXS0kH6lbGyyzfSfhDJ7r15cBqqa/Z6I48XGuHe46AB7u3nDW5Gol1VHnYL25
	 k7r148IVU+Div/sle5eBVpCx2xNXmPq3ZkQBmH6hozL6N7fUQrVrSV4tqJJFIpaR97
	 EuXIXPExtA2LmVCyB7xRrP4Zr3ILKPLCo47VNbrWQ6hwSbsuMcvJ4K2s5I3OFezmzB
	 /1wi1Wcj8n4rh6U/zz7Q8PDH6ZcqGvdVsDlB+iwHmQkDjPVrUTTAzkRzErMTlH2MlD
	 yZeb70diFGCmebU8oVpjNu4Tj3AQwKPD3nprfYZ68TFlxFKtiDCCK2NkIU8sNgKoWE
	 1CG1BSYB+hCXA==
Message-ID: <sashiko-outbox-251004@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 06/12] perf/x86/intel/uncore: Fix SPR/EMR/GNR/SRF IMC
 and HBM event formats
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zide Chen" <zide.chen@intel.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261205032253.258646-7-zide.chen@intel.com>
References: <20261205032253.258646-1-zide.chen@intel.com>
 <20261205032253.258646-7-zide.chen@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 03:49:42 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf/x86/intel/uncore: SPR_UNCORE_MMIO_COMMON_FORMAT()
  duplicates defaults
--

commit 3da01c0f67231ec78a98734f80d875faa2f8e3b8
Author: Zide Chen <zide.chen@intel.com>

perf/x86/intel/uncore: Fix SPR/EMR/GNR/SRF IMC and HBM event formats

This commit redefines SPR_UNCORE_MMIO_COMMON_FORMAT() without
event_mask_ext using skx_uncore_format_group, and switches spr_uncore_hbm
to use it so IMC and HBM expose an 8-bit umask in sysfs.

> diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel=
/uncore_snbep.c
> index 9e164beb32c53..14232ef4f77bd 100644
> --- a/arch/x86/events/intel/uncore_snbep.c
> +++ b/arch/x86/events/intel/uncore_snbep.c
> @@ -5926,8 +5926,11 @@ static struct uncore_event_desc spr_uncore_imc_eve=
nts[] =3D {
>  	{ /* end: all zeroes */ },
>  };
> =20
> +/* 32-bit MMIO counter control registers (4-byte stride, no upper dword)=
 */
>  #define SPR_UNCORE_MMIO_COMMON_FORMAT()				\
> -	SPR_UNCORE_COMMON_FORMAT()
> +	.event_mask		=3D SNBEP_PMON_RAW_EVENT_MASK,	\
> +	.format_group		=3D &skx_uncore_format_group,	\
> +	.attr_update		=3D uncore_alias_groups
> =20
>  static struct intel_uncore_type spr_uncore_imc =3D {
>  	SPR_UNCORE_MMIO_COMMON_FORMAT(),

[Severity: Low]
Can SPR_UNCORE_MMIO_COMMON_FORMAT() be dropped instead of redefining it
with legacy SNB-EP and SKX symbols?

Its users (spr_uncore_imc, spr_uncore_hbm, and gnr_uncore_imc) all go
through intel_uncore_generic_init_uncores(), which already leaves
event_mask_ext zeroed and sets equivalent defaults
(GENERIC_PMON_RAW_EVENT_MASK and &generic_uncore_format_group).

Setting .attr_update =3D uncore_alias_groups directly on those types would
match sibling discovery-based 32-bit types like spr_uncore_pcu.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205032253.2586=
46-1-zide.chen@intel.com?part=3D6
