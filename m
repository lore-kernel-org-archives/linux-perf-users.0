Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364730;
	b=jRo1e7aaHTXn6hhJysd2k2fu6DzAFf3tZPg5iw5L0YV8qb6YYX/lBgdwDmG7NS/sV2It
	 Wezgiq4o60gB9xbBEmvp13DDMz5xo4C/0oivXJUT0I4DOzNVgf0ASKhKtJ4XBEGW9Jivo
	 cMwDZNjaxCEM3FzsWAwtq0hNCUCQQKWedjrw2VUvwr67skVUDoJzDshIYVdXXvhrbFttw
	 1KsTbYpKT8tYuKskuydOSvtBXYA2vqUUxsJAD5KnRAMds70QUcFk96t0xnIEunB169BL4
	 bl2Mp7Q3PgL29l+EO2xydCm9UpwYoF8FWo5gAzbC8iwTsxfZJMFPX/kT4yylXUPjhuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364730;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dIGYrlAmEqc0YCIM+UECkeb5Rhn1XOxtSAirj01TKs0=;
	b=BmCWvXfjOrvXFhi2s6Rv8t/mNCSCQuclRBF+mufocKoTdSz+qGzcb6+1QjEjeoHRLxia
	 WsLCnVdAiAOz8I4WLg/qjAjzUwhyIA5KMGDHB4elyA/L3rgkb3FeqNpCdBWr5u9ZCu2ra
	 79BCo/f4R9qd4TNnDLkG8HCpN7wt/ojilDDdx1VPwcN/WcrH/f2G5eHvNv6I6Hp1b7red
	 73upxd41cnO2+kv2GVQGqit/CDtjOg+Bg3WHOZDpR/5K4FFBJfCXuniz3zIp9WfB8yczk
	 na5rCBoszjqBEextCxVo+kz4TofXSK0m2cHzD+I0LT/IPiVsbQY4YvieqZ2XgE8vDFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VZeguZ75;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3FC9606A31D
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 19:58:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VZeguZ75
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 269891F00936;
	Tue, 15 Dec 2026 19:58:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797364730;
	bh=dIGYrlAmEqc0YCIM+UECkeb5Rhn1XOxtSAirj01TKs0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VZeguZ75hH3HjnWBTW5P4oWjapj+8elrAi5hHJ0Ti6onL6Kyi2JA40gDg/KcequDI
	 kFEvZMfiD9zFqnYDPFFnGfYQveXmA0stgAxZQ81NWlwJoWC0HVzJCyDJ3pi+gSszpm
	 cHvCeZeAHanAXiC6Ld5WRd1GLQ0C8ANqHGdQvecIoVIikaQIpoeowQCabNPoaqPIc6
	 lI51ZCGa2I8aZcl+mlDrtr2RNB5DEhvcTYPvevWysW8RvMoJ6K3RsYijhs0cCFfD6y
	 lv/kDbQYMfXcJ9o+HQ/5yVoLeTcuv6UKGRdGDbX/cjPA6ifHXCJ9cI/NVNDRSDyk4J
	 L4p2ejSCbh/SA==
Message-ID: <sashiko-outbox-271411@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 08/14] perf/x86/intel/uncore: Program upper dword in
 generic ops
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zide Chen" <zide.chen@intel.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261215193523.985078-9-zide.chen@intel.com>
References: <20261215193523.985078-1-zide.chen@intel.com>
 <20261215193523.985078-9-zide.chen@intel.com>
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
Date: Tue, 15 Dec 2026 19:58:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf/x86/intel/uncore: missing Fixes trailers for MMIO
  upper-dword truncation
--

commit 79809a662badc99a3574e5cb7f24b6b23f0714a7
Author: Zide Chen <zide.chen@intel.com>

> perf/x86/intel/uncore: Program upper dword in generic ops
>
> Generic MMIO and PCI {enable,disable}_event() callbacks only write to
> the lower 32 bits of counter control registers, truncating DMR MMIO
> events that use config bits 32 and up, and forcing extra custom ops
> on other types that support 64-bit registers.
>
> Add uncore_box_has_ext_event_ctl() to check whether a box supports
> upper control dwords: event_mask_ext indicates that the type supports
> it, while ctl_offs8 serves as a safety guard against clobbering
> neighboring registers on 4-byte stride units.
>
> Add uncore_{pci,mmio}_{write,clear}_event_ctl() helpers and use them
> in the generic PCI and MMIO ops to safely write and clear the upper 32
> bits. Fixed counters keep the plain 32-bit clear in the MMIO disable
> path, mirroring the fixed counter special case in the MMIO enable path.
>
> This fixes the truncation on DMR MMIO, allows custom ops like
> spr_uncore_pci_ops to be dropped, and handles 64-bit control registers
> in a generic way for any type that sets both ctl_offs8 and event_mask_ext.
>
> Signed-off-by: Zide Chen <zide.chen@intel.com>
> Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>

[Severity: Low]
This fixes upper-dword truncation for DMR and SPR/EMR/GNR CXL MMIO uncore
PMU types that set event_mask_ext while using the 32-bit generic MMIO
enable callback.  Should this include:

  Fixes: 6daf2c35b835 ("perf/x86/intel/uncore: Add IMH PMON support for Dia=
mond Rapids")
  Fixes: 66e2075426f3 ("perf/x86/intel/uncore: Add CBB PMON support for Dia=
mond Rapids")
  Fixes: f8a86a9bb5f7 ("perf/x86/intel/uncore: Support HBM and CXL PMON cou=
nters")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215193523.9850=
78-1-zide.chen@intel.com?part=3D8
