Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564054;
	b=ukHlbnC38KceOUlNUltb9KkwbePANSKR1O5ePs+DLqQIvKIVR7KuDs6g+zBxTuz4IoKc
	 wo+7RcI+R8g/Opd00cnmExFmEuTk3d49KqV0d7EPynN3Dv3yv9XBLkIEFDv5gkORSFa+N
	 P7kQ5WLBNUf2hDOzi2qkbqzAppVfWwPDUAqxG9fB7bx75Hs1dxMD9cIKgvnJS6ZRwSrwr
	 Y+aDOaiKAkZ42DAwnyT0UAo2Bv/awfVgkq7DGg7eXb7IhSUbdShilr61Zj5k6nfT6YEz1
	 4XQMGv+p2oDxluJZ91ykl67IuO9U5RH/K5J2rV2skH30s+7zuz+6QVf8dPaLGWRcK/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564054;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ficYwJZ+KwpHoNed3GsEQWfbNqHVlxrfrFQ3Jsu7n88=;
	b=W3/+cnzB6JeLWI0iPvZLtOuin9HvEPVdrIO6nHiaWt+iqryOTfNsFTuxLfKU7vtIesQS
	 i9TLcVBqSBjj0ep2JPl0MwjYsIq9e7zZOHqqOIF2Yvh+6qUTtJKk5F2uP0J8A9iPrnSJ8
	 gtpMgGvAmJps6J6emWfaath28mZFMbLNAgO5kI3hMCc1xNlDshukabiNW317mVDM41N5g
	 c6zpP2WV7o4bxstO4evMYFntbsNA9Z2/iNHvSGrBCTDqWLrnNX9lTvyd5fve4qasN+g00
	 wwA00fCIKLx5oxwNcuIOPLaZONLpqGwwc3Po8WUYJWn20P7ZlIoaecETGlXOZYG++nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZMlwWBRX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DB40606A32C
	for <linux-perf-users@vger.kernel.org>; Fri, 18 Dec 2026 03:20:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZMlwWBRX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04DF21F000D9;
	Fri, 18 Dec 2026 03:20:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797564054;
	bh=ficYwJZ+KwpHoNed3GsEQWfbNqHVlxrfrFQ3Jsu7n88=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZMlwWBRXI831Q3gtOAVWupqQcOcOmARmNRgwYUfV7oos2RREFJ6LFRrt2estF6/c9
	 /9HBEWapFNKLz7PD7GT4ZKOC/SUVAEMe8ekUF2F0C5ohBNxFH3iC3jyssbKpaMt8YG
	 GOmpN55AOXM9bNKNkr9urAvsXXn+POOuOoVDSH3XEoftJ/+6ZWOqY4ov8P4oK0b0HT
	 dRLvPlOpAyfRDuaIGud8R5sjRwS/yjudmLNcbSX/rz7CSOPiLbv+ef7dAeA2zWMMY5
	 3ng/GDjx6PMgOjjmbpL3zsZpYyB1xN0yj5yB23fZ66BSUrcJKMFicIc7/mndBE+enr
	 XlPQI5tHm0riQ==
Message-ID: <sashiko-outbox-276639@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 13/23] perf/x86/intel/uncore: Fix pci2phy_map for
 offline dies
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zide Chen" <zide.chen@intel.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261218025839.6536-14-zide.chen@intel.com>
References: <20261218025839.6536-1-zide.chen@intel.com>
 <20261218025839.6536-14-zide.chen@intel.com>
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
Date: Fri, 18 Dec 2026 03:20:53 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf/x86/intel/uncore: -ENODEV sentinel collides in
  topology_gidnid_map()
- [Low] perf/x86/intel/uncore: Fixes trailer should cite a16d1ec4dd0c
--

commit 8af89bb9150125fb35ebc3e25dff069c17bd6c94
Author: Zide Chen <zide.chen@intel.com>

> perf/x86/intel/uncore: Fix pci2phy_map for offline dies
>
> In __find_pci2phy_map(), pbus_to_dieid[] initializes all buses to -1 as
> an unassigned sentinel.
>
> On systems with offline dies, uncore_device_to_die() returns -1.
> Storing -1 for an offline die collides with the unassigned sentinel,
> causing the subsequent bus propagation loop to treat the offline bus as
> unvisited and overwrite it with a preceding online die ID.
>
> Use -ENODEV as the unassigned sentinel, drop the legacy -ENODEV override
> in topology_gidnid_map(), and update the propagation loop condition to
> check '!=3D -ENODEV'. This ensures offline dies (-1) are treated as visit=
ed
> anchors across both paths.
>
> Fixes: ba9506be4e40 ("perf/x86/intel/uncore: Store the logical die id ins=
tead of the physical die id.")
> Fixes: 9a7832ce3d92 ("perf/x86/intel/uncore: With > 8 nodes, get pci bus =
die id from NUMA info")
> Signed-off-by: Zide Chen <zide.chen@intel.com>

[Severity: Low]
Should the second Fixes tag cite a16d1ec4dd0c ("perf/x86/intel/uncore: Fix
die ID init and look up bugs") instead of 9a7832ce3d92
("perf/x86/intel/uncore: With > 8 nodes, get pci bus die id from NUMA info"=
)?

In the earlier commit, a -1 die ID in the nr_node_ids > 8 branch set
err =3D -EINVAL and broke out of the loop, so the bus propagation loop never
ran.  The later commit removed that abort check and allowed -1 to reach the
propagation loop.

[ ... ]

> diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel=
/uncore_snbep.c
> index 4573c6902debb..b2a6a0dbc9399 100644
> --- a/arch/x86/events/intel/uncore_snbep.c
> +++ b/arch/x86/events/intel/uncore_snbep.c
> @@ -1403,8 +1403,6 @@ static int topology_gidnid_map(int nodeid, u32 gidn=
id)
>  				die_id =3D i;
>  			else
>  				die_id =3D topology_phys_to_logical_pkg(i);
> -			if (die_id < 0)
> -				die_id =3D -ENODEV;
>  			break;
>  		}
>  	}

[Severity: Medium]
Can topology_phys_to_logical_pkg() return -ENODEV here and collide with the
new unassigned sentinel?

On SMP systems with nr_node_ids <=3D 8 and topology_max_dies_per_package() =
<=3D 1,
topology_phys_to_logical_pkg() calls topology_get_logical_id(), which retur=
ns
-ENODEV rather than -1 for an unregistered package (for example when booting
with nr_cpus=3D1).

Because snbep_pci2phy_map_init() now treats -ENODEV as unvisited, the
propagation loop overwrites the offline package's UBOX bus and adjacent bus=
es
with the preceding online die ID.

uncore_pci_probe() then maps the offline package's PCI uncore devices to th=
at
online die, triggering WARN_ON_ONCE(pmu->boxes[die] !=3D NULL) in
uncore_pci_pmu_register() and regressing 4a0e3ff30980 ("perf/x86/intel/unco=
re:
Fix a kernel WARNING triggered by maxcpus=3D1").

Commit "perf/x86/intel/uncore: Bound die IDs against uncore_max_dies()" lat=
er
in this series masks this by converting invalid die IDs to -1, but this pat=
ch
breaks bisection and standalone backports.  Normalizing die_id < 0 to -1 he=
re
would keep this commit self-contained.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218025839.6536=
-1-zide.chen@intel.com?part=3D13
