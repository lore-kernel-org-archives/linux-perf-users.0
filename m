Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797629214;
	b=I2SuIn78+5HeFteCVNrh2DYEE+X7fAXstojOA4xDHr1ejoQXgRncwMe4RdhBUCE5863i
	 vUL5IR2LgtCqSvNof2zd/VizYHIx2VMvK+Fz6ZZOdpXNCSpBPJ5HBagoe/f0EVdQG2peU
	 ntrCeBf5cE4CBe0YWYTYuSipeXQ/gPPbFLw7ANeHnQXZGTxCbgX0MoEWFr11DmNffOYQV
	 ZZl8OZov3moE3RQuTVEHaxGTBfTMQLUxWD+FPty2FJhag/Jf//lqfikLP1ImE4eQrqZO2
	 ko0y1UAhUPm2T8Rh6n6zACwiTaCIZ6Brhz5qovRZYjtq68T0RKqUZlC/5F/Iy9OvHeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797629214;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=rq9SuuNkDzFkASRZlz97K1BCSPFlu8q+n8ThD3OVVrE=;
	b=z/nA1KQToh6vuOSsGFdN31NTdIBTXcMF/VNVqh4ct6XC4/Z8m//0u2GQ3zIyyOUZ+2EM
	 BmkAabVnI8gMHlItCpXOfYWHBO6msYU2wzXak5he+BC8CuAbQZ75x68AVplzuJZNgnliV
	 8G7L1dDnoOKsla7OsKJnpqvsbiNPTO0r5WS66dJJ50i+L8H8sZXmlr2aiwaem5SJV+f4u
	 lFAMdKOHxOgR36RhUp+yXdrG/xNEd2mYFMW6YHGJJjPY4lkyTPZumFlULuoACzXB68AwQ
	 Rs8JvsrIQCVvI4o8G2wxUpJPIrWDt6cm2jUrcsBV937//WhlzoPmlDYuxR4vhAfkzJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lcQMMHos;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF30F606A32E
	for <linux-perf-users@vger.kernel.org>; Fri, 18 Dec 2026 21:26:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF30F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lcQMMHos
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797629214; x=1829165214;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=rq9SuuNkDzFkASRZlz97K1BCSPFlu8q+n8ThD3OVVrE=;
  b=lcQMMHosTSZfcwLEC0Psh0d9DKc7vyMJMyBG/0ptfNkGw5WoRCHZ4jcS
   N4tq5432xDMI41BBt/KqYTU5Uhkdid/h8bpwRkfRTr+sPgwye7QwpIsUm
   /F08ecbpFc6svLc081SpX6XQoDi9kEGnyxYfNapPPiia8vbyJbXGm5Lfa
   HplkaFDZwzoHLviFUyJMCNfmQrpMKWpoZ6Gw9Qvirh2rFW4EPbCH153gE
   gAKpuj4aJPFKoUwq0751WJ1d4y0vhfYXT73AsgO6DxhQnKpt5VRyDkURi
   Upr8abhmeYC7lqdw+TyhsBB5SSuYVJbD3zVhhLkJUgCsPgOwYPJIbPjFK
   Q==;
X-CSE-ConnectionGUID: DO4kB/v4Q8qKfxLXHDQ2SA==
X-CSE-MsgGUID: 0835r459TmaUmRrrmgr2GA==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6683818"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6683818"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 13:26:53 -0800
X-CSE-ConnectionGUID: 1GTN2A/oRriCTuICq5UqWA==
X-CSE-MsgGUID: qF8Fj41PQ96aP0edYopP1Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18853482"
Received: from soc-cp83kr3.clients.intel.com (HELO [10.122.184.203]) ([10.122.184.203])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 13:26:53 -0800
Message-ID: <15eb9fa7-ea45-4917-888b-49df036efb8b@intel.com>
Date: Fri, 18 Dec 2026 15:26:52 -0600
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
Subject: Re: [PATCH 13/23] perf/x86/intel/uncore: Fix pci2phy_map for offline
 dies
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org
References: <20261218025839.6536-1-zide.chen@intel.com>
 <20261218025839.6536-14-zide.chen@intel.com>
 <sashiko-outbox-276639@kernel.org>
Content-Language: en-US
From: "Chen, Zide" <zide.chen@intel.com>
In-Reply-To: <sashiko-outbox-276639@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/17/2026 9:20 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] perf/x86/intel/uncore: -ENODEV sentinel collides in
>   topology_gidnid_map()
> - [Low] perf/x86/intel/uncore: Fixes trailer should cite a16d1ec4dd0c
> --
> 
> commit 8af89bb9150125fb35ebc3e25dff069c17bd6c94
> Author: Zide Chen <zide.chen@intel.com>
> 
>> perf/x86/intel/uncore: Fix pci2phy_map for offline dies
>>
>> In __find_pci2phy_map(), pbus_to_dieid[] initializes all buses to -1 as
>> an unassigned sentinel.
>>
>> On systems with offline dies, uncore_device_to_die() returns -1.
>> Storing -1 for an offline die collides with the unassigned sentinel,
>> causing the subsequent bus propagation loop to treat the offline bus as
>> unvisited and overwrite it with a preceding online die ID.
>>
>> Use -ENODEV as the unassigned sentinel, drop the legacy -ENODEV override
>> in topology_gidnid_map(), and update the propagation loop condition to
>> check '!= -ENODEV'. This ensures offline dies (-1) are treated as visited
>> anchors across both paths.
>>
>> Fixes: ba9506be4e40 ("perf/x86/intel/uncore: Store the logical die id instead of the physical die id.")
>> Fixes: 9a7832ce3d92 ("perf/x86/intel/uncore: With > 8 nodes, get pci bus die id from NUMA info")
>> Signed-off-by: Zide Chen <zide.chen@intel.com>
> 
> [Severity: Low]
> Should the second Fixes tag cite a16d1ec4dd0c ("perf/x86/intel/uncore: Fix
> die ID init and look up bugs") instead of 9a7832ce3d92
> ("perf/x86/intel/uncore: With > 8 nodes, get pci bus die id from NUMA info")?
> 
> In the earlier commit, a -1 die ID in the nr_node_ids > 8 branch set
> err = -EINVAL and broke out of the loop, so the bus propagation loop never
> ran.  The later commit removed that abort check and allowed -1 to reach the
> propagation loop.

Good point, agreed.

Commit a16d1ec4dd0c fixed the issue where uncore PMUs completely failed
to initialize on > 8-node systems with an offline die by dropping that
-EINVAL abort. However, allowing map->pbus_to_dieid[bus] = die_id = -1 to
reach the subsequent bus propagation loop caused -1 to collide with the
unassigned sentinel (-1), overwriting offline buses with the preceding
online die ID.

I will update the Fixes tag in v2:

  Fixes: ba9506be4e40 ("perf/x86/intel/uncore: Store the logical die id
instead of the physical die id.")
  Fixes: a16d1ec4dd0c ("perf/x86/intel/uncore: Fix die ID init and look
up bugs")



> [ ... ]
> 
>> diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
>> index 4573c6902debb..b2a6a0dbc9399 100644
>> --- a/arch/x86/events/intel/uncore_snbep.c
>> +++ b/arch/x86/events/intel/uncore_snbep.c
>> @@ -1403,8 +1403,6 @@ static int topology_gidnid_map(int nodeid, u32 gidnid)
>>  				die_id = i;
>>  			else
>>  				die_id = topology_phys_to_logical_pkg(i);
>> -			if (die_id < 0)
>> -				die_id = -ENODEV;
>>  			break;
>>  		}
>>  	}
> 
> [Severity: Medium]
> Can topology_phys_to_logical_pkg() return -ENODEV here and collide with the
> new unassigned sentinel?
> 
> On SMP systems with nr_node_ids <= 8 and topology_max_dies_per_package() <= 1,
> topology_phys_to_logical_pkg() calls topology_get_logical_id(), which returns
> -ENODEV rather than -1 for an unregistered package (for example when booting
> with nr_cpus=1).
> 
> Because snbep_pci2phy_map_init() now treats -ENODEV as unvisited, the
> propagation loop overwrites the offline package's UBOX bus and adjacent buses
> with the preceding online die ID.
> 
> uncore_pci_probe() then maps the offline package's PCI uncore devices to that
> online die, triggering WARN_ON_ONCE(pmu->boxes[die] != NULL) in
> uncore_pci_pmu_register() and regressing 4a0e3ff30980 ("perf/x86/intel/uncore:
> Fix a kernel WARNING triggered by maxcpus=1").
> 
> Commit "perf/x86/intel/uncore: Bound die IDs against uncore_max_dies()" later
> in this series masks this by converting invalid die IDs to -1, but this patch
> breaks bisection and standalone backports.  Normalizing die_id < 0 to -1 here
> would keep this commit self-contained.

Great catch. You are right. On systems with nr_node_ids <= 8,
topology_phys_to_logical_pkg() could returns -ENODEV rather than -1 for
an unregistered package.

Previously, negative die IDs were mapped to -ENODEV to avoid colliding
with the old -1 sentinel. Now that -ENODEV is the unassigned sentinel,
keeping -ENODEV causes offline dies to collide with the new sentinel.

In v2, will this change to refelct the fact that the unassigned sentinel
has been changed from -1 to -ENODEV:

--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -1403,8 +1403,8 @@ static int topology_gidnid_map(int nodeid, u32 gidnid)
                                die_id = i;
                        else
                                die_id = topology_phys_to_logical_pkg(i);
-                       if (die_id < 0)
-                               die_id = -ENODEV;
+                       if (die_id < 0)
+                               die_id = -1; /* -1 indicates an offline
or invalid die. */
                        break;
                }
        }

